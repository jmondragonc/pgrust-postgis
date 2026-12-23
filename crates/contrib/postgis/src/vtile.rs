//! Teselas vectoriales Mapbox (`mvt.c`, `lwgeom_out_mvt.c`): `ST_AsMVTGeom`
//! y el agregado `ST_AsMVT`. El protobuf de `vector_tile.proto` se codifica a
//! mano con el mismo orden de campos que protobuf-c. La validación de
//! polígonos usa wagyu (C++ de PostGIS, ver `wagyu/shim.cpp`).

use std::collections::HashMap;

use datum::Datum;
use mcx::Mcx;
use types_error::{PgError, PgResult};
use types_fmgr::{FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};

use crate::fcutil::gfn;
use crate::lw::*;
use crate::{gser, lwe, ret_null, ret_varlena};

fn pgerr<T>(msg: impl Into<String>) -> PgResult<T> {
    Err(Box::new(PgError::error(msg.into())))
}

// ===========================================================================
// ST_AsMVTGeom
// ===========================================================================

#[cfg(feature = "geos")]
mod geom {
    use super::*;
    use crate::boxes::Box2d;
    use crate::geos;

    extern "C" {
        fn GEOSClipByRect_r(
            h: geos::ffi::Handle,
            g: *const geos::ffi::Geometry,
            xmin: f64,
            ymin: f64,
            xmax: f64,
            ymax: f64,
        ) -> *mut geos::ffi::Geometry;
        fn GEOSGeom_destroy_r(h: geos::ffi::Handle, g: *mut geos::ffi::Geometry);
        fn pgrust_wagyu_union(
            xy: *const f64,
            ring_sizes: *const u32,
            nrings: usize,
            out: *mut *mut i32,
            outlen: *mut usize,
        ) -> i32;
        fn pgrust_wagyu_free(p: *mut i32);
    }

    /// Geometría con la caja que C llevaría cacheada en `lwgeom->bbox` (puede
    /// quedar anticuada: `lwgeom_grid_in_place` no la recalcula) y que acaba
    /// en la serialización.
    struct Boxed {
        g: Geom,
        bbox: Option<GBox>,
    }

    fn bare(g: Geom) -> Boxed {
        Boxed { g, bbox: None }
    }

    fn basic_type(g: &Geom) -> PgResult<u8> {
        Ok(match g.typ {
            POINTTYPE | LINETYPE | POLYGONTYPE => g.typ,
            TRIANGLETYPE => POLYGONTYPE,
            MULTIPOINTTYPE | MULTILINETYPE | MULTIPOLYGONTYPE => g.typ - 3,
            COLLECTIONTYPE | TINTYPE => {
                let mut t = 0u8;
                if let Body::Coll(c) = &g.body {
                    for s in c {
                        t = t.max(basic_type(s)?);
                    }
                }
                t
            }
            t => return pgerr(format!("lwgeom_get_basic_type: Invalid type ({t})")),
        })
    }

    /// `lwgeom_to_basic_type`.
    fn to_basic_type(b: Boxed, original: u8) -> PgResult<Boxed> {
        let srid = b.g.srid;
        let mut out = b;
        if out.g.typ == COLLECTIONTYPE {
            let col = crate::acc::collection_extract(&out.g, original).map_err(lwe)?;
            let bbox = if col.is_empty() { None } else { calc_gbox(&col) };
            out = Boxed { g: col, bbox };
        }
        if lwtype_is_collection(out.g.typ) {
            if let Body::Coll(c) = &mut out.g.body {
                if c.len() == 1 {
                    let sub = c.pop().unwrap();
                    out = bare(sub);
                }
            }
        }
        out.g.srid = srid;
        Ok(out)
    }

    fn affine_pa(pa: &mut PtArray, a: f64, e: f64, xoff: f64, yoff: f64) {
        let nd = pa.ndims();
        let z = pa.z;
        for p in pa.pts.chunks_exact_mut(nd) {
            let (x, y) = (p[0], p[1]);
            // Se evalúan los términos nulos como C (0*inf = NaN).
            if z {
                let w = p[2];
                p[0] = a * x + 0.0 * y + 0.0 * w + xoff;
                p[1] = 0.0 * x + e * y + 0.0 * w + yoff;
                p[2] = 0.0 * x + 0.0 * y + 1.0 * w + 0.0;
            } else {
                p[0] = a * x + 0.0 * y + xoff;
                p[1] = 0.0 * x + e * y + yoff;
            }
        }
    }

    fn affine(g: &mut Geom, a: f64, e: f64, xoff: f64, yoff: f64) -> PgResult<()> {
        let t = g.typ;
        match &mut g.body {
            Body::Pts(p) => affine_pa(p, a, e, xoff, yoff),
            Body::Rings(r) => r.iter_mut().for_each(|p| affine_pa(p, a, e, xoff, yoff)),
            Body::Coll(c) => {
                if !lwtype_is_collection(t) {
                    return pgerr(format!("lwgeom_affine: unable to handle type '{}'", lwtype_name(t)));
                }
                for s in c {
                    affine(s, a, e, xoff, yoff)?;
                }
            }
        }
        Ok(())
    }

    fn grid(g: &mut Geom) -> PgResult<()> {
        let mut grid = crate::acc::Grid { xsize: 1.0, ysize: 1.0, ..Default::default() };
        crate::acc::grid_in_place(g, &mut grid).map_err(lwe)
    }

    fn clip_by_rect(g: &Geom, b: &GBox) -> PgResult<Option<Geom>> {
        if g.is_empty() {
            return Ok(Some(g.clone()));
        }
        let h = geos::handle();
        let g1 = match geos::lwgeom_to_geos(g, true).map_err(lwe)? {
            Some(g1) => g1,
            None => return geos::geos_fail("lwgeom_clip_by_rect").map_err(lwe),
        };
        let raw = g1.into_raw();
        // SAFETY: raw es una geometría GEOS propia, viva hasta destruirla.
        let r = unsafe { GEOSClipByRect_r(h, raw, b.xmin, b.ymin, b.xmax, b.ymax) };
        // SAFETY: raw ya no se usa.
        unsafe { GEOSGeom_destroy_r(h, raw) };
        if r.is_null() {
            return geos::geos_fail("lwgeom_clip_by_rect").map_err(lwe);
        }
        let out = geos::geos_to_lwgeom(r, g.z);
        // SAFETY: r es propia.
        unsafe { GEOSGeom_destroy_r(h, r) };
        let mut out = out.map_err(lwe)?;
        out.srid = g.srid;
        Ok(Some(out))
    }

    /// `mvt_clip_and_validate_geos` (solo puntos, líneas y triángulos).
    fn clip_geos(b: Boxed, extent: u32, buffer: u32, clip_geom: bool) -> PgResult<Option<Boxed>> {
        if !clip_geom {
            return Ok(Some(b));
        }
        let hi = extent as f64 + buffer as f64;
        let lo = -(buffer as f64);
        let clip = GBox { xmin: lo, ymin: lo, xmax: hi, ymax: hi, ..Default::default() };
        let gb = calc_gbox(&b.g).unwrap_or_default();
        let overlaps = !(gb.ymax < clip.ymin
            || gb.ymin > clip.ymax
            || gb.xmax < clip.xmin
            || gb.xmin > clip.xmax);
        if !overlaps {
            return Ok(None);
        }
        let contained = !(gb.xmin < clip.xmin
            || gb.xmax > clip.xmax
            || gb.ymin < clip.ymin
            || gb.ymax > clip.ymax);
        let mut out = if contained {
            b
        } else {
            match clip_by_rect(&b.g, &clip)? {
                Some(g) if !g.is_empty() => bare(g),
                _ => return Ok(None),
            }
        };
        grid(&mut out.g)?;
        Ok(Some(out))
    }

    // --- recorte de polígonos previo a wagyu (lwlinearreferencing.c) ---------

    /// `ptarray_clamp_to_ordinate_range` cerrado, solo X e Y (wagyu ignora Z/M).
    fn clamp_ring(ring: &[[f64; 2]], ord: usize, from: f64, to: f64) -> Vec<[f64; 2]> {
        let mut out: Vec<[f64; 2]> = Vec::with_capacity(ring.len());
        if ring.is_empty() {
            return out;
        }
        let append = |out: &mut Vec<[f64; 2]>, p: [f64; 2]| {
            if out.last().is_some_and(|l| l[0] == p[0] && l[1] == p[1]) {
                return;
            }
            out.push(p);
        };
        let side = |v: f64| {
            if v < from {
                -1
            } else if v > to {
                1
            } else {
                0
            }
        };
        let interp = |p1: [f64; 2], p2: [f64; 2], at: f64| {
            let proportion = (at - p1[ord]) / (p2[ord] - p1[ord]);
            let mut p = [0.0; 2];
            let other = 1 - ord;
            p[ord] = at;
            p[other] = p1[other] + proportion * (p2[other] - p1[other]);
            p
        };
        let mut p1 = ring[0];
        let mut p1out = side(p1[ord]);
        if from <= p1[ord] && p1[ord] <= to {
            append(&mut out, p1);
        }
        for &p2 in &ring[1..] {
            let p2out = side(p2[ord]);
            match (p1out, p2out) {
                (0, 0) => append(&mut out, p2),
                (-1, -1) | (1, 1) => {}
                (-1, 0) => {
                    append(&mut out, interp(p1, p2, from));
                    append(&mut out, p2);
                }
                (-1, 1) => {
                    append(&mut out, interp(p1, p2, from));
                    append(&mut out, interp(p1, p2, to));
                }
                (0, -1) => append(&mut out, interp(p1, p2, from)),
                (0, 1) => append(&mut out, interp(p1, p2, to)),
                (1, -1) => {
                    append(&mut out, interp(p1, p2, to));
                    append(&mut out, interp(p1, p2, from));
                }
                (1, 0) => {
                    append(&mut out, interp(p1, p2, to));
                    append(&mut out, p2);
                }
                _ => {}
            }
            p1 = p2;
            p1out = p2out;
        }
        if out.len() > 2 {
            let first = out[0];
            append(&mut out, first);
        }
        out
    }

    /// `lwpoly_clip_to_ordinate_range`: `None` si no queda polígono.
    fn clip_poly(rings: &[Vec<[f64; 2]>], ord: usize, from: f64, to: f64) -> Option<Vec<Vec<[f64; 2]>>> {
        let (from, to) = if to < from { (to, from) } else { (from, to) };
        let mut out = Vec::new();
        for (i, r) in rings.iter().enumerate() {
            let pa = clamp_ring(r, ord, from, to);
            if pa.len() >= 4 {
                out.push(pa);
            } else if i == 0 {
                break;
            }
        }
        (!out.is_empty()).then_some(out)
    }

    /// Anillos (en orden) que `lwgeom_to_vwgpoly` entrega a wagyu.
    fn wagyu_rings(g: &Geom, b: &GBox, out: &mut Vec<Vec<[f64; 2]>>) {
        match &g.body {
            Body::Rings(r) => {
                let rings: Vec<Vec<[f64; 2]>> = r
                    .iter()
                    .map(|pa| (0..pa.npoints()).map(|i| [pa.point(i)[0], pa.point(i)[1]]).collect())
                    .collect();
                if let Some(x) = clip_poly(&rings, 0, b.xmin, b.xmax) {
                    if let Some(y) = clip_poly(&x, 1, b.ymin, b.ymax) {
                        out.extend(y);
                    }
                }
            }
            Body::Coll(c) => c.iter().for_each(|s| wagyu_rings(s, b, out)),
            Body::Pts(_) => {}
        }
    }

    /// `lwgeom_wagyu_clip_by_box` para POLYGON y MULTIPOLYGON.
    fn wagyu_clip(g: &Geom, b: &GBox) -> Option<Geom> {
        let mut empty = Geom::empty(MULTIPOLYGONTYPE, g.srid, g.z, g.m);
        if g.is_empty() {
            return Some(empty);
        }
        let mut rings = Vec::new();
        wagyu_rings(g, b, &mut rings);
        if rings.is_empty() {
            empty.srid = g.srid;
            return Some(empty);
        }
        let sizes: Vec<u32> = rings.iter().map(|r| r.len() as u32).collect();
        let xy: Vec<f64> = rings.iter().flatten().flatten().copied().collect();
        let mut out: *mut i32 = std::ptr::null_mut();
        let mut outlen = 0usize;
        // SAFETY: xy tiene 2*suma(sizes) elementos y sizes.len() anillos.
        let rc = unsafe {
            pgrust_wagyu_union(xy.as_ptr(), sizes.as_ptr(), sizes.len(), &mut out, &mut outlen)
        };
        if rc != 0 {
            return None;
        }
        // SAFETY: el puente devolvió `outlen` enteros en `out`.
        let flat = unsafe { std::slice::from_raw_parts(out, outlen) }.to_vec();
        // SAFETY: búfer del puente, ya copiado.
        unsafe { pgrust_wagyu_free(out) };
        let mut pos = 0;
        let mut next = || {
            let v = flat[pos];
            pos += 1;
            v
        };
        let npolys = next();
        let mut polys = Vec::new();
        for _ in 0..npolys {
            let nrings = next();
            let mut rs = Vec::new();
            for _ in 0..nrings {
                let n = next();
                let mut pa = PtArray::new(false, false);
                for _ in 0..2 * n {
                    pa.pts.push(next() as f64);
                }
                rs.push(pa);
            }
            polys.push(Geom {
                typ: POLYGONTYPE,
                srid: SRID_UNKNOWN,
                z: false,
                m: false,
                body: Body::Rings(rs),
            });
        }
        match polys.len() {
            0 => None,
            1 => {
                let mut p = polys.pop().unwrap();
                p.srid = g.srid;
                Some(p)
            }
            _ => Some(Geom {
                typ: MULTIPOLYGONTYPE,
                srid: g.srid,
                z: false,
                m: false,
                body: Body::Coll(polys),
            }),
        }
    }

    fn clip_and_validate(
        b: Boxed,
        extent: u32,
        buffer: u32,
        clip_geom: bool,
    ) -> PgResult<Option<Boxed>> {
        let b = to_basic_type(b, POLYGONTYPE)?;
        if b.g.typ != POLYGONTYPE && b.g.typ != MULTIPOLYGONTYPE {
            return clip_geos(b, extent, buffer, clip_geom);
        }
        let clip = if !clip_geom {
            calc_gbox(&b.g).unwrap_or_default()
        } else {
            let hi = extent as f64 + buffer as f64;
            let lo = -(buffer as f64);
            GBox { xmin: lo, ymin: lo, xmax: hi, ymax: hi, ..Default::default() }
        };
        Ok(wagyu_clip(&b.g, &clip).map(bare))
    }

    /// `mvt_geom`.
    fn mvt_geom(
        input: Boxed,
        bounds: &Box2d,
        extent: u32,
        buffer: u32,
        clip_geom: bool,
    ) -> PgResult<Option<Boxed>> {
        let width = bounds.xmax - bounds.xmin;
        let height = bounds.ymax - bounds.ymin;
        let basic = basic_type(&input.g)?;
        let mut b = to_basic_type(input, basic)?;
        if b.g.is_empty() {
            return Ok(None);
        }
        let fx = extent as f64 / width;
        let fy = -(extent as f64 / height);
        affine(&mut b.g, fx, fy, -bounds.xmin * fx, -bounds.ymax * fy)?;
        if b.bbox.is_some() {
            b.bbox = calc_gbox(&b.g);
        }
        grid(&mut b.g)?;
        if crate::acc::simplify_in_place(&mut b.g, 0.0, false).map_err(lwe)? {
            b.bbox = None;
        }
        if b.g.typ == MULTIPOINTTYPE
            && crate::acc::remove_repeated_in_place(&mut b.g, 0.0).map_err(lwe)?
        {
            b.bbox = None;
        }
        if b.g.is_empty() {
            return Ok(None);
        }
        match clip_and_validate(b, extent, buffer, clip_geom)? {
            Some(r) if !r.g.is_empty() => Ok(Some(r)),
            _ => Ok(None),
        }
    }

    /// Caja que da `gserialized_fast_gbox_p` (guardada o deducible sin leer
    /// toda la geometría), como `[xmin, xmax, ymin, ymax]` en float.
    fn fast_box(bytes: &[u8], g: &Geom) -> PgResult<Option<[f64; 4]>> {
        if gser::header(bytes).map_err(lwe)?.has_bbox() {
            return Ok(gser::read_float_box(bytes)
                .map_err(lwe)?
                .map(|f| [f[0] as f64, f[1] as f64, f[2] as f64, f[3] as f64]));
        }
        let two_points = match (&g.typ, &g.body) {
            (&LINETYPE, Body::Pts(p)) => p.npoints() == 2,
            (&MULTILINETYPE, Body::Coll(c)) => {
                c.len() == 1 && matches!(&c[0].body, Body::Pts(p) if p.npoints() == 2)
            }
            _ => false,
        };
        if !two_points {
            return Ok(None);
        }
        Ok(calc_gbox(g).map(|b| {
            [
                next_float_down(b.xmin) as f64,
                next_float_up(b.xmax) as f64,
                next_float_down(b.ymin) as f64,
                next_float_up(b.ymax) as f64,
            ]
        }))
    }

    fn as_mvt_geom(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
        if fcinfo.argisnull(0) {
            return Ok(ret_null(fcinfo));
        }
        if fcinfo.argisnull(1) {
            return pgerr("ST_AsMVTGeom: Geometric bounds cannot be null");
        }
        // SAFETY: box2d es un tipo de longitud fija 65 por catálogo.
        let bounds = Box2d::from_bytes(unsafe { fcinfo.arg_fixed(1, crate::boxes::BOX2D_LEN) });
        if bounds.xmax - bounds.xmin <= 0.0 || bounds.ymax - bounds.ymin <= 0.0 {
            return pgerr("ST_AsMVTGeom: Geometric bounds are too small");
        }
        let extent = if fcinfo.argisnull(2) { 4096 } else { fcinfo.arg_i32(2) };
        if extent <= 0 {
            return pgerr("ST_AsMVTGeom: Extent must be greater than 0");
        }
        let buffer = if fcinfo.argisnull(3) { 256 } else { fcinfo.arg_i32(3) };
        let clip_geom = if fcinfo.argisnull(4) { true } else { fcinfo.arg(4).as_bool() };

        let bytes = crate::arg_bytes(fcinfo, 0)?;
        let g = gser::deserialize(&bytes).map_err(lwe)?;
        if matches!(g.typ, LINETYPE | POLYGONTYPE | MULTILINETYPE | MULTIPOLYGONTYPE) {
            if let Some(f) = fast_box(&bytes, &g)? {
                let gw = f[1] - f[0];
                let gh = f[3] - f[2];
                let bw = ((bounds.xmax - bounds.xmin) / extent as f64) / 2.0;
                let bh = ((bounds.ymax - bounds.ymin) / extent as f64) / 2.0;
                if gw < bw && gh < bh {
                    return Ok(ret_null(fcinfo));
                }
            }
        }
        // `lwgeom->bbox` tal como la deja `lwgeom_from_gserialized`.
        let bbox = match gser::read_float_box(&bytes).map_err(lwe)? {
            Some(f) if gser::header(&bytes).map_err(lwe)?.has_bbox() => Some(GBox {
                z: g.z,
                m: g.m,
                xmin: f[0] as f64,
                xmax: f[1] as f64,
                ymin: f[2] as f64,
                ymax: f[3] as f64,
                ..Default::default()
            }),
            _ if g.needs_bbox() => calc_gbox(&g),
            _ => None,
        };
        let r = mvt_geom(Boxed { g, bbox }, &bounds, extent as u32, buffer as u32, clip_geom)?;
        let Some(r) = r else {
            return Ok(ret_null(fcinfo));
        };
        let out = crate::compact::serialize_boxed(&r.g, r.bbox.as_ref())?;
        ret_varlena(fcinfo, &out)
    }

    gfn!(inner_as_mvt_geom, as_mvt_geom);

    pub(super) fn fc_as_mvt_geom(f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
        inner_as_mvt_geom(f, fcinfo)
    }
}

// ===========================================================================
// Protobuf (vector_tile.proto)
// ===========================================================================

#[derive(Clone, PartialEq)]
enum Value {
    Str(Vec<u8>),
    Float(u32),
    Double(u64),
    Uint(u64),
    Sint(i64),
    Bool(bool),
    /// `int_value`: nunca se genera, pero se conserva al deserializar.
    Int(i64),
}

#[derive(Clone, Default)]
struct Feature {
    id: Option<u64>,
    tags: Vec<u32>,
    typ: u32,
    geometry: Vec<u32>,
}

#[derive(Clone, Default)]
struct Layer {
    name: Vec<u8>,
    features: Vec<Feature>,
    keys: Vec<Vec<u8>>,
    values: Vec<Value>,
    extent: u32,
    version: u32,
}

pub(crate) fn put_varint(out: &mut Vec<u8>, mut v: u64) {
    while v >= 0x80 {
        out.push((v as u8) | 0x80);
        v >>= 7;
    }
    out.push(v as u8);
}

pub(crate) fn put_uint(out: &mut Vec<u8>, field: u32, v: u64) {
    put_varint(out, (field << 3) as u64);
    put_varint(out, v);
}

pub(crate) fn put_bytes(out: &mut Vec<u8>, field: u32, b: &[u8]) {
    put_varint(out, ((field << 3) | 2) as u64);
    put_varint(out, b.len() as u64);
    out.extend_from_slice(b);
}

pub(crate) fn put_packed(out: &mut Vec<u8>, field: u32, v: &[u32]) {
    if v.is_empty() {
        return;
    }
    let mut body = Vec::with_capacity(v.len());
    for &x in v {
        put_varint(&mut body, x as u64);
    }
    put_bytes(out, field, &body);
}

fn encode_value(v: &Value) -> Vec<u8> {
    let mut o = Vec::new();
    match v {
        Value::Str(s) => put_bytes(&mut o, 1, s),
        Value::Float(f) => {
            o.push(0x15);
            o.extend_from_slice(&f.to_le_bytes());
        }
        Value::Double(d) => {
            o.push(0x19);
            o.extend_from_slice(&d.to_le_bytes());
        }
        Value::Int(i) => put_uint(&mut o, 4, *i as u64),
        Value::Uint(u) => put_uint(&mut o, 5, *u),
        Value::Sint(i) => put_uint(&mut o, 6, ((*i << 1) ^ (*i >> 63)) as u64),
        Value::Bool(b) => put_uint(&mut o, 7, *b as u64),
    }
    o
}

fn encode_tile(layers: &[Layer]) -> Vec<u8> {
    let mut out = Vec::new();
    for l in layers {
        let mut lb = Vec::new();
        put_bytes(&mut lb, 1, &l.name);
        for f in &l.features {
            let mut fb = Vec::new();
            if let Some(id) = f.id {
                put_uint(&mut fb, 1, id);
            }
            put_packed(&mut fb, 2, &f.tags);
            put_uint(&mut fb, 3, f.typ as u64);
            put_packed(&mut fb, 4, &f.geometry);
            put_bytes(&mut lb, 2, &fb);
        }
        for k in &l.keys {
            put_bytes(&mut lb, 3, k);
        }
        for v in &l.values {
            put_bytes(&mut lb, 4, &encode_value(v));
        }
        put_uint(&mut lb, 5, l.extent as u64);
        put_uint(&mut lb, 15, l.version as u64);
        put_bytes(&mut out, 3, &lb);
    }
    out
}

/// Lector mínimo para lo que escribe `encode_tile`.
struct Reader<'a> {
    b: &'a [u8],
}

enum Field<'a> {
    Int(u64),
    Bytes(&'a [u8]),
    F32(u32),
    F64(u64),
}

fn bad_tile() -> Box<PgError> {
    Box::new(PgError::error("pgis_asmvt_deserialfn: invalid vector tile"))
}

impl<'a> Reader<'a> {
    fn varint(&mut self) -> PgResult<u64> {
        let mut v = 0u64;
        let mut shift = 0;
        loop {
            let (&c, rest) = self.b.split_first().ok_or_else(bad_tile)?;
            self.b = rest;
            if shift >= 64 {
                return Err(bad_tile());
            }
            v |= ((c & 0x7f) as u64) << shift;
            if c < 0x80 {
                return Ok(v);
            }
            shift += 7;
        }
    }

    fn take(&mut self, n: usize) -> PgResult<&'a [u8]> {
        if n > self.b.len() {
            return Err(bad_tile());
        }
        let (a, rest) = self.b.split_at(n);
        self.b = rest;
        Ok(a)
    }

    fn field(&mut self) -> PgResult<Option<(u32, Field<'a>)>> {
        if self.b.is_empty() {
            return Ok(None);
        }
        let key = self.varint()?;
        let f = match key & 7 {
            0 => Field::Int(self.varint()?),
            1 => Field::F64(u64::from_le_bytes(self.take(8)?.try_into().unwrap())),
            2 => {
                let n = self.varint()? as usize;
                Field::Bytes(self.take(n)?)
            }
            5 => Field::F32(u32::from_le_bytes(self.take(4)?.try_into().unwrap())),
            _ => return Err(bad_tile()),
        };
        Ok(Some(((key >> 3) as u32, f)))
    }
}

fn unpack_u32(b: &[u8]) -> PgResult<Vec<u32>> {
    let mut r = Reader { b };
    let mut v = Vec::new();
    while !r.b.is_empty() {
        v.push(r.varint()? as u32);
    }
    Ok(v)
}

fn decode_tile(b: &[u8]) -> PgResult<Vec<Layer>> {
    let mut layers = Vec::new();
    let mut r = Reader { b };
    while let Some((n, f)) = r.field()? {
        let (3, Field::Bytes(lb)) = (n, f) else { continue };
        let mut l = Layer::default();
        let mut lr = Reader { b: lb };
        while let Some((n, f)) = lr.field()? {
            match (n, f) {
                (1, Field::Bytes(s)) => l.name = s.to_vec(),
                (2, Field::Bytes(fb)) => {
                    let mut ft = Feature::default();
                    let mut fr = Reader { b: fb };
                    while let Some((n, f)) = fr.field()? {
                        match (n, f) {
                            (1, Field::Int(v)) => ft.id = Some(v),
                            (2, Field::Bytes(p)) => ft.tags = unpack_u32(p)?,
                            (3, Field::Int(v)) => ft.typ = v as u32,
                            (4, Field::Bytes(p)) => ft.geometry = unpack_u32(p)?,
                            _ => {}
                        }
                    }
                    l.features.push(ft);
                }
                (3, Field::Bytes(s)) => l.keys.push(s.to_vec()),
                (4, Field::Bytes(vb)) => {
                    let mut vr = Reader { b: vb };
                    let v = match vr.field()? {
                        Some((1, Field::Bytes(s))) => Value::Str(s.to_vec()),
                        Some((2, Field::F32(x))) => Value::Float(x),
                        Some((3, Field::F64(x))) => Value::Double(x),
                        Some((4, Field::Int(x))) => Value::Int(x as i64),
                        Some((5, Field::Int(x))) => Value::Uint(x),
                        Some((6, Field::Int(x))) => Value::Sint((x >> 1) as i64 ^ -((x & 1) as i64)),
                        Some((7, Field::Int(x))) => Value::Bool(x != 0),
                        _ => return Err(bad_tile()),
                    };
                    l.values.push(v);
                }
                (5, Field::Int(v)) => l.extent = v as u32,
                (15, Field::Int(v)) => l.version = v as u32,
                _ => {}
            }
        }
        layers.push(l);
    }
    Ok(layers)
}

// ===========================================================================
// Codificación de geometrías
// ===========================================================================

#[derive(Clone, Copy, PartialEq, PartialOrd)]
enum Kind {
    Point,
    Line,
    Ring,
}

fn c_int(id: u32, count: u32) -> u32 {
    (id & 7) | (count << 3)
}

fn p_int(v: i32) -> u32 {
    ((v as u32) << 1) ^ ((v >> 31) as u32)
}

/// Conversión `double` → `int32_t` de x86 (fuera de rango: INT_MIN).
fn c_i32(v: f64) -> i32 {
    if v > -2147483649.0 && v < 2147483648.0 {
        v as i32
    } else {
        i32::MIN
    }
}

fn set(buf: &mut Vec<u32>, i: usize, v: u32) {
    if i >= buf.len() {
        buf.resize(i + 1, 0);
    }
    buf[i] = v;
}

/// `encode_ptarray`; escribe en `buf` desde `base` y devuelve el largo usado.
fn encode_ptarray(
    kind: Kind,
    pa: &PtArray,
    buf: &mut Vec<u32>,
    base: usize,
    px: &mut i32,
    py: &mut i32,
) -> usize {
    let mut offset = 0usize;
    let mut c = 0u32;
    let n = pa.npoints();
    for i in 0..n {
        if i == 0 || (i == 1 && kind > Kind::Point) {
            offset += 1;
        }
        if kind == Kind::Ring && i == n - 1 {
            break;
        }
        let p = pa.point(i);
        let (x, y) = (c_i32(p[0]), c_i32(p[1]));
        set(buf, base + offset, p_int(x.wrapping_sub(*px)));
        offset += 1;
        set(buf, base + offset, p_int(y.wrapping_sub(*py)));
        offset += 1;
        *px = x;
        *py = y;
        c += 1;
    }
    if kind == Kind::Point {
        set(buf, base, c_int(1, c));
    } else {
        set(buf, base, c_int(1, 1));
        set(buf, base + 3, c_int(2, c.wrapping_sub(1)));
    }
    if kind == Kind::Ring {
        set(buf, base + offset, c_int(7, 1));
        offset += 1;
    }
    offset
}

fn pts(g: &Geom) -> Option<&PtArray> {
    match &g.body {
        Body::Pts(p) => Some(p),
        _ => None,
    }
}

/// `encode_feature_geometry`: (tipo MVT, comandos).
fn encode_geometry(g: &Geom) -> PgResult<(u32, Vec<u32>)> {
    let mut buf = Vec::new();
    let (mut px, mut py) = (0i32, 0i32);
    let mut len = 0usize;
    let typ = match (g.typ, &g.body) {
        (POINTTYPE, Body::Pts(p)) => {
            encode_ptarray(Kind::Point, p, &mut buf, 0, &mut px, &mut py);
            len = 3; // fijo en C, aunque el punto esté vacío
            1
        }
        (LINETYPE, Body::Pts(p)) => {
            len = encode_ptarray(Kind::Line, p, &mut buf, 0, &mut px, &mut py);
            2
        }
        (POLYGONTYPE, Body::Rings(r)) => {
            for ring in r {
                len += encode_ptarray(Kind::Ring, ring, &mut buf, len, &mut px, &mut py);
            }
            3
        }
        (MULTIPOINTTYPE, _) => {
            let line = crate::compact::line_from_mpoint(g)?;
            len = encode_ptarray(Kind::Point, &line, &mut buf, 0, &mut px, &mut py);
            1
        }
        (MULTILINETYPE, Body::Coll(c)) => {
            for s in c {
                if let Some(p) = pts(s) {
                    len += encode_ptarray(Kind::Line, p, &mut buf, len, &mut px, &mut py);
                }
            }
            2
        }
        (MULTIPOLYGONTYPE, Body::Coll(c)) => {
            for s in c {
                if let Body::Rings(r) = &s.body {
                    for ring in r {
                        len += encode_ptarray(Kind::Ring, ring, &mut buf, len, &mut px, &mut py);
                    }
                }
            }
            3
        }
        _ => {
            return pgerr(format!(
                "encode_feature_geometry: '{}' geometry type not supported",
                lwtype_name(g.typ)
            ))
        }
    };
    buf.resize(len, 0);
    Ok((typ, buf))
}

// ===========================================================================
// Estado del agregado
// ===========================================================================

const BOOLOID: u32 = 16;
const INT8OID: u32 = 20;
const INT2OID: u32 = 21;
const INT4OID: u32 = 23;
const TEXTOID: u32 = 25;
const FLOAT4OID: u32 = 700;
const FLOAT8OID: u32 = 701;
const CSTRINGOID: u32 = 2275;
const JSONBOID: u32 = 3802;

struct Columns {
    tupdesc: types_tuple::TupleDescData<'static>,
    oids: Vec<u32>,
    key_index: Vec<Option<u32>>,
    geom: usize,
    id: Option<usize>,
}

struct Builder {
    name: Vec<u8>,
    extent: u32,
    geom_name: Option<Vec<u8>>,
    id_name: Option<Vec<u8>>,
    features: Vec<Feature>,
    keys: Vec<Vec<u8>>,
    key_map: HashMap<Vec<u8>, u32>,
    values: Vec<Value>,
    value_map: HashMap<(u8, Vec<u8>), u32>,
    cols: Option<Columns>,
}

impl Builder {
    fn add_key(&mut self, name: &[u8]) -> u32 {
        let id = self.keys.len() as u32;
        self.keys.push(name.to_vec());
        // uthash devuelve la entrada más reciente entre claves repetidas.
        self.key_map.insert(name.to_vec(), id);
        id
    }

    fn add_value(&mut self, feature: &mut Feature, key: u32, v: Value) {
        let h = match &v {
            Value::Str(s) => (0u8, s.clone()),
            Value::Float(x) => (1, x.to_le_bytes().to_vec()),
            Value::Double(x) => (2, x.to_le_bytes().to_vec()),
            Value::Uint(x) => (3, x.to_le_bytes().to_vec()),
            Value::Sint(x) => (4, x.to_le_bytes().to_vec()),
            Value::Bool(x) => (5, vec![*x as u8]),
            Value::Int(x) => (6, x.to_le_bytes().to_vec()),
        };
        let next = self.values.len() as u32;
        let id = *self.value_map.entry(h).or_insert(next);
        if id == next {
            self.values.push(v);
        }
        feature.tags.push(key);
        feature.tags.push(id);
    }

    fn add_int(&mut self, feature: &mut Feature, key: u32, v: i64) {
        let v = if v >= 0 { Value::Uint(v as u64) } else { Value::Sint(v) };
        self.add_value(feature, key, v);
    }

    fn layer(&self) -> Layer {
        Layer {
            name: self.name.clone(),
            features: self.features.clone(),
            keys: self.keys.clone(),
            values: self.values.clone(),
            extent: self.extent,
            version: 2,
        }
    }
}

enum State {
    Building(Box<Builder>),
    Tile(Vec<Layer>),
}

impl State {
    /// `mvt_ctx_to_bytea`.
    fn to_bytes(&self) -> Vec<u8> {
        match self {
            State::Building(b) if b.features.is_empty() => Vec::new(),
            State::Building(b) => encode_tile(&[b.layer()]),
            State::Tile(t) => encode_tile(t),
        }
    }
}

fn agg_mcx<'a>(fcinfo: &Fcinfo, name: &str) -> PgResult<Mcx<'a>> {
    // SAFETY: el contexto de agregado dura toda la llamada.
    match unsafe { fcinfo.agg_context() } {
        Some(m) => Ok(m),
        None => pgerr(format!("{name} called in non-aggregate context")),
    }
}

/// Entrega el estado al contexto del agregado (se libera con él).
fn new_state(mcx: Mcx<'_>, s: State) -> *mut State {
    let p = Box::into_raw(Box::new(s));
    let addr = p as usize;
    // SAFETY: p sale de Box::into_raw y solo se libera aquí.
    mcx.context().register_reset_callback(move || drop(unsafe { Box::from_raw(addr as *mut State) }));
    p
}

fn state_arg<'a>(fcinfo: &Fcinfo, i: usize) -> Option<&'a mut State> {
    if fcinfo.argisnull(i) {
        None
    } else {
        // SAFETY: el estado vive en el contexto del agregado.
        Some(unsafe { &mut *(fcinfo.arg(i).as_usize() as *mut State) })
    }
}

/// Imagen completa (cabecera incluida) de un datum varlena, ya sin TOAST.
pub(crate) fn detoast<'m>(mcx: Mcx<'m>, val: Datum) -> PgResult<&'m [u8]> {
    let p = val.as_usize() as *const u8;
    // SAFETY: varlena vivo legible en todo su VARSIZE_ANY.
    let raw = unsafe { core::slice::from_raw_parts(p, types_tuple::varatt::varsize_any(p)) };
    Ok(detoast_seams::detoast_attr::call(mcx, raw)?.leak())
}

pub(crate) fn payload(image: &[u8]) -> &[u8] {
    if image[0] & 1 == 1 {
        &image[1..]
    } else {
        &image[4..]
    }
}

pub(crate) fn output_text(mcx: Mcx<'_>, typoid: u32, value: Datum) -> PgResult<Vec<u8>> {
    let (out, _) = lsyscache::getTypeOutputInfo(typoid)?;
    let mut finfo = fmgr_seams::fmgr_info::call(out)?;
    let d = types_fmgr::function_call1_coll_in(&mut finfo, 0, mcx, value)?;
    // SAFETY: las funciones de salida devuelven cstring terminado en NUL.
    let s = unsafe { core::ffi::CStr::from_ptr(d.as_usize() as *const core::ffi::c_char) };
    Ok(s.to_bytes().to_vec())
}

fn parse_jsonb(mcx: Mcx<'_>, b: &mut Builder, f: &mut Feature, d: Datum) -> PgResult<()> {
    use adt_jsonb::container::JsonbItem;
    use adt_jsonb::iter::{JsonbIterator, WjbToken};
    let image = detoast(mcx, d)?;
    let mut it = JsonbIterator::init(mcx, payload(image))?;
    if it.next(false).0 != WjbToken::BeginObject {
        return Ok(());
    }
    loop {
        let (tok, v) = it.next(true);
        if tok == WjbToken::Done {
            return Ok(());
        }
        let (WjbToken::Key, JsonbItem::String(name)) = (tok, v) else { continue };
        let k = match b.key_map.get(name) {
            Some(&k) => k,
            None => b.add_key(name),
        };
        let (_, v) = it.next(true);
        match v {
            JsonbItem::String(s) => b.add_value(f, k, Value::Str(s.to_vec())),
            JsonbItem::Bool(x) => b.add_value(f, k, Value::Bool(x)),
            JsonbItem::Numeric(n) => {
                let mut txt = Vec::new();
                adt_numeric::numeric_out_into(adt_numeric::Num::from_payload(&n[4..]), &mut txt);
                let s = String::from_utf8_lossy(&txt);
                let s = s.trim_end_matches('\0');
                let dv: f64 = s.parse().unwrap_or(f64::NAN);
                let lv = strtol(s);
                if (dv - lv as f64).abs() > f32::EPSILON as f64 {
                    b.add_value(f, k, Value::Double(dv.to_bits()));
                } else {
                    b.add_int(f, k, lv);
                }
            }
            _ => {}
        }
    }
}

/// `strtol(s, NULL, 10)` sobre la salida de `numeric_out` (satura).
fn strtol(s: &str) -> i64 {
    let (neg, digits) = match s.strip_prefix('-') {
        Some(r) => (true, r),
        None => (false, s),
    };
    let mut v: i64 = 0;
    for c in digits.bytes().take_while(u8::is_ascii_digit) {
        let d = (c - b'0') as i64;
        v = match v.checked_mul(10).and_then(|x| if neg { x.checked_sub(d) } else { x.checked_add(d) }) {
            Some(x) => x,
            None => return if neg { i64::MIN } else { i64::MAX },
        };
    }
    v
}

fn parse_column_keys(
    b: &mut Builder,
    tupdesc: types_tuple::TupleDescData<'static>,
    geometry_oid: u32,
) -> PgResult<()> {
    let natts = tupdesc.natts as usize;
    let mut oids = Vec::with_capacity(natts);
    let mut key_index = vec![None; natts];
    let mut geom = None;
    let mut id = None;
    for i in 0..natts {
        let att = tupdesc.attr(i);
        let typoid = lsyscache::getBaseType(att.atttypid)?;
        let name = att.attname.name_str().to_vec();
        oids.push(typoid);
        if typoid == JSONBOID {
            continue;
        }
        if geom.is_none() {
            let found = match &b.geom_name {
                None => typoid == geometry_oid,
                Some(n) => *n == name,
            };
            if found {
                geom = Some(i);
                continue;
            }
        }
        let is_id = id.is_none()
            && b.id_name.as_ref() == Some(&name)
            && matches!(typoid, INT2OID | INT4OID | INT8OID);
        if is_id {
            id = Some(i);
        } else {
            key_index[i] = Some(b.add_key(&name));
        }
    }
    let Some(geom) = geom else {
        return pgerr("parse_column_keys: no geometry column found");
    };
    if let Some(n) = &b.id_name {
        if id.is_none() {
            return pgerr(format!(
                "mvt_agg_transfn: Could not find column '{}' of integer type",
                String::from_utf8_lossy(n)
            ));
        }
    }
    b.cols = Some(Columns { tupdesc, oids, key_index, geom, id });
    Ok(())
}

/// `mvt_agg_transfn` sobre la fila `row`.
fn add_row(mcx: Mcx<'_>, b: &mut Builder, row: Datum, geometry_oid: u32) -> PgResult<()> {
    let image = detoast(mcx, row)?;
    // SAFETY: imagen de datum compuesto, alineada y legible en su longitud.
    let header = unsafe { &*(image.as_ptr() as *const types_tuple::htup::HeapTupleHeaderData) };
    if b.cols.is_none() {
        // La descripción vive mientras el estado (como la caché de C).
        let desc = typcache_seams::lookup_rowtype_tupdesc_copy::call(
            // SAFETY: el contexto del agregado sobrevive al estado.
            unsafe { core::mem::transmute::<Mcx<'_>, Mcx<'static>>(mcx) },
            header.type_id(),
            header.typmod(),
        )?;
        parse_column_keys(b, desc, geometry_oid)?;
    }
    let cols = b.cols.take().expect("columnas");
    let r = add_feature(mcx, b, &cols, image);
    b.cols = Some(cols);
    r
}

fn add_feature(mcx: Mcx<'_>, b: &mut Builder, cols: &Columns, image: &[u8]) -> PgResult<()> {
    // SAFETY: como en `add_row`.
    let header = unsafe { &*(image.as_ptr() as *const types_tuple::htup::HeapTupleHeaderData) };
    // SAFETY: imagen viva de `datum_length` bytes.
    let tuple = unsafe {
        types_tuple::htup::HeapTupleData::from_raw_parts(
            image.as_ptr(),
            header.datum_length(),
            Default::default(),
            0,
        )
    };
    let natts = cols.tupdesc.natts as usize;
    let mut values = vec![Datum::null(); natts];
    let mut isnull = vec![true; natts];
    types_tuple::getattr::heap_deform_tuple(&tuple, &cols.tupdesc, &mut values, &mut isnull);
    if isnull[cols.geom] {
        return Ok(());
    }
    let gimg = detoast(mcx, values[cols.geom])?;
    let g = gser::deserialize(payload(gimg)).map_err(lwe)?;
    let mut f = Feature::default();
    let (typ, cmds) = encode_geometry(&g)?;
    f.typ = typ;
    f.geometry = cmds;

    for i in 0..natts {
        let d = values[i];
        if i == cols.geom {
            continue;
        }
        if Some(i) == cols.id {
            if isnull[i] {
                continue;
            }
            let v = match cols.oids[i] {
                INT2OID => d.as_i16() as i64,
                INT4OID => d.as_i32() as i64,
                _ => d.as_i64(),
            };
            if v >= 0 {
                f.id = Some(v as u64);
            }
            continue;
        }
        if isnull[i] {
            continue;
        }
        let typoid = cols.oids[i];
        if typoid == JSONBOID {
            parse_jsonb(mcx, b, &mut f, d)?;
            continue;
        }
        let Some(k) = cols.key_index[i] else {
            return pgerr(format!(
                "parse_values: unexpectedly could not find parsed key name '{}'",
                String::from_utf8_lossy(cols.tupdesc.attr(i).attname.name_str())
            ));
        };
        match typoid {
            BOOLOID => b.add_value(&mut f, k, Value::Bool(d.as_bool())),
            INT2OID => b.add_int(&mut f, k, d.as_i16() as i64),
            INT4OID => b.add_int(&mut f, k, d.as_i32() as i64),
            INT8OID => b.add_int(&mut f, k, d.as_i64()),
            FLOAT4OID => b.add_value(&mut f, k, Value::Float(d.as_f32().to_bits())),
            FLOAT8OID => b.add_value(&mut f, k, Value::Double(d.as_f64().to_bits())),
            TEXTOID => {
                let img = detoast(mcx, d)?;
                let s = payload(img);
                let s = s.split(|&c| c == 0).next().unwrap_or(s);
                b.add_value(&mut f, k, Value::Str(s.to_vec()));
            }
            CSTRINGOID => {
                // SAFETY: cstring terminado en NUL.
                let s = unsafe { core::ffi::CStr::from_ptr(d.as_usize() as *const core::ffi::c_char) };
                b.add_value(&mut f, k, Value::Str(s.to_bytes().to_vec()));
            }
            _ => {
                let s = output_text(mcx, typoid, d)?;
                b.add_value(&mut f, k, Value::Str(s));
            }
        }
    }
    b.features.push(f);
    Ok(())
}

fn text_arg(fcinfo: &Fcinfo, i: usize) -> PgResult<Option<Vec<u8>>> {
    if fcinfo.nargs as usize <= i || fcinfo.argisnull(i) {
        return Ok(None);
    }
    let v = crate::arg_bytes(fcinfo, i)?;
    Ok(Some(v.split(|&c| c == 0).next().unwrap_or(&[]).to_vec()))
}

fn transfn(flinfo: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    crate::lw::take_notices();
    let mcx = agg_mcx(fcinfo, "pgis_asmvt_transfn")?;
    let (fn_oid, argtype) = match &flinfo {
        Some(f) => (f.fn_oid, funcapi::get_fn_expr_argtype(Some(f), 1)),
        None => return pgerr("pgis_asmvt_transfn: missing function information"),
    };
    let existing = state_arg(fcinfo, 0);
    let fresh = match existing {
        Some(_) => None,
        None => {
            let name = text_arg(fcinfo, 2)?.unwrap_or_else(|| b"default".to_vec());
            let extent = if fcinfo.nargs > 3 && !fcinfo.argisnull(3) { fcinfo.arg_i32(3) } else { 4096 };
            let geom_name = text_arg(fcinfo, 4)?;
            let id_name = text_arg(fcinfo, 5)?;
            if extent == 0 {
                return pgerr("mvt_agg_init_context: extent cannot be 0");
            }
            Some(Box::new(Builder {
                name,
                extent: extent as u32,
                geom_name,
                id_name,
                features: Vec::new(),
                keys: Vec::new(),
                key_map: HashMap::new(),
                values: Vec::new(),
                value_map: HashMap::new(),
                cols: None,
            }))
        }
    };
    if !lsyscache::type_is_rowtype(argtype)? || fcinfo.argisnull(1) {
        return pgerr("pgis_asmvt_transfn: parameter row cannot be other than a rowtype");
    }
    let nsp = lsyscache::get_func_namespace(fn_oid)?;
    let geometry_oid = syscache_seams::lookup_pg_type_oid_by_name::call("geometry", nsp)?;
    let state: *mut State = match fresh {
        Some(b) => new_state(mcx, State::Building(b)),
        None => fcinfo.arg(0).as_usize() as *mut State,
    };
    // SAFETY: estado vivo en el contexto del agregado.
    if let State::Building(b) = unsafe { &mut *state } {
        let row = fcinfo.arg(1);
        add_row(mcx, b, row, geometry_oid)?;
    }
    crate::flush_notices();
    Ok(Datum::from_usize(state as usize))
}

fn finalfn(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    agg_mcx(fcinfo, "pgis_asmvt_finalfn")?;
    let out = state_arg(fcinfo, 0).map(|s| s.to_bytes()).unwrap_or_default();
    ret_varlena(fcinfo, &out)
}

fn serialfn(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    agg_mcx(fcinfo, "pgis_asmvt_serialfn")?;
    let out = state_arg(fcinfo, 0).map(|s| s.to_bytes()).unwrap_or_default();
    ret_varlena(fcinfo, &out)
}

fn deserialfn(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let mcx = agg_mcx(fcinfo, "pgis_asmvt_deserialfn")?;
    let b = crate::arg_bytes(fcinfo, 0)?;
    let p = new_state(mcx, State::Tile(decode_tile(&b)?));
    Ok(Datum::from_usize(p as usize))
}

/// `vectortile_layer_combine`.
fn layer_combine(mut a: Layer, b: &Layer) -> Layer {
    let (ko, vo, fo) = (a.keys.len() as u32, a.values.len() as u32, a.features.len());
    a.keys.extend(b.keys.iter().cloned());
    a.values.extend(b.values.iter().cloned());
    a.features.extend(b.features.iter().cloned());
    if fo > 0 && !b.features.is_empty() {
        for f in &mut a.features[fo..] {
            for t in f.tags.chunks_exact_mut(2) {
                t[0] += ko;
                t[1] += vo;
            }
        }
    }
    a
}

fn combinefn(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let mcx = agg_mcx(fcinfo, "pgis_asmvt_combinefn")?;
    let a = state_arg(fcinfo, 0);
    let b = state_arg(fcinfo, 1);
    let (a, b) = match (a, b) {
        (None, None) => return Ok(ret_null(fcinfo)),
        (Some(_), None) => return Ok(fcinfo.arg(0)),
        (None, Some(_)) => return Ok(fcinfo.arg(1)),
        (Some(a), Some(b)) => (a, b),
    };
    let (State::Tile(t1), State::Tile(t2)) = (&*a, &*b) else {
        return pgerr("mvt_ctx_combine: unable to combine contexts where tile attribute is null");
    };
    let t = if t1.is_empty() {
        t2.clone()
    } else if t2.is_empty() {
        t1.clone()
    } else {
        let mut out = Vec::new();
        for l1 in t1 {
            for l2 in t2 {
                if l1.name == l2.name {
                    out.push(layer_combine(l1.clone(), l2));
                }
            }
        }
        out
    };
    let p = new_state(mcx, State::Tile(t));
    Ok(Datum::from_usize(p as usize))
}

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        #[cfg(feature = "geos")]
        "ST_AsMVTGeom" => geom::fc_as_mvt_geom,
        "pgis_asmvt_transfn" => transfn,
        "pgis_asmvt_finalfn" => finalfn,
        "pgis_asmvt_combinefn" => combinefn,
        "pgis_asmvt_serialfn" => serialfn,
        "pgis_asmvt_deserialfn" => deserialfn,
        _ => return None,
    })
}
