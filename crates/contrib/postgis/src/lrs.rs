//! Referencia lineal de liblwgeom (`lwlinearreferencing.c`, `lwline.c`,
//! `ptarray.c`, `lwmval.c`). Mismo orden de operaciones de coma flotante que C.

use crate::lw::*;
use crate::measures::{ptarray_length, ptarray_length_2d};

const FP_TOL: f64 = 1e-12;
/// `MaxAllocSize` de PostgreSQL.
const MAX_ALLOC: u64 = 0x3fff_ffff;

/// POINT4D (z y m valen 0 cuando la geometría no los tiene).
#[derive(Clone, Copy, Debug, Default, PartialEq)]
pub struct P4 {
    pub x: f64,
    pub y: f64,
    pub z: f64,
    pub m: f64,
}

/// `getPoint4d_p`.
pub fn p4(pa: &PtArray, i: usize) -> P4 {
    if i >= pa.npoints() {
        return P4::default();
    }
    let p = pa.point(i);
    let z = if pa.z { p[2] } else { 0.0 };
    let m = if pa.m { p[2 + pa.z as usize] } else { 0.0 };
    P4 { x: p[0], y: p[1], z, m }
}

/// `ptarray_set_point4d` al final.
pub fn push(pa: &mut PtArray, p: &P4) {
    pa.pts.push(p.x);
    pa.pts.push(p.y);
    if pa.z {
        pa.pts.push(p.z);
    }
    if pa.m {
        pa.pts.push(p.m);
    }
}

/// `ptarray_append_point(pa, p, LW_FALSE)`: descarta el repetido consecutivo.
pub fn push_dedup(pa: &mut PtArray, p: &P4) {
    let n = pa.npoints();
    if n > 0 {
        let t = p4(pa, n - 1);
        if p.x == t.x && p.y == t.y && (!pa.z || p.z == t.z) && (!pa.m || p.m == t.m) {
            return;
        }
    }
    push(pa, p);
}

pub fn pts_geom(typ: u8, srid: i32, pa: PtArray) -> Geom {
    Geom { typ, srid, z: pa.z, m: pa.m, body: Body::Pts(pa) }
}

fn point_geom(srid: i32, z: bool, m: bool, p: &P4) -> Geom {
    let mut pa = PtArray::new(z, m);
    push(&mut pa, p);
    pts_geom(POINTTYPE, srid, pa)
}

/// `lwmpoint_construct`.
pub fn mpoint(srid: i32, pa: &PtArray) -> Geom {
    let geoms = (0..pa.npoints())
        .map(|i| point_geom(SRID_UNKNOWN, pa.z, pa.m, &p4(pa, i)))
        .collect();
    Geom { typ: MULTIPOINTTYPE, srid, z: pa.z, m: pa.m, body: Body::Coll(geoms) }
}

/// `interpolate_point4d`.
pub fn interpolate4d(a: &P4, b: &P4, f: f64) -> P4 {
    P4 {
        x: a.x + ((b.x - a.x) * f),
        y: a.y + ((b.y - a.y) * f),
        z: a.z + ((b.z - a.z) * f),
        m: a.m + ((b.m - a.m) * f),
    }
}

/// Número de puntos de `lwline_interpolate_points`, con el error de `lwalloc`.
pub fn interpolation_count(fraction: f64, repeat: bool, ndims: usize) -> LwResult<usize> {
    if !repeat {
        return Ok(1);
    }
    // `(uint32_t) floor()`: NaN -> 0 y satura.
    let n = (1.0 / fraction).floor() as u32;
    let size = n as u64 * ndims as u64 * 8;
    if size > MAX_ALLOC {
        return lwerr(format!("invalid memory alloc request size {}", size));
    }
    Ok(n as usize)
}

/// `lwline_interpolate_points`.
pub fn interpolate_points(ipa: &PtArray, fraction: f64, repeat: bool) -> LwResult<PtArray> {
    let mut opa = PtArray::new(ipa.z, ipa.m);
    let np = ipa.npoints();
    if np < 1 {
        return Ok(opa);
    }
    if fraction == 0.0 || fraction == 1.0 {
        push(&mut opa, &p4(ipa, if fraction == 0.0 { 0 } else { np - 1 }));
        return Ok(opa);
    }
    let length = ptarray_length_2d(ipa);
    let want = interpolation_count(fraction, repeat, ipa.ndims())?;
    let increment = fraction;
    let mut fraction = fraction;
    let mut consumed = 0.0;
    let mut found = 0;
    let mut p1 = p4(ipa, 0);
    let mut i = 0;
    while i < np - 1 && found < want {
        let p2 = p4(ipa, i + 1);
        let seg = dist2d((p1.x, p1.y), (p2.x, p2.y)) / length;
        while fraction < consumed + seg && found < want {
            let pt = interpolate4d(&p1, &p2, (fraction - consumed) / seg);
            push(&mut opa, &pt);
            found += 1;
            fraction += increment;
        }
        consumed += seg;
        p1 = p2;
        i += 1;
    }
    // Redondeo: el último punto de la línea (C deja sin inicializar lo que
    // falte más allá).
    if found < want {
        push(&mut opa, &p4(ipa, np - 1));
    }
    Ok(opa)
}

/// `lwline_interpolate_point_3d`.
pub fn interpolate_point_3d(ipa: &PtArray, srid: i32, distance: f64) -> Geom {
    let np = ipa.npoints();
    if np < 1 {
        return Geom::empty(POINTTYPE, srid, ipa.z, ipa.m);
    }
    let make = |p: &P4| point_geom(srid, ipa.z, ipa.m, p);
    if distance == 0.0 || distance == 1.0 {
        return make(&p4(ipa, if distance == 0.0 { 0 } else { np - 1 }));
    }
    let length = ptarray_length(ipa);
    let mut tlength = 0.0;
    for i in 0..np - 1 {
        let p1 = p4(ipa, i);
        let p2 = p4(ipa, i + 1);
        let (dx, dy, dz) = (p2.x - p1.x, p2.y - p1.y, p2.z - p1.z);
        let slength = (dx * dx + dy * dy + dz * dz).sqrt() / length;
        if distance < tlength + slength {
            return make(&interpolate4d(&p1, &p2, (distance - tlength) / slength));
        }
        tlength += slength;
    }
    make(&p4(ipa, np - 1))
}

fn dist_sqr_pt_pt(a: (f64, f64), b: (f64, f64)) -> f64 {
    let hside = b.0 - a.0;
    let vside = b.1 - a.1;
    hside * hside + vside * vside
}

/// `distance2d_sqr_pt_seg`.
fn dist_sqr_pt_seg(c: (f64, f64), a: (f64, f64), b: (f64, f64)) -> f64 {
    if a.0 == b.0 && a.1 == b.1 {
        return dist_sqr_pt_pt(c, a);
    }
    let (ba_x, ba_y) = (b.0 - a.0, b.1 - a.1);
    let ab_length_sqr = ba_x * ba_x + ba_y * ba_y;
    let (ca_x, ca_y) = (c.0 - a.0, c.1 - a.1);
    let dot = ca_x * ba_x + ca_y * ba_y;
    if dot <= 0.0 {
        return dist_sqr_pt_pt(c, a);
    }
    if dot >= ab_length_sqr {
        return dist_sqr_pt_pt(c, b);
    }
    let s = ca_x * ba_y - ca_y * ba_x;
    s * s / ab_length_sqr
}

/// `closest_point_on_segment`.
fn closest_on_segment(p: &P4, a: &P4, b: &P4) -> P4 {
    if (a.x - b.x).abs() <= FP_TOL && (a.y - b.y).abs() <= FP_TOL {
        return *a;
    }
    let r = ((p.x - a.x) * (b.x - a.x) + (p.y - a.y) * (b.y - a.y))
        / ((b.x - a.x) * (b.x - a.x) + (b.y - a.y) * (b.y - a.y));
    if r <= 0.0 {
        return *a;
    }
    if r >= 1.0 {
        return *b;
    }
    interpolate4d(a, b, r)
}

fn xy(pa: &PtArray, i: usize) -> (f64, f64) {
    let p = pa.point(i);
    (p[0], p[1])
}

/// `distance2d_pt_pt` de C (usa `hypot`).
fn dist2d(a: (f64, f64), b: (f64, f64)) -> f64 {
    (b.0 - a.0).hypot(b.1 - a.1)
}

/// `ptarray_locate_point`: fracción 2D y punto proyectado.
pub fn locate_point(pa: &PtArray, p: &P4) -> (f64, P4) {
    let np = pa.npoints();
    if np <= 1 {
        return (0.0, p4(pa, 0));
    }
    let c = (p.x, p.y);
    let mut mindist = f64::MAX;
    let mut seg = 0;
    let mut start = xy(pa, 0);
    let mut end = start;
    for t in 1..np {
        end = xy(pa, t);
        let d = dist_sqr_pt_seg(c, start, end);
        if d < mindist {
            mindist = d;
            seg = t - 1;
            if mindist == 0.0 {
                break;
            }
        }
        start = end;
    }
    let proj = closest_on_segment(p, &p4(pa, seg), &p4(pa, seg + 1));
    let q = (proj.x, proj.y);
    if seg >= np - 2 && q.0 == end.0 && q.1 == end.1 {
        return (1.0, proj);
    }
    let tlen = ptarray_length_2d(pa);
    if tlen == 0.0 {
        return (0.0, proj);
    }
    let mut plen = 0.0;
    let mut start = xy(pa, 0);
    for t in 0..seg {
        let end = xy(pa, t + 1);
        plen += dist2d(start, end);
        start = end;
    }
    plen += dist2d(q, start);
    (plen / tlen, proj)
}

/// `ptarray_substring` con tolerancia 0.
pub fn substring(ipa: &PtArray, from: f64, to: f64) -> PtArray {
    let mut dpa = PtArray::new(ipa.z, ipa.m);
    let np = ipa.npoints();
    if np < 1 {
        return dpa;
    }
    let length = ptarray_length_2d(ipa);
    let from = length * from;
    let to = length * to;
    let mut tlength = 0.0;
    let mut inside = false;
    let mut p1 = p4(ipa, 0);
    for i in 0..np - 1 {
        let p2 = p4(ipa, i + 1);
        let slength = dist2d((p1.x, p1.y), (p2.x, p2.y));
        'seg: {
            if !inside {
                if (from - (tlength + slength)).abs() <= 0.0 {
                    push_dedup(&mut dpa, &p2);
                    inside = true;
                    break 'seg;
                } else if (from - tlength).abs() <= 0.0 {
                    push_dedup(&mut dpa, &p1);
                    inside = true;
                } else if from > tlength + slength {
                    break 'seg;
                } else {
                    let pt = interpolate4d(&p1, &p2, (from - tlength) / slength);
                    push_dedup(&mut dpa, &pt);
                    inside = true;
                }
            }
            if (to - (tlength + slength)).abs() <= 0.0 {
                push_dedup(&mut dpa, &p2);
                return dpa;
            } else if (to - tlength).abs() <= 0.0 {
                push_dedup(&mut dpa, &p1);
                return dpa;
            } else if to > tlength + slength {
                push_dedup(&mut dpa, &p2);
            } else if to < tlength + slength {
                let pt = interpolate4d(&p1, &p2, (to - tlength) / slength);
                push_dedup(&mut dpa, &pt);
                return dpa;
            }
        }
        tlength += slength;
        p1 = p2;
    }
    dpa
}

/// `lwline_measured_from_lwline`.
pub fn measured_line(pa: &PtArray, srid: i32, m_start: f64, m_end: f64) -> Geom {
    let np = pa.npoints();
    let range = m_end - m_start;
    let length = ptarray_length_2d(pa);
    let mut so_far = 0.0;
    if np == 0 {
        // Aviso de `getPoint3dz_p` de C sobre una línea vacía.
        crate::lw::push_notice("lwgeom_api.c [228] called with n=0 and npoints=0".to_string());
    }
    let mut p1 = p4(pa, 0);
    let mut out = PtArray::new(pa.z, true);
    for i in 0..np {
        let p2 = p4(pa, i);
        so_far += dist2d((p1.x, p1.y), (p2.x, p2.y));
        let m = if length > 0.0 {
            m_start + range * so_far / length
        } else if length == 0.0 && np > 1 {
            m_start + range * i as f64 / (np - 1) as f64
        } else {
            0.0
        };
        push(&mut out, &P4 { x: p2.x, y: p2.y, z: p2.z, m });
        p1 = p2;
    }
    pts_geom(LINETYPE, srid, out)
}

fn line_pa(g: &Geom) -> Option<&PtArray> {
    match &g.body {
        Body::Pts(p) => Some(p),
        _ => None,
    }
}

fn subs(g: &Geom) -> &[Geom] {
    match &g.body {
        Body::Coll(c) => c,
        _ => &[],
    }
}

/// `lwmline_measured_from_lwmline`.
pub fn measured_mline(g: &Geom, m_start: f64, m_end: f64) -> Geom {
    let range = m_end - m_start;
    let len = |s: &Geom| match line_pa(s) {
        Some(pa) if pa.npoints() > 1 => ptarray_length_2d(pa),
        _ => 0.0,
    };
    let mut length = 0.0;
    for s in subs(g) {
        length += len(s);
    }
    if g.is_empty() {
        return Geom::empty(MULTILINETYPE, g.srid, g.z, true);
    }
    let mut so_far = 0.0;
    let mut geoms = Vec::new();
    for s in subs(g) {
        let sub_length = len(s);
        let a = m_start + range * so_far / length;
        let b = m_start + range * (so_far + sub_length) / length;
        if let Some(pa) = line_pa(s) {
            geoms.push(measured_line(pa, s.srid, a, b));
        }
        so_far += sub_length;
    }
    Geom { typ: MULTILINETYPE, srid: g.srid, z: g.z, m: true, body: Body::Coll(geoms) }
}

// ---------------------------------------------------------------- locate_along

/// `segment_locate_along`; `pn` conserva el valor anterior si no se escribe.
pub fn segment_locate_along(p1: &P4, p2: &P4, m: f64, offset: f64, pn: &mut P4) -> bool {
    let (m1, m2) = (p1.m, p2.m);
    let lo = if m1 < m2 { m1 } else { m2 };
    let hi = if m1 > m2 { m1 } else { m2 };
    if m < lo || m > hi {
        return false;
    }
    let mprop = if m1 == m2 {
        if p1 == p2 {
            *pn = *p1;
            return true;
        }
        0.5
    } else {
        (m - m1) / (m2 - m1)
    };
    pn.x = p1.x + (p2.x - p1.x) * mprop;
    pn.y = p1.y + (p2.y - p1.y) * mprop;
    pn.z = p1.z + (p2.z - p1.z) * mprop;
    pn.m = m;
    if offset != 0.0 {
        let theta = (p2.y - p1.y).atan2(p2.x - p1.x);
        pn.x -= theta.sin() * offset;
        pn.y += theta.cos() * offset;
    }
    true
}

fn line_locate_along(g: &Geom, m: f64, offset: f64) -> Vec<Geom> {
    let Some(pa) = line_pa(g) else { return Vec::new() };
    let mut out = PtArray::new(pa.z, pa.m);
    let mut pn = P4::default();
    for i in 1..pa.npoints() {
        if segment_locate_along(&p4(pa, i - 1), &p4(pa, i), m, offset, &mut pn) {
            push_dedup(&mut out, &pn);
        }
    }
    (0..out.npoints()).map(|i| point_geom(SRID_UNKNOWN, out.z, out.m, &p4(&out, i))).collect()
}

fn point_m_matches(g: &Geom, m: f64) -> LwResult<bool> {
    if g.is_empty() {
        return lwerr("lwpoint_get_m called with empty geometry");
    }
    let pm = line_pa(g).map_or(0.0, |pa| p4(pa, 0).m);
    Ok((m - pm).abs() <= FP_TOL)
}

/// `lwgeom_locate_along`. `None` es el NULL de C (multilínea sin miembros).
pub fn locate_along(g: &Geom, m: f64, offset: f64) -> LwResult<Option<Geom>> {
    if !g.m {
        return lwerr("Input geometry does not have a measure dimension");
    }
    let mp = |geoms: Vec<Geom>| {
        Some(Geom { typ: MULTIPOINTTYPE, srid: g.srid, z: g.z, m: g.m, body: Body::Coll(geoms) })
    };
    let strip = |s: &Geom| {
        let mut s = s.clone();
        s.srid = SRID_UNKNOWN;
        s
    };
    Ok(match g.typ {
        POINTTYPE => mp(if point_m_matches(g, m)? { vec![strip(g)] } else { Vec::new() }),
        MULTIPOINTTYPE => {
            let mut out = Vec::new();
            for s in subs(g) {
                if point_m_matches(s, m)? {
                    out.push(strip(s));
                }
            }
            mp(out)
        }
        LINETYPE => mp(line_locate_along(g, m, offset)),
        MULTILINETYPE => {
            if subs(g).is_empty() {
                None
            } else {
                mp(subs(g).iter().flat_map(|s| line_locate_along(s, m, offset)).collect())
            }
        }
        t => {
            return lwerr(format!(
                "Only linear geometries are supported, {} provided.",
                lwtype_name(t)
            ))
        }
    })
}

// ---------------------------------------------------------------- clip

#[derive(Clone, Copy, PartialEq)]
pub enum Ord4 {
    Z,
    M,
}

fn ordinate(p: &P4, o: Ord4) -> f64 {
    match o {
        Ord4::Z => p.z,
        Ord4::M => p.m,
    }
}

/// `point_interpolate`.
fn point_interpolate(p1: &P4, p2: &P4, o: Ord4, value: f64) -> P4 {
    let v1 = ordinate(p1, o);
    let v2 = ordinate(p2, o);
    let prop = (value - v1) / (v2 - v1);
    let lerp = |a: f64, b: f64| a + prop * (b - a);
    P4 {
        x: lerp(p1.x, p2.x),
        y: lerp(p1.y, p2.y),
        z: if o == Ord4::Z { value } else { lerp(p1.z, p2.z) },
        m: if o == Ord4::M { value } else { lerp(p1.m, p2.m) },
    }
}

fn coll(typ: u8, srid: i32, z: bool, m: bool, geoms: Vec<Geom>) -> Geom {
    Geom { typ, srid, z, m, body: Body::Coll(geoms) }
}

fn push_sub(out: &mut Geom, g: Geom) {
    if let Body::Coll(c) = &mut out.body {
        c.push(g);
    }
}

/// `ptarray_clamp_to_ordinate_range`.
fn clamp_ptarray(ipa: &PtArray, o: Ord4, from: f64, to: f64, closed: bool) -> PtArray {
    let mut opa = PtArray::new(ipa.z, ipa.m);
    let np = ipa.npoints();
    if np == 0 {
        return opa;
    }
    let side = |v: f64| if v < from { -1 } else if v > to { 1 } else { 0 };
    let mut p1 = p4(ipa, 0);
    let ov1 = ordinate(&p1, o);
    let mut p1out = side(ov1);
    if from <= ov1 && ov1 <= to {
        push_dedup(&mut opa, &p1);
    }
    for i in 1..np {
        let p2 = p4(ipa, i);
        let p2out = side(ordinate(&p2, o));
        match (p1out, p2out) {
            (0, 0) => push_dedup(&mut opa, &p2),
            (-1, -1) | (1, 1) => {}
            (-1, 0) => {
                push_dedup(&mut opa, &point_interpolate(&p1, &p2, o, from));
                push_dedup(&mut opa, &p2);
            }
            (-1, 1) => {
                push_dedup(&mut opa, &point_interpolate(&p1, &p2, o, from));
                push_dedup(&mut opa, &point_interpolate(&p1, &p2, o, to));
            }
            (0, -1) => push_dedup(&mut opa, &point_interpolate(&p1, &p2, o, from)),
            (0, 1) => push_dedup(&mut opa, &point_interpolate(&p1, &p2, o, to)),
            (1, -1) => {
                push_dedup(&mut opa, &point_interpolate(&p1, &p2, o, to));
                push_dedup(&mut opa, &point_interpolate(&p1, &p2, o, from));
            }
            _ => {
                push_dedup(&mut opa, &point_interpolate(&p1, &p2, o, to));
                push_dedup(&mut opa, &p2);
            }
        }
        p1 = p2;
        p1out = p2out;
    }
    if closed && opa.npoints() > 2 {
        let first = p4(&opa, 0);
        push_dedup(&mut opa, &first);
    }
    opa
}

/// `lwline_clip_to_ordinate_range`.
fn clip_line(g: &Geom, o: Ord4, from: f64, to: f64) -> LwResult<Geom> {
    if (o == Ord4::Z && !g.z) || (o == Ord4::M && !g.m) {
        return lwerr(format!(
            "Cannot clip on ordinate {} in a {}-d geometry.",
            if o == Ord4::Z { 'Z' as i32 } else { 'M' as i32 },
            g.ndims()
        ));
    }
    let (z, m) = (g.z, g.m);
    let mut out = coll(MULTILINETYPE, g.srid, z, m, Vec::new());
    let Some(pa) = line_pa(g) else { return Ok(out) };
    let mut dp: Option<PtArray> = None;
    let mut added = 0;
    let mut p = P4::default();
    let mut q = P4::default();
    let mut vp = 0.0;
    let mut vq = 0.0;
    let emit = |out: &mut Geom, pa: PtArray| {
        if pa.npoints() == 1 {
            out.typ = COLLECTIONTYPE;
            push_sub(out, pts_geom(POINTTYPE, SRID_UNKNOWN, pa));
        } else {
            push_sub(out, pts_geom(LINETYPE, SRID_UNKNOWN, pa));
        }
    };
    for i in 0..pa.npoints() {
        if i > 0 {
            q = p;
            vq = vp;
        }
        p = p4(pa, i);
        vp = ordinate(&p, o);
        if vp >= from && vp <= to {
            if added == 0 {
                let mut d = PtArray::new(z, m);
                if i > 0
                    && ((vp > from && vp < to) || (vp == from && vq > to) || (vp == to && vq < from))
                {
                    let v = if vq > to { to } else { from };
                    push_dedup(&mut d, &point_interpolate(&q, &p, o, v));
                }
                dp = Some(d);
            }
            if let Some(d) = dp.as_mut() {
                push_dedup(d, &p);
            }
            added = if vp == from || vp == to { 2 } else { 1 };
        } else {
            if added == 1 {
                let v = if vp > to { to } else { from };
                if let Some(d) = dp.as_mut() {
                    push_dedup(d, &point_interpolate(&q, &p, o, v));
                }
            } else if added == 2 {
                if from != to && ((vq == from && vp > from) || (vq == to && vp < to)) {
                    let v = if vp > to { to } else { from };
                    if let Some(d) = dp.as_mut() {
                        push_dedup(d, &point_interpolate(&q, &p, o, v));
                    }
                }
            } else if i > 0 && vq < from && vp > to {
                let mut d = PtArray::new(z, m);
                push(&mut d, &point_interpolate(&p, &q, o, from));
                push(&mut d, &point_interpolate(&p, &q, o, to));
                dp = Some(d);
            } else if i > 0 && vq > to && vp < from {
                let mut d = PtArray::new(z, m);
                push(&mut d, &point_interpolate(&p, &q, o, to));
                push(&mut d, &point_interpolate(&p, &q, o, from));
                dp = Some(d);
            }
            if let Some(d) = dp.take() {
                emit(&mut out, d);
            }
            added = 0;
        }
    }
    if let Some(d) = dp.take() {
        if d.npoints() > 0 {
            emit(&mut out, d);
        }
    }
    Ok(out)
}

/// `lwgeom_clip_to_ordinate_range` sin desplazamiento.
pub fn clip(g: &Geom, o: Ord4, from: f64, to: f64) -> LwResult<Geom> {
    let (from, to) = if to < from { (to, from) } else { (from, to) };
    // Un punto vacío cuenta como ordenada 0, como en C.
    let in_range = |s: &Geom| {
        let v = line_pa(s).map_or(0.0, |pa| ordinate(&p4(pa, 0), o));
        from <= v && to >= v
    };
    let strip = |s: &Geom| {
        let mut s = s.clone();
        s.srid = SRID_UNKNOWN;
        s
    };
    Ok(match g.typ {
        LINETYPE => clip_line(g, o, from, to)?,
        POINTTYPE => {
            let geoms = if in_range(g) { vec![strip(g)] } else { Vec::new() };
            coll(MULTIPOINTTYPE, g.srid, g.z, g.m, geoms)
        }
        MULTIPOINTTYPE => {
            let geoms = subs(g).iter().filter(|s| in_range(s)).map(strip).collect();
            coll(MULTIPOINTTYPE, g.srid, g.z, g.m, geoms)
        }
        POLYGONTYPE => {
            let mut rings = Vec::new();
            if let Body::Rings(r) = &g.body {
                for (i, ring) in r.iter().enumerate() {
                    let pa = clamp_ptarray(ring, o, from, to, true);
                    if pa.npoints() >= 4 {
                        rings.push(pa);
                    } else if i == 0 {
                        break;
                    }
                }
            }
            let mut out = coll(MULTIPOLYGONTYPE, g.srid, g.z, g.m, Vec::new());
            if !rings.is_empty() {
                let body = Body::Rings(rings);
                push_sub(&mut out, Geom { typ: POLYGONTYPE, srid: SRID_UNKNOWN, z: g.z, m: g.m, body });
            }
            out
        }
        TRIANGLETYPE => {
            let mut out = coll(TINTYPE, g.srid, g.z, g.m, Vec::new());
            let Some(tri) = line_pa(g) else { return Ok(out) };
            let pa = clamp_ptarray(tri, o, from, to, true);
            if pa.npoints() >= 4 {
                let first = p4(&pa, 0);
                for i in 1..pa.npoints() - 2 {
                    let mut t = PtArray::new(g.z, g.m);
                    for p in [first, p4(&pa, i), p4(&pa, i + 1), first] {
                        push(&mut t, &p);
                    }
                    push_sub(&mut out, pts_geom(TRIANGLETYPE, SRID_UNKNOWN, t));
                }
            }
            out
        }
        TINTYPE | MULTILINETYPE | MULTIPOLYGONTYPE | COLLECTIONTYPE | POLYHEDRALSURFACETYPE => {
            let c = subs(g);
            if c.len() == 1 {
                // C devuelve el recorte del único miembro, con su SRID (ninguno).
                return clip(&c[0], o, from, to);
            }
            let mut out = coll(g.typ, g.srid, g.z, g.m, Vec::new());
            for sub in c {
                let col = clip(sub, o, from, to)?;
                if col.typ != g.typ {
                    out.typ = COLLECTIONTYPE;
                }
                if let Body::Coll(v) = col.body {
                    for s in v {
                        push_sub(&mut out, s);
                    }
                }
            }
            out
        }
        t => return lwerr(format!("This function does not accept {} geometries.", lwtype_name(t))),
    })
}

// ---------------------------------------------------------------- filter_m

fn filter_pa(pa: &PtArray, min: f64, max: f64, returnm: bool) -> PtArray {
    let mut out = PtArray::new(pa.z, returnm);
    for i in 0..pa.npoints() {
        let p = p4(pa, i);
        if p.m >= min && p.m <= max {
            push(&mut out, &p);
        }
    }
    out
}

fn filter_ignore_null(g: &Geom, min: f64, max: f64, returnm: bool) -> LwResult<Option<Geom>> {
    if !g.m {
        return Ok(Some(g.clone()));
    }
    let make = |body| Geom { typ: g.typ, srid: g.srid, z: g.z, m: returnm, body };
    Ok(match (g.typ, &g.body) {
        (POINTTYPE | LINETYPE, Body::Pts(pa)) => {
            let out = filter_pa(pa, min, max, returnm);
            let need = if g.typ == POINTTYPE { 1 } else { 2 };
            (out.npoints() >= need).then(|| make(Body::Pts(out)))
        }
        (POLYGONTYPE, Body::Rings(r)) => {
            let mut rings = Vec::new();
            for (i, ring) in r.iter().enumerate() {
                let pa = filter_pa(ring, min, max, returnm);
                if pa.npoints() >= 4 {
                    rings.push(pa);
                } else if i == 0 {
                    return Ok(None);
                }
            }
            Some(make(Body::Rings(rings)))
        }
        (MULTIPOINTTYPE | MULTILINETYPE | MULTIPOLYGONTYPE | COLLECTIONTYPE, Body::Coll(c)) => {
            let mut geoms = Vec::new();
            for s in c {
                if let Some(n) = filter_ignore_null(s, min, max, returnm)? {
                    geoms.push(n);
                }
            }
            Some(make(Body::Coll(geoms)))
        }
        (t, _) => {
            return lwerr(format!(
                "lwgeom_filter_m_ignore_null: Unsupported geometry type: {}",
                lwtype_name(t)
            ))
        }
    })
}

/// `lwgeom_filter_m`.
pub fn filter_m(g: &Geom, min: f64, max: f64, returnm: bool) -> LwResult<Geom> {
    Ok(match filter_ignore_null(g, min, max, returnm)? {
        Some(n) => n,
        None => Geom::empty(g.typ, g.srid, g.z, returnm),
    })
}
