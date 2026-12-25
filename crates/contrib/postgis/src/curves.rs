//! Geometrías curvas: `lwstroke.c` (linealización de arcos y su inversa,
//! `pta_unstroke`) y las primitivas de arco de `lwalgorithm.c`, `ptarray.c` y
//! `lwcompound.c` (longitud y punto en anillo curvo). Mismo orden de
//! operaciones de coma flotante que C.

use std::f64::consts::{FRAC_PI_2, PI};

use datum::Datum;
use types_error::{PgError, PgResult};
use types_fmgr::{FunctionCallInfoBaseData as Fcinfo, PGFunction};

use crate::acc::{pa_point4, pa_remove_repeated};
use crate::fcutil::gfn;
use crate::lw::*;
use crate::measures::{pt_in_seg, ptarray_contains_point, LW_BOUNDARY, LW_INSIDE, LW_OUTSIDE};
use crate::spheroid::g15;

type P2 = (f64, f64);

const EPSILON_SQLMM: f64 = 1e-8;
const FP_TOLERANCE: f64 = 1e-12;

const TOLTYPE_SEGS_PER_QUAD: i32 = 0;
const TOLTYPE_MAX_DEVIATION: i32 = 1;
const TOLTYPE_MAX_ANGLE: i32 = 2;
const FLAG_SYMMETRIC: i32 = 1;
const FLAG_RETAIN_ANGLE: i32 = 2;

fn p2(pa: &PtArray, i: usize) -> P2 {
    let p = pa.point(i);
    (p[0], p[1])
}

fn pa_of(g: &Geom) -> &PtArray {
    match &g.body {
        Body::Pts(p) => p,
        _ => panic!("geometría sin arreglo de puntos"),
    }
}

fn take_pa(g: Geom) -> PtArray {
    match g.body {
        Body::Pts(p) => p,
        _ => panic!("línea sin puntos"),
    }
}

fn children(g: &Geom) -> &[Geom] {
    match &g.body {
        Body::Coll(c) => c,
        _ => &[],
    }
}

fn interrupts() -> LwResult<()> {
    // Solo corta bucles largos.
    postgres_seams::check_for_interrupts::call().or_else(|e| lwerr(e.message().to_string()))
}

fn depth() -> LwResult<()> {
    stack_depth::check_stack_depth().or_else(|e| lwerr(e.message().to_string()))
}

/// `lwgeom_type_arc`.
pub fn type_arc(t: u8) -> bool {
    matches!(t, CIRCSTRINGTYPE | COMPOUNDTYPE | CURVEPOLYTYPE | MULTICURVETYPE | MULTISURFACETYPE)
}

// ---------------------------------------------------------------------------
// Primitivas de arco
// ---------------------------------------------------------------------------

/// `distance2d_pt_pt` (con `hypot`).
pub fn distance2d(a: P2, b: P2) -> f64 {
    (b.0 - a.0).hypot(b.1 - a.1)
}

/// `lw_arc_is_pt`.
pub fn arc_is_pt(a1: P2, a2: P2, a3: P2) -> bool {
    a1.0 == a2.0 && a2.0 == a3.0 && a1.1 == a2.1 && a2.1 == a3.1
}

/// `lw_pt_in_arc`.
pub fn pt_in_arc(p: P2, a1: P2, a2: P2, a3: P2) -> bool {
    let pt_side = segment_side(a1, a3, p);
    let arc_side = segment_side(a1, a3, a2);
    pt_side == 0 || pt_side == arc_side
}

/// `lw_arc_length`.
pub fn arc_length(a1: P2, a2: P2, a3: P2) -> f64 {
    if arc_is_pt(a1, a2, a3) {
        return 0.0;
    }
    let (radius, c) = arc_center(a1, a2, a3);
    if radius < 0.0 {
        let dx = a1.0 - a3.0;
        let dy = a1.1 - a3.1;
        return (dx * dx + dy * dy).sqrt();
    }
    let circumference = PI * 2.0 * radius;
    if a1.0 == a3.0 && a1.1 == a3.1 {
        return circumference;
    }
    let clockwise = segment_side(a1, a3, a2) == -1;
    let t1 = (a1.1 - c.1).atan2(a1.0 - c.0);
    let t3 = (a3.1 - c.1).atan2(a3.0 - c.0);
    let angle = if clockwise {
        if t1 > t3 {
            t1 - t3
        } else {
            2.0 * PI + t1 - t3
        }
    } else if t3 > t1 {
        t3 - t1
    } else {
        2.0 * PI + t3 - t1
    };
    circumference * (angle / (2.0 * PI))
}

/// `ptarray_arc_length_2d`.
pub fn ptarray_arc_length_2d(pa: &PtArray) -> LwResult<f64> {
    let n = pa.npoints();
    if n % 2 != 1 {
        return lwerr("arc point array with even number of points");
    }
    let mut dist = 0.0;
    let mut a1 = p2(pa, 0);
    let mut i = 2;
    while i < n {
        let a2 = p2(pa, i - 1);
        let a3 = p2(pa, i);
        dist += arc_length(a1, a2, a3);
        a1 = a3;
        i += 2;
    }
    Ok(dist)
}

// ---------------------------------------------------------------------------
// Punto en anillo curvo (rayo horizontal)
// ---------------------------------------------------------------------------

/// `ptarray_raycast_intersections`; `None` si el punto está en el borde.
fn ptarray_raycast(pa: &PtArray, p: P2) -> LwResult<Option<i32>> {
    let n = pa.npoints();
    if n < 2 {
        return lwerr("ptarray_raycast_intersections called on invalid linestring");
    }
    let mut count = 0;
    for i in 0..n - 1 {
        let p1 = p2(pa, i);
        let q = p2(pa, i + 1);
        if p1.0 == q.0 && p1.1 == q.1 {
            continue;
        }
        if segment_side(p1, q, p) == 0 && pt_in_seg(p, p1, q) {
            return Ok(None);
        }
        if (p1.1 <= p.1 && p.1 < q.1) || (q.1 <= p.1 && p.1 < p1.1) {
            let x = p1.0 + (p.1 - p1.1) * (q.0 - p1.0) / (q.1 - p1.1);
            if x > p.0 {
                count += 1;
            }
        }
    }
    Ok(Some(count))
}

/// `ptarrayarc_raycast_intersections`; `None` si el punto está en el borde.
fn ptarrayarc_raycast(pa: &PtArray, p: P2) -> LwResult<Option<i32>> {
    let n = pa.npoints();
    if n < 3 {
        return lwerr("ptarrayarc_raycast_intersections called on invalid circularstring");
    }
    if n % 2 == 0 {
        return lwerr("ptarrayarc_raycast_intersections called with even number of points");
    }
    let same = |a: P2, b: P2| a.0 == b.0 && a.1 == b.1;
    let mut count = 0;
    let mut i = 1;
    while i < n - 1 {
        let p0 = p2(pa, i - 1);
        let p1 = p2(pa, i);
        let q = p2(pa, i + 1);
        i += 2;
        if arc_is_pt(p0, p1, q) {
            continue;
        }
        if same(p0, p) || same(p1, p) || same(q, p) {
            return Ok(None);
        }
        let (radius, center) = arc_center(p0, p1, q);
        let d = distance2d(p, center);
        if (d - radius).abs() <= FP_TOLERANCE && pt_in_arc(p, p0, p1, q) {
            return Ok(None);
        }
        let mut gb = GBox::default();
        arc_gbox_2d(p0, p1, q, &mut gb);
        if gb.ymin <= p.1 && p.1 < gb.ymax {
            // circle_raycast_intersections: solo cuentan las dos intersecciones.
            let dy = p.1 - center.1;
            if dy.abs() > radius {
                continue;
            }
            let dx2 = radius * radius - dy * dy;
            if dx2.abs() <= FP_TOLERANCE {
                continue;
            }
            let dx = dx2.sqrt();
            for x in [center.0 - dx, center.0 + dx] {
                if x > p.0 && pt_in_arc((x, p.1), p0, p1, q) {
                    count += 1;
                }
            }
        }
    }
    Ok(Some(count))
}

/// `ptarrayarc_contains_point`.
fn ptarrayarc_contains_point(pa: &PtArray, p: P2) -> LwResult<i32> {
    if !crate::wkb::is_closed_2d_pub(pa) {
        return lwerr("ptarrayarc_contains_point called on unclosed ring");
    }
    Ok(match ptarrayarc_raycast(pa, p)? {
        None => LW_BOUNDARY,
        Some(n) if n % 2 != 0 => LW_INSIDE,
        Some(_) => LW_OUTSIDE,
    })
}

/// `lwcompound_contains_point`.
fn compound_contains_point(g: &Geom, p: P2) -> LwResult<i32> {
    if g.is_empty() {
        return Ok(LW_OUTSIDE);
    }
    let mut total = 0;
    for sub in children(g) {
        let n = match sub.typ {
            LINETYPE => ptarray_raycast(pa_of(sub), p)?,
            CIRCSTRINGTYPE => ptarrayarc_raycast(pa_of(sub), p)?,
            t => return lwerr(format!("lwcompound_contains_point: unsupported type {}", lwtype_name(t))),
        };
        match n {
            None => return Ok(LW_BOUNDARY),
            Some(n) => total += n,
        }
    }
    Ok(if total % 2 != 0 { LW_INSIDE } else { LW_OUTSIDE })
}

/// `lwgeom_contains_point` (anillos de un CurvePolygon).
pub fn contains_point(g: &Geom, p: P2) -> LwResult<i32> {
    match g.typ {
        LINETYPE => ptarray_contains_point(pa_of(g), p),
        CIRCSTRINGTYPE => ptarrayarc_contains_point(pa_of(g), p),
        COMPOUNDTYPE => compound_contains_point(g, p),
        _ => lwerr("lwgeom_contains_point failed"),
    }
}

// ---------------------------------------------------------------------------
// Linealización
// ---------------------------------------------------------------------------

/// `(int) x` de x86: fuera de rango o NaN dan `INT_MIN`.
fn c_int(x: f64) -> i64 {
    if (-2147483648.0..2147483648.0).contains(&x) {
        x as i64
    } else {
        i32::MIN as i64
    }
}

fn interpolate_arc(angle: f64, a: (f64, f64, f64), z: (f64, f64, f64)) -> f64 {
    let (a1, a2, a3) = a;
    let (zm1, zm2, zm3) = z;
    if a1 < a2 {
        if angle <= a2 {
            zm1 + (zm2 - zm1) * (angle - a1) / (a2 - a1)
        } else {
            zm2 + (zm3 - zm2) * (angle - a2) / (a3 - a2)
        }
    } else if angle >= a2 {
        zm1 + (zm2 - zm1) * (a1 - angle) / (a1 - a2)
    } else {
        zm2 + (zm3 - zm2) * (a2 - angle) / (a2 - a3)
    }
}

fn angle_increment(tol: f64, toltype: i32, radius: f64) -> LwResult<f64> {
    match toltype {
        TOLTYPE_SEGS_PER_QUAD => {
            let per_quad = c_int(tol.round_ties_even());
            if per_quad as f64 != tol {
                return lwerr(format!(
                    "lwarc_linearize: segments per quadrant must be an integer value, got {}",
                    g15(tol)
                ));
            }
            if per_quad < 1 {
                return lwerr(format!("lwarc_linearize: segments per quadrant must be at least 1, got {}", per_quad));
            }
            Ok((FRAC_PI_2 / per_quad as f64).abs())
        }
        TOLTYPE_MAX_DEVIATION => {
            if tol <= 0.0 {
                return lwerr(format!("lwarc_linearize: max deviation must be bigger than 0, got {}", g15(tol)));
            }
            let mut max_err = tol;
            if max_err > radius * 2.0 {
                max_err = radius * 2.0;
            }
            let half = loop {
                let half = (1.0 - max_err / radius).acos();
                if half != 0.0 {
                    break half;
                }
                max_err *= 2.0;
            };
            Ok(2.0 * half)
        }
        TOLTYPE_MAX_ANGLE => {
            if tol <= 0.0 {
                return lwerr(format!("lwarc_linearize: max angle must be bigger than 0, got {}", g15(tol)));
            }
            Ok(tol)
        }
        t => lwerr(format!("lwarc_linearize: unsupported tolerance type {}", t)),
    }
}

fn push_point(pa: &mut PtArray, p: &[f64; 4]) {
    pa.pts.push(p[0]);
    pa.pts.push(p[1]);
    if pa.z {
        pa.pts.push(p[2]);
    }
    if pa.m {
        pa.pts.push(p[3]);
    }
}

/// `ptarray_append_point` sin repetidos: omite un punto igual al último.
fn push_unique(pa: &mut PtArray, p: &[f64; 4]) {
    let n = pa.npoints();
    if n > 0 {
        let t = pa_point4(pa, n - 1);
        if p[0] == t[0] && p[1] == t[1] && (!pa.z || p[2] == t[2]) && (!pa.m || p[3] == t[3]) {
            return;
        }
    }
    push_point(pa, p);
}

/// `lwarc_linearize`: añade el arco sin su último vértice y devuelve cuántos
/// puntos contó (0 si es colineal).
fn arc_linearize(
    to: &mut PtArray,
    p1: [f64; 4],
    pm: [f64; 4],
    p3: [f64; 4],
    tol: f64,
    toltype: i32,
    flags: i32,
) -> LwResult<i64> {
    let (mut p1, mut p3) = (p1, p3);
    let xy = |p: &[f64; 4]| (p[0], p[1]);
    let mut side = segment_side(xy(&p1), xy(&p3), xy(&pm));
    let mut reverse = false;
    if side == -1 && flags & FLAG_SYMMETRIC != 0 {
        std::mem::swap(&mut p1, &mut p3);
        side = 1;
        reverse = true;
    }
    let (radius, center) = arc_center(xy(&p1), xy(&pm), xy(&p3));
    let is_circle = p1[0] == p3[0] && p1[1] == p3[1];
    if (radius < 0.0 || side == 0) && !is_circle {
        return Ok(0);
    }
    let clockwise = side == -1;
    let mut increment = angle_increment(tol, toltype, radius)?;
    if increment < 0.0 {
        return lwerr("lwarc_linearize: negative angle increment");
    }
    let a1 = (p1[1] - center.1).atan2(p1[0] - center.0);
    let mut a2 = (pm[1] - center.1).atan2(pm[0] - center.0);
    let mut a3 = (p3[1] - center.1).atan2(p3[0] - center.0);
    let mut total = if clockwise { a1 - a3 } else { a3 - a1 };
    if total <= 0.0 {
        total += PI * 2.0;
    }
    let min_segs: i64 = if is_circle { 3 } else { 2 };
    let mut segments = c_int((total / increment).ceil());
    if segments < min_segs {
        segments = min_segs;
        increment = total / min_segs as f64;
    }
    let mut shift = 0.0;
    if flags & FLAG_SYMMETRIC != 0 {
        if flags & FLAG_RETAIN_ANGLE != 0 {
            segments = c_int((total / increment).trunc());
            let remainder = total - (increment * segments as f64);
            shift = remainder / 2.0;
        } else {
            segments = c_int((total / increment).ceil());
            increment = total / segments as f64;
        }
    }
    if clockwise {
        increment *= -1.0;
        shift *= -1.0;
        if a3 > a1 {
            a3 -= 2.0 * PI;
        }
        if a2 > a1 {
            a2 -= 2.0 * PI;
        }
    } else {
        if a3 < a1 {
            a3 += 2.0 * PI;
        }
        if a2 < a1 {
            a2 += 2.0 * PI;
        }
    }
    if is_circle {
        increment = increment.abs();
        segments = c_int((total / increment).ceil());
        if segments < 3 {
            segments = 3;
            increment = total / 3.0;
        }
        a3 = a1 + 2.0 * PI;
        a2 = a1 + PI;
        shift = 0.0;
    }
    // C fallaría al pedir más de 1 GB para los puntos.
    if segments.saturating_mul(to.ndims() as i64 * 8) > 0x3fff_ffff {
        return lwerr("invalid memory alloc request size");
    }
    let mut added: i64 = 0;
    let mut tmp = PtArray::new(to.z, to.m);
    {
        let pa: &mut PtArray = if reverse { &mut tmp } else { &mut *to };
        if !reverse {
            push_unique(pa, &p1);
            added += 1;
        }
        let (start, end) = if shift != 0.0 { (0, segments + 1) } else { (1, segments) };
        for s in start..end {
            if s % 4096 == 0 {
                interrupts()?;
            }
            let angle = a1 + increment * s as f64 + shift;
            let pt = [
                center.0 + radius * angle.cos(),
                center.1 + radius * angle.sin(),
                interpolate_arc(angle, (a1, a2, a3), (p1[2], pm[2], p3[2])),
                interpolate_arc(angle, (a1, a2, a3), (p1[3], pm[3], p3[3])),
            ];
            push_unique(pa, &pt);
            added += 1;
        }
        if is_circle {
            let nd = pa.ndims();
            let len = pa.pts.len();
            pa.pts.truncate(len.saturating_sub(nd));
            push_unique(pa, &p1);
        }
    }
    if reverse {
        push_unique(to, &p3);
        for i in (0..tmp.npoints()).rev() {
            let p = pa_point4(&tmp, i);
            push_unique(to, &p);
        }
    }
    Ok(added)
}

fn line(srid: i32, pa: PtArray) -> Geom {
    Geom { typ: LINETYPE, srid, z: pa.z, m: pa.m, body: Body::Pts(pa) }
}

/// Opciones de `lwcurve_linearize`.
#[derive(Clone, Copy)]
struct Tol {
    tol: f64,
    toltype: i32,
    flags: i32,
}

fn circstring_linearize(g: &Geom, t: Tol) -> LwResult<Geom> {
    let src = pa_of(g);
    let mut out = PtArray::new(src.z, src.m);
    let n = src.npoints();
    let mut i = 2;
    while i < n {
        let p1 = pa_point4(src, i - 2);
        let p2 = pa_point4(src, i - 1);
        let p3 = pa_point4(src, i);
        if arc_linearize(&mut out, p1, p2, p3, t.tol, t.toltype, t.flags)? == 0 {
            for j in i - 2..i {
                push_point(&mut out, &pa_point4(src, j));
            }
        }
        interrupts()?;
        i += 2;
    }
    if n > 0 {
        push_unique(&mut out, &pa_point4(src, n - 1));
    }
    Ok(line(g.srid, out))
}

fn compound_linearize(g: &Geom, t: Tol) -> LwResult<Geom> {
    let mut out = PtArray::new(g.z, g.m);
    for sub in children(g) {
        let tmp;
        let pa = match sub.typ {
            CIRCSTRINGTYPE => {
                tmp = circstring_linearize(sub, t)?;
                pa_of(&tmp)
            }
            LINETYPE => pa_of(sub),
            ty => return lwerr(format!("lwcompound_linearize: Unsupported geometry type: {}", lwtype_name(ty))),
        };
        for j in 0..pa.npoints() {
            push_point(&mut out, &pa_point4(pa, j));
        }
    }
    pa_remove_repeated(&mut out, 0.0, 2);
    Ok(line(g.srid, out))
}

fn curvepoly_linearize(g: &Geom, t: Tol) -> LwResult<Geom> {
    let mut rings = Vec::new();
    for ring in children(g) {
        rings.push(match ring.typ {
            CIRCSTRINGTYPE => take_pa(circstring_linearize(ring, t)?),
            LINETYPE => pa_of(ring).clone(),
            COMPOUNDTYPE => take_pa(compound_linearize(ring, t)?),
            _ => return lwerr("Invalid ring type found in CurvePoly."),
        });
    }
    if rings.is_empty() {
        return lwerr("lwpoly_construct: need at least 1 ring");
    }
    let (z, m) = (rings[0].z, rings[0].m);
    Ok(Geom { typ: POLYGONTYPE, srid: g.srid, z, m, body: Body::Rings(rings) })
}

/// `lwcollection_construct`: las dimensiones son las del primer elemento.
pub fn construct_collection(typ: u8, srid: i32, geoms: Vec<Geom>) -> Geom {
    let (z, m) = geoms.first().map_or((false, false), |g| (g.z, g.m));
    Geom { typ, srid, z, m, body: Body::Coll(geoms) }
}

/// `lwcollection_linearize`: siempre devuelve una GeometryCollection.
fn collection_linearize(g: &Geom, t: Tol) -> LwResult<Geom> {
    depth()?;
    let mut geoms = Vec::new();
    for sub in children(g) {
        geoms.push(match sub.typ {
            CIRCSTRINGTYPE => circstring_linearize(sub, t)?,
            COMPOUNDTYPE => compound_linearize(sub, t)?,
            CURVEPOLYTYPE => curvepoly_linearize(sub, t)?,
            MULTICURVETYPE | MULTISURFACETYPE | COLLECTIONTYPE => collection_linearize(sub, t)?,
            _ => sub.clone(),
        });
    }
    Ok(construct_collection(COLLECTIONTYPE, g.srid, geoms))
}

fn linearize_tol(g: &Geom, t: Tol) -> LwResult<Geom> {
    Ok(match g.typ {
        CIRCSTRINGTYPE => circstring_linearize(g, t)?,
        COMPOUNDTYPE => compound_linearize(g, t)?,
        CURVEPOLYTYPE => curvepoly_linearize(g, t)?,
        MULTICURVETYPE => {
            let mut lines = Vec::new();
            for sub in children(g) {
                lines.push(match sub.typ {
                    CIRCSTRINGTYPE => circstring_linearize(sub, t)?,
                    LINETYPE => line(g.srid, pa_of(sub).clone()),
                    COMPOUNDTYPE => compound_linearize(sub, t)?,
                    _ => return lwerr("Unsupported geometry found in MultiCurve."),
                });
            }
            construct_collection(MULTILINETYPE, g.srid, lines)
        }
        MULTISURFACETYPE => {
            let mut polys = Vec::new();
            for sub in children(g) {
                match sub.typ {
                    CURVEPOLYTYPE => polys.push(curvepoly_linearize(sub, t)?),
                    _ => polys.push(sub.clone()),
                }
            }
            construct_collection(MULTIPOLYGONTYPE, g.srid, polys)
        }
        COLLECTIONTYPE => collection_linearize(g, t)?,
        _ => g.clone(),
    })
}

/// `lwcurve_linearize`.
pub fn linearize(g: &Geom, tol: f64, toltype: i32, flags: i32) -> LwResult<Geom> {
    linearize_tol(g, Tol { tol, toltype, flags })
}

/// `lwgeom_stroke`.
pub fn stroke(g: &Geom, per_quad: u32) -> LwResult<Geom> {
    linearize(g, per_quad as f64, TOLTYPE_SEGS_PER_QUAD, 0)
}

// ---------------------------------------------------------------------------
// pta_unstroke
// ---------------------------------------------------------------------------

/// `lw_arc_angle`: ángulo ABC en radianes.
fn arc_angle(a: P2, b: P2, c: P2) -> f64 {
    let ab = (b.0 - a.0, b.1 - a.1);
    let cb = (b.0 - c.0, b.1 - c.1);
    let dot = ab.0 * cb.0 + ab.1 * cb.1;
    let cross = ab.0 * cb.1 - ab.1 * cb.0;
    cross.atan2(dot)
}

fn pt_continues_arc(a1: P2, a2: P2, a3: P2, b: P2) -> bool {
    let (radius, center) = arc_center(a1, a2, a3);
    if radius < 0.0 {
        return false;
    }
    let diff = (radius - distance2d(b, center)).abs();
    if diff < EPSILON_SQLMM {
        let a2_side = segment_side(a1, a3, a2);
        let b_side = segment_side(a1, a3, b);
        let angle1 = arc_angle(a1, a2, a3);
        let angle2 = arc_angle(a2, a3, b);
        if (angle1 - angle2).abs() > EPSILON_SQLMM {
            return false;
        }
        if b_side != a2_side {
            return true;
        }
    }
    false
}

fn pta_unstroke(pa: &PtArray, srid: i32) -> LwResult<Geom> {
    let npoints = pa.npoints();
    if npoints < 4 {
        return lwerr("pta_unstroke needs implementation for npoints < 4");
    }
    let num_edges = npoints as i64 - 1;
    // `char` de C: el número de arco da la vuelta a partir de 128.
    let mut in_arc = vec![0i8; num_edges as usize + 1];
    let mut i: i64 = 0;
    let mut current_arc: i32 = 1;
    let at = |k: i64| p2(pa, k as usize);
    while i < num_edges - 2 {
        interrupts()?;
        let mut found = false;
        let (mut a1, mut a2, mut a3) = (at(i), at(i + 1), at(i + 2));
        let first = a1;
        let mut b = (0.0, 0.0);
        let mut j = i + 3;
        while j < num_edges + 1 {
            b = at(j);
            if pt_continues_arc(a1, a2, a3, b) {
                found = true;
                for k in (j - 3..j).rev() {
                    in_arc[k as usize] = current_arc as i8;
                }
            } else {
                current_arc = current_arc.wrapping_add(1);
                break;
            }
            a1 = a2;
            a2 = a3;
            a3 = b;
            j += 1;
        }
        if found {
            let arc_edges = (j - 1 - i) as u32;
            let quadrants = if first.0 == b.0 && first.1 == b.1 {
                4.0
            } else {
                let (_, center) = arc_center(first, b, a1);
                let mut angle = arc_angle(first, center, b);
                if segment_side(first, a1, b) >= 0 {
                    angle = -angle;
                }
                if angle < 0.0 {
                    angle += 2.0 * PI;
                }
                (4.0 * angle) / (2.0 * PI)
            };
            if (arc_edges as f64) < 2.0 * quadrants {
                let mut k = j - 1;
                while k >= i {
                    in_arc[k as usize] = 0;
                    k -= 1;
                }
            }
            i = j - 1;
        } else {
            in_arc[i as usize] = 0;
            i += 1;
        }
    }
    let part = |is_arc: i8, start: i64, end: i64| -> Geom {
        let mut out = PtArray::new(pa.z, pa.m);
        if is_arc != 0 {
            for k in [start, (start + end + 1) / 2, end + 1] {
                push_point(&mut out, &pa_point4(pa, k as usize));
            }
            Geom { typ: CIRCSTRINGTYPE, srid, z: pa.z, m: pa.m, body: Body::Pts(out) }
        } else {
            for k in start..end + 2 {
                push_point(&mut out, &pa_point4(pa, k as usize));
            }
            line(srid, out)
        }
    };
    let mut parts = Vec::new();
    let mut start = 0;
    let mut edge_type = in_arc[0];
    for k in 1..num_edges {
        if edge_type != in_arc[k as usize] {
            parts.push(part(edge_type, start, k - 1));
            start = k;
            edge_type = in_arc[k as usize];
        }
    }
    parts.push(part(edge_type, start, num_edges - 1));
    if parts.len() == 1 {
        return Ok(parts.pop().expect("una parte"));
    }
    Ok(Geom { typ: COMPOUNDTYPE, srid, z: pa.z, m: pa.m, body: Body::Coll(parts) })
}

fn line_unstroke(g: &Geom) -> LwResult<Geom> {
    if pa_of(g).npoints() < 4 {
        Ok(g.clone())
    } else {
        pta_unstroke(pa_of(g), g.srid)
    }
}

fn polygon_unstroke(g: &Geom, srid: i32) -> LwResult<Geom> {
    let Body::Rings(rings) = &g.body else { return Ok(g.clone()) };
    let mut parts = Vec::new();
    let mut has_curve = false;
    for r in rings {
        let p = pta_unstroke(r, srid)?;
        has_curve |= p.typ == CIRCSTRINGTYPE || p.typ == COMPOUNDTYPE;
        parts.push(p);
    }
    if !has_curve {
        return Ok(g.clone());
    }
    Ok(construct_collection(CURVEPOLYTYPE, srid, parts))
}

/// `lwgeom_unstroke`.
pub fn unstroke(g: &Geom) -> LwResult<Geom> {
    depth()?;
    Ok(match g.typ {
        LINETYPE => line_unstroke(g)?,
        POLYGONTYPE => polygon_unstroke(g, g.srid)?,
        MULTILINETYPE => {
            let mut parts = Vec::new();
            let mut has_curve = false;
            for s in children(g) {
                let p = line_unstroke(s)?;
                has_curve |= p.typ == CIRCSTRINGTYPE || p.typ == COMPOUNDTYPE;
                parts.push(p);
            }
            if has_curve {
                construct_collection(MULTICURVETYPE, g.srid, parts)
            } else {
                g.clone()
            }
        }
        MULTIPOLYGONTYPE => {
            let mut parts = Vec::new();
            let mut has_curve = false;
            for s in children(g) {
                let p = polygon_unstroke(s, g.srid)?;
                has_curve |= p.typ == CURVEPOLYTYPE;
                parts.push(p);
            }
            if has_curve {
                construct_collection(MULTISURFACETYPE, g.srid, parts)
            } else {
                g.clone()
            }
        }
        COLLECTIONTYPE => {
            let mut parts = Vec::new();
            for s in children(g) {
                parts.push(unstroke(s)?);
            }
            let mut out = g.clone();
            out.body = Body::Coll(parts);
            out
        }
        _ => g.clone(),
    })
}

// ---------------------------------------------------------------------------
// SQL (`lwgeom_sqlmm.c`)
// ---------------------------------------------------------------------------

fn curve_to_line(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = crate::arg_geom(fcinfo, 0)?;
    let tol = fcinfo.arg_f64(1);
    let toltype = fcinfo.arg_i32(2);
    let flags = fcinfo.arg_i32(3);
    let out = linearize(&g, tol, toltype, flags).map_err(crate::lwe)?;
    crate::ret_geom(fcinfo, &out)
}
gfn!(fc_curve_to_line, curve_to_line);

fn curve_segmentize(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let per_quad = fcinfo.arg_i32(1);
    if per_quad < 0 {
        return Err(Box::new(PgError::error("2nd argument must be positive.")));
    }
    let g = crate::arg_geom(fcinfo, 0)?;
    let out = stroke(&g, per_quad as u32).map_err(crate::lwe)?;
    crate::ret_geom(fcinfo, &out)
}
gfn!(fc_curve_segmentize, curve_segmentize);

fn line_desegmentize(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = crate::arg_geom(fcinfo, 0)?;
    let out = unstroke(&g).map_err(crate::lwe)?;
    crate::ret_geom(fcinfo, &out)
}
gfn!(fc_line_desegmentize, line_desegmentize);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "ST_CurveToLine" => fc_curve_to_line,
        "LWGEOM_curve_segmentize" => fc_curve_segmentize,
        "LWGEOM_line_desegmentize" => fc_line_desegmentize,
        _ => return None,
    })
}
