//! Clase de operadores btree y hash de `geometry` (`lwgeom_btree.c`,
//! `gserialized_cmp`, `gserialized2_hash`, curva de Hilbert).

use datum::Datum;
use types_error::PgResult;
use types_fmgr::{FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};

use super::bbox::get_gbox;
use crate::gser;
use crate::lw::GBox;

// ---------------------------------------------------------------------------
// Curva de Hilbert (lwinline.h)
// ---------------------------------------------------------------------------

fn uint64_interleave_2(mut x: u64, mut y: u64) -> u64 {
    x = (x | (x << 16)) & 0x0000FFFF0000FFFF;
    x = (x | (x << 8)) & 0x00FF00FF00FF00FF;
    x = (x | (x << 4)) & 0x0F0F0F0F0F0F0F0F;
    x = (x | (x << 2)) & 0x3333333333333333;
    x = (x | (x << 1)) & 0x5555555555555555;

    y = (y | (y << 16)) & 0x0000FFFF0000FFFF;
    y = (y | (y << 8)) & 0x00FF00FF00FF00FF;
    y = (y | (y << 4)) & 0x0F0F0F0F0F0F0F0F;
    y = (y | (y << 2)) & 0x3333333333333333;
    y = (y | (y << 1)) & 0x5555555555555555;

    x | (y << 1)
}

pub fn uint32_hilbert(px: u32, py: u32) -> u64 {
    let x = px as u64;
    let y = py as u64;
    let (mut a, mut b, mut c, mut d);
    let (mut aa, mut bb, mut cc, mut dd);

    a = x ^ y;
    b = 0xFFFF_FFFFu64 ^ a;
    c = 0xFFFF_FFFFu64 ^ (x | y);
    d = x & (y ^ 0xFFFF_FFFFu64);

    aa = a | (b >> 1);
    bb = (a >> 1) ^ a;
    cc = ((c >> 1) ^ (b & (d >> 1))) ^ c;
    dd = ((a & (c >> 1)) ^ (d >> 1)) ^ d;

    for sh in [2u32, 4, 8] {
        a = aa;
        b = bb;
        c = cc;
        d = dd;
        aa = (a & (a >> sh)) ^ (b & (b >> sh));
        bb = (a & (b >> sh)) ^ (b & ((a ^ b) >> sh));
        cc ^= (a & (c >> sh)) ^ (b & (d >> sh));
        dd ^= (b & (c >> sh)) ^ ((a ^ b) & (d >> sh));
    }

    a = aa;
    b = bb;
    c = cc;
    d = dd;
    cc ^= (a & (c >> 16)) ^ (b & (d >> 16));
    dd ^= (b & (c >> 16)) ^ ((a ^ b) & (d >> 16));
    let _ = (a, b);

    let a = cc ^ (cc >> 1);
    let b = dd ^ (dd >> 1);

    let i0 = x ^ y;
    let i1 = b | (0xFFFF_FFFFu64 ^ (i0 | a));

    uint64_interleave_2(i0, i1)
}

/// `gbox_get_sortable_hash` (caso cartesiano).
pub fn gbox_sortable_hash(g: &GBox, srid: i32) -> u64 {
    let mut x = ((g.xmax + g.xmin) / 2.0) as f32;
    let mut y = ((g.ymax + g.ymin) / 2.0) as f32;
    if srid == 3857 || srid == 3395 {
        x = (1.5 + x as f64 / 67108864.0) as f32;
        y = (1.5 + y as f64 / 67108864.0) as f32;
    } else if srid == 4326 {
        x = (1.5 + x as f64 / 512.0) as f32;
        y = (1.5 + y as f64 / 256.0) as f32;
    }
    uint32_hilbert(y.to_bits(), x.to_bits())
}

/// `gbox_get_sortable_hash` de una caja geodésica (geocéntrica, o la de
/// lon/lat que C "asoma" de un punto sin caja, con z = 0).
fn geodetic_sortable_hash(g: &GBox) -> u64 {
    use crate::geography::geodetic::{cart2geog, normalize, P3};
    let mut p = P3 { x: (g.xmax + g.xmin) / 2.0, y: (g.ymax + g.ymin) / 2.0, z: (g.zmax + g.zmin) / 2.0 };
    normalize(&mut p);
    let gpt = cart2geog(&p);
    let x = (1.5 + gpt.lon / 512.0) as f32;
    let y = (1.5 + gpt.lat / 256.0) as f32;
    uint32_hilbert(y.to_bits(), x.to_bits())
}

// ---------------------------------------------------------------------------
// gserialized_cmp
// ---------------------------------------------------------------------------

fn memcmp(a: &[u8], b: &[u8]) -> i32 {
    for (x, y) in a.iter().zip(b.iter()) {
        if x != y {
            return if x > y { 1 } else { -1 };
        }
    }
    0
}

/// `gserialized_cmp` sobre cargas útiles GSERIALIZED v2.
pub fn gserialized_cmp(g1: &[u8], g2: &[u8]) -> i32 {
    let (h1, h2) = match (gser::header(g1), gser::header(g2)) {
        (Ok(a), Ok(b)) => (a, b),
        _ => return 0,
    };
    let b1 = &g1[h1.geometry_offset().min(g1.len())..];
    let b2 = &g2[h2.geometry_offset().min(g2.len())..];
    let (bsz1, bsz2) = (b1.len(), b2.len());
    let bsz_min = bsz1.min(bsz2);
    let cmp_srid = if g1[0..3] == g2[0..3] { 0 } else { 1 };
    let cmp = memcmp(&b1[..bsz_min], &b2[..bsz_min]);
    let (z1, m1, z2, m2) = (h1.z(), h1.m(), h2.z(), h2.m());

    if bsz1 == bsz2 && cmp_srid == 0 && cmp == 0 && z1 == z2 && m1 == m2 {
        return 0;
    }
    let box1 = get_gbox(g1);
    let box2 = get_gbox(g2);
    let (e1, e2) = (box1.is_none(), box2.is_none());
    let (srid1, srid2) = (h1.srid, h2.srid);

    if e1 && !e2 {
        return -1;
    }
    if !e1 && e2 {
        return 1;
    }
    if let (Some(a), Some(b)) = (&box1, &box2) {
        let hash = |g: &GBox, srid: i32, geodetic: bool| {
            if geodetic {
                geodetic_sortable_hash(g)
            } else {
                gbox_sortable_hash(g, srid)
            }
        };
        let hash1 = hash(a, srid1, h1.is_geodetic());
        let hash2 = hash(b, srid2, h2.is_geodetic());
        if hash1 > hash2 {
            return 1;
        }
        if hash1 < hash2 {
            return -1;
        }
    }
    if bsz1 != bsz2 && cmp == 0 {
        return if bsz1 < bsz2 { -1 } else { 1 };
    }
    if cmp_srid != 0 {
        return if srid1 > srid2 { 1 } else { -1 };
    }
    if z1 != z2 {
        return if z1 > z2 { 1 } else { -1 };
    }
    if m1 != m2 {
        return if m1 > m2 { 1 } else { -1 };
    }
    if cmp > 0 {
        1
    } else {
        -1
    }
}

// ---------------------------------------------------------------------------
// hash (lookup3 hashlittle2)
// ---------------------------------------------------------------------------

fn rot(x: u32, k: u32) -> u32 {
    x.rotate_left(k)
}

fn mix(a: &mut u32, b: &mut u32, c: &mut u32) {
    *a = a.wrapping_sub(*c);
    *a ^= rot(*c, 4);
    *c = c.wrapping_add(*b);
    *b = b.wrapping_sub(*a);
    *b ^= rot(*a, 6);
    *a = a.wrapping_add(*c);
    *c = c.wrapping_sub(*b);
    *c ^= rot(*b, 8);
    *b = b.wrapping_add(*a);
    *a = a.wrapping_sub(*c);
    *a ^= rot(*c, 16);
    *c = c.wrapping_add(*b);
    *b = b.wrapping_sub(*a);
    *b ^= rot(*a, 19);
    *a = a.wrapping_add(*c);
    *c = c.wrapping_sub(*b);
    *c ^= rot(*b, 4);
    *b = b.wrapping_add(*a);
}

fn final_mix(a: &mut u32, b: &mut u32, c: &mut u32) {
    *c ^= *b;
    *c = c.wrapping_sub(rot(*b, 14));
    *a ^= *c;
    *a = a.wrapping_sub(rot(*c, 11));
    *b ^= *a;
    *b = b.wrapping_sub(rot(*a, 25));
    *c ^= *b;
    *c = c.wrapping_sub(rot(*b, 16));
    *a ^= *c;
    *a = a.wrapping_sub(rot(*c, 4));
    *b ^= *a;
    *b = b.wrapping_sub(rot(*a, 14));
    *c ^= *b;
    *c = c.wrapping_sub(rot(*b, 24));
}

/// `hashlittle2(key, length, &pc, &pb)`; devuelve (pc, pb).
pub fn hashlittle2(key: &[u8], mut pc: u32, pb: u32) -> (u32, u32) {
    let len = key.len();
    let mut a: u32 = 0xdeadbeef_u32.wrapping_add(len as u32).wrapping_add(pc);
    let mut b = a;
    let mut c = a.wrapping_add(pb);
    let le = |k: &[u8], o: usize| u32::from_le_bytes(k[o..o + 4].try_into().unwrap());
    let mut k = key;
    let mut length = len;
    while length > 12 {
        a = a.wrapping_add(le(k, 0));
        b = b.wrapping_add(le(k, 4));
        c = c.wrapping_add(le(k, 8));
        mix(&mut a, &mut b, &mut c);
        length -= 12;
        k = &k[12..];
    }
    if length == 0 {
        pc = c;
        return (pc, b);
    }
    // cola (hasta 12 bytes) rellenada con ceros
    let mut tail = [0u8; 12];
    tail[..length].copy_from_slice(&k[..length]);
    a = a.wrapping_add(le(&tail, 0));
    b = b.wrapping_add(le(&tail, 4));
    c = c.wrapping_add(le(&tail, 8));
    final_mix(&mut a, &mut b, &mut c);
    (c, b)
}

/// `gserialized2_hash`.
pub fn gserialized_hash(g: &[u8]) -> i32 {
    let Ok(h) = gser::header(g) else { return 0 };
    let body = &g[h.geometry_offset().min(g.len())..];
    let mut buf = Vec::with_capacity(4 + body.len());
    buf.extend_from_slice(&h.srid.to_ne_bytes());
    buf.extend_from_slice(body);
    let (pb, pc) = hashlittle2(&buf, 0, 0);
    // C pasa (&pb, &pc) como (pc, pb): hval = pb ^ pc con ambos de salida.
    (pb ^ pc) as i32
}

// ---------------------------------------------------------------------------
// Funciones SQL
// ---------------------------------------------------------------------------

fn garg<'a>(fcinfo: &'a Fcinfo, i: usize) -> PgResult<&'a [u8]> {
    // SAFETY: funciones STRICT: argumento varlena no nulo.
    let v = unsafe { fcinfo.arg_varlena_packed(i)? };
    Ok(v.data())
}

fn cmp_args(fcinfo: &Fcinfo) -> PgResult<i32> {
    Ok(gserialized_cmp(garg(fcinfo, 0)?, garg(fcinfo, 1)?))
}

fn fc_lt(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(Datum::from_bool(cmp_args(fcinfo)? < 0))
}
fn fc_le(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(Datum::from_bool(cmp_args(fcinfo)? <= 0))
}
fn fc_eq(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(Datum::from_bool(cmp_args(fcinfo)? == 0))
}
fn fc_neq(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(Datum::from_bool(cmp_args(fcinfo)? != 0))
}
fn fc_ge(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(Datum::from_bool(cmp_args(fcinfo)? >= 0))
}
fn fc_gt(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(Datum::from_bool(cmp_args(fcinfo)? > 0))
}
fn fc_cmp(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(Datum::from_i32(cmp_args(fcinfo)?))
}
fn fc_hash(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(Datum::from_i32(gserialized_hash(garg(fcinfo, 0)?)))
}

/// `lwgeom_sortsupport`: pgrust solo instala comparadores de sortsupport
/// integrados, así que el btree ordena con `lwgeom_cmp` (mismo orden que el
/// comparador abreviado de C). La función existe para el catálogo.
fn fc_sortsupport(_f: Option<&mut FmgrInfo>, _fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(Datum::from_usize(0))
}

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "lwgeom_lt" => fc_lt,
        "lwgeom_le" => fc_le,
        "lwgeom_eq" => fc_eq,
        "lwgeom_neq" => fc_neq,
        "lwgeom_ge" => fc_ge,
        "lwgeom_gt" => fc_gt,
        "lwgeom_cmp" => fc_cmp,
        "lwgeom_sortsupport" => fc_sortsupport,
        "lwgeom_hash" => fc_hash,
        _ => return None,
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn hilbert_basic() {
        assert_eq!(uint32_hilbert(0, 0), 0);
        // vecinos consecutivos en la curva
        let a = uint32_hilbert(0, 1);
        let b = uint32_hilbert(1, 1);
        assert!(a != b);
    }

    #[test]
    fn lookup3_known() {
        // hashlittle2("", 0, 0) = 0xdeadbeef para ambos (longitud cero, sin mezcla).
        let (c, b) = hashlittle2(&[], 0, 0);
        assert_eq!(c, 0xdeadbeef);
        assert_eq!(b, 0xdeadbeef);
    }
}
