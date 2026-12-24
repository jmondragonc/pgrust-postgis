//! Distancias 3D de liblwgeom (`measures3d.c`): distancia mínima y máxima,
//! línea más corta/larga y punto más cercano. Mismo orden de
//! operaciones de coma flotante que C. Sin Z en algún argumento se cae al 2D
//! de `measures.rs`.

use types_error::{PgError, PgResult};

use crate::lw::*;
use crate::lwe;
use crate::measures::{DIST_MAX, DIST_MIN};

/// `FP_TOLERANCE` de liblwgeom_internal.h.
const FP_TOLERANCE: f64 = 1e-12;

fn is_zero(a: f64) -> bool {
    a.abs() <= FP_TOLERANCE
}

#[derive(Clone, Copy, Default, PartialEq)]
struct P3 {
    x: f64,
    y: f64,
    z: f64,
}

struct Plane {
    /// Punto del plano.
    pop: P3,
    /// Vector normal.
    pv: P3,
}

struct Dist3 {
    distance: f64,
    mode: i32,
    tolerance: f64,
    /// Extremos del segmento hallado, en el orden de los argumentos SQL.
    p1: P3,
    p2: P3,
    /// `DISTPTS3D.twisted`: > 0 si el primer punto medido es de la geometría 1.
    twisted: i32,
}

impl Dist3 {
    fn new(mode: i32, distance: f64, tolerance: f64) -> Self {
        Dist3 { distance, mode, tolerance, p1: P3::default(), p2: P3::default(), twisted: 1 }
    }
}

/// `getPoint3dz_p`: sin Z vale 0; fuera de rango (C no lo alcanza) todo 0.
fn pt(pa: &PtArray, i: usize) -> P3 {
    if i >= pa.npoints() {
        return P3::default();
    }
    let p = pa.point(i);
    P3 { x: p[0], y: p[1], z: if pa.z { p[2] } else { 0.0 } }
}

fn vector(p1: P3, p2: P3) -> (P3, bool) {
    let v = P3 { x: p2.x - p1.x, y: p2.y - p1.y, z: p2.z - p1.z };
    (v, !is_zero(v.x) || !is_zero(v.y) || !is_zero(v.z))
}

fn cross(a: P3, b: P3) -> (P3, bool) {
    let v = P3 {
        x: (a.y * b.z) - (a.z * b.y),
        y: (a.z * b.x) - (a.x * b.z),
        z: (a.x * b.y) - (a.y * b.x),
    };
    (v, !is_zero(v.x) || !is_zero(v.y) || !is_zero(v.z))
}

fn dot(u: P3, v: P3) -> f64 {
    u.x * v.x + u.y * v.y + u.z * v.z
}

fn pt_pt(a: P3, b: P3, dl: &mut Dist3) {
    let dx = b.x - a.x;
    let dy = b.y - a.y;
    let dz = b.z - a.z;
    let dist = (dx * dx + dy * dy + dz * dz).sqrt();
    if ((dl.distance - dist) * (dl.mode as f64)) > 0.0 {
        dl.distance = dist;
        (dl.p1, dl.p2) = if dl.twisted > 0 { (a, b) } else { (b, a) };
    }
}

fn pt_seg(p: P3, a: P3, b: P3, dl: &mut Dist3) {
    if a.x == b.x && a.y == b.y && a.z == b.z {
        return pt_pt(p, a, dl);
    }
    let r = ((p.x - a.x) * (b.x - a.x) + (p.y - a.y) * (b.y - a.y) + (p.z - a.z) * (b.z - a.z))
        / ((b.x - a.x) * (b.x - a.x) + (b.y - a.y) * (b.y - a.y) + (b.z - a.z) * (b.z - a.z));
    if dl.mode == DIST_MAX {
        if r >= 0.5 {
            return pt_pt(p, a, dl);
        }
        if r < 0.5 {
            return pt_pt(p, b, dl);
        }
    }
    if r <= 0.0 {
        return pt_pt(p, a, dl);
    }
    if r >= 1.0 {
        return pt_pt(p, b, dl);
    }
    let c = P3 { x: a.x + r * (b.x - a.x), y: a.y + r * (b.y - a.y), z: a.z + r * (b.z - a.z) };
    pt_pt(p, c, dl)
}

fn pt_ptarray(p: P3, pa: &PtArray, dl: &mut Dist3) {
    let mut start = pt(pa, 0);
    let twist = dl.twisted;
    for t in 1..pa.npoints() {
        let end = pt(pa, t);
        dl.twisted = twist;
        pt_seg(p, start, end, dl);
        if dl.distance <= dl.tolerance && dl.mode == DIST_MIN {
            return;
        }
        start = end;
    }
}

fn ptarray_ptarray(l1: &PtArray, l2: &PtArray, dl: &mut Dist3) -> PgResult<()> {
    if dl.mode == DIST_MAX {
        for t in 0..l1.npoints() {
            check_interrupts()?;
            let start = pt(l1, t);
            for u in 0..l2.npoints() {
                pt_pt(start, pt(l2, u), dl);
            }
        }
    } else {
        let mut start = pt(l1, 0);
        // `seg_seg` puede dejar `twisted` invertido; como en C, así queda
        // para lo que se mida después.
        let twist = dl.twisted;
        for t in 1..l1.npoints() {
            check_interrupts()?;
            let end = pt(l1, t);
            let mut start2 = pt(l2, 0);
            for u in 1..l2.npoints() {
                let end2 = pt(l2, u);
                // C ignora el resultado de seg_seg.
                dl.twisted = twist;
                seg_seg(start, end, start2, end2, dl);
                if dl.distance <= dl.tolerance && dl.mode == DIST_MIN {
                    return Ok(());
                }
                start2 = end2;
            }
            start = end;
        }
    }
    Ok(())
}

fn seg_seg(s1p1: P3, s1p2: P3, s2p1: P3, s2p2: P3, dl: &mut Dist3) {
    if s1p1 == s1p2 {
        return pt_seg(s1p1, s2p1, s2p2, dl);
    }
    if s2p1 == s2p2 {
        dl.twisted *= -1;
        return pt_seg(s2p1, s1p1, s1p2, dl);
    }
    if s2p1 == s1p1 {
        dl.distance = 0.0;
        (dl.p1, dl.p2) = (s2p1, s2p1);
        return;
    }
    let (v1, ok) = vector(s1p1, s1p2);
    if !ok {
        return;
    }
    let (v2, ok) = vector(s2p1, s2p2);
    if !ok {
        return;
    }
    let (vl, ok) = vector(s2p1, s1p1);
    if !ok {
        return;
    }
    let a = dot(v1, v1);
    let b = dot(v1, v2);
    let c = dot(v2, v2);
    let d = dot(v1, vl);
    let e = dot(v2, vl);
    let dd = a * c - b * b;

    let (s1k, s2k) = if dd < 0.000000001 {
        // Casi paralelas.
        (0.0, if b > c { d / b } else { e / c })
    } else {
        ((b * e - c * d) / dd, (a * e - b * d) / dd)
    };

    if s1k <= 0.0 || s1k >= 1.0 || s2k <= 0.0 || s2k >= 1.0 {
        if s1k <= 0.0 {
            pt_seg(s1p1, s2p1, s2p2, dl);
        }
        if s1k >= 1.0 {
            pt_seg(s1p2, s2p1, s2p2, dl);
        }
        if s2k <= 0.0 {
            dl.twisted *= -1;
            pt_seg(s2p1, s1p1, s1p2, dl);
        }
        if s2k >= 1.0 {
            dl.twisted *= -1;
            pt_seg(s2p2, s1p1, s1p2, dl);
        }
    } else {
        let p1 = P3 {
            x: s1p1.x + s1k * (s1p2.x - s1p1.x),
            y: s1p1.y + s1k * (s1p2.y - s1p1.y),
            z: s1p1.z + s1k * (s1p2.z - s1p1.z),
        };
        let p2 = P3 {
            x: s2p1.x + s2k * (s2p2.x - s2p1.x),
            y: s2p1.y + s2k * (s2p2.y - s2p1.y),
            z: s2p1.z + s2k * (s2p2.z - s2p1.z),
        };
        pt_pt(p1, p2, dl);
    }
}

fn define_plane(pa: &PtArray) -> Option<Plane> {
    const POL_BREAKS: usize = 3;
    let n = pa.npoints();
    if n < 3 {
        return None;
    }
    let unique = n - 1;
    let mut pop = P3::default();
    for i in 0..unique {
        let p = pt(pa, i);
        pop.x += p.x;
        pop.y += p.y;
        pop.z += p.z;
    }
    pop.x /= unique as f64;
    pop.y /= unique as f64;
    pop.z /= unique as f64;

    let mut pv = P3::default();
    for i in 0..POL_BREAKS {
        let n1 = i * unique / POL_BREAKS;
        let n2 = n1 + unique / POL_BREAKS;
        if n1 == n2 {
            continue;
        }
        let (v1, ok) = vector(pop, pt(pa, n1));
        if !ok {
            continue;
        }
        let (v2, ok) = vector(pop, pt(pa, n2));
        if !ok {
            continue;
        }
        let (vp, ok) = cross(v1, v2);
        if ok {
            let vl = vp.x * vp.x + vp.y * vp.y + vp.z * vp.z;
            pv.x += vp.x / vl;
            pv.y += vp.y / vl;
            pv.z += vp.z / vl;
        }
    }
    if !is_zero(pv.x) || !is_zero(pv.y) || !is_zero(pv.z) {
        Some(Plane { pop, pv })
    } else {
        None
    }
}

/// Devuelve el factor `f` y deja el punto proyectado en `p0`. Como en C, si
/// `p` coincide con `pop` no escribe `p0`: allí es memoria sin inicializar que
/// en la práctica vale (0 0 0) o el valor de la vuelta anterior, y el PostGIS
/// real da resultados que dependen de ello. Se replica.
fn project_point_on_plane(p: P3, pl: &Plane, p0: &mut P3) -> f64 {
    let (v1, ok) = vector(pl.pop, p);
    if !ok {
        return 0.0;
    }
    let mut f = dot(pl.pv, v1);
    if is_zero(f) {
        *p0 = p;
        return 0.0;
    }
    f = -f / dot(pl.pv, pl.pv);
    *p0 = P3 { x: p.x + pl.pv.x * f, y: p.y + pl.pv.y * f, z: p.z + pl.pv.z * f };
    f
}

fn pt_in_ring_3d(p: P3, ring: &PtArray, plane: &Plane) -> PgResult<bool> {
    if ring.npoints() == 0 {
        return err("pt_in_ring_3d called on empty pointarray");
    }
    let first = pt(ring, 0);
    let last = pt(ring, ring.npoints() - 1);
    // memcmp de C: comparación bit a bit.
    if [first.x, first.y, first.z].map(f64::to_bits) != [last.x, last.y, last.z].map(f64::to_bits) {
        return err(format!(
            "pt_in_ring_3d: V[n] != V[0] ({} {} {}!= {} {} {})",
            first.x, first.y, first.z, last.x, last.y, last.z
        ));
    }
    let pv = plane.pv;
    // Se descarta un eje según la normal: (abscisa, ordenada) a usar.
    let axes: fn(P3) -> (f64, f64) = if pv.z.abs() >= pv.x.abs() && pv.z.abs() >= pv.y.abs() {
        |q| (q.x, q.y)
    } else if pv.y.abs() >= pv.x.abs() && pv.y.abs() >= pv.z.abs() {
        |q| (q.x, q.z)
    } else {
        |q| (q.y, q.z)
    };
    let (px, py) = axes(p);
    let mut cn = 0u32;
    let mut v1 = axes(first);
    for i in 0..ring.npoints() - 1 {
        let v2 = axes(pt(ring, i + 1));
        if ((v1.1 <= py) && (v2.1 > py)) || ((v1.1 > py) && (v2.1 <= py)) {
            let vt = (py - v1.1) / (v2.1 - v1.1);
            if px < v1.0 + vt * (v2.0 - v1.0) {
                cn += 1;
            }
        }
        v1 = v2;
    }
    Ok(cn & 1 == 1)
}

/// Superficie contra la que se mide: polígono o triángulo.
#[derive(Clone, Copy)]
enum Face<'a> {
    Poly(&'a [PtArray]),
    Tri(&'a PtArray),
}

impl<'a> Face<'a> {
    fn shell(&self) -> &'a PtArray {
        match *self {
            Face::Poly(r) => &r[0],
            Face::Tri(t) => t,
        }
    }

    fn rings(&self) -> &'a [PtArray] {
        match *self {
            Face::Poly(r) => r,
            Face::Tri(t) => std::slice::from_ref(t),
        }
    }

    /// `lw_dist3d_pt_poly` / `lw_dist3d_pt_tri`.
    fn point(&self, p: P3, plane: &Plane, projp: P3, dl: &mut Dist3) -> PgResult<()> {
        let rings = self.rings();
        if pt_in_ring_3d(projp, &rings[0], plane)? {
            for r in &rings[1..] {
                if pt_in_ring_3d(projp, r, plane)? {
                    pt_ptarray(p, r, dl);
                    return Ok(());
                }
            }
            pt_pt(p, projp, dl);
        } else {
            pt_ptarray(p, &rings[0], dl);
        }
        Ok(())
    }

    /// `lw_dist3d_ptarray_poly` / `lw_dist3d_ptarray_tri`.
    fn ptarray(&self, pa: &PtArray, plane: &Plane, dl: &mut Dist3) -> PgResult<()> {
        let p1 = pt(pa, 0);
        let (mut projp1, mut projp2) = (P3::default(), P3::default());
        let mut s1 = project_point_on_plane(p1, plane, &mut projp1);
        self.point(p1, plane, projp1, dl)?;
        if s1 == 0.0 && dl.distance < dl.tolerance {
            return Ok(());
        }
        let rings = self.rings();
        for i in 1..pa.npoints() {
            check_interrupts()?;
            let p2 = pt(pa, i);
            let s2 = project_point_on_plane(p2, plane, &mut projp2);
            self.point(p2, plane, projp2, dl)?;
            if s2 == 0.0 && dl.distance < dl.tolerance {
                return Ok(());
            }
            // Lados distintos del plano: el segmento puede atravesar la cara.
            if (s1 * s2) < 0.0 {
                let f = s1.abs() / (s1.abs() + s2.abs());
                let (v, _) = vector(projp1, projp2);
                let x = P3 { x: projp1.x + f * v.x, y: projp1.y + f * v.y, z: projp1.z + f * v.z };
                if pt_in_ring_3d(x, &rings[0], plane)? {
                    let mut intersects = true;
                    for r in &rings[1..] {
                        if pt_in_ring_3d(x, r, plane)? {
                            intersects = false;
                            break;
                        }
                    }
                    if intersects {
                        dl.distance = 0.0;
                        (dl.p1, dl.p2) = (x, x);
                        return Ok(());
                    }
                }
            }
            projp1 = projp2;
            s1 = s2;
        }
        for r in rings {
            ptarray_ptarray(pa, r, dl)?;
        }
        Ok(())
    }
}

/// `lw_dist3d_line_poly` / `lw_dist3d_line_tri`.
fn line_face(line: &PtArray, f: Face, dl: &mut Dist3) -> PgResult<()> {
    let plane = if dl.mode == DIST_MAX { None } else { define_plane(f.shell()) };
    match plane {
        Some(pl) => f.ptarray(line, &pl, dl),
        None => ptarray_ptarray(line, f.shell(), dl),
    }
}

/// `lw_dist3d_poly_poly` / `_poly_tri` / `_tri_tri`.
fn face_face(a: Face, b: Face, dl: &mut Dist3) -> PgResult<()> {
    if dl.mode == DIST_MAX {
        return ptarray_ptarray(a.shell(), b.shell(), dl);
    }
    match (define_plane(a.shell()), define_plane(b.shell())) {
        (None, None) => ptarray_ptarray(a.shell(), b.shell(), dl),
        (None, Some(p2)) => b.ptarray(a.shell(), &p2, dl),
        (Some(p1), None) => a.ptarray(b.shell(), &p1, dl),
        (Some(p1), Some(p2)) => {
            dl.twisted = 1;
            b.ptarray(a.shell(), &p2, dl)?;
            if dl.distance < dl.tolerance {
                return Ok(());
            }
            dl.twisted = -1;
            a.ptarray(b.shell(), &p1, dl)
        }
    }
}

/// `lw_dist3d_point_poly` / `lw_dist3d_point_tri`.
fn point_face(p: P3, f: Face, dl: &mut Dist3) -> PgResult<()> {
    let plane = if dl.mode == DIST_MAX { None } else { define_plane(f.shell()) };
    match plane {
        Some(pl) => {
            let mut projp = P3::default();
            project_point_on_plane(p, &pl, &mut projp);
            f.point(p, &pl, projp, dl)
        }
        None => {
            pt_ptarray(p, f.shell(), dl);
            Ok(())
        }
    }
}

enum Shape<'a> {
    Point(P3),
    Line(&'a PtArray),
    Face(Face<'a>),
}

fn shape(g: &Geom) -> Option<Shape<'_>> {
    Some(match (g.typ, &g.body) {
        (POINTTYPE, Body::Pts(p)) => Shape::Point(pt(p, 0)),
        (LINETYPE, Body::Pts(p)) => Shape::Line(p),
        (TRIANGLETYPE, Body::Pts(p)) => Shape::Face(Face::Tri(p)),
        (POLYGONTYPE, Body::Rings(r)) => Shape::Face(Face::Poly(r)),
        _ => return None,
    })
}

/// `lw_dist3d_distribute_bruteforce`. El orden de los argumentos sigue al C
/// (afecta a qué se proyecta sobre qué).
fn bruteforce(g1: &Geom, g2: &Geom, dl: &mut Dist3) -> PgResult<()> {
    let unsupported = |t: u8| {
        err(format!(
            "lw_dist3d_distribute_bruteforce: Unsupported geometry type: {}",
            lwtype_name(t)
        ))
    };
    // C mira primero el tipo de g1 y luego el de g2.
    let Some(s1) = shape(g1) else { return unsupported(g1.typ) };
    let Some(s2) = shape(g2) else { return unsupported(g2.typ) };
    dl.twisted = match (&s1, &s2) {
        (Shape::Line(_), Shape::Point(_)) | (Shape::Face(_), Shape::Point(_) | Shape::Line(_)) => -1,
        (Shape::Face(Face::Tri(_)), Shape::Face(Face::Poly(_))) => -1,
        _ => 1,
    };
    match (s1, s2) {
        (Shape::Point(a), Shape::Point(b)) => pt_pt(a, b, dl),
        (Shape::Point(p), Shape::Line(l)) | (Shape::Line(l), Shape::Point(p)) => {
            pt_ptarray(p, l, dl)
        }
        (Shape::Point(p), Shape::Face(f)) | (Shape::Face(f), Shape::Point(p)) => {
            point_face(p, f, dl)?
        }
        (Shape::Line(a), Shape::Line(b)) => ptarray_ptarray(a, b, dl)?,
        (Shape::Line(l), Shape::Face(f)) | (Shape::Face(f), Shape::Line(l)) => {
            line_face(l, f, dl)?
        }
        // Triángulo contra polígono: C invierte el orden.
        (Shape::Face(a @ Face::Tri(_)), Shape::Face(b @ Face::Poly(_))) => face_face(b, a, dl)?,
        (Shape::Face(a), Shape::Face(b)) => face_face(a, b, dl)?,
    }
    Ok(())
}

fn children(g: &Geom) -> &[Geom] {
    match &g.body {
        Body::Coll(c) if lwtype_is_collection(g.typ) => c,
        _ => std::slice::from_ref(g),
    }
}

/// `lw_dist3d_recursive`.
fn recursive(g1: &Geom, g2: &Geom, dl: &mut Dist3) -> PgResult<()> {
    for a in children(g1) {
        check_interrupts()?;
        if a.is_empty() {
            continue;
        }
        if lwtype_is_collection(a.typ) {
            recursive(a, g2, dl)?;
            continue;
        }
        for b in children(g2) {
            if b.is_empty() {
                continue;
            }
            if lwtype_is_collection(b.typ) {
                recursive(a, b, dl)?;
                continue;
            }
            bruteforce(a, b, dl)?;
            // Solo sale del bucle interior, como el `return` de C.
            if dl.distance <= dl.tolerance && dl.mode == DIST_MIN {
                return Ok(());
            }
        }
    }
    Ok(())
}

fn err<T>(msg: impl Into<String>) -> PgResult<T> {
    Err(Box::new(PgError::error(msg.into())))
}

pub(crate) fn check_interrupts() -> PgResult<()> {
    postgres_seams::check_for_interrupts::call()
}

/// `lwgeom_mindistance3d_tolerance` sin la parte de sólidos (ver
/// `measures3d_fc`). El segundo valor indica si se cayó al cálculo 2D.
pub fn mindistance3d_tolerance(g1: &Geom, g2: &Geom, tolerance: f64) -> PgResult<(f64, bool)> {
    if !g1.z || !g2.z {
        push_notice(
            "One or both of the geometries is missing z-value. The unknown z-value will be regarded as \"any value\""
                .to_string(),
        );
        let d = crate::measures::mindistance2d_tolerance(g1, g2, tolerance).map_err(lwe)?;
        return Ok((d, true));
    }
    let mut dl = Dist3::new(DIST_MIN, f64::MAX, tolerance);
    recursive(g1, g2, &mut dl)?;
    Ok((dl.distance, false))
}

/// `lwgeom_maxdistance3d_tolerance`.
pub fn maxdistance3d_tolerance(g1: &Geom, g2: &Geom, tolerance: f64) -> PgResult<f64> {
    if !g1.z || !g2.z {
        push_notice(
            "One or both of the geometries is missing z-value. The unknown z-value will be regarded as \"any value\""
                .to_string(),
        );
        return crate::measures::maxdistance2d(g1, g2).map_err(lwe);
    }
    let mut dl = Dist3::new(DIST_MAX, -1.0, tolerance);
    recursive(g1, g2, &mut dl)?;
    Ok(dl.distance)
}

const MISSING_Z: &str =
    "One or both of the geometries is missing z-value. The unknown z-value will be regarded as \"any value\"";

/// `create_v_line`: vertical en (x y) que cubre el rango Z de `g`. `None` si
/// `g` está vacía (allí C desreferencia NULL).
fn v_line(g: &Geom, x: f64, y: f64, srid: i32) -> Option<Geom> {
    let b = calc_gbox(g)?;
    let pts = vec![x, y, b.zmin, x, y, b.zmax];
    let pa = PtArray { z: true, m: false, pts };
    Some(Geom { typ: LINETYPE, srid, z: true, m: false, body: Body::Pts(pa) })
}

/// Cuerpo común de `lw_dist3d_distanceline` / `lw_dist3d_distancepoint`
/// cuando al menos un argumento tiene Z. `None`: no hubo nada que medir.
fn closest3d(g1: &Geom, g2: &Geom, mode: i32, init: f64) -> PgResult<Option<(P3, P3)>> {
    let mut dl = Dist3::new(mode, init, 0.0);
    if g1.z && g2.z {
        recursive(g1, g2, &mut dl)?;
    } else {
        // Una vertical por el punto 2D más cercano del que no tiene Z.
        let (p1, p2) = crate::measures::comp2d(g1, g2, mode, init).map_err(lwe)?;
        // Si la geometría con Z está vacía C se cae, y si está vacía la que no
        // la tiene usa un punto sin inicializar: aquí es NULL.
        if g1.is_empty() || g2.is_empty() {
            return Ok(None);
        }
        if !g1.z {
            let Some(v) = v_line(g2, p1.0, p1.1, g1.srid) else { return Ok(None) };
            recursive(&v, g2, &mut dl)?;
        }
        if !g2.z {
            let Some(v) = v_line(g1, p2.0, p2.1, g1.srid) else { return Ok(None) };
            recursive(g1, &v, &mut dl)?;
        }
    }
    Ok((dl.distance != init).then_some((dl.p1, dl.p2)))
}

/// `lw_dist3d_distanceline` (colección vacía si no hay línea).
pub fn distanceline3d(g1: &Geom, g2: &Geom, mode: i32) -> PgResult<Geom> {
    let srid = g1.srid;
    if !g1.z || !g2.z {
        push_notice(MISSING_Z.to_string());
        if !g1.z && !g2.z {
            return crate::measures::distanceline(g1, g2, srid, mode).map_err(lwe);
        }
    }
    let init = if mode == DIST_MIN { f64::MAX } else { -1.0 };
    Ok(match closest3d(g1, g2, mode, init)? {
        None => Geom::empty(COLLECTIONTYPE, srid, false, false),
        Some((a, b)) => {
            let pa = PtArray { z: true, m: false, pts: vec![a.x, a.y, a.z, b.x, b.y, b.z] };
            Geom { typ: LINETYPE, srid, z: true, m: false, body: Body::Pts(pa) }
        }
    })
}

/// `lw_dist3d_distancepoint` (colección vacía si no hay punto).
pub fn distancepoint3d(g1: &Geom, g2: &Geom, mode: i32) -> PgResult<Geom> {
    let srid = g1.srid;
    if !g1.z || !g2.z {
        push_notice(MISSING_Z.to_string());
        if !g1.z && !g2.z {
            return crate::measures::distancepoint(g1, g2, srid, mode).map_err(lwe);
        }
    }
    Ok(match closest3d(g1, g2, mode, f64::MAX)? {
        None => Geom::empty(COLLECTIONTYPE, srid, false, false),
        Some((a, _)) => {
            let pa = PtArray { z: true, m: false, pts: vec![a.x, a.y, a.z] };
            Geom { typ: POINTTYPE, srid, z: true, m: false, body: Body::Pts(pa) }
        }
    })
}
