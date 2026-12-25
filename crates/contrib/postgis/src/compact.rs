//! Formatos compactos: TWKB (`lwout_twkb.c`, `lwin_twkb.c`), GeoHash
//! (`lwalgorithm.c`, `lwgeom_in_geohash.c`), polilínea codificada de Google y
//! `ST_AsLatLonText` (`lwprint.c`).

use datum::Datum;
use types_error::{PgError, PgResult};
use types_fmgr::{FunctionCallInfoBaseData as Fcinfo, PGFunction};

use crate::acc_fc::{arg_array_image, array_ndim_items, geom_array_elems};
use crate::fcutil::gfn;
use crate::geography::ops::fmt_g;
use crate::lw::*;
use crate::{arg_bytes, arg_geom, gser, loc, lwe, ret_null, ret_varlena};

fn pgerr<T>(msg: impl Into<String>) -> PgResult<T> {
    Err(Box::new(PgError::error(msg.into())))
}

/// Serializa imponiendo la caja que C lleva en `lwgeom->bbox` (aunque la
/// geometría no la necesite, o no coincida con las coordenadas).
pub(crate) fn serialize_boxed(g: &Geom, bbox: Option<&GBox>) -> PgResult<Vec<u8>> {
    let mut v = gser::serialize(g).map_err(lwe)?;
    let Some(b) = bbox else { return Ok(v) };
    let h = gser::header(&v).map_err(lwe)?;
    let start = if h.has_extended() { 12 } else { 4 };
    let mut f = vec![
        next_float_down(b.xmin),
        next_float_up(b.xmax),
        next_float_down(b.ymin),
        next_float_up(b.ymax),
    ];
    if g.z {
        f.push(next_float_down(b.zmin));
        f.push(next_float_up(b.zmax));
    }
    if g.m {
        f.push(next_float_down(b.mmin));
        f.push(next_float_up(b.mmax));
    }
    let raw: Vec<u8> = f.iter().flat_map(|x| x.to_le_bytes()).collect();
    if h.has_bbox() {
        v.splice(start..start + raw.len(), raw);
    } else {
        v[3] |= 0x04;
        v.splice(start..start, raw);
    }
    Ok(v)
}

/// `lwline_from_lwmpoint`: un punto vacío entre puntos no vacíos es el mismo
/// error de `getPoint4d_p` que en C.
pub(crate) fn line_from_mpoint(g: &Geom) -> PgResult<PtArray> {
    let mut line = PtArray::new(g.z, g.m);
    if let Body::Coll(c) = &g.body {
        if !g.is_empty() {
            for s in c {
                match &s.body {
                    Body::Pts(p) if p.npoints() > 0 => line.pts.extend_from_slice(p.point(0)),
                    _ => return pgerr("lwgeom_api.c [138] called with n=0 and npoints=0"),
                }
            }
        }
    }
    Ok(line)
}

// ===========================================================================
// TWKB: salida
// ===========================================================================

const TWKB_BBOX: u8 = 0x01;
const TWKB_SIZE: u8 = 0x02;

fn put_uvarint(out: &mut Vec<u8>, mut v: u64) {
    while v >= 0x80 {
        out.push((v as u8) | 0x80);
        v >>= 7;
    }
    out.push(v as u8);
}

fn zigzag(v: i64) -> u64 {
    ((v << 1) ^ (v >> 63)) as u64
}

fn put_svarint(out: &mut Vec<u8>, v: i64) {
    put_uvarint(out, zigzag(v));
}

/// `llround` de x86 (fuera de rango o NaN: INT64_MIN).
fn llround(v: f64) -> i64 {
    let r = v.round();
    if r >= -9.223372036854775808e18 && r < 9.223372036854775808e18 {
        r as i64
    } else {
        i64::MIN
    }
}

struct TwGlobals {
    variant: u8,
    prec_xy: i8,
    prec_z: i8,
    prec_m: i8,
    factor: [f32; 4],
}

struct TwState {
    geom: Vec<u8>,
    idlist: Option<Vec<i64>>,
    bbox_min: [i64; 4],
    bbox_max: [i64; 4],
    accum: [i64; 4],
}

impl TwState {
    fn new(idlist: Option<Vec<i64>>) -> TwState {
        TwState {
            geom: Vec::new(),
            idlist,
            bbox_min: [i64::MAX; 4],
            bbox_max: [i64::MIN; 4],
            accum: [0; 4],
        }
    }
}

fn twkb_type(g: &Geom) -> PgResult<u8> {
    Ok(match g.typ {
        POINTTYPE => 1,
        LINETYPE => 2,
        TRIANGLETYPE | POLYGONTYPE => 3,
        MULTIPOINTTYPE => 4,
        MULTILINETYPE => 5,
        MULTIPOLYGONTYPE => 6,
        TINTYPE | COLLECTIONTYPE => 7,
        t => return pgerr(format!("lwgeom_twkb_type: Unsupported geometry type: {}", lwtype_name(t))),
    })
}

fn tw_points(pa: &PtArray, gl: &TwGlobals, st: &mut TwState, register: bool, minpoints: usize) {
    let nd = pa.ndims();
    let n = pa.npoints();
    if n == 0 && register {
        put_uvarint(&mut st.geom, 0);
        return;
    }
    let mut coords = Vec::new();
    let mut npoints = 0u64;
    let mut left = n;
    for i in 0..n {
        let p = pa.point(i);
        let mut delta = [0i64; 4];
        let mut diff = 0i64;
        for j in 0..nd {
            delta[j] = llround(gl.factor[j] as f64 * p[j]).wrapping_sub(st.accum[j]);
            diff = diff.wrapping_add(delta[j].wrapping_abs());
        }
        if i > 0 && diff == 0 && left > minpoints {
            left -= 1;
            continue;
        }
        npoints += 1;
        for j in 0..nd {
            st.accum[j] = st.accum[j].wrapping_add(delta[j]);
            put_svarint(&mut coords, delta[j]);
        }
        if gl.variant & TWKB_BBOX != 0 {
            for j in 0..nd {
                st.bbox_max[j] = st.bbox_max[j].max(st.accum[j]);
                st.bbox_min[j] = st.bbox_min[j].min(st.accum[j]);
            }
        }
    }
    if register {
        put_uvarint(&mut st.geom, npoints);
    }
    st.geom.extend_from_slice(&coords);
}

/// `lwgeom_to_twkb_buf`.
fn tw_body(g: &Geom, gl: &mut TwGlobals, st: &mut TwState) -> PgResult<()> {
    match (g.typ, &g.body) {
        (POINTTYPE, Body::Pts(p)) => tw_points(p, gl, st, false, 1),
        (LINETYPE, Body::Pts(p)) => tw_points(p, gl, st, true, 2),
        (TRIANGLETYPE, Body::Pts(p)) => {
            put_uvarint(&mut st.geom, 1);
            tw_points(p, gl, st, true, 2);
        }
        (POLYGONTYPE, Body::Rings(r)) => {
            put_uvarint(&mut st.geom, r.len() as u64);
            for p in r {
                tw_points(p, gl, st, true, 4);
            }
        }
        (t, Body::Coll(c)) => {
            let multi = matches!(t, MULTIPOINTTYPE | MULTILINETYPE | MULTIPOLYGONTYPE);
            let skip = |s: &Geom| t == MULTIPOINTTYPE && s.is_empty();
            put_uvarint(&mut st.geom, c.iter().filter(|s| !skip(s)).count() as u64);
            if let Some(ids) = st.idlist.take() {
                for (s, id) in c.iter().zip(ids) {
                    if !skip(s) {
                        put_svarint(&mut st.geom, id);
                    }
                }
            }
            for s in c {
                if multi {
                    if !skip(s) {
                        tw_body(s, gl, st)?;
                    }
                } else {
                    tw_write(s, gl, st, true)?;
                }
            }
        }
        (t, _) => {
            return pgerr(format!("lwgeom_to_twkb_buf: Unsupported geometry type: {}", lwtype_name(t)))
        }
    }
    Ok(())
}

/// `lwgeom_write_to_buffer`.
fn tw_write(g: &Geom, gl: &mut TwGlobals, parent: &mut TwState, has_parent: bool) -> PgResult<()> {
    let mut child = TwState::new(parent.idlist.clone());
    let mut header = Vec::new();
    let ndims = g.ndims();
    let empty = g.is_empty();
    let has_z = ndims > 2 && g.z;
    let has_m = ndims > 2 && g.m;
    let ext = has_z || has_m;
    gl.factor[0] = 10f64.powf(gl.prec_xy as f64) as f32;
    gl.factor[1] = gl.factor[0];
    if has_z {
        gl.factor[2] = 10f64.powf(gl.prec_z as f64) as f32;
    }
    if has_m {
        gl.factor[2 + has_z as usize] = 10f64.powf(gl.prec_m as f64) as f32;
    }
    if (gl.prec_xy as i32).abs() > 7 {
        return pgerr("lwgeom_write_to_buffer: X/Z precision cannot be greater than 7 or less than -7");
    }
    let prec = gl.prec_xy;
    let zz8 = if prec >= 0 { (prec as u8) << 1 } else { (((-1 - prec) as u8) << 1) | 1 };
    header.push((twkb_type(g)? & 0x0f) | ((zz8 & 0x0f) << 4));
    let mut flag = 0u8;
    if gl.variant & TWKB_BBOX != 0 && !empty {
        flag |= 0x01;
    }
    if gl.variant & TWKB_SIZE != 0 {
        flag |= 0x02;
    }
    if parent.idlist.is_some() && !empty {
        flag |= 0x04;
    }
    if ext {
        flag |= 0x08;
    }
    if empty {
        flag |= 0x10;
    }
    header.push(flag);
    if ext {
        if has_z && !(0..=7).contains(&gl.prec_z) {
            return pgerr("lwgeom_write_to_buffer: Z precision cannot be negative or greater than 7");
        }
        if has_m && !(0..=7).contains(&gl.prec_m) {
            return pgerr("lwgeom_write_to_buffer: M precision cannot be negative or greater than 7");
        }
        let mut b = (has_z as u8) | ((has_m as u8) << 1);
        b = (b & 0xE3) | (((gl.prec_z as u8) & 0x07) << 2);
        b = (b & 0x1F) | (((gl.prec_m as u8) & 0x07) << 5);
        header.push(b);
    }
    if empty {
        if gl.variant & TWKB_SIZE != 0 {
            header.push(0);
        }
        parent.geom.extend_from_slice(&header);
        return Ok(());
    }
    tw_body(g, gl, &mut child)?;

    if gl.variant & TWKB_BBOX != 0 && has_parent {
        for i in 0..ndims {
            parent.bbox_min[i] = parent.bbox_min[i].min(child.bbox_min[i]);
            parent.bbox_max[i] = parent.bbox_max[i].max(child.bbox_max[i]);
        }
    }
    let mut bbox = Vec::new();
    if gl.variant & TWKB_BBOX != 0 {
        for i in 0..ndims {
            put_svarint(&mut bbox, child.bbox_min[i]);
            put_svarint(&mut bbox, child.bbox_max[i].wrapping_sub(child.bbox_min[i]));
        }
    }
    if gl.variant & TWKB_SIZE != 0 {
        put_uvarint(&mut header, (child.geom.len() + bbox.len()) as u64);
    }
    header.extend_from_slice(&bbox);
    parent.geom.extend_from_slice(&header);
    parent.geom.extend_from_slice(&child.geom);
    Ok(())
}

fn to_twkb(g: &Geom, idlist: Option<Vec<i64>>, variant: u8, prec: [i32; 3]) -> PgResult<Vec<u8>> {
    let mut gl = TwGlobals {
        variant,
        prec_xy: prec[0] as i8,
        prec_z: prec[1] as i8,
        prec_m: prec[2] as i8,
        factor: [0.0; 4],
    };
    let mut st = TwState::new(idlist);
    tw_write(g, &mut gl, &mut st, false)?;
    Ok(st.geom)
}

/// `srid_is_latlong`.
pub(crate) fn srid_is_latlong(fcinfo: &Fcinfo, srid: i32) -> PgResult<bool> {
    #[cfg(feature = "proj")]
    {
        let lp = crate::transform::lwproj_lookup(fcinfo.result_mcx(), srid, srid)?;
        Ok(lp.source_is_latlong)
    }
    #[cfg(not(feature = "proj"))]
    {
        let _ = fcinfo;
        Ok(crate::geography::srids::GEOG_SRIDS.binary_search_by_key(&srid, |e| e.0).is_ok())
    }
}

/// Precisiones por defecto (`srid_axis_precision`) con las que pida el usuario
/// a partir del argumento `first`.
fn twkb_args(fcinfo: &Fcinfo, srid: i32, first: usize) -> PgResult<([i32; 3], u8)> {
    let mut p = [0i32; 3];
    if srid != SRID_UNKNOWN && srid_is_latlong(fcinfo, srid)? {
        p[0] += 5;
    }
    let n = fcinfo.nargs as usize;
    for (i, v) in p.iter_mut().enumerate() {
        if n > first + i && !fcinfo.argisnull(first + i) {
            *v = fcinfo.arg_i32(first + i);
        }
    }
    let mut variant = 0u8;
    for (i, bit) in [(first + 3, TWKB_SIZE), (first + 4, TWKB_BBOX)] {
        if n > i && !fcinfo.argisnull(i) && fcinfo.arg(i).as_bool() {
            variant |= bit;
        }
    }
    Ok((p, variant))
}

fn as_twkb(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    if fcinfo.argisnull(0) {
        return Ok(ret_null(fcinfo));
    }
    let g = arg_geom(fcinfo, 0)?;
    let (prec, variant) = twkb_args(fcinfo, g.srid, 1)?;
    let out = to_twkb(&g, None, variant, prec)?;
    ret_varlena(fcinfo, &out)
}

fn notice(msg: String) -> PgResult<()> {
    elog::ereport(types_error::NOTICE).errmsg(msg).finish(loc("TWKBFromLWGEOMArray"))
}

fn as_twkb_array(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    if fcinfo.nargs < 2 || fcinfo.argisnull(0) || fcinfo.argisnull(1) {
        return Ok(ret_null(fcinfo));
    }
    let geoms = arg_array_image(fcinfo, 0)?;
    let ids = arg_array_image(fcinfo, 1)?;
    if array_ndim_items(&geoms) != array_ndim_items(&ids) {
        return pgerr("size of geometry[] and integer[] arrays must match");
    }
    let elems = geom_array_elems(&geoms)?;
    let scratch = mcx::MemoryContext::new("postgis bigint[]");
    let (vals, nulls) =
        arrayfuncs::construct::deconstruct_array(scratch.mcx(), &ids, 8, true, b'd', true)?;

    let mut col: Option<Geom> = None;
    let mut idlist = Vec::new();
    let mut homogeneous = true;
    let mut subtype = 0u8;
    for ((e, id), &idnull) in elems.iter().zip(vals.iter()).zip(nulls.iter()) {
        let Some(e) = e.as_ref().filter(|_| !idnull) else {
            notice(format!("ST_AsTWKB skipping NULL entry at position {}", idlist.len()))?;
            continue;
        };
        let g = gser::deserialize(e).map_err(lwe)?;
        let c = col.get_or_insert_with(|| Geom::empty(COLLECTIONTYPE, g.srid, g.z, g.m));
        if g.z != c.z || g.m != c.m {
            return pgerr("Geometries have different dimensionality");
        }
        // C toma el `bigint` con `DatumGetInt32`: solo sobreviven los 32 bits bajos.
        idlist.push(id.as_i64() as i32 as i64);
        if g.typ != subtype && subtype != 0 {
            homogeneous = false;
        } else {
            subtype = g.typ;
        }
        if let Body::Coll(v) = &mut c.body {
            v.push(g);
        }
    }
    let Some(mut col) = col else {
        notice("No valid geometry - id pairs found".to_string())?;
        return Ok(ret_null(fcinfo));
    };
    if homogeneous {
        col.typ = match subtype {
            POINTTYPE => MULTIPOINTTYPE,
            LINETYPE => MULTILINETYPE,
            POLYGONTYPE => MULTIPOLYGONTYPE,
            CIRCSTRINGTYPE | COMPOUNDTYPE => MULTICURVETYPE,
            CURVEPOLYTYPE => MULTISURFACETYPE,
            TRIANGLETYPE => TINTYPE,
            _ => COLLECTIONTYPE,
        };
    }
    let (prec, variant) = twkb_args(fcinfo, col.srid, 2)?;
    let out = to_twkb(&col, Some(idlist), variant, prec)?;
    ret_varlena(fcinfo, &out)
}

// ===========================================================================
// TWKB: entrada
// ===========================================================================

struct TwIn<'a> {
    b: &'a [u8],
    pos: usize,
    lwtype: u8,
    has_idlist: bool,
    has_z: bool,
    has_m: bool,
    empty: bool,
    factor: f64,
    factor_z: f64,
    factor_m: f64,
    coords: [i64; 4],
}

fn short_twkb<T>() -> PgResult<T> {
    pgerr("twkb_parse_state_advance: TWKB structure does not match expected size!")
}

impl TwIn<'_> {
    fn byte(&mut self) -> PgResult<u8> {
        match self.b.get(self.pos) {
            Some(&c) => {
                self.pos += 1;
                Ok(c)
            }
            None => short_twkb(),
        }
    }

    fn uvarint(&mut self) -> PgResult<u64> {
        let mut v = 0u64;
        let mut shift = 0u32;
        while let Some(&c) = self.b.get(self.pos) {
            self.pos += 1;
            v |= ((c & 0x7f) as u64).wrapping_shl(shift);
            if c & 0x80 == 0 {
                return Ok(v);
            }
            shift += 7;
        }
        pgerr("varint_u64_decode: varint extends past end of buffer")
    }

    fn svarint(&mut self) -> PgResult<i64> {
        let v = self.uvarint()?;
        Ok((v >> 1) as i64 ^ -((v & 1) as i64))
    }

    fn skip_varint(&mut self) -> PgResult<()> {
        let rest = &self.b[self.pos..];
        match rest.iter().position(|c| c & 0x80 == 0) {
            Some(i) => {
                self.pos += i + 1;
                Ok(())
            }
            None => pgerr("twkb_parse_state_varint_skip: no varint to skip"),
        }
    }

    fn dbl(&mut self, factor: f64) -> PgResult<f64> {
        Ok(self.svarint()? as f64 / factor)
    }

    fn points(&mut self, npoints: u32) -> PgResult<PtArray> {
        let mut pa = PtArray::new(self.has_z, self.has_m);
        let nd = pa.ndims();
        // Cada ordenada ocupa al menos un byte.
        pa.pts.reserve((npoints as usize).min(self.b.len() - self.pos) * nd);
        for _ in 0..npoints {
            for j in 0..nd {
                let d = self.svarint()?;
                self.coords[j] = self.coords[j].wrapping_add(d);
                let f = if j < 2 {
                    self.factor
                } else if j == 2 && self.has_z {
                    self.factor_z
                } else {
                    self.factor_m
                };
                pa.pts.push(self.coords[j] as f64 / f);
            }
        }
        Ok(pa)
    }

    fn leaf(&self, typ: u8, body: Body) -> Geom {
        Geom { typ, srid: SRID_UNKNOWN, z: self.has_z, m: self.has_m, body }
    }

    fn point(&mut self) -> PgResult<Geom> {
        if self.empty {
            return Ok(Geom::empty(POINTTYPE, SRID_UNKNOWN, self.has_z, self.has_m));
        }
        let pa = self.points(1)?;
        Ok(self.leaf(POINTTYPE, Body::Pts(pa)))
    }

    fn line(&mut self) -> PgResult<Geom> {
        let empty = Geom::empty(LINETYPE, SRID_UNKNOWN, self.has_z, self.has_m);
        if self.empty {
            return Ok(empty);
        }
        let n = self.uvarint()? as u32;
        if n == 0 {
            return Ok(empty);
        }
        let pa = self.points(n)?;
        if pa.npoints() < 2 {
            return pgerr(format!("{} must have at least two points", lwtype_name(self.lwtype)));
        }
        Ok(self.leaf(LINETYPE, Body::Pts(pa)))
    }

    fn poly(&mut self) -> PgResult<Geom> {
        let mut rings = Vec::new();
        if !self.empty {
            let nrings = self.uvarint()? as u32;
            for _ in 0..nrings {
                let n = self.uvarint()? as u32;
                let mut pa = self.points(n)?;
                let np = pa.npoints();
                let nd = pa.ndims();
                let closed = np == 1
                    || (np > 1 && pa.point(0)[0].to_bits() == pa.point(np - 1)[0].to_bits()
                        && pa.point(0)[1].to_bits() == pa.point(np - 1)[1].to_bits());
                if np == 0 {
                    return pgerr("lwgeom_api.c [138] called with n=0 and npoints=0");
                }
                if !closed {
                    let first = pa.point(0).to_vec();
                    if pa.point(np - 1)[..nd] != first[..] {
                        pa.pts.extend_from_slice(&first);
                    }
                }
                if pa.npoints() < 4 {
                    return pgerr(format!(
                        "{} must have at least four points in each ring",
                        lwtype_name(self.lwtype)
                    ));
                }
                rings.push(pa);
            }
        }
        Ok(self.leaf(POLYGONTYPE, Body::Rings(rings)))
    }

    fn collection(&mut self) -> PgResult<Geom> {
        let typ = self.lwtype;
        let mut col = Geom::empty(typ, SRID_UNKNOWN, self.has_z, self.has_m);
        if self.empty {
            return Ok(col);
        }
        let n = self.uvarint()? as u32 as i32;
        if self.has_idlist {
            for _ in 0..n.max(0) {
                self.skip_varint()?;
            }
        }
        for _ in 0..n.max(0) {
            let g = match typ {
                MULTIPOINTTYPE => self.point()?,
                MULTILINETYPE => self.line()?,
                MULTIPOLYGONTYPE => self.poly()?,
                _ => self.geometry()?.0,
            };
            col.add_geom(g).map_err(lwe)?;
        }
        Ok(col)
    }

    /// `lwgeom_from_twkb_state`: geometría y caja declarada.
    fn geometry(&mut self) -> PgResult<(Geom, Option<GBox>)> {
        stack_depth::check_stack_depth()?;
        let tp = self.byte()?;
        let meta = self.byte()?;
        let p4 = (tp & 0xf0) >> 4;
        let precision = (p4 >> 1) as i8 ^ -((p4 & 1) as i8);
        self.lwtype = match tp & 0x0f {
            t @ 1..=6 => [POINTTYPE, LINETYPE, POLYGONTYPE, MULTIPOINTTYPE, MULTILINETYPE, MULTIPOLYGONTYPE]
                [t as usize - 1],
            7 => COLLECTIONTYPE,
            _ => return pgerr("Unknown WKB type"),
        };
        self.factor = 10f64.powf(precision as f64);
        let has_bbox = meta & 0x01 != 0;
        let has_size = meta & 0x02 != 0;
        self.has_idlist = meta & 0x04 != 0;
        self.empty = meta & 0x10 != 0;
        if meta & 0x08 != 0 {
            let e = self.byte()?;
            self.has_z = e & 0x01 != 0;
            self.has_m = e & 0x02 != 0;
            self.factor_z = 10f64.powf(((e & 0x1c) >> 2) as f64);
            self.factor_m = 10f64.powf(((e & 0xe0) >> 5) as f64);
        } else {
            self.has_z = false;
            self.has_m = false;
            self.factor_z = 0.0;
            self.factor_m = 0.0;
        }
        if has_size {
            self.uvarint()?;
        }
        self.coords = [0; 4];
        let mut bbox = None;
        if has_bbox {
            let mut b = GBox { z: self.has_z, m: self.has_m, ..Default::default() };
            b.xmin = self.dbl(self.factor)?;
            b.xmax = b.xmin + self.dbl(self.factor)?;
            b.ymin = self.dbl(self.factor)?;
            b.ymax = b.ymin + self.dbl(self.factor)?;
            if self.has_z {
                b.zmin = self.dbl(self.factor_z)?;
                b.zmax = b.zmin + self.dbl(self.factor_z)?;
            }
            if self.has_m {
                b.mmin = self.dbl(self.factor_m)?;
                b.mmax = b.mmin + self.dbl(self.factor_m)?;
            }
            bbox = Some(b);
        }
        let g = match self.lwtype {
            POINTTYPE => self.point()?,
            LINETYPE => self.line()?,
            POLYGONTYPE => self.poly()?,
            _ => self.collection()?,
        };
        Ok((g, bbox))
    }
}

fn from_twkb(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let data = arg_bytes(fcinfo, 0)?;
    let mut s = TwIn {
        b: &data,
        pos: 0,
        lwtype: 0,
        has_idlist: false,
        has_z: false,
        has_m: false,
        empty: false,
        factor: 0.0,
        factor_z: 0.0,
        factor_m: 0.0,
        coords: [0; 4],
    };
    let (g, bbox) = s.geometry()?;
    let out = serialize_boxed(&g, bbox.as_ref())?;
    ret_varlena(fcinfo, &out)
}

// ===========================================================================
// GeoHash
// ===========================================================================

const BASE32: &[u8] = b"0123456789bcdefghjkmnpqrstuvwxyz";

fn geohash_point(longitude: f64, latitude: f64, precision: i32) -> PgResult<Vec<u8>> {
    let precision = precision.max(0) as usize;
    if precision >= 0x3fff_fff0 {
        return pgerr(format!("invalid memory alloc request size {}", precision + 4));
    }
    let mut out = Vec::new();
    out.try_reserve(precision).map_err(|_| Box::new(PgError::error("out of memory")))?;
    let mut lat = [-90.0f64, 90.0];
    let mut lon = [-180.0f64, 180.0];
    let mut even = true;
    let (mut bit, mut ch) = (0, 0usize);
    while out.len() < precision {
        let (range, v) = if even { (&mut lon, longitude) } else { (&mut lat, latitude) };
        let mid = (range[0] + range[1]) / 2.0;
        if v >= mid {
            ch |= 16 >> bit;
            range[0] = mid;
        } else {
            range[1] = mid;
        }
        even = !even;
        if bit < 4 {
            bit += 1;
        } else {
            out.push(BASE32[ch]);
            bit = 0;
            ch = 0;
            if out.len() % 65536 == 0 {
                postgres_seams::check_for_interrupts::call()?;
            }
        }
    }
    Ok(out)
}

fn geohash_precision(b: &GBox) -> PgResult<i32> {
    let (minx, miny, maxx, maxy) = (b.xmin, b.ymin, b.xmax, b.ymax);
    if minx == maxx && miny == maxy {
        return Ok(20);
    }
    let (mut lonmin, mut latmin, mut lonmax, mut latmax) = (-180.0f64, -90.0f64, 180.0f64, 90.0f64);
    let mut precision = 0i32;
    loop {
        let lonw = lonmax - lonmin;
        let latw = latmax - latmin;
        let (mut lomax, mut lomin, mut lamax, mut lamin) = (0.0, 0.0, 0.0, 0.0);
        if minx > lonmin + lonw / 2.0 {
            lomin = lonw / 2.0;
        } else if maxx < lonmax - lonw / 2.0 {
            lomax = -lonw / 2.0;
        }
        if lomin != 0.0 || lomax != 0.0 {
            lonmin += lomin;
            lonmax += lomax;
            precision += 1;
        } else {
            break;
        }
        if miny > latmin + latw / 2.0 {
            lamin = latw / 2.0;
        } else if maxy < latmax - latw / 2.0 {
            lamax = -latw / 2.0;
        }
        if lamin != 0.0 || lamax != 0.0 {
            latmin += lamin;
            latmax += lamax;
            precision += 1;
        } else {
            break;
        }
    }
    Ok(precision / 5)
}

/// `ST_GeoHash` (geometry y geography).
fn geohash(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    let mut precision = if fcinfo.argisnull(1) { 0 } else { fcinfo.arg_i32(1) };
    let Some(b) = calc_gbox(&g) else { return Ok(ret_null(fcinfo)) };
    if b.xmin < -180.0 || b.ymin < -90.0 || b.xmax > 180.0 || b.ymax > 90.0 {
        return pgerr(format!(
            "Geohash requires inputs in decimal degrees, got ({} {}, {} {}).",
            fmt_g(b.xmin),
            fmt_g(b.ymin),
            fmt_g(b.xmax),
            fmt_g(b.ymax)
        ));
    }
    let lon = b.xmin + (b.xmax - b.xmin) / 2.0;
    let lat = b.ymin + (b.ymax - b.ymin) / 2.0;
    if precision <= 0 {
        precision = geohash_precision(&b)?;
    }
    let out = geohash_point(lon, lat, precision)?;
    ret_varlena(fcinfo, &out)
}

/// `decode_geohash_bbox` sobre el argumento 0 (precisión en el 1).
fn geohash_box(fcinfo: &Fcinfo) -> PgResult<(f64, f64, f64, f64)> {
    let precision = if fcinfo.argisnull(1) { -1 } else { fcinfo.arg_i32(1) };
    let text = arg_bytes(fcinfo, 0)?;
    let text = text.split(|&c| c == 0).next().unwrap_or(&[]);
    let precision = if precision < 0 || precision as usize > text.len() {
        text.len()
    } else {
        precision as usize
    };
    let mut lat = [-90.0f64, 90.0];
    let mut lon = [-180.0f64, 180.0];
    let mut even = true;
    for &c in &text[..precision] {
        let Some(cd) = BASE32.iter().position(|&b| b == c.to_ascii_lowercase()) else {
            return pgerr(format!(
                "decode_geohash_bbox: Invalid character '{}'",
                String::from_utf8_lossy(&[c])
            ));
        };
        for mask in [16, 8, 4, 2, 1] {
            let range = if even { &mut lon } else { &mut lat };
            range[((cd & mask) == 0) as usize] = (range[0] + range[1]) / 2.0;
            even = !even;
        }
    }
    Ok((lon[0], lat[0], lon[1], lat[1]))
}

fn box2d_from_geohash(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    if fcinfo.argisnull(0) {
        return Ok(ret_null(fcinfo));
    }
    let (xmin, ymin, xmax, ymax) = geohash_box(fcinfo)?;
    let b = crate::boxes::Box2d {
        flags: 0x08,
        xmin,
        xmax,
        ymin,
        ymax,
        zmin: 0.0,
        zmax: 0.0,
        mmin: 0.0,
        mmax: 0.0,
    };
    types_fmgr::byref_result(fcinfo.result_mcx(), &b.to_bytes())
}

fn point_from_geohash(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    if fcinfo.argisnull(0) {
        return Ok(ret_null(fcinfo));
    }
    let (xmin, ymin, xmax, ymax) = geohash_box(fcinfo)?;
    let p = Geom::point2d(SRID_UNKNOWN, xmin + (xmax - xmin) / 2.0, ymin + (ymax - ymin) / 2.0);
    crate::ret_geom(fcinfo, &p)
}

// ===========================================================================
// Polilínea codificada
// ===========================================================================

/// `double` → `int` de x86.
fn c_int(v: f64) -> i32 {
    if v > -2147483649.0 && v < 2147483648.0 {
        v as i32
    } else {
        i32::MIN
    }
}

fn encode_polyline(pa: &PtArray, precision: i32) -> Vec<u8> {
    let scale = 10f64.powf(precision as f64);
    let n = pa.npoints();
    let mut out = Vec::new();
    let mut prev = (0.0, 0.0);
    for i in 0..n {
        let p = pa.point(i);
        let cur = ((p[1] * scale).round(), (p[0] * scale).round());
        for v in [cur.0 - prev.0, cur.1 - prev.1] {
            let mut d = c_int(v).wrapping_mul(2);
            if d < 0 {
                d = !d;
            }
            while d >= 0x20 {
                out.push(((0x20 | (d & 0x1f)) + 63) as u8);
                d >>= 5;
            }
            out.push((d + 63) as u8);
        }
        prev = cur;
    }
    out
}

fn as_encoded_polyline(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    if fcinfo.argisnull(0) {
        return Ok(ret_null(fcinfo));
    }
    let b = arg_bytes(fcinfo, 0)?;
    if gser::get_srid_from_bytes(&b) != 4326 {
        return pgerr("Only SRID 4326 is supported.");
    }
    let g = gser::deserialize(&b).map_err(lwe)?;
    let mut precision = 5;
    if fcinfo.nargs > 1 && !fcinfo.argisnull(1) {
        precision = fcinfo.arg_i32(1);
        if precision < 0 {
            precision = 5;
        }
    }
    let out = match (g.typ, &g.body) {
        (LINETYPE, Body::Pts(pa)) => encode_polyline(pa, precision),
        (MULTIPOINTTYPE, _) => encode_polyline(&line_from_mpoint(&g)?, precision),
        _ => {
            return pgerr(format!(
                "lwgeom_to_encoded_polyline: '{}' geometry type not supported",
                lwtype_name(g.typ)
            ))
        }
    };
    ret_varlena(fcinfo, &out)
}

fn line_from_encoded_polyline(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    if fcinfo.argisnull(0) {
        return Ok(ret_null(fcinfo));
    }
    let text = arg_bytes(fcinfo, 0)?;
    let text = text.split(|&c| c == 0).next().unwrap_or(&[]);
    let mut precision = 5;
    if fcinfo.nargs > 1 && !fcinfo.argisnull(1) {
        precision = fcinfo.arg_i32(1);
        if precision < 0 {
            precision = 5;
        }
    }
    let scale = 10f64.powf(precision as f64);
    let (mut latitude, mut longitude) = (0.0f32, 0.0f32);
    let mut pa = PtArray::new(false, false);
    let mut idx = 0usize;
    // Más allá del final C lee memoria ajena; aquí se lee como NUL.
    let mut chunk = || {
        let mut res = 0i32;
        let mut shift = 0u32;
        loop {
            let byte = (text.get(idx).copied().unwrap_or(0) as i8 as i32 - 63) as i8;
            idx += 1;
            res |= ((byte as i32) & 0x1f).wrapping_shl(shift);
            shift += 5;
            if byte < 0x20 {
                break;
            }
        }
        (if res & 1 != 0 { !(res >> 1) } else { res >> 1 }, idx)
    };
    let mut pos = 0;
    while pos < text.len() {
        latitude += chunk().0 as f32;
        let (d, next) = chunk();
        longitude += d as f32;
        pos = next;
        let (x, y) = (longitude as f64 / scale, latitude as f64 / scale);
        let np = pa.npoints();
        if np == 0 || pa.point(np - 1)[0] != x || pa.point(np - 1)[1] != y {
            pa.pts.extend_from_slice(&[x, y]);
        }
    }
    let g = Geom { typ: LINETYPE, srid: 4326, z: false, m: false, body: Body::Pts(pa) };
    let bbox = calc_gbox(&g);
    let out = serialize_boxed(&g, bbox.as_ref())?;
    ret_varlena(fcinfo, &out)
}

// ===========================================================================
// ST_AsLatLonText
// ===========================================================================

const WORK_SIZE: usize = 1024;

fn normalize_latlon(lat: &mut f64, lon: &mut f64) -> PgResult<()> {
    let mut n = 0u32;
    let mut tick = || -> PgResult<()> {
        n = n.wrapping_add(1);
        if n % 65536 == 0 {
            postgres_seams::check_for_interrupts::call()?;
        }
        Ok(())
    };
    while *lat > 270.0 {
        *lat -= 360.0;
        tick()?;
    }
    while *lat < -270.0 {
        *lat += 360.0;
        tick()?;
    }
    if *lat > 90.0 {
        *lat = 180.0 - *lat;
        *lon += 180.0;
    }
    if *lat < -90.0 {
        *lat = -180.0 - *lat;
        *lon += 180.0;
    }
    while *lon > 180.0 {
        *lon -= 360.0;
        tick()?;
    }
    while *lon < -180.0 {
        *lon += 360.0;
        tick()?;
    }
    Ok(())
}

#[derive(Clone, Copy, Default)]
struct Field {
    reading: bool,
    digits: usize,
    point: bool,
    dec: usize,
    piece: Option<usize>,
}

fn modf(v: f64) -> (f64, f64) {
    let i = v.trunc();
    let f = if v.is_infinite() { 0.0f64.copysign(v) } else { (v - i).copysign(v) };
    (i, f)
}

/// `lround(x * round_pow) >= 60 * round_pow`.
fn reaches_60(v: f64, round_pow: i32) -> bool {
    llround(v * round_pow as f64) >= 60i32.wrapping_mul(round_pow) as i64
}

fn dms(mut val: f64, pos: &str, neg: &str, format: &[u8]) -> PgResult<Vec<u8>> {
    const DEFAULT: &str = "D\u{b0}M'S.SSS\"C";
    let format = if format.is_empty() {
        DEFAULT.as_bytes()
    } else if format.len() > WORK_SIZE {
        return pgerr(format!("Bad format, exceeds maximum length ({WORK_SIZE})."));
    } else {
        format
    };
    let mut pieces: [Vec<u8>; 9] = Default::default();
    let mut cur = 0usize;
    let mut compass = None;
    // 0 = grados, 1 = minutos, 2 = segundos.
    let mut f = [Field::default(); 3];
    let mut i = 0;
    let too_many = || pgerr::<Vec<u8>>("Internal error, somehow needed more pieces than it should.");
    while i < format.len() {
        let c = format[i];
        let which = match c {
            b'D' => Some((0, "degrees (DD.DDD)")),
            b'M' => Some((1, "minutes (MM.MMM)")),
            b'S' => Some((2, "seconds (SS.SSS)")),
            _ => None,
        };
        let reading = f.iter().any(|x| x.reading);
        if let Some((k, what)) = which {
            if f[k].reading {
                if f[k].point {
                    f[k].dec += 1;
                } else {
                    f[k].digits += 1;
                }
            } else {
                cur += 1;
                f[k].piece = Some(cur);
                if f[k].digits > 0 {
                    return pgerr(format!("Bad format, cannot include {what} more than once."));
                }
                f.iter_mut().for_each(|x| x.reading = false);
                f[k].reading = true;
                f[k].digits += 1;
            }
        } else if c == b'C' {
            f.iter_mut().for_each(|x| x.reading = false);
            cur += 1;
            if compass.is_some() {
                return pgerr("Bad format, cannot include compass dir (C) more than once.");
            }
            compass = Some(cur);
            cur += 1;
        } else if c == b'.' {
            match f.iter_mut().find(|x| x.reading) {
                Some(x) => x.point = true,
                None => match pieces.get_mut(cur) {
                    Some(p) => p.push(c),
                    None => return too_many(),
                },
            }
        } else {
            if reading {
                cur += 1;
                f.iter_mut().for_each(|x| x.reading = false);
            }
            let mut width = 1;
            if c & 0x80 != 0 {
                if c & 0xF8 == 0xF0 {
                    width = 4;
                } else if c & 0xF0 == 0xE0 {
                    width = 3;
                } else if c & 0xE0 == 0xC0 {
                    width = 2;
                } else {
                    return pgerr("Bad format, invalid high-order byte found first, format string may not be UTF-8.");
                }
            }
            if width > 1 {
                if i + width >= format.len() {
                    return pgerr("Bad format, UTF-8 character first byte found with insufficient following bytes, format string may not be UTF-8.");
                }
                if format[i + 1..i + width].iter().any(|b| b & 0xC0 != 0x80) {
                    return pgerr("Bad format, invalid byte found following leading byte of multibyte character, format string may not be UTF-8.");
                }
            }
            match pieces.get_mut(cur) {
                Some(p) => p.extend_from_slice(&format[i..i + width]),
                None => return too_many(),
            }
            i += width - 1;
        }
        if cur >= 9 {
            return too_many();
        }
        i += 1;
    }
    let [deg, min, sec] = f;
    let Some(deg_piece) = deg.piece else {
        return pgerr("Bad format, degrees (DD.DDD) must be included.");
    };
    let mut negative = false;
    let (mut minutes, mut seconds) = (0.0f64, 0.0f64);
    if val < 0.0 {
        val *= -1.0;
        negative = true;
    }
    let mut degrees = val;
    if min.digits > 0 {
        let (i, fr) = modf(val);
        degrees = i;
        minutes = fr * 60.0;
    }
    if sec.digits > 0 {
        if min.digits == 0 {
            return pgerr("Bad format, cannot include seconds (SS.SSS) without including minutes (MM.MMM).");
        }
        let (i, fr) = modf(minutes);
        minutes = i;
        seconds = fr * 60.0;
        let round_pow = c_int(10f64.powf(sec.dec as f64));
        if reaches_60(seconds, round_pow) {
            minutes += 1.0;
            seconds = 0.0;
            if reaches_60(minutes, round_pow) {
                degrees += 1.0;
                minutes = 0.0;
            }
        }
    }
    if let Some(p) = compass {
        match pieces.get_mut(p) {
            Some(x) => *x = if negative { neg } else { pos }.as_bytes().to_vec(),
            None => return too_many(),
        }
    } else if negative {
        degrees *= -1.0;
    }
    let too_long = |x: &Field, what: &str| -> PgResult<()> {
        if x.digits + x.dec + 2 > WORK_SIZE {
            return pgerr(format!(
                "Bad format, {what} number of digits was greater than our working limit."
            ));
        }
        Ok(())
    };
    let print = |x: &Field, v: f64| {
        let mut s = format!("{:w$.p$}", v, w = x.digits, p = x.dec).into_bytes();
        s.truncate(WORK_SIZE - 1);
        s
    };
    too_long(&deg, "degrees (DD.DDD)")?;
    pieces[deg_piece] = print(&deg, degrees);
    if let Some(p) = min.piece {
        too_long(&min, "minutes (MM.MMM)")?;
        pieces[p] = print(&min, minutes);
    }
    if let Some(p) = sec.piece {
        too_long(&sec, "seconds (SS.SSS)")?;
        pieces[p] = print(&sec, seconds);
    }
    Ok(pieces.concat())
}

fn to_latlon(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let format = arg_bytes(fcinfo, 1)?;
    let format = format.split(|&c| c == 0).next().unwrap_or(&[]);
    let t = gser::get_type(&b).map_err(lwe)? as u8;
    if t != POINTTYPE {
        return pgerr(format!("Only points are supported, you tried type {}.", lwtype_name(t)));
    }
    let g = gser::deserialize(&b).map_err(lwe)?;
    let Body::Pts(pa) = &g.body else { return pgerr("Cannot convert a null point into formatted text.") };
    if pa.pts.iter().any(|v| !v.is_finite()) {
        return pgerr("ST_AsLatLonText: invalid coordinate");
    }
    if pa.npoints() == 0 {
        return pgerr("Cannot convert an empty point into formatted text.");
    }
    let (mut lon, mut lat) = (pa.point(0)[0], pa.point(0)[1]);
    normalize_latlon(&mut lat, &mut lon)?;
    let mut out = dms(lat, "N", "S", format)?;
    out.push(b' ');
    out.extend(dms(lon, "E", "W", format)?);
    ret_varlena(fcinfo, &out)
}

gfn!(fc_as_twkb, as_twkb);
gfn!(fc_as_twkb_array, as_twkb_array);
gfn!(fc_from_twkb, from_twkb);
gfn!(fc_geohash, geohash);
gfn!(fc_box2d_from_geohash, box2d_from_geohash);
gfn!(fc_point_from_geohash, point_from_geohash);
gfn!(fc_as_encoded_polyline, as_encoded_polyline);
gfn!(fc_line_from_encoded_polyline, line_from_encoded_polyline);
gfn!(fc_to_latlon, to_latlon);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "TWKBFromLWGEOM" => fc_as_twkb,
        "TWKBFromLWGEOMArray" => fc_as_twkb_array,
        "LWGEOMFromTWKB" => fc_from_twkb,
        "ST_GeoHash" => fc_geohash,
        "box2d_from_geohash" => fc_box2d_from_geohash,
        "point_from_geohash" => fc_point_from_geohash,
        "LWGEOM_asEncodedPolyline" => fc_as_encoded_polyline,
        "line_from_encoded_polyline" => fc_line_from_encoded_polyline,
        "LWGEOM_to_latlon" => fc_to_latlon,
        _ => return None,
    })
}
