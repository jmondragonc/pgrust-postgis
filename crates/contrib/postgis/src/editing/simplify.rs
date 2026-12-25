//! Suavizado de Chaikin, área efectiva de Visvalingam-Whyatt, recorte de
//! puntos irrelevantes y eliminación de partes pequeñas (port de
//! lwchaikins.c, effectivearea.c, lwgeom_remove_irrelevant_points_for_view.c
//! y lwgeom_remove_small_parts.c).

use datum::Datum;
use types_error::{PgError, PgResult};
use types_fmgr::{FunctionCallInfoBaseData as Fcinfo, PGFunction};

use super::affine::{arg_full, ret_modified};
use crate::fcutil::gfn;
use crate::lw::*;
use crate::{arg_bytes, gser, lwe, ret_null, ret_varlena};

// ---------------------------------------------------------------------------
// Chaikin
// ---------------------------------------------------------------------------

/// `ptarray_chaikin`.
fn chaikin_pa(pa: &PtArray, preserve: bool, closed: bool) -> PtArray {
    let (np, n) = (pa.npoints(), pa.ndims());
    let mut out = PtArray::new(pa.z, pa.m);
    if np == 0 {
        return out;
    }
    if preserve {
        out.pts.extend_from_slice(pa.point(0));
    }
    for p in 1..np {
        let (p2, p1) = (pa.point(p - 1), pa.point(p));
        // C indexa un POINT4D con la dimensión: en XYM la tercera es `z`, que
        // vale 0, y los puntos intermedios salen con M = 0.
        let at = |q: &[f64], i: usize| if i == 2 && !pa.z { 0.0 } else { q[i] };
        let quarter = |i: usize| (at(p1, i) - at(p2, i)) * 0.25;
        if !preserve || p > 1 {
            out.pts.extend((0..n).map(|i| at(p2, i) + quarter(i)));
        }
        if !preserve || p < np - 1 {
            out.pts.extend((0..n).map(|i| at(p1, i) - quarter(i)));
        }
    }
    if preserve {
        out.pts.extend_from_slice(pa.point(np - 1));
    }
    if closed && !preserve && !out.pts.is_empty() {
        let first = out.pts[..n].to_vec();
        out.pts.extend_from_slice(&first);
    }
    out
}

/// `lwgeom_chaikin`. `None` = NULL (polígono que queda sin anillos).
fn chaikin(g: &Geom, iterations: i32, preserve: bool) -> PgResult<Option<Geom>> {
    let mut out = g.clone();
    match (&mut out.body, g.typ) {
        (_, POINTTYPE | MULTIPOINTTYPE) => {}
        (Body::Pts(pa), LINETYPE) => {
            for _ in 0..iterations {
                postgres_seams::check_for_interrupts::call()?;
                if pa.npoints() > 0 {
                    *pa = chaikin_pa(pa, true, false);
                }
            }
        }
        (Body::Rings(r), POLYGONTYPE) => {
            if g.is_empty() {
                r.clear();
            } else {
                let mut rings = Vec::new();
                for ring in r.drain(..) {
                    let mut pa = ring;
                    for _ in 0..iterations {
                        postgres_seams::check_for_interrupts::call()?;
                        pa = chaikin_pa(&pa, preserve, true);
                    }
                    if pa.npoints() >= 4 {
                        rings.push(pa);
                    }
                }
                *r = rings;
                if r.is_empty() {
                    return Ok(None);
                }
            }
        }
        (Body::Coll(c), MULTILINETYPE | MULTIPOLYGONTYPE | COLLECTIONTYPE) => {
            if g.is_empty() {
                c.clear();
            } else {
                let mut parts = Vec::new();
                for s in c.drain(..) {
                    if let Some(x) = chaikin(&s, iterations, preserve)? {
                        parts.push(x);
                    }
                }
                *c = parts;
            }
        }
        (_, t) => {
            return Err(Box::new(PgError::error(format!(
                "lwgeom_chaikin: unsupported geometry type: {}",
                lwtype_name(t)
            ))))
        }
    }
    Ok(Some(out))
}

fn chaikin_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let typ = gser::get_type(&b).map_err(lwe)? as u8;
    if typ == POINTTYPE || typ == MULTIPOINTTYPE {
        return ret_varlena(fcinfo, &b);
    }
    let mut iterations = 1;
    if fcinfo.nargs > 1 && !fcinfo.argisnull(1) {
        iterations = fcinfo.arg_i32(1);
    }
    if !(1..=5).contains(&iterations) {
        return Err(Box::new(PgError::error(
            "Number of iterations must be between 1 and 5 : LWGEOM_ChaikinSmoothing",
        )));
    }
    let preserve = !(fcinfo.nargs > 2 && !fcinfo.argisnull(2)) || fcinfo.arg_bool(2);
    let (_, had, g) = arg_full(fcinfo, 0)?;
    match chaikin(&g, iterations, preserve)? {
        Some(out) => ret_modified(fcinfo, &out, had),
        None => Ok(ret_null(fcinfo)),
    }
}
gfn!(fc_chaikin, chaikin_fc);

// ---------------------------------------------------------------------------
// Área efectiva
// ---------------------------------------------------------------------------

struct Node {
    area: f64,
    treeindex: usize,
    prev: usize,
    next: usize,
}

struct Heap {
    key: Vec<usize>,
    used: usize,
}

impl Heap {
    fn down(&mut self, nodes: &mut [Node], parent: usize) {
        let mut parent = parent;
        loop {
            let left = parent * 2 + 1;
            let right = left + 1;
            let mut swap = parent;
            let (mut la, parea) = (0.0, nodes[self.key[parent]].area);
            if left < self.used {
                la = nodes[self.key[left]].area;
                if parea > la {
                    swap = left;
                }
            }
            if right < self.used {
                let ra = nodes[self.key[right]].area;
                if ra < parea && ra < la {
                    swap = right;
                }
            }
            if swap <= parent {
                return;
            }
            self.swap(nodes, parent, swap);
            parent = swap;
        }
    }

    fn swap(&mut self, nodes: &mut [Node], a: usize, b: usize) {
        self.key.swap(a, b);
        nodes[self.key[a]].treeindex = a;
        nodes[self.key[b]].treeindex = b;
    }

    fn update(&mut self, nodes: &mut [Node], idx: usize) {
        let parent = if idx == 0 { 0 } else { (idx - 1) / 2 };
        if nodes[self.key[idx]].area < nodes[self.key[parent]].area {
            let mut c = idx;
            let mut p = parent;
            while nodes[self.key[c]].area < nodes[self.key[p]].area {
                self.swap(nodes, p, c);
                c = p;
                p = if c == 0 { 0 } else { (c - 1) / 2 };
            }
        } else {
            self.down(nodes, idx);
        }
    }

    fn pop(&mut self, nodes: &mut [Node]) -> usize {
        let res = self.key[0];
        self.key[0] = self.key[self.used - 1];
        nodes[self.key[0]].treeindex = 0;
        self.used -= 1;
        self.down(nodes, 0);
        res
    }
}

fn triarea(p1: &[f64], p2: &[f64], p3: &[f64], is3d: bool) -> f64 {
    if !is3d {
        return (0.5 * ((p1[0] - p2[0]) * (p3[1] - p2[1]) - (p1[1] - p2[1]) * (p3[0] - p2[0]))).abs();
    }
    let (ax, bx) = (p1[0] - p2[0], p3[0] - p2[0]);
    let (ay, by) = (p1[1] - p2[1], p3[1] - p2[1]);
    let (az, bz) = (p1[2] - p2[2], p3[2] - p2[2]);
    let cx = ay * bz - az * by;
    let cy = az * bx - ax * bz;
    let cz = ax * by - ay * bx;
    (0.5 * (cx * cx + cy * cy + cz * cz).sqrt()).abs()
}

/// `ptarray_calc_areas` + `tune_areas`: área efectiva de cada punto.
fn calc_areas(pa: &PtArray, avoid: usize, set_area: bool, threshold: f64) -> PgResult<Vec<f64>> {
    let np = pa.npoints();
    let is3d = pa.z;
    let flt_max = f32::MAX as f64;
    let mut res = vec![flt_max; np];
    let mut nodes: Vec<Node> =
        (0..np).map(|i| Node { area: flt_max, treeindex: 0, prev: i.saturating_sub(1), next: i + 1 }).collect();
    nodes[0].next = 1;
    for i in 1..np - 1 {
        nodes[i].area = triarea(pa.point(i - 1), pa.point(i), pa.point(i + 1), is3d);
    }
    nodes[np - 1].next = np - 1;
    nodes[np - 1].prev = np - 2;

    let mut heap = Heap { key: (0..np).collect(), used: np };
    heap.key.sort_by(|&a, &b| nodes[a].area.partial_cmp(&nodes[b].area).unwrap_or(std::cmp::Ordering::Equal).then(a.cmp(&b)));
    for i in 0..np {
        nodes[heap.key[i]].treeindex = i;
    }

    let mut i = 0usize;
    loop {
        if i % 4096 == 0 {
            postgres_seams::check_for_interrupts::call()?;
        }
        let cur = heap.pop(&mut nodes);
        res[cur] = if i + avoid < np { nodes[cur].area } else { flt_max };

        let (before, after) = (nodes[cur].prev, nodes[cur].next);
        let mut p2 = before;
        let mut p3 = after;
        if before > 0 {
            let p1 = nodes[before].prev;
            let area = triarea(pa.point(p1), pa.point(p2), pa.point(p3), is3d);
            nodes[before].area = if area > res[cur] { area } else { res[cur] };
            let t = nodes[before].treeindex;
            heap.update(&mut nodes, t);
        }
        if after < np - 1 {
            let p1 = p2;
            p2 = p3;
            p3 = nodes[after].next;
            let area = triarea(pa.point(p1), pa.point(p2), pa.point(p3), is3d);
            nodes[after].area = if area > res[cur] { area } else { res[cur] };
            let t = nodes[after].treeindex;
            heap.update(&mut nodes, t);
        }
        nodes[before].next = nodes[cur].next;
        nodes[after].prev = nodes[cur].prev;
        i += 1;
        if (!set_area && res[cur] >= threshold) || nodes[0].next == np - 1 || heap.used == 0 {
            break;
        }
    }
    Ok(res)
}

/// `ptarray_set_effective_area`.
fn effective_pa(pa: &PtArray, avoid: usize, set_area: bool, threshold: f64) -> PgResult<PtArray> {
    let set_m = set_area || pa.m;
    let mut out = PtArray::new(pa.z, set_m);
    let np = pa.npoints();
    if np < 2 {
        return Err(Box::new(PgError::error("ptarray_calc_areas: not enough points provided")));
    }
    let res = calc_areas(pa, avoid, set_area, threshold)?;
    let xy = 2 + pa.z as usize;
    for (i, &area) in res.iter().enumerate() {
        if area >= threshold {
            let p = pa.point(i);
            out.pts.extend_from_slice(&p[..xy]);
            if set_m {
                out.pts.push(if set_area { area } else { p[xy] });
            }
        }
    }
    Ok(out)
}

/// `lwgeom_set_effective_area`. `None` = NULL.
fn effective(g: &Geom, set_area: bool, threshold: f64) -> PgResult<Option<Geom>> {
    let set_m = set_area || g.m;
    let mut out = g.clone();
    match (&mut out.body, g.typ) {
        (_, POINTTYPE | MULTIPOINTTYPE) => {}
        (Body::Pts(pa), LINETYPE) => {
            // Vacía o demasiado corta: copia (sin la M nueva).
            if pa.npoints() >= 3 {
                *pa = effective_pa(pa, 2, set_area, threshold)?;
                out.m = set_m;
            }
        }
        (Body::Rings(r), POLYGONTYPE) => {
            out.m = set_m;
            if g.is_empty() {
                r.clear();
            } else {
                let mut rings = Vec::new();
                let mut avoid = 4;
                for ring in r.iter() {
                    if ring.npoints() < 4 {
                        continue;
                    }
                    let pa = effective_pa(ring, avoid, set_area, threshold)?;
                    if pa.npoints() >= 4 {
                        rings.push(pa);
                    }
                    avoid = 0;
                }
                if rings.is_empty() || rings[0].npoints() < 1 {
                    return Ok(None);
                }
                *r = rings;
            }
        }
        (Body::Coll(c), MULTILINETYPE | MULTIPOLYGONTYPE | COLLECTIONTYPE) => {
            out.m = set_m;
            if g.is_empty() {
                c.clear();
            } else {
                let mut parts = Vec::new();
                for s in c.iter() {
                    if let Some(x) = effective(s, set_area, threshold)? {
                        parts.push(x);
                    }
                }
                // Una parte copiada sin la M nueva deja en C un resultado
                // corrupto; aquí se completa con M = 0.
                if set_m {
                    parts.iter_mut().for_each(pad_m);
                }
                *c = parts;
            }
        }
        (_, t) => {
            return Err(Box::new(PgError::error(format!(
                "lwgeom_simplify: unsupported geometry type: {}",
                lwtype_name(t)
            ))))
        }
    }
    Ok(Some(out))
}

fn pad_m(g: &mut Geom) {
    if !g.m {
        let z = g.z;
        super::affine::each_pa(g, &mut |pa| {
            let mut out = PtArray::new(z, true);
            for i in 0..pa.npoints() {
                out.pts.extend_from_slice(pa.point(i));
                out.pts.push(0.0);
            }
            *pa = out;
        });
    }
    set_m(g);
}

fn set_m(g: &mut Geom) {
    g.m = true;
    if let Body::Coll(c) = &mut g.body {
        c.iter_mut().for_each(set_m);
    }
}

fn effective_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let typ = gser::get_type(&b).map_err(lwe)? as u8;
    if typ == POINTTYPE || typ == MULTIPOINTTYPE {
        return ret_varlena(fcinfo, &b);
    }
    let mut area = 0.0;
    let mut set_area = 0;
    if fcinfo.nargs > 1 && !fcinfo.argisnull(1) {
        area = fcinfo.arg_f64(1);
    }
    if fcinfo.nargs > 2 && !fcinfo.argisnull(2) {
        set_area = fcinfo.arg_i32(2);
    }
    let (_, had, g) = arg_full(fcinfo, 0)?;
    match effective(&g, set_area != 0, area)? {
        Some(out) => ret_modified(fcinfo, &out, had),
        None => Ok(ret_null(fcinfo)),
    }
}
gfn!(fc_effective_area, effective_fc);

// ---------------------------------------------------------------------------
// ST_RemoveIrrelevantPointsForView
// ---------------------------------------------------------------------------

fn encode(v: f64, min: f64, max: f64) -> i32 {
    if v < min {
        1
    } else if v <= max {
        2
    } else {
        4
    }
}

struct View {
    xmin: f64,
    ymin: f64,
    xmax: f64,
    ymax: f64,
}

/// `encodeToBitsStraight`.
fn encode_straight(xa: f64, ya: f64, xb: f64, yb: f64, v: &View, pos: i32) -> i32 {
    let (c, d, lo, hi) = if pos == 1 || pos == 2 {
        if ya == yb {
            return 0;
        }
        let y = if pos == 2 { v.ymax } else { v.ymin };
        if (ya < y && yb < y) || (ya > y && yb > y) {
            return 0;
        }
        let (dx, dy) = (xb - xa, yb - ya);
        let (mut d, mut c) = (dy, dx * (y - ya));
        if dy < 0.0 {
            d = -d;
            c = -c;
        }
        (c, d, v.xmin - xa, v.xmax - xa)
    } else {
        if xa == xb {
            return 0;
        }
        let x = if pos == 4 { v.xmax } else { v.xmin };
        if (xa < x && xb < x) || (xa > x && xb > x) {
            return 0;
        }
        let (dx, dy) = (xb - xa, yb - ya);
        let (mut d, mut c) = (dx, dy * (x - xa));
        if dx < 0.0 {
            d = -d;
            c = -c;
        }
        (c, d, v.ymin - ya, v.ymax - ya)
    };
    if c < d * lo {
        1
    } else if c < d * hi {
        2
    } else {
        4
    }
}

/// `removePoints`: opera sobre el mismo arreglo, como C.
fn remove_points(pa: &mut PtArray, v: &View, closed: bool, cartesian: bool) {
    let n = pa.ndims();
    let mut np = pa.npoints();
    let minpoints = if closed { 4 } else { 2 };
    if np < minpoints {
        pa.pts.clear();
        return;
    }
    let get = |pa: &PtArray, i: usize| (pa.pts[i * n], pa.pts[i * n + 1]);
    let (mut xx0, mut yy0);
    if closed {
        if get(pa, 0) != get(pa, np - 1) {
            return;
        }
        np -= 1;
        (xx0, yy0) = get(pa, np - 1);
    } else {
        (xx0, yy0) = get(pa, 0);
    }
    let mut vx0 = encode(xx0, v.xmin, v.xmax);
    let mut vy0 = encode(yy0, v.ymin, v.ymax);
    let (mut w, mut vxall, mut vyall, mut inside_all) = (0usize, 0, 0, false);
    for i in 0..np {
        let (xx, yy) = get(pa, i);
        let vx = encode(xx, v.xmin, v.xmax);
        let vy = encode(yy, v.ymin, v.ymax);
        let mut next = i + 1;
        if next == np {
            next = if closed { 0 } else { i };
        }
        let (xx1, yy1) = get(pa, next);
        let vx1 = encode(xx1, v.xmin, v.xmax);
        let vy1 = encode(yy1, v.ymin, v.ymax);

        let same_x = vx == vx1 && vx == vx0;
        let same_y = vy == vy1 && vy == vy0;
        let same = same_x && same_y;
        let (inside_x, inside_y) = (vx == 2, vy == 2);
        let inside = inside_x && inside_y;
        let mut skip = same && !inside;
        skip |= same_x && !inside_x;
        skip |= same_y && !inside_y;

        if cartesian && !skip && !same && !inside && (vx0 | vy0) != 2 && (vx1 | vy1) != 2 {
            let (mut vvx, mut vvy) = (0, 0);
            for j in 0..2 {
                vvx |= encode_straight(xx0, yy0, xx, yy, v, j + 1);
                vvx |= encode_straight(xx, yy, xx1, yy1, v, j + 1);
                vvx |= encode_straight(xx0, yy0, xx1, yy1, v, j + 1);
                if vvx & 2 != 0 {
                    break;
                }
                vvy |= encode_straight(xx0, yy0, xx, yy, v, j + 3);
                vvy |= encode_straight(xx, yy, xx1, yy1, v, j + 3);
                vvy |= encode_straight(xx0, yy0, xx1, yy1, v, j + 3);
                if vvy & 2 != 0 {
                    break;
                }
            }
            if (vvx | vvy) & 2 == 0 {
                skip |= vvx == 1;
                skip |= vvx == 4;
                skip |= vvy == 1;
                skip |= vvy == 4;
            }
        }
        if skip {
            continue;
        }
        pa.pts.copy_within(i * n..(i + 1) * n, w * n);
        w += 1;
        vx0 = vx;
        vy0 = vy;
        xx0 = xx;
        yy0 = yy;
        vxall |= vx;
        vyall |= vy;
        inside_all |= inside;
    }
    if closed && w > 0 {
        pa.pts.copy_within(0..n, w * n);
        w += 1;
    }
    let mut clear = w < minpoints;
    clear |= vxall == 1;
    clear |= vxall == 4;
    clear |= vyall == 1;
    clear |= vyall == 4;
    if cartesian && !clear && !inside_all {
        let seg = |pa: &PtArray, r: usize| (get(pa, r), get(pa, r + 1));
        let cutting = (0..w.saturating_sub(1)).any(|r| {
            let ((xa, ya), (xb, yb)) = seg(pa, r);
            (1..=4).any(|j| encode_straight(xa, ya, xb, yb, v, j) == 2)
        });
        if !cutting && closed {
            let crossings = (0..w.saturating_sub(1))
                .filter(|&r| {
                    let ((xa, ya), (xb, yb)) = seg(pa, r);
                    encode_straight(xa, ya, xb, yb, v, 1) == 1
                })
                .count();
            clear |= crossings % 2 == 0;
        }
    }
    if clear {
        w = 0;
    }
    pa.pts.truncate(w * n);
}

/// Aplica `f` a cada anillo y descarta los que quedan vacíos (todos, si cae el
/// exterior). Devuelve si queda algo.
fn filter_rings(r: &mut Vec<PtArray>, f: &mut impl FnMut(&mut PtArray, bool)) -> bool {
    let mut out = Vec::new();
    for (i, mut ring) in r.drain(..).enumerate() {
        f(&mut ring, true);
        if ring.npoints() > 0 {
            out.push(ring);
        } else if i == 0 {
            break;
        }
    }
    *r = out;
    !r.is_empty()
}

/// Recorre líneas y anillos de (multi)líneas y (multi)polígonos.
fn filter_parts(g: &mut Geom, f: &mut impl FnMut(&mut PtArray, bool)) {
    let typ = g.typ;
    match &mut g.body {
        Body::Pts(p) if typ == LINETYPE => f(p, false),
        Body::Rings(r) => {
            filter_rings(r, f);
        }
        Body::Coll(c) if typ == MULTILINETYPE => c.retain_mut(|s| match &mut s.body {
            Body::Pts(p) => {
                f(p, false);
                p.npoints() > 0
            }
            _ => true,
        }),
        Body::Coll(c) if typ == MULTIPOLYGONTYPE => c.retain_mut(|s| match &mut s.body {
            Body::Rings(r) => filter_rings(r, f),
            _ => true,
        }),
        _ => {}
    }
}

fn line_or_polygon(b: &[u8]) -> PgResult<bool> {
    let t = gser::get_type(b).map_err(lwe)? as u8;
    Ok(matches!(t, POLYGONTYPE | MULTIPOLYGONTYPE | LINETYPE | MULTILINETYPE))
}

fn remove_irrelevant(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    if fcinfo.argisnull(0) {
        return Ok(ret_null(fcinfo));
    }
    let b = arg_bytes(fcinfo, 0)?;
    if fcinfo.argisnull(1) {
        return ret_varlena(fcinfo, &b);
    }
    let cartesian = fcinfo.nargs > 2 && !fcinfo.argisnull(2) && fcinfo.arg_bool(2);
    if !line_or_polygon(&b)? {
        return ret_varlena(fcinfo, &b);
    }
    let bx = crate::boxes::arg_box2d(fcinfo, 1);
    let mut g = gser::deserialize(&b).map_err(lwe)?;
    let gb = match gser::read_float_box(&b).map_err(lwe)? {
        Some(f) => Some((f[0] as f64, f[1] as f64, f[2] as f64, f[3] as f64)),
        None => calc_gbox(&g).map(|x| (x.xmin, x.xmax, x.ymin, x.ymax)),
    };
    let Some((xmin, xmax, ymin, ymax)) = gb else {
        return ret_varlena(fcinfo, &b);
    };
    if bx.xmin <= xmin && bx.ymin <= ymin && bx.xmax >= xmax && bx.ymax >= ymax {
        return ret_varlena(fcinfo, &b);
    }
    let view = View { xmin: bx.xmin, ymin: bx.ymin, xmax: bx.xmax, ymax: bx.ymax };
    filter_parts(&mut g, &mut |pa, closed| remove_points(pa, &view, closed, cartesian));
    ret_modified(fcinfo, &g, true)
}
gfn!(fc_remove_irrelevant, remove_irrelevant);

// ---------------------------------------------------------------------------
// ST_RemoveSmallParts
// ---------------------------------------------------------------------------

fn remove_small(pa: &mut PtArray, mindx: f64, mindy: f64) {
    let (mut xmin, mut ymin, mut xmax, mut ymax) = (0.0, 0.0, 0.0, 0.0);
    for r in 0..pa.npoints() {
        let (x, y) = (pa.point(r)[0], pa.point(r)[1]);
        if mindx > 0.0 {
            if r == 0 || xmin > x {
                xmin = x;
            }
            if r == 0 || xmax < x {
                xmax = x;
            }
        }
        if mindy > 0.0 {
            if r == 0 || ymin > y {
                ymin = y;
            }
            if r == 0 || ymax < y {
                ymax = y;
            }
        }
    }
    if (mindx > 0.0 && xmax - xmin < mindx) || (mindy > 0.0 && ymax - ymin < mindy) {
        pa.pts.clear();
    }
}

fn remove_small_parts(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    if fcinfo.argisnull(0) {
        return Ok(ret_null(fcinfo));
    }
    let b = arg_bytes(fcinfo, 0)?;
    if fcinfo.nargs != 3 || fcinfo.argisnull(1) || fcinfo.argisnull(2) {
        return ret_varlena(fcinfo, &b);
    }
    let (mindx, mindy) = (fcinfo.arg_f64(1), fcinfo.arg_f64(2));
    if (mindx <= 0.0 && mindy <= 0.0) || !line_or_polygon(&b)? {
        return ret_varlena(fcinfo, &b);
    }
    let mut g = gser::deserialize(&b).map_err(lwe)?;
    filter_parts(&mut g, &mut |pa, _| remove_small(pa, mindx, mindy));
    ret_modified(fcinfo, &g, true)
}
gfn!(fc_remove_small, remove_small_parts);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "LWGEOM_ChaikinSmoothing" => fc_chaikin,
        "LWGEOM_SetEffectiveArea" => fc_effective_area,
        "ST_RemoveIrrelevantPointsForView" => fc_remove_irrelevant,
        "ST_RemoveSmallParts" => fc_remove_small,
        _ => return None,
    })
}
