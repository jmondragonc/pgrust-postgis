//! GSERIALIZED v2, byte a byte como `gserialized2.c`.
//!
//! Los buffers de este módulo son la *carga útil* del varlena: empiezan en los
//! 3 bytes de SRID y el byte de banderas (el "size" de 4 bytes de C es la
//! cabecera varlena que pone Postgres).

use crate::lw::*;

const G2FLAG_Z: u8 = 0x01;
const G2FLAG_M: u8 = 0x02;
const G2FLAG_BBOX: u8 = 0x04;
const G2FLAG_GEODETIC: u8 = 0x08;
const G2FLAG_EXTENDED: u8 = 0x10;
const G2FLAG_VER_0: u8 = 0x40;

#[derive(Clone, Copy, Debug)]
pub struct Header {
    pub srid: i32,
    pub flags: u8,
}

impl Header {
    pub fn z(&self) -> bool {
        self.flags & G2FLAG_Z != 0
    }
    pub fn m(&self) -> bool {
        self.flags & G2FLAG_M != 0
    }
    pub fn has_bbox(&self) -> bool {
        self.flags & G2FLAG_BBOX != 0
    }
    pub fn is_geodetic(&self) -> bool {
        self.flags & G2FLAG_GEODETIC != 0
    }
    pub fn has_extended(&self) -> bool {
        self.flags & G2FLAG_EXTENDED != 0
    }
    pub fn ndims(&self) -> usize {
        2 + self.z() as usize + self.m() as usize
    }
    fn box_size(&self) -> usize {
        if self.is_geodetic() {
            24
        } else {
            2 * self.ndims() * 4
        }
    }
    /// Desplazamiento (en la carga útil) de los datos de la geometría.
    pub fn geometry_offset(&self) -> usize {
        4 + if self.has_extended() { 8 } else { 0 } + if self.has_bbox() { self.box_size() } else { 0 }
    }
}

pub fn get_srid_from_bytes(b: &[u8]) -> i32 {
    let mut srid: i32 = 0;
    srid |= (b[0] as i32) << 16;
    srid |= (b[1] as i32) << 8;
    srid |= b[2] as i32;
    srid = (srid << 11) >> 11;
    srid
}

pub fn set_srid_in_bytes(b: &mut [u8], srid: i32) {
    let srid = clamp_srid(srid);
    b[0] = ((srid & 0x001F0000) >> 16) as u8;
    b[1] = ((srid & 0x0000FF00) >> 8) as u8;
    b[2] = (srid & 0x000000FF) as u8;
}

pub fn header(p: &[u8]) -> LwResult<Header> {
    if p.len() < 8 {
        return lwerr("Invalid geometry: too short");
    }
    Ok(Header { srid: get_srid_from_bytes(p), flags: p[3] })
}

fn u32_at(p: &[u8], off: usize) -> LwResult<u32> {
    match p.get(off..off + 4) {
        Some(s) => Ok(u32::from_le_bytes([s[0], s[1], s[2], s[3]])),
        None => lwerr("Invalid geometry: truncated"),
    }
}

/// `gserialized2_get_type`.
pub fn get_type(p: &[u8]) -> LwResult<u32> {
    let h = header(p)?;
    u32_at(p, h.geometry_offset())
}

/// `gserialized2_is_empty`.
pub fn is_empty(p: &[u8]) -> LwResult<bool> {
    let h = header(p)?;
    let mut empty = true;
    is_empty_recurse(p, h.geometry_offset(), &mut empty)?;
    Ok(empty)
}

fn is_empty_recurse(p: &[u8], off: usize, isempty: &mut bool) -> LwResult<usize> {
    if !*isempty {
        return Ok(0);
    }
    let ty = u32_at(p, off)?;
    let num = u32_at(p, off + 4)?;
    if ty < 256 && lwtype_is_collection(ty as u8) {
        let mut lz = 8;
        for _ in 0..num {
            lz += is_empty_recurse(p, off + lz, isempty)?;
            if !*isempty {
                return Ok(lz);
            }
        }
        *isempty = true;
        Ok(lz)
    } else {
        let mut lz = 8;
        if num == 0 {
            *isempty = true;
        } else if ty == POLYGONTYPE as u32 {
            for _ in 0..num {
                let lrnum = u32_at(p, off + lz)?;
                lz += 4;
                if lrnum > 0 {
                    *isempty = false;
                    return Ok(lz);
                }
            }
            *isempty = true;
        } else {
            *isempty = false;
        }
        Ok(lz)
    }
}

/// `gserialized2_peek_first_point`: None si vacío; error si no es punto.
pub fn peek_first_point(p: &[u8]) -> LwResult<Option<[f64; 4]>> {
    let h = header(p)?;
    let off = h.geometry_offset();
    let ty = u32_at(p, off)?;
    let n = u32_at(p, off + 4)?;
    if n == 0 {
        return Ok(None);
    }
    if ty != POINTTYPE as u32 {
        return lwerr(format!(
            "gserialized2_peek_first_point is currently not implemented for type {}",
            ty
        ));
    }
    let nd = h.ndims();
    let start = off + 8;
    let mut d = [0f64; 4];
    let mut v = Vec::with_capacity(nd);
    for i in 0..nd {
        match p.get(start + 8 * i..start + 8 * i + 8) {
            Some(s) => v.push(f64::from_le_bytes(s.try_into().unwrap())),
            None => return lwerr("Invalid geometry: truncated"),
        }
    }
    d[0] = v[0];
    d[1] = v[1];
    let mut k = 2;
    if h.z() {
        d[2] = v[k];
        k += 1;
        if h.m() {
            d[3] = v[k];
        }
    } else if h.m() {
        d[3] = v[k];
    }
    Ok(Some(d))
}

// ---------------------------------------------------------------------------
// Serialización
// ---------------------------------------------------------------------------

fn put_u32(out: &mut Vec<u8>, v: u32) {
    out.extend_from_slice(&v.to_le_bytes());
}

fn put_f64s(out: &mut Vec<u8>, v: &[f64]) {
    for d in v {
        out.extend_from_slice(&d.to_le_bytes());
    }
}

fn ser_any(g: &Geom, out: &mut Vec<u8>) -> LwResult<()> {
    let zm = (g.z, g.m);
    match &g.body {
        Body::Pts(pa) => {
            match g.typ {
                POINTTYPE => {
                    if zm != (pa.z, pa.m) {
                        return lwerr("Dimensions mismatch in lwpoint");
                    }
                }
                LINETYPE => {
                    if g.z != pa.z {
                        return lwerr("Dimensions mismatch in lwline");
                    }
                }
                TRIANGLETYPE => {
                    if zm != (pa.z, pa.m) {
                        return lwerr("Dimensions mismatch in lwtriangle");
                    }
                }
                CIRCSTRINGTYPE => {
                    if zm != (pa.z, pa.m) {
                        return lwerr("Dimensions mismatch in lwcircstring");
                    }
                }
                _ => return lwerr(format!("Unknown geometry type: {} - {}", g.typ, lwtype_name(g.typ))),
            }
            put_u32(out, g.typ as u32);
            put_u32(out, pa.npoints() as u32);
            put_f64s(out, &pa.pts);
        }
        Body::Rings(rings) => {
            put_u32(out, g.typ as u32);
            put_u32(out, rings.len() as u32);
            for r in rings {
                put_u32(out, r.npoints() as u32);
            }
            if rings.len() % 2 == 1 {
                put_u32(out, 0);
            }
            for r in rings {
                if zm != (r.z, r.m) {
                    return lwerr("Dimensions mismatch in lwpoly");
                }
                put_f64s(out, &r.pts);
            }
        }
        Body::Coll(subs) => {
            put_u32(out, g.typ as u32);
            put_u32(out, subs.len() as u32);
            for s in subs {
                if zm != (s.z, s.m) {
                    return lwerr("Dimensions mismatch in lwcollection");
                }
                ser_any(s, out)?;
            }
        }
    }
    Ok(())
}

/// Serializa; devuelve la carga útil (sin los 4 bytes de tamaño varlena).
pub fn serialize(g: &Geom) -> LwResult<Vec<u8>> {
    serialize_ex(g, false)
}

/// Como `serialize`, pero `force_bbox` imita una geometría que en C ya traía
/// `bbox` en memoria (`lwgeom_add_bbox`): la caja se escribe aunque no haga falta.
pub fn serialize_ex(g: &Geom, force_bbox: bool) -> LwResult<Vec<u8>> {
    let mut bbox: Option<GBox> = None;
    if (force_bbox || g.needs_bbox()) && !g.is_empty() {
        // gbox_new() = ceros con las banderas de la geometría; el cálculo
        // puede fallar y dejar la caja en ceros (curvas degeneradas).
        let zero = GBox { z: g.z, m: g.m, ..Default::default() };
        bbox = Some(calc_gbox(g).unwrap_or(zero));
    }
    let mut flags = G2FLAG_VER_0;
    if g.z {
        flags |= G2FLAG_Z;
    }
    if g.m {
        flags |= G2FLAG_M;
    }
    if bbox.is_some() {
        flags |= G2FLAG_BBOX;
    }
    let mut out = Vec::with_capacity(64);
    out.extend_from_slice(&[0, 0, 0, flags]);
    set_srid_in_bytes(&mut out[0..3], g.srid);
    if let Some(b) = &bbox {
        let mut f: Vec<f32> = vec![
            next_float_down(b.xmin),
            next_float_up(b.xmax),
            next_float_down(b.ymin),
            next_float_up(b.ymax),
        ];
        if b.z {
            f.push(next_float_down(b.zmin));
            f.push(next_float_up(b.zmax));
        }
        if b.m {
            f.push(next_float_down(b.mmin));
            f.push(next_float_up(b.mmax));
        }
        for v in f {
            out.extend_from_slice(&v.to_le_bytes());
        }
    }
    ser_any(g, &mut out)?;
    Ok(out)
}

/// Serializa con la bandera GEODETIC y la caja geocéntrica `bbox`
/// (xmin,xmax,ymin,ymax,zmin,zmax), como `geography_serialize`.
pub fn serialize_geodetic(g: &Geom, bbox: Option<[f64; 6]>) -> LwResult<Vec<u8>> {
    let mut flags = G2FLAG_VER_0 | G2FLAG_GEODETIC;
    if g.z {
        flags |= G2FLAG_Z;
    }
    if g.m {
        flags |= G2FLAG_M;
    }
    if bbox.is_some() {
        flags |= G2FLAG_BBOX;
    }
    let mut out = Vec::with_capacity(64);
    out.extend_from_slice(&[0, 0, 0, flags]);
    set_srid_in_bytes(&mut out[0..3], g.srid);
    if let Some(b) = &bbox {
        for (i, v) in b.iter().enumerate() {
            let f = if i % 2 == 0 { next_float_down(*v) } else { next_float_up(*v) };
            out.extend_from_slice(&f.to_le_bytes());
        }
    }
    ser_any(g, &mut out)?;
    Ok(out)
}

// ---------------------------------------------------------------------------
// Deserialización
// ---------------------------------------------------------------------------

struct Rd<'a> {
    p: &'a [u8],
    pos: usize,
}

impl<'a> Rd<'a> {
    fn u32(&mut self) -> LwResult<u32> {
        let v = u32_at(self.p, self.pos)?;
        self.pos += 4;
        Ok(v)
    }
    fn doubles(&mut self, n: usize) -> LwResult<Vec<f64>> {
        let bytes = n.checked_mul(8).ok_or_else(|| LwErr("Invalid geometry: truncated".into()))?;
        let end = self.pos.checked_add(bytes).ok_or_else(|| LwErr("Invalid geometry: truncated".into()))?;
        let s = self
            .p
            .get(self.pos..end)
            .ok_or_else(|| LwErr("Invalid geometry: truncated".into()))?;
        self.pos = end;
        Ok(s.chunks_exact(8).map(|c| f64::from_le_bytes(c.try_into().unwrap())).collect())
    }
}

fn de_any(rd: &mut Rd, z: bool, m: bool, srid: i32) -> LwResult<Geom> {
    let ty = u32_at(rd.p, rd.pos)?;
    let nd = 2 + z as usize + m as usize;
    match ty {
        1 | 2 | 8 | 14 => {
            rd.pos += 4;
            let np = rd.u32()? as usize;
            let pts = rd.doubles(np.checked_mul(nd).unwrap_or(usize::MAX))?;
            Ok(Geom { typ: ty as u8, srid, z, m, body: Body::Pts(PtArray { z, m, pts }) })
        }
        3 => {
            rd.pos += 4;
            let nrings = rd.u32()? as usize;
            let mut counts = Vec::with_capacity(nrings.min(1 << 16));
            for _ in 0..nrings {
                counts.push(rd.u32()? as usize);
            }
            if nrings % 2 == 1 {
                rd.pos += 4;
            }
            let mut rings = Vec::with_capacity(nrings.min(1 << 16));
            for c in counts {
                let pts = rd.doubles(c.checked_mul(nd).unwrap_or(usize::MAX))?;
                rings.push(PtArray { z, m, pts });
            }
            Ok(Geom { typ: 3, srid, z, m, body: Body::Rings(rings) })
        }
        4..=7 | 9..=13 | 15 => {
            rd.pos += 4;
            let n = rd.u32()? as usize;
            let mut subs = Vec::with_capacity(n.min(1 << 16));
            for _ in 0..n {
                let sub = u32_at(rd.p, rd.pos)?;
                if !(sub < 256 && lwcollection_allows_subtype(ty as u8, sub as u8)) {
                    return lwerr(format!(
                        "Invalid subtype ({}) for collection type ({})",
                        lwtype_name(sub.min(255) as u8),
                        lwtype_name(ty as u8)
                    ));
                }
                subs.push(de_any(rd, z, m, srid)?);
            }
            Ok(Geom { typ: ty as u8, srid, z, m, body: Body::Coll(subs) })
        }
        _ => lwerr(format!("Unknown geometry type: {} - {}", ty, lwtype_name(ty.min(255) as u8))),
    }
}

/// `lwgeom_from_gserialized`.
pub fn deserialize(p: &[u8]) -> LwResult<Geom> {
    let h = header(p)?;
    let mut rd = Rd { p, pos: h.geometry_offset() };
    de_any(&mut rd, h.z(), h.m(), h.srid)
}

/// Caja flotante almacenada, si hay.
pub fn read_float_box(p: &[u8]) -> LwResult<Option<Vec<f32>>> {
    let h = header(p)?;
    if !h.has_bbox() {
        return Ok(None);
    }
    let start = 4 + if h.has_extended() { 8 } else { 0 };
    let n = h.box_size() / 4;
    let mut v = Vec::new();
    for i in 0..n {
        let s = p
            .get(start + 4 * i..start + 4 * i + 4)
            .ok_or_else(|| LwErr("Invalid geometry: truncated".into()))?;
        v.push(f32::from_le_bytes(s.try_into().unwrap()));
    }
    Ok(Some(v))
}
