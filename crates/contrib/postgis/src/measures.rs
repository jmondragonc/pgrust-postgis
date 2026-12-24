//! Medidas cartesianas 2D de liblwgeom (`measures.c`, `lwpoly.c`, `ptarray.c`):
//! distancia mínima/máxima, punto más cercano, línea más corta/larga, área,
//! longitud y perímetro. Mismo orden de operaciones de coma flotante que C.
//! Las geometrías curvas (arcos) no están portadas.

use crate::lw::*;

pub const DIST_MIN: i32 = 1;
pub const DIST_MAX: i32 = -1;

const FLT_MAX: f64 = f32::MAX as f64;

pub struct DistPts {
    pub distance: f64,
    pub p1: (f64, f64),
    pub p2: (f64, f64),
    pub mode: i32,
    pub twisted: i32,
    pub tolerance: f64,
}

type P2 = (f64, f64);

fn pt(pa: &PtArray, i: usize) -> P2 {
    let p = pa.point(i);
    (p[0], p[1])
}

fn dl_set(dl: &mut DistPts, distance: f64, p1: P2, p2: P2) {
    let update = if dl.mode == DIST_MIN { distance < dl.distance } else { distance > dl.distance };
    if update {
        dl.distance = distance;
        dl.p1 = p1;
        dl.p2 = p2;
    }
}

fn pt_pt(a: P2, b: P2, dl: &mut DistPts) -> bool {
    let hside = b.0 - a.0;
    let vside = b.1 - a.1;
    let dist = (hside * hside + vside * vside).sqrt();
    if ((dl.distance - dist) * (dl.mode as f64)) > 0.0 {
        dl.distance = dist;
        if dl.twisted > 0 {
            dl.p1 = a;
            dl.p2 = b;
        } else {
            dl.p1 = b;
            dl.p2 = a;
        }
    }
    true
}

fn pt_seg(c: P2, a: P2, b: P2, dl: &mut DistPts) -> bool {
    let is_vertical = a.0 == b.0;
    let is_horizontal = a.1 == b.1;
    if is_vertical && is_horizontal {
        return pt_pt(c, a, dl);
    }
    let dx = b.0 - a.0;
    let dy = b.1 - a.1;
    let l2 = (dx * dx) + (dy * dy);
    let r = ((c.0 - a.0) * dx + (c.1 - a.1) * dy) / l2;
    if dl.mode == DIST_MAX {
        if r >= 0.5 {
            return pt_pt(c, a, dl);
        } else {
            return pt_pt(c, b, dl);
        }
    }
    if r < 0.0 {
        return pt_pt(c, a, dl);
    }
    if r >= 1.0 {
        return pt_pt(c, b, dl);
    }
    if (a.1 - c.1) * dx == (a.0 - c.0) * dy {
        dl_set(dl, 0.0, c, c);
    }
    if is_horizontal || is_vertical {
        let p = (a.0 + r * dx, a.1 + r * dy);
        return pt_pt(c, p, dl);
    }
    let s = ((a.1 - c.1) * dx - (a.0 - c.0) * dy) / l2;
    let dist = s.abs() * l2.sqrt();
    if dist < dl.distance {
        dl.distance = dist;
        let p = (a.0 + r * dx, a.1 + r * dy);
        if dl.twisted > 0 {
            dl.p1 = c;
            dl.p2 = p;
        } else {
            dl.p1 = p;
            dl.p2 = c;
        }
    }
    true
}

fn seg_seg(a: P2, b: P2, c: P2, d: P2, dl: &mut DistPts) -> bool {
    if a.0 == b.0 && a.1 == b.1 {
        return pt_seg(a, c, d, dl);
    }
    if c.0 == d.0 && c.1 == d.1 {
        dl.twisted *= -1;
        return pt_seg(d, a, b, dl);
    }
    let r_top = (a.1 - c.1) * (d.0 - c.0) - (a.0 - c.0) * (d.1 - c.1);
    let r_bot = (b.0 - a.0) * (d.1 - c.1) - (b.1 - a.1) * (d.0 - c.0);
    let s_top = (a.1 - c.1) * (b.0 - a.0) - (a.0 - c.0) * (b.1 - a.1);
    let s_bot = (b.0 - a.0) * (d.1 - c.1) - (b.1 - a.1) * (d.0 - c.0);
    let mut separate = r_bot == 0.0 || s_bot == 0.0;
    let (mut r, mut s) = (0.0, 0.0);
    if !separate {
        s = s_top / s_bot;
        r = r_top / r_bot;
        if r < 0.0 || r > 1.0 || s < 0.0 || s > 1.0 || dl.mode == DIST_MAX {
            separate = true;
        }
    }
    let _ = s;
    if separate {
        if pt_seg(a, c, d, dl) && pt_seg(b, c, d, dl) {
            dl.twisted *= -1;
            return pt_seg(c, a, b, dl) && pt_seg(d, a, b, dl);
        }
        return false;
    }
    if dl.mode == DIST_MIN {
        let p = if (a.0 == c.0 && a.1 == c.1) || (a.0 == d.0 && a.1 == d.1) {
            a
        } else if (b.0 == c.0 && b.1 == c.1) || (b.0 == d.0 && b.1 == d.1) {
            b
        } else {
            (a.0 + r * (b.0 - a.0), a.1 + r * (b.1 - a.1))
        };
        dl_set(dl, 0.0, p, p);
    }
    true
}

fn selected_seg_seg(a: P2, b: P2, c: P2, d: P2, dl: &mut DistPts) -> bool {
    if a.0 == b.0 && a.1 == b.1 {
        return pt_seg(a, c, d, dl);
    }
    if c.0 == d.0 && c.1 == d.1 {
        dl.twisted *= -1;
        return pt_seg(d, a, b, dl);
    }
    if pt_seg(a, c, d, dl) && pt_seg(b, c, d, dl) {
        dl.twisted *= -1;
        return pt_seg(c, a, b, dl) && pt_seg(d, a, b, dl);
    }
    false
}

// ---------------------------------------------------------------------------
// ptarray_contains_point (winding number)
// ---------------------------------------------------------------------------

pub const LW_OUTSIDE: i32 = -1;
pub const LW_BOUNDARY: i32 = 0;
pub const LW_INSIDE: i32 = 1;

fn segment_side(p1: P2, p2: P2, q: P2) -> i32 {
    let side = (q.0 - p1.0) * (p2.1 - p1.1) - (p2.0 - p1.0) * (q.1 - p1.1);
    if side > 0.0 {
        1
    } else if side < 0.0 {
        -1
    } else {
        0
    }
}

fn pt_in_seg(p: P2, a1: P2, a2: P2) -> bool {
    ((a1.0 <= p.0 && p.0 < a2.0) || (a1.0 >= p.0 && p.0 > a2.0))
        || ((a1.1 <= p.1 && p.1 < a2.1) || (a1.1 >= p.1 && p.1 > a2.1))
}

pub fn ptarray_contains_point(pa: &PtArray, p: P2) -> LwResult<i32> {
    let n = pa.npoints();
    let mut seg1 = pt(pa, 0);
    let last = pt(pa, n - 1);
    if seg1.0 != last.0 || seg1.1 != last.1 {
        return lwerr("ptarray_contains_point called on unclosed ring");
    }
    let mut wn = 0i32;
    for i in 1..n {
        let seg2 = pt(pa, i);
        if seg1.0 == p.0 && seg1.1 == p.1 {
            return Ok(LW_BOUNDARY);
        }
        if seg1.0 == seg2.0 && seg1.1 == seg2.1 {
            seg1 = seg2;
            continue;
        }
        let ymin = if seg1.1 < seg2.1 { seg1.1 } else { seg2.1 };
        let ymax = if seg1.1 > seg2.1 { seg1.1 } else { seg2.1 };
        if p.1 > ymax || p.1 < ymin {
            seg1 = seg2;
            continue;
        }
        let side = segment_side(seg1, seg2, p);
        if side == 0 && pt_in_seg(p, seg1, seg2) {
            return Ok(LW_BOUNDARY);
        }
        if side < 0 && seg1.1 <= p.1 && p.1 < seg2.1 {
            wn += 1;
        } else if side > 0 && seg2.1 <= p.1 && p.1 < seg1.1 {
            wn -= 1;
        }
        seg1 = seg2;
    }
    Ok(if wn == 0 { LW_OUTSIDE } else { LW_INSIDE })
}

// ---------------------------------------------------------------------------
// ptarray vs ptarray y variantes
// ---------------------------------------------------------------------------

fn pt_ptarray(p: P2, pa: &PtArray, dl: &mut DistPts) -> bool {
    let twist = dl.twisted;
    let mut start = pt(pa, 0);
    if !pt_pt(p, start, dl) {
        return false;
    }
    for t in 1..pa.npoints() {
        dl.twisted = twist;
        let end = pt(pa, t);
        if !pt_seg(p, start, end, dl) {
            return false;
        }
        if dl.distance <= dl.tolerance && dl.mode == DIST_MIN {
            return true;
        }
        start = end;
    }
    true
}

fn ptarray_ptarray(l1: &PtArray, l2: &PtArray, dl: &mut DistPts) -> bool {
    let twist = dl.twisted;
    if dl.mode == DIST_MAX {
        for t in 0..l1.npoints() {
            let start = pt(l1, t);
            for u in 0..l2.npoints() {
                let start2 = pt(l2, u);
                pt_pt(start, start2, dl);
            }
        }
    } else {
        let mut start = pt(l1, 0);
        for t in 1..l1.npoints() {
            let end = pt(l1, t);
            let mut start2 = pt(l2, 0);
            for u in 1..l2.npoints() {
                let end2 = pt(l2, u);
                dl.twisted = twist;
                seg_seg(start, end, start2, end2, dl);
                if dl.distance <= dl.tolerance && dl.mode == DIST_MIN {
                    return true;
                }
                start2 = end2;
            }
            start = end;
        }
    }
    true
}

// ---------------------------------------------------------------------------
// Algoritmo rápido (cajas disjuntas)
// ---------------------------------------------------------------------------

struct ListItem {
    measure: f64,
    pnr: usize,
}

fn pre_seg_seg(l1: &PtArray, l2: &PtArray, list1: &[ListItem], list2: &[ListItem], k: f64, dl: &mut DistPts) -> bool {
    let n1 = l1.npoints() as i64;
    let n2 = l2.npoints() as i64;
    let p1 = pt(l1, list1[0].pnr);
    let p3 = pt(l2, list2[0].pnr);
    pt_pt(p1, p3, dl);
    let mut maxmeasure = (dl.distance * dl.distance + (dl.distance * dl.distance * k * k)).sqrt();
    let twist = dl.twisted;
    let mut i = n1 - 1;
    while i >= 0 {
        if (list2[0].measure - list1[i as usize].measure) > maxmeasure {
            break;
        }
        let mut r: i64 = -1;
        while r <= 1 {
            let pnr1 = list1[i as usize].pnr as i64;
            let p1 = pt(l1, pnr1 as usize);
            let pnr2: i64;
            if pnr1 + r < 0 {
                let p01 = pt(l1, (n1 - 1) as usize);
                pnr2 = if p1.0 == p01.0 && p1.1 == p01.1 { n1 - 1 } else { pnr1 };
            } else if pnr1 + r > (n1 - 1) {
                let p01 = pt(l1, 0);
                pnr2 = if p1.0 == p01.0 && p1.1 == p01.1 { 0 } else { pnr1 };
            } else {
                pnr2 = pnr1 + r;
            }
            let p2 = pt(l1, pnr2 as usize);
            let mut u = 0i64;
            while u < n2 {
                if (list2[u as usize].measure - list1[i as usize].measure) >= maxmeasure {
                    break;
                }
                let pnr3 = list2[u as usize].pnr as i64;
                let p3 = pt(l2, pnr3 as usize);
                let pnr4: i64;
                if pnr3 == 0 {
                    let p02 = pt(l2, (n2 - 1) as usize);
                    pnr4 = if p3.0 == p02.0 && p3.1 == p02.1 { n2 - 1 } else { pnr3 };
                } else {
                    pnr4 = pnr3 - 1;
                }
                let p4 = pt(l2, pnr4 as usize);
                dl.twisted = twist;
                if !selected_seg_seg(p1, p2, p3, p4, dl) {
                    return false;
                }
                let pnr4: i64;
                if pnr3 >= (n2 - 1) {
                    let p02 = pt(l2, 0);
                    pnr4 = if p3.0 == p02.0 && p3.1 == p02.1 { 0 } else { pnr3 };
                } else {
                    pnr4 = pnr3 + 1;
                }
                let p4 = pt(l2, pnr4 as usize);
                dl.twisted = twist;
                if !selected_seg_seg(p1, p2, p3, p4, dl) {
                    return false;
                }
                maxmeasure = (dl.distance * dl.distance + (dl.distance * dl.distance * k * k)).sqrt();
                u += 1;
            }
            r += 2;
        }
        i -= 1;
    }
    true
}

fn fast_ptarray_ptarray(l1: &PtArray, l2: &PtArray, dl: &mut DistPts, box1: &GBox, box2: &GBox) -> bool {
    let n1 = l1.npoints();
    let n2 = l2.npoints();
    // Las cajas y los centros se calculan en float como en C.
    let (max1x, min1x, max1y, min1y) = (box1.xmax as f32, box1.xmin as f32, box1.ymax as f32, box1.ymin as f32);
    let (max2x, min2x, max2y, min2y) = (box2.xmax as f32, box2.xmin as f32, box2.ymax as f32, box2.ymin as f32);
    let c1x = (min1x + (max1x - min1x) / 2.0f32) as f64;
    let c1y = (min1y + (max1y - min1y) / 2.0f32) as f64;
    let c2x = (min2x + (max2x - min2x) / 2.0f32) as f64;
    let c2y = (min2y + (max2y - min2y) / 2.0f32) as f64;
    let delta_x = (c2x - c1x) as f32;
    let delta_y = (c2y - c1y) as f32;
    let mut list1: Vec<ListItem> = Vec::with_capacity(n1);
    let mut list2: Vec<ListItem> = Vec::with_capacity(n2);
    let k: f64;
    let (c1m, c2m): (f32, f32);
    if (delta_x * delta_x) < (delta_y * delta_y) {
        k = (-delta_x / delta_y) as f64;
        for t in 0..n1 {
            let p = pt(l1, t);
            list1.push(ListItem { measure: p.1 - (k * p.0), pnr: t });
        }
        for t in 0..n2 {
            let p = pt(l2, t);
            list2.push(ListItem { measure: p.1 - (k * p.0), pnr: t });
        }
        c1m = (c1y - (k * c1x)) as f32;
        c2m = (c2y - (k * c2x)) as f32;
    } else {
        k = (-delta_y / delta_x) as f64;
        for t in 0..n1 {
            let p = pt(l1, t);
            list1.push(ListItem { measure: p.0 - (k * p.1), pnr: t });
        }
        for t in 0..n2 {
            let p = pt(l2, t);
            list2.push(ListItem { measure: p.0 - (k * p.1), pnr: t });
        }
        c1m = (c1x - (k * c1y)) as f32;
        c2m = (c2x - (k * c2y)) as f32;
    }
    let cmp = |a: &ListItem, b: &ListItem| {
        if a.measure > b.measure {
            std::cmp::Ordering::Greater
        } else if a.measure < b.measure {
            std::cmp::Ordering::Less
        } else {
            std::cmp::Ordering::Equal
        }
    };
    list1.sort_by(cmp);
    list2.sort_by(cmp);
    if c1m < c2m {
        pre_seg_seg(l1, l2, &list1, &list2, k, dl)
    } else {
        dl.twisted *= -1;
        pre_seg_seg(l2, l1, &list2, &list1, k, dl)
    }
}

// ---------------------------------------------------------------------------
// Despacho por tipo
// ---------------------------------------------------------------------------

fn pts_of(g: &Geom) -> &PtArray {
    match &g.body {
        Body::Pts(p) => p,
        _ => panic!("pts_of"),
    }
}

fn rings_of(g: &Geom) -> &Vec<PtArray> {
    match &g.body {
        Body::Rings(r) => r,
        _ => panic!("rings_of"),
    }
}

fn first_pt(pa: &PtArray) -> P2 {
    pt(pa, 0)
}

fn dist_poly_poly(p1: &[PtArray], p2: &[PtArray], dl: &mut DistPts) -> LwResult<bool> {
    if dl.mode == DIST_MAX {
        return Ok(ptarray_ptarray(&p1[0], &p2[0], dl));
    }
    let mut p = first_pt(&p1[0]);
    if ptarray_contains_point(&p2[0], p)? == LW_OUTSIDE {
        p = first_pt(&p2[0]);
        if ptarray_contains_point(&p1[0], p)? == LW_OUTSIDE {
            return Ok(ptarray_ptarray(&p1[0], &p2[0], dl));
        }
    }
    p = first_pt(&p2[0]);
    for i in 1..p1.len() {
        if ptarray_contains_point(&p1[i], p)? != LW_OUTSIDE {
            return Ok(ptarray_ptarray(&p1[i], &p2[0], dl));
        }
    }
    p = first_pt(&p1[0]);
    for i in 1..p2.len() {
        if ptarray_contains_point(&p2[i], p)? != LW_OUTSIDE {
            return Ok(ptarray_ptarray(&p1[0], &p2[i], dl));
        }
    }
    p = first_pt(&p1[0]);
    if ptarray_contains_point(&p2[0], p)? != LW_OUTSIDE {
        dl_set(dl, 0.0, p, p);
        return Ok(true);
    }
    p = first_pt(&p2[0]);
    if ptarray_contains_point(&p1[0], p)? != LW_OUTSIDE {
        dl_set(dl, 0.0, p, p);
        return Ok(true);
    }
    lwerr("Unspecified error in function lw_dist2d_poly_poly")
}

fn dist_point_poly(p: P2, rings: &[PtArray], dl: &mut DistPts) -> LwResult<bool> {
    if dl.mode == DIST_MAX {
        return Ok(pt_ptarray(p, &rings[0], dl));
    }
    if ptarray_contains_point(&rings[0], p)? == LW_OUTSIDE {
        return Ok(pt_ptarray(p, &rings[0], dl));
    }
    for r in &rings[1..] {
        if ptarray_contains_point(r, p)? != LW_OUTSIDE {
            return Ok(pt_ptarray(p, r, dl));
        }
    }
    dl_set(dl, 0.0, p, p);
    Ok(true)
}

fn dist_line_poly(pa: &PtArray, rings: &[PtArray], dl: &mut DistPts) -> LwResult<bool> {
    let p = first_pt(pa);
    if ptarray_contains_point(&rings[0], p)? == LW_OUTSIDE || dl.mode == DIST_MAX {
        return Ok(ptarray_ptarray(pa, &rings[0], dl));
    }
    for r in &rings[1..] {
        if !ptarray_ptarray(pa, r, dl) {
            return Ok(false);
        }
        if dl.distance <= dl.tolerance && dl.mode == DIST_MIN {
            return Ok(true);
        }
    }
    for r in &rings[1..] {
        if ptarray_contains_point(r, p)? != LW_OUTSIDE {
            return Ok(true);
        }
    }
    if dl.mode == DIST_MIN {
        dl_set(dl, 0.0, p, p);
    }
    Ok(true)
}

fn dist_tri_poly(pa: &PtArray, rings: &[PtArray], dl: &mut DistPts) -> LwResult<bool> {
    let p = first_pt(pa);
    if dl.mode == DIST_MAX {
        return Ok(ptarray_ptarray(pa, &rings[0], dl));
    }
    if ptarray_contains_point(&rings[0], p)? == LW_OUTSIDE {
        if !ptarray_ptarray(pa, &rings[0], dl) {
            return Ok(false);
        }
        if dl.distance <= dl.tolerance {
            return Ok(true);
        }
        let p2 = first_pt(&rings[0]);
        if ptarray_contains_point(pa, p2)? != LW_OUTSIDE {
            dl_set(dl, 0.0, p2, p2);
            return Ok(true);
        }
    }
    for r in &rings[1..] {
        if !ptarray_ptarray(pa, r, dl) {
            return Ok(false);
        }
        if dl.distance <= dl.tolerance && dl.mode == DIST_MIN {
            return Ok(true);
        }
    }
    for r in &rings[1..] {
        if ptarray_contains_point(r, p)? != LW_OUTSIDE {
            return Ok(true);
        }
    }
    dl_set(dl, 0.0, p, p);
    Ok(true)
}

fn is_curve(t: u8) -> bool {
    matches!(t, CIRCSTRINGTYPE | CURVEPOLYTYPE)
}

fn bruteforce(g1: &Geom, g2: &Geom, dl: &mut DistPts) -> LwResult<bool> {
    let (t1, t2) = (g1.typ, g2.typ);
    if is_curve(t1) || is_curve(t2) {
        return lwerr("bruteforce: curved geometries are not supported by this build");
    }
    macro_rules! unsupported {
        ($t:expr) => {
            return lwerr(format!("lw_dist2d_distribute_bruteforce: Unsupported geometry type: {}", lwtype_name($t)))
        };
    }
    match t1 {
        POINTTYPE => {
            dl.twisted = 1;
            let p = first_pt(pts_of(g1));
            match t2 {
                POINTTYPE => Ok(pt_pt(p, first_pt(pts_of(g2)), dl)),
                LINETYPE => Ok(pt_ptarray(p, pts_of(g2), dl)),
                TRIANGLETYPE => {
                    let pa = pts_of(g2);
                    if dl.mode == DIST_MIN && ptarray_contains_point(pa, p)? != LW_OUTSIDE {
                        dl_set(dl, 0.0, p, p);
                        return Ok(true);
                    }
                    Ok(pt_ptarray(p, pa, dl))
                }
                POLYGONTYPE => dist_point_poly(p, rings_of(g2), dl),
                _ => unsupported!(t2),
            }
        }
        LINETYPE => {
            dl.twisted = 1;
            let l1 = pts_of(g1);
            match t2 {
                POINTTYPE => {
                    dl.twisted = -1;
                    Ok(pt_ptarray(first_pt(pts_of(g2)), l1, dl))
                }
                LINETYPE => Ok(ptarray_ptarray(l1, pts_of(g2), dl)),
                TRIANGLETYPE => {
                    let p = first_pt(l1);
                    let tri = pts_of(g2);
                    if dl.mode == DIST_MIN && ptarray_contains_point(tri, p)? != LW_OUTSIDE {
                        dl_set(dl, 0.0, p, p);
                        return Ok(true);
                    }
                    Ok(ptarray_ptarray(l1, tri, dl))
                }
                POLYGONTYPE => dist_line_poly(l1, rings_of(g2), dl),
                _ => unsupported!(t2),
            }
        }
        TRIANGLETYPE => {
            dl.twisted = 1;
            let tri = pts_of(g1);
            match t2 {
                POINTTYPE => {
                    dl.twisted = -1;
                    let p = first_pt(pts_of(g2));
                    if dl.mode == DIST_MIN && ptarray_contains_point(tri, p)? != LW_OUTSIDE {
                        dl_set(dl, 0.0, p, p);
                        return Ok(true);
                    }
                    Ok(pt_ptarray(p, tri, dl))
                }
                LINETYPE => {
                    dl.twisted = -1;
                    let l = pts_of(g2);
                    let p = first_pt(l);
                    if dl.mode == DIST_MIN && ptarray_contains_point(tri, p)? != LW_OUTSIDE {
                        dl_set(dl, 0.0, p, p);
                        return Ok(true);
                    }
                    Ok(ptarray_ptarray(l, tri, dl))
                }
                TRIANGLETYPE => {
                    let pa1 = tri;
                    let pa2 = pts_of(g2);
                    let p = first_pt(pa2);
                    if dl.mode == DIST_MIN && ptarray_contains_point(pa1, p)? != LW_OUTSIDE {
                        dl_set(dl, 0.0, p, p);
                        return Ok(true);
                    }
                    let p = first_pt(pa1);
                    if dl.mode == DIST_MIN && ptarray_contains_point(pa2, p)? != LW_OUTSIDE {
                        dl_set(dl, 0.0, p, p);
                        return Ok(true);
                    }
                    Ok(ptarray_ptarray(pa1, pa2, dl))
                }
                POLYGONTYPE => dist_tri_poly(tri, rings_of(g2), dl),
                _ => unsupported!(t2),
            }
        }
        POLYGONTYPE => {
            dl.twisted = -1;
            let r1 = rings_of(g1);
            match t2 {
                POINTTYPE => dist_point_poly(first_pt(pts_of(g2)), r1, dl),
                LINETYPE => dist_line_poly(pts_of(g2), r1, dl),
                TRIANGLETYPE => dist_tri_poly(pts_of(g2), r1, dl),
                POLYGONTYPE => {
                    dl.twisted = 1;
                    dist_poly_poly(r1, rings_of(g2), dl)
                }
                _ => unsupported!(t2),
            }
        }
        _ => unsupported!(t1),
    }
}

fn is_collection(g: &Geom) -> bool {
    matches!(
        g.typ,
        TINTYPE | MULTIPOINTTYPE | MULTILINETYPE | MULTIPOLYGONTYPE | COLLECTIONTYPE | MULTICURVETYPE | MULTISURFACETYPE | COMPOUNDTYPE | POLYHEDRALSURFACETYPE
    )
}

fn pa_of(g: &Geom) -> &PtArray {
    match g.typ {
        POLYGONTYPE => &rings_of(g)[0],
        _ => pts_of(g),
    }
}

fn recursive(lwg1: &Geom, lwg2: &Geom, dl: &mut DistPts) -> LwResult<bool> {
    let c1: Option<&Vec<Geom>> = if is_collection(lwg1) {
        match &lwg1.body {
            Body::Coll(c) => Some(c),
            _ => None,
        }
    } else {
        None
    };
    let c2: Option<&Vec<Geom>> = if is_collection(lwg2) {
        match &lwg2.body {
            Body::Coll(c) => Some(c),
            _ => None,
        }
    } else {
        None
    };
    let n1 = c1.map(|c| c.len()).unwrap_or(1);
    let n2 = c2.map(|c| c.len()).unwrap_or(1);
    for i in 0..n1 {
        let g1: &Geom = match c1 {
            Some(c) => &c[i],
            None => lwg1,
        };
        if g1.is_empty() {
            continue;
        }
        if is_collection(g1) {
            if !recursive(g1, lwg2, dl)? {
                return Ok(false);
            }
            continue;
        }
        for j in 0..n2 {
            let g2: &Geom = match c2 {
                Some(c) => &c[j],
                None => lwg2,
            };
            if is_collection(g2) {
                if !recursive(g1, g2, dl)? {
                    return Ok(false);
                }
                continue;
            }
            if g1.is_empty() || g2.is_empty() {
                continue;
            }
            let (b1, b2) = match (calc_gbox(g1), calc_gbox(g2)) {
                (Some(a), Some(b)) => (a, b),
                _ => continue,
            };
            let overlap = !(b1.xmax < b2.xmin || b1.xmin > b2.xmax || b1.ymax < b2.ymin || b1.ymin > b2.ymax);
            let lpt = |t: u8| t == LINETYPE || t == POLYGONTYPE || t == TRIANGLETYPE;
            if dl.mode != DIST_MAX && !overlap && lpt(g1.typ) && lpt(g2.typ) {
                dl.twisted = 1;
                if !fast_ptarray_ptarray(pa_of(g1), pa_of(g2), dl, &b1, &b2) {
                    return Ok(false);
                }
            } else {
                if !bruteforce(g1, g2, dl)? {
                    return Ok(false);
                }
                if dl.distance <= dl.tolerance && dl.mode == DIST_MIN {
                    return Ok(true);
                }
            }
        }
    }
    Ok(true)
}

fn new_dl(mode: i32, distance: f64, tolerance: f64) -> DistPts {
    DistPts { distance, p1: (0.0, 0.0), p2: (0.0, 0.0), mode, twisted: -1, tolerance }
}

pub fn mindistance2d_tolerance(g1: &Geom, g2: &Geom, tol: f64) -> LwResult<f64> {
    let mut dl = new_dl(DIST_MIN, FLT_MAX, tol);
    if recursive(g1, g2, &mut dl)? {
        Ok(dl.distance)
    } else {
        lwerr("Some unspecified error.")
    }
}

pub fn maxdistance2d(g1: &Geom, g2: &Geom) -> LwResult<f64> {
    let mut dl = new_dl(DIST_MAX, -1.0, 0.0);
    if recursive(g1, g2, &mut dl)? {
        Ok(dl.distance)
    } else {
        lwerr("Some unspecified error.")
    }
}

/// `lw_dist2d_comp` con la distancia inicial que pida el cálculo 3D. Devuelve
/// los dos extremos hallados.
pub fn comp2d(g1: &Geom, g2: &Geom, mode: i32, init: f64) -> LwResult<(P2, P2)> {
    let mut dl = new_dl(mode, init, 0.0);
    if !recursive(g1, g2, &mut dl)? {
        return lwerr("Some unspecified error.");
    }
    Ok((dl.p1, dl.p2))
}

/// `lw_dist2d_distanceline`: línea más corta/larga (colección vacía si no hay).
pub fn distanceline(g1: &Geom, g2: &Geom, srid: i32, mode: i32) -> LwResult<Geom> {
    let init = if mode == DIST_MIN { FLT_MAX } else { -1.0 };
    let mut dl = new_dl(mode, init, 0.0);
    if !recursive(g1, g2, &mut dl)? {
        return lwerr("Some unspecified error.");
    }
    if dl.distance == init {
        return Ok(Geom::empty(COLLECTIONTYPE, srid, false, false));
    }
    let pts = vec![dl.p1.0, dl.p1.1, dl.p2.0, dl.p2.1];
    Ok(Geom { typ: LINETYPE, srid, z: false, m: false, body: Body::Pts(PtArray { z: false, m: false, pts }) })
}

/// `lw_dist2d_distancepoint`
pub fn distancepoint(g1: &Geom, g2: &Geom, srid: i32, mode: i32) -> LwResult<Geom> {
    let init = FLT_MAX;
    let mut dl = new_dl(mode, init, 0.0);
    if !recursive(g1, g2, &mut dl)? {
        return lwerr("Some unspecified error.");
    }
    if dl.distance == init {
        return Ok(Geom::empty(COLLECTIONTYPE, srid, false, false));
    }
    Ok(Geom::point2d(srid, dl.p1.0, dl.p1.1))
}

// ---------------------------------------------------------------------------
// Área, longitud, perímetro
// ---------------------------------------------------------------------------

fn ptarray_signed_area(pa: &PtArray) -> f64 {
    if pa.npoints() < 3 {
        return 0.0;
    }
    let mut p1 = pt(pa, 0);
    let mut p2 = pt(pa, 1);
    let x0 = p1.0;
    let mut sum = 0.0;
    for i in 2..pa.npoints() {
        let p3 = pt(pa, i);
        let x = p2.0 - x0;
        let y1 = p3.1;
        let y2 = p1.1;
        sum += x * (y2 - y1);
        p1 = p2;
        p2 = p3;
    }
    sum / 2.0
}

pub fn ptarray_length_2d(pa: &PtArray) -> f64 {
    if pa.npoints() < 2 {
        return 0.0;
    }
    let mut dist = 0.0;
    let mut frm = pt(pa, 0);
    for i in 1..pa.npoints() {
        let to = pt(pa, i);
        dist += (((frm.0 - to.0) * (frm.0 - to.0)) + ((frm.1 - to.1) * (frm.1 - to.1))).sqrt();
        frm = to;
    }
    dist
}

pub fn ptarray_length(pa: &PtArray) -> f64 {
    if pa.npoints() < 2 {
        return 0.0;
    }
    if !pa.z {
        return ptarray_length_2d(pa);
    }
    let mut dist = 0.0;
    let mut frm = pa.point(0).to_vec();
    for i in 1..pa.npoints() {
        let to = pa.point(i).to_vec();
        dist += (((frm[0] - to[0]) * (frm[0] - to[0])) + ((frm[1] - to[1]) * (frm[1] - to[1])) + ((frm[2] - to[2]) * (frm[2] - to[2]))).sqrt();
        frm = to;
    }
    dist
}

fn poly_area(rings: &[PtArray]) -> f64 {
    let mut a = 0.0;
    for (i, ring) in rings.iter().enumerate() {
        if ring.npoints() < 3 {
            continue;
        }
        let ra = ptarray_signed_area(ring).abs();
        if i == 0 {
            a += ra;
        } else {
            a -= ra;
        }
    }
    a
}

pub fn area(g: &Geom) -> f64 {
    match (&g.typ, &g.body) {
        (&POLYGONTYPE, Body::Rings(r)) => poly_area(r),
        (&TRIANGLETYPE, Body::Pts(pa)) => {
            let n = pa.npoints();
            if n == 0 {
                return 0.0;
            }
            let mut area = 0.0;
            for i in 0..n - 1 {
                let (p1, p2) = (pt(pa, i), pt(pa, i + 1));
                area += (p1.0 * p2.1) - (p1.1 * p2.0);
            }
            area /= 2.0;
            area.abs()
        }
        (_, Body::Coll(c)) if lwtype_is_collection(g.typ) => c.iter().map(area).fold(0.0, |a, b| a + b),
        _ => 0.0,
    }
}

pub fn perimeter(g: &Geom, two_d: bool) -> f64 {
    let len = |pa: &PtArray| if two_d { ptarray_length_2d(pa) } else { ptarray_length(pa) };
    match (&g.typ, &g.body) {
        (&POLYGONTYPE, Body::Rings(r)) => {
            let mut s = 0.0;
            for ring in r {
                s += len(ring);
            }
            s
        }
        (&TRIANGLETYPE, Body::Pts(pa)) => len(pa),
        (_, Body::Coll(c)) if lwtype_is_collection(g.typ) => {
            let mut s = 0.0;
            for x in c {
                s += perimeter(x, two_d);
            }
            s
        }
        _ => 0.0,
    }
}

pub fn length(g: &Geom, two_d: bool) -> f64 {
    match (&g.typ, &g.body) {
        (&LINETYPE, Body::Pts(pa)) => {
            if two_d {
                ptarray_length_2d(pa)
            } else {
                ptarray_length(pa)
            }
        }
        (&CURVEPOLYTYPE, _) if two_d => 0.0,
        (_, Body::Coll(c)) if lwtype_is_collection(g.typ) => {
            let mut s = 0.0;
            for x in c {
                s += length(x, two_d);
            }
            s
        }
        _ => 0.0,
    }
}
