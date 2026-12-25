//! ST_Angle, ST_PointInsideCircle, ST_Project (geometry), ST_LineExtend,
//! ST_MinimumBoundingRadius, ST_GeometricMedian y ST_BoundingDiagonal
//! (`lwgeom_functions_basic.c`, `lwgeom_functions_analytic.c`,
//! `lwboundingcircle.c`, `lwgeom_median.c`).

use std::f64::consts::{FRAC_PI_2, PI};

use datum::Datum;
use types_error::PgResult;
use types_fmgr::{FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};

use crate::fcutil::gfn;
use crate::lrs::{self, P4};
use crate::lrs_fc::pgerr;
use crate::lw::*;
use crate::{arg_bytes, arg_geom, gser, lwe, ret_geom, ret_null};

fn pa_of(g: &Geom) -> Option<&PtArray> {
    match &g.body {
        Body::Pts(p) => Some(p),
        _ => None,
    }
}

fn point_pa(g: &Geom) -> Option<&PtArray> {
    pa_of(g).filter(|_| g.typ == POINTTYPE)
}

fn line_pa(g: &Geom) -> Option<&PtArray> {
    pa_of(g).filter(|_| g.typ == LINETYPE)
}

fn make_point(srid: i32, z: bool, m: bool, p: &P4) -> Geom {
    let mut pa = PtArray::new(z, m);
    lrs::push(&mut pa, p);
    lrs::pts_geom(POINTTYPE, srid, pa)
}

/// `distance2d_pt_pt` de C (usa `hypot`).
fn dist2d(ax: f64, ay: f64, bx: f64, by: f64) -> f64 {
    (bx - ax).hypot(by - ay)
}

/// `azimuth_pt_pt`.
fn azimuth(a: (f64, f64), b: (f64, f64)) -> Option<f64> {
    if a.0 == b.0 && a.1 == b.1 {
        return None;
    }
    Some((2.0 * PI + PI / 2.0 - (b.1 - a.1).atan2(b.0 - a.0)) % (2.0 * PI))
}

fn angle(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let mut n = fcinfo.nargs();
    let mut args = Vec::with_capacity(n);
    for i in 0..n {
        args.push(arg_bytes(fcinfo, i)?);
    }
    let mut srid0 = 0;
    let mut i = 0;
    while i < n {
        if gser::is_empty(&args[i]).map_err(lwe)? {
            if i == 3 {
                n = 3;
            } else {
                return Err(pgerr("Empty geometry"));
            }
        } else {
            if gser::get_type(&args[i]).map_err(lwe)? as u8 != POINTTYPE {
                return Err(pgerr("Argument must be POINT geometries"));
            }
            let srid = gser::get_srid_from_bytes(&args[i]);
            if i == 0 {
                srid0 = srid;
            }
            if srid != srid0 {
                return Err(pgerr("Operation on mixed SRID geometries"));
            }
        }
        i += 1;
    }
    let mut pts = [(0.0, 0.0); 4];
    for (i, b) in args.iter().take(n).enumerate() {
        let g = gser::deserialize(b).map_err(lwe)?;
        let p = point_pa(&g).map(|pa| lrs::p4(pa, 0)).unwrap_or_default();
        pts[i] = (p.x, p.y);
    }
    let (b1, b2) = if n == 3 { ((pts[0], pts[1]), (pts[2], pts[1])) } else { ((pts[0], pts[1]), (pts[2], pts[3])) };
    let (Some(az1), Some(az2)) = (azimuth(b1.0, b1.1), azimuth(b2.0, b2.1)) else {
        return Ok(ret_null(fcinfo));
    };
    let mut r = az2 - az1;
    r += (r < 0.0) as i32 as f64 * 2.0 * PI;
    Ok(Datum::from_f64(r))
}
gfn!(fc_angle, angle);

fn inside_circle(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    let (cx, cy, rad) = (fcinfo.arg_f64(1), fcinfo.arg_f64(2), fcinfo.arg_f64(3));
    let Some(pa) = point_pa(&g).filter(|p| p.npoints() > 0) else { return Ok(ret_null(fcinfo)) };
    let p = lrs::p4(pa, 0);
    Ok(Datum::from_bool(dist2d(p.x, p.y, cx, cy) < rad))
}
gfn!(fc_inside_circle, inside_circle);

/// `project_pt`.
fn project_pt(p: (f64, f64), distance: f64, mut azimuth: f64) -> (f64, f64) {
    let two_pi = 2.0 * PI;
    // `int orbits = floor()`: como la conversión de arm64 (satura, NaN -> 0).
    let orbits = (azimuth / two_pi).floor() as i32;
    azimuth -= two_pi * orbits as f64;
    let mut slope = two_pi - azimuth + FRAC_PI_2;
    if slope > 0.0 && slope > two_pi {
        slope -= two_pi;
    }
    if slope < 0.0 && slope < -two_pi {
        slope += two_pi;
    }
    (p.0 + slope.cos() * distance, p.1 + slope.sin() * distance)
}

/// `project_pt_pt`: prolonga A→B más allá de B.
fn project_pt_pt(a: &P4, b: &P4, distance: f64) -> P4 {
    let prop = distance / dist2d(a.x, a.y, b.x, b.y);
    let mut r = P4 { x: b.x + (b.x - a.x) * prop, y: b.y + (b.y - a.y) * prop, z: 0.0, m: 0.0 };
    let dz = (b.z - a.z) * prop;
    let dm = (b.m - a.m) * prop;
    if dz.is_finite() {
        r.z = b.z + dz;
    }
    if dm.is_finite() {
        r.m = b.m + dm;
    }
    r
}

fn project_direction(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    let distance = fcinfo.arg_f64(1);
    let az = fcinfo.arg_f64(2);
    let Some(pa) = point_pa(&g) else { return Err(pgerr("Argument must be POINT geometry")) };
    if pa.npoints() == 0 {
        return Ok(ret_null(fcinfo));
    }
    let mut p = lrs::p4(pa, 0);
    (p.x, p.y) = project_pt((p.x, p.y), distance, az);
    ret_geom(fcinfo, &make_point(g.srid, g.z, g.m, &p))
}
gfn!(fc_project_direction, project_direction);

fn project_geometry(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b2 = arg_bytes(fcinfo, 1)?;
    let g1 = arg_geom(fcinfo, 0)?;
    let g2 = gser::deserialize(&b2).map_err(lwe)?;
    let distance = fcinfo.arg_f64(2);
    let (Some(a), Some(b)) = (point_pa(&g1), point_pa(&g2)) else {
        return Err(pgerr("Arguments must be POINT geometries"));
    };
    if a.npoints() == 0 || b.npoints() == 0 {
        return Ok(ret_null(fcinfo));
    }
    let (pa, pb) = (lrs::p4(a, 0), lrs::p4(b, 0));
    // `ptarray_same2d`: exige las mismas dimensiones y compara bytes de XY.
    if a.z == b.z && a.m == b.m && pa.x.to_bits() == pb.x.to_bits() && pa.y.to_bits() == pb.y.to_bits() {
        return crate::ret_varlena(fcinfo, &b2);
    }
    let r = project_pt_pt(&pa, &pb, distance);
    ret_geom(fcinfo, &make_point(g1.srid, g1.z, g1.m, &r))
}
gfn!(fc_project_geometry, project_geometry);

fn line_extend(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let bytes = arg_bytes(fcinfo, 0)?;
    let forward = fcinfo.arg_f64(1);
    let backward = fcinfo.arg_f64(2);
    let g = gser::deserialize(&bytes).map_err(lwe)?;
    let Some(pa) = line_pa(&g) else { return Err(pgerr("Argument must be LINESTRING geometry")) };
    let np = pa.npoints();
    if np == 0 {
        return Ok(ret_null(fcinfo));
    }
    if crate::measures::ptarray_length_2d(pa) <= 0.0 {
        return crate::ret_varlena(fcinfo, &bytes);
    }
    if forward < 0.0 || backward < 0.0 {
        return Err(pgerr("lwline_extend: distances must be non-negative"));
    }
    let distinct = "lwline_extend: line must have at least two distinct points";
    let mut start = None;
    if backward > 0.0 {
        let p00 = lrs::p4(pa, 0);
        let mut i = 1;
        let mut p01 = lrs::p4(pa, i);
        while p00 == p01 {
            if i == np - 1 {
                return Err(pgerr(distinct));
            }
            i += 1;
            p01 = lrs::p4(pa, i);
        }
        start = Some(project_pt_pt(&p01, &p00, backward));
    }
    let mut end = None;
    if forward > 0.0 {
        let p10 = lrs::p4(pa, np - 1);
        let mut i = np - 2;
        let mut p11 = lrs::p4(pa, i);
        while p10 == p11 {
            if i == 0 {
                return Err(pgerr(distinct));
            }
            i -= 1;
            p11 = lrs::p4(pa, i);
        }
        end = Some(project_pt_pt(&p11, &p10, forward));
    }
    let mut out = PtArray::new(pa.z, pa.m);
    if let Some(p) = &start {
        lrs::push(&mut out, p);
    }
    // `ptarray_append_ptarray`: no repite el vértice de unión (XY).
    let mut skip = 0;
    if out.npoints() > 0 {
        let (l, f) = (lrs::p4(&out, out.npoints() - 1), lrs::p4(pa, 0));
        if l.x == f.x && l.y == f.y {
            skip = 1;
        }
    }
    for i in skip..np {
        lrs::push(&mut out, &lrs::p4(pa, i));
    }
    if let Some(p) = &end {
        lrs::push(&mut out, p);
    }
    ret_geom(fcinfo, &lrs::pts_geom(LINETYPE, g.srid, out))
}
gfn!(fc_line_extend, line_extend);

// ---------------------------------------------------------------- bounding diagonal

/// Caja XYZM. `rounded`: la de `gserialized_get_gbox_p` (floats).
pub(crate) fn full_box(bytes: &[u8], g: &Geom, rounded: bool) -> PgResult<Option<(P4, P4)>> {
    if rounded {
        if let Some(f) = gser::read_float_box(bytes).map_err(lwe)? {
            let f: Vec<f64> = f.into_iter().map(f64::from).collect();
            let mut lo = P4 { x: f[0], y: f[2], z: 0.0, m: 0.0 };
            let mut hi = P4 { x: f[1], y: f[3], z: 0.0, m: 0.0 };
            let mut k = 4;
            if g.z {
                (lo.z, hi.z) = (f[k], f[k + 1]);
                k += 2;
            }
            if g.m {
                (lo.m, hi.m) = (f[k], f[k + 1]);
            }
            return Ok(Some((lo, hi)));
        }
    }
    let Some(b) = calc_gbox(g) else { return Ok(None) };
    let mut lo = P4 { x: b.xmin, y: b.ymin, z: b.zmin, m: b.mmin };
    let mut hi = P4 { x: b.xmax, y: b.ymax, z: b.zmax, m: b.mmax };
    if rounded {
        let dn = |v: f64| next_float_down(v) as f64;
        let up = |v: f64| next_float_up(v) as f64;
        lo = P4 { x: dn(lo.x), y: dn(lo.y), z: dn(lo.z), m: dn(lo.m) };
        hi = P4 { x: up(hi.x), y: up(hi.y), z: up(hi.z), m: up(hi.m) };
    }
    Ok(Some((lo, hi)))
}

fn bounding_diagonal(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let bytes = arg_bytes(fcinfo, 0)?;
    let fits = fcinfo.arg_bool(1);
    let g = gser::deserialize(&bytes).map_err(lwe)?;
    let b = full_box(&bytes, &g, !fits)?;
    let r = match b {
        None if !fits => Geom::empty(LINETYPE, g.srid, g.z, g.m),
        b => {
            let (lo, hi) = b.unwrap_or_default();
            let mut pa = PtArray::new(g.z, g.m);
            lrs::push(&mut pa, &lo);
            lrs::push(&mut pa, &hi);
            lrs::pts_geom(LINETYPE, g.srid, pa)
        }
    };
    ret_geom(fcinfo, &r)
}
gfn!(fc_bounding_diagonal, bounding_diagonal);

// ---------------------------------------------------------------- minimum bounding circle

type P2 = (f64, f64);

#[derive(Clone, Copy, Default)]
struct Circle {
    center: P2,
    radius: f64,
}

fn d(a: P2, b: P2) -> f64 {
    dist2d(a.0, a.1, b.0, b.1)
}

fn fmax(a: f64, b: f64) -> f64 {
    if a > b {
        a
    } else {
        b
    }
}

fn circle_from_support(s: &[P2], mbc: &mut Circle) {
    match *s {
        [] => {}
        [a] => *mbc = Circle { center: a, radius: 0.0 },
        [a, b] => {
            let c = (0.5 * (a.0 + b.0), 0.5 * (a.1 + b.1));
            *mbc = Circle { center: c, radius: fmax(d(c, a), d(c, b)) };
        }
        [a, b, c, ..] => {
            let (cx, cy) = c;
            let (ax, ay) = (a.0 - cx, a.1 - cy);
            let (bx, by) = (b.0 - cx, b.1 - cy);
            let det = |m00: f64, m01: f64, m10: f64, m11: f64| m00 * m11 - m01 * m10;
            let denom = 2.0 * det(ax, ay, bx, by);
            let numx = det(ay, ax * ax + ay * ay, by, bx * bx + by * by);
            let numy = det(ax, ax * ax + ay * ay, bx, bx * bx + by * by);
            let ctr = (cx - numx / denom, cy + numy / denom);
            *mbc = Circle { center: ctr, radius: fmax(fmax(d(ctr, a), d(ctr, b)), d(ctr, c)) };
        }
    }
}

/// `calculate_mbc` (Welzl; la recursión tiene como mucho 4 niveles).
fn calculate_mbc(points: &[P2], support: &[P2], mbc: &mut Circle) -> PgResult<()> {
    circle_from_support(support, mbc);
    if support.len() == 3 {
        return Ok(());
    }
    for (i, &p) in points.iter().enumerate() {
        crate::measures3d::check_interrupts()?;
        if d(p, mbc.center) - mbc.radius > f64::EPSILON {
            let mut next = support.to_vec();
            next.push(p);
            calculate_mbc(&points[..i], &next, mbc)?;
        }
    }
    Ok(())
}

/// Vértices XY en el orden de `lwpointiterator`.
fn vertices(g: &Geom, out: &mut Vec<P2>) -> PgResult<()> {
    if g.is_empty() {
        return Ok(());
    }
    let mut add = |pa: &PtArray| {
        for i in 0..pa.npoints() {
            let p = pa.point(i);
            out.push((p[0], p[1]));
        }
    };
    match &g.body {
        Body::Pts(pa) => add(pa),
        Body::Rings(r) => r.iter().for_each(add),
        Body::Coll(c) => {
            for s in c {
                vertices(s, out)?;
            }
        }
    }
    Ok(())
}

/// `lwpoly_construct_circle` con el anillo exterior al círculo.
fn construct_circle(srid: i32, c: P2, mut radius: f64, segs_per_quarter: u32) -> PgResult<Geom> {
    let segments = 4u32.wrapping_mul(segs_per_quarter);
    if segs_per_quarter == 0 {
        return Err(pgerr("Need at least one segment per quarter-circle."));
    }
    if radius < 0.0 {
        return Err(pgerr("Radius must be positive."));
    }
    if (segments as u64 + 1) * 16 > 0x3fff_ffff {
        return Err(pgerr("invalid memory alloc request size"));
    }
    let theta = 2.0 * PI / segments as f64;
    let t = (theta / 2.0).tan();
    radius *= (1.0 + t * t).sqrt();
    let mut pa = PtArray::new(false, false);
    for i in 0..=segments {
        if i % 4096 == 0 {
            crate::measures3d::check_interrupts()?;
        }
        let a = i as f64 * theta;
        pa.pts.push(c.0 + radius * a.sin());
        pa.pts.push(c.1 + radius * a.cos());
    }
    Ok(Geom { typ: POLYGONTYPE, srid, z: false, m: false, body: Body::Rings(vec![pa]) })
}

/// `ST_MinimumBoundingCircle(geom, segs_per_quarter)`.
fn bounding_circle(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    let segs = fcinfo.arg_i32(1);
    let out = if g.is_empty() {
        Geom::empty(POINTTYPE, g.srid, false, false)
    } else {
        let mut pts = Vec::new();
        vertices(&g, &mut pts)?;
        let mut mbc = Circle::default();
        calculate_mbc(&pts, &[], &mut mbc)?;
        if mbc.radius == 0.0 {
            Geom::point2d(g.srid, mbc.center.0, mbc.center.1)
        } else {
            construct_circle(g.srid, mbc.center, mbc.radius, segs as u32)?
        }
    };
    ret_geom(fcinfo, &out)
}
gfn!(fc_bounding_circle, bounding_circle);

fn bounding_radius(flinfo: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    let mut mbc = Circle::default();
    let center = if g.is_empty() {
        Geom::empty(POINTTYPE, g.srid, false, false)
    } else {
        let mut pts = Vec::new();
        vertices(&g, &mut pts)?;
        calculate_mbc(&pts, &[], &mut mbc)?;
        Geom::point2d(g.srid, mbc.center.0, mbc.center.1)
    };
    let flinfo = flinfo.ok_or_else(|| pgerr("ST_MinimumBoundingRadius: FmgrInfo required"))?;
    let expected_desc = fcinfo.rsinfo_mut().and_then(|rsi| rsi.expectedDesc);
    // SAFETY: expectedDesc lo arma el ejecutor y vive durante la llamada.
    let expected =
        expected_desc.map(|p| unsafe { p.cast::<::types_tuple::TupleDescData<'_>>().as_ref() });
    let mcx = fcinfo.result_mcx();
    let resolved = ::funcapi::get_call_result_type(mcx, flinfo, expected)?;
    if resolved.class != ::funcapi::TypeFuncClass::Composite {
        return Err(pgerr("return type must be a row type"));
    }
    let mut desc = resolved.result_tuple_desc.expect("composite result carries a tupdesc");
    if desc.tdtypeid == types_core::RECORDOID && desc.tdtypmod < 0 {
        ::typcache_seams::assign_record_type_typmod::call(&mut desc)?;
    }
    let payload = gser::serialize(&center).map_err(lwe)?;
    let mut img = Vec::with_capacity(4 + payload.len());
    img.extend_from_slice(&datum::varlena::set_varsize_4b(4 + payload.len()));
    img.extend_from_slice(&payload);
    let c = types_fmgr::byref_result(mcx, &img)?;
    let tuple =
        heaptuple::heap_form_tuple(mcx, &desc, &[c, Datum::from_f64(mbc.radius)], &[false, false])?;
    types_fmgr::byref_result(mcx, &tuple.image())
}

fn fc_bounding_radius(flinfo: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    take_notices();
    let r = bounding_radius(flinfo, fcinfo);
    crate::flush_notices();
    r
}

// ---------------------------------------------------------------- geometric median

#[derive(Clone, Copy, Default)]
struct P3 {
    x: f64,
    y: f64,
    z: f64,
}

/// `calc_weighted_distances_3d` (`distance3d_pt_pt(curr, p)`).
fn weighted_distances(curr: &P3, points: &[P4], distances: &mut [f64]) -> f64 {
    let mut weight = 0.0;
    for (p, out) in points.iter().zip(distances.iter_mut()) {
        let (hside, vside, zside) = (p.x - curr.x, p.y - curr.y, p.z - curr.z);
        let dist = (hside * hside + vside * vside + zside * zside).sqrt();
        *out = dist / p.m;
        weight += dist * p.m;
    }
    weight
}

fn iterate_4d(curr: &mut P3, points: &[P4], max_iter: u32, tol: f64) -> PgResult<u32> {
    let mut distances = vec![0.0; points.len()];
    let mut sum_curr = weighted_distances(curr, points, &mut distances);
    let mut hit = false;
    let mut iter = 0;
    while iter < max_iter {
        crate::measures3d::check_interrupts()?;
        let mut next = P3::default();
        let mut denom = 0.0;
        for (p, &dist) in points.iter().zip(&distances) {
            if dist > f64::EPSILON {
                next.x += p.x / dist;
                next.y += p.y / dist;
                next.z += p.z / dist;
                denom += 1.0 / dist;
            } else {
                hit = true;
            }
        }
        if denom < f64::EPSILON {
            break;
        }
        next.x /= denom;
        next.y /= denom;
        next.z /= denom;
        if hit {
            let (mut dx, mut dy, mut dz) = (0.0, 0.0, 0.0);
            hit = false;
            for (p, &dist) in points.iter().zip(&distances) {
                if dist > f64::EPSILON {
                    dx += (p.x - curr.x) / dist;
                    dy += (p.y - curr.y) / dist;
                    dz += (p.z - curr.z) / dist;
                }
            }
            let d_sqr = f64::sqrt(dx * dx + dy * dy + dz * dz);
            if d_sqr > f64::EPSILON {
                let r_inv = fmax(0.0, 1.0 / d_sqr);
                next.x = (1.0 - r_inv) * next.x + r_inv * curr.x;
                next.y = (1.0 - r_inv) * next.y + r_inv * curr.y;
                next.z = (1.0 - r_inv) * next.z + r_inv * curr.z;
            }
        }
        let sum_next = weighted_distances(&next, points, &mut distances);
        if sum_curr - sum_next < tol {
            break;
        }
        *curr = next;
        sum_curr = sum_next;
        iter += 1;
    }
    Ok(iter)
}

/// `lwmpoint_median`.
fn mpoint_median(g: &Geom, tol: f64, max_iter: u32, fail: bool) -> PgResult<Geom> {
    let Body::Coll(subs) = &g.body else { return Err(pgerr("unexpected geometry body")) };
    let mut points = Vec::new();
    let mut input_empty = true;
    for (index, s) in subs.iter().enumerate() {
        if s.is_empty() {
            continue;
        }
        input_empty = false;
        let Some(pa) = pa_of(s) else { continue };
        let mut p = lrs::p4(pa, 0);
        if g.m {
            if p.m < 0.0 {
                return Err(pgerr(format!(
                    "Geometric median input contains points with negative weights (POINT({} {} {} {}), number {} of {} in input). Implementation can't guarantee global minimum convergence.",
                    fmt_g6(p.x),
                    fmt_g6(p.y),
                    fmt_g6(p.z),
                    fmt_g6(p.m),
                    index,
                    subs.len()
                )));
            }
            if p.m > f64::EPSILON {
                points.push(p);
            }
        } else {
            p.m = 1.0;
            points.push(p);
        }
    }
    if points.is_empty() {
        if input_empty {
            return Ok(Geom::empty(POINTTYPE, g.srid, false, false));
        }
        return Err(pgerr("Median failed to find non-empty input points with positive weight."));
    }
    let mut median = P3::default();
    let mut mass = 0.0;
    for p in &points {
        median.x += p.x * p.m;
        median.y += p.y * p.m;
        median.z += p.z * p.m;
        mass += p.m;
    }
    median.x /= mass;
    median.y /= mass;
    median.z /= mass;
    let i = iterate_4d(&mut median, &points, max_iter, tol)?;
    if fail && i >= max_iter {
        return Err(pgerr(format!(
            "Median failed to converge within {} after {} iterations.",
            fmt_g6(tol),
            max_iter as i32
        )));
    }
    let p = P4 { x: median.x, y: median.y, z: median.z, m: 0.0 };
    Ok(make_point(g.srid, g.z, false, &p))
}

/// `%g` de C.
fn fmt_g6(v: f64) -> String {
    crate::geography::ops::fmt_g(v)
}

fn geometric_median(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    if fcinfo.argisnull(0) {
        return Ok(ret_null(fcinfo));
    }
    let from_box = fcinfo.argisnull(1);
    let mut tolerance = 1e-8;
    if !from_box {
        tolerance = fcinfo.arg_f64(1);
        if tolerance < 0.0 {
            return Err(pgerr("Tolerance must be positive."));
        }
    }
    let max_iter = if fcinfo.argisnull(2) { -1 } else { fcinfo.arg_i32(2) };
    let fail = !fcinfo.argisnull(3) && fcinfo.arg_bool(3);
    if max_iter < 0 {
        return Err(pgerr("Maximum iterations must be positive."));
    }
    let bytes = arg_bytes(fcinfo, 0)?;
    let g = gser::deserialize(&bytes).map_err(lwe)?;
    if from_box {
        // `lwgeom_get_bbox`: la caja guardada (floats) o la calculada.
        let stored = gser::read_float_box(&bytes).map_err(lwe)?.is_some();
        if let Some((lo, hi)) = full_box(&bytes, &g, stored)? {
            let fmin = |a: f64, b: f64| if a < b { a } else { b };
            let mut min_dim = fmin(hi.x - lo.x, hi.y - lo.y);
            if g.z {
                min_dim = fmin(min_dim, hi.z - lo.z);
            }
            tolerance = fmax(1e-8, 1e-6 * min_dim);
        }
    }
    match g.typ {
        POINTTYPE => ret_geom(fcinfo, &g),
        MULTIPOINTTYPE => {
            let r = mpoint_median(&g, tolerance, max_iter as u32, fail)?;
            ret_geom(fcinfo, &r)
        }
        t => Err(pgerr(format!("lwgeom_median: Unsupported geometry type: {}", lwtype_name(t)))),
    }
}
gfn!(fc_geometric_median, geometric_median);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "LWGEOM_angle" => fc_angle,
        "LWGEOM_inside_circle_point" => fc_inside_circle,
        "ST_MinimumBoundingCircle" => fc_bounding_circle,
        "geometry_project_direction" => fc_project_direction,
        "geometry_project_geometry" => fc_project_geometry,
        "geometry_line_extend" => fc_line_extend,
        "ST_BoundingDiagonal" => fc_bounding_diagonal,
        "ST_MinimumBoundingRadius" => fc_bounding_radius,
        "ST_GeometricMedian" => fc_geometric_median,
        _ => return None,
    })
}
