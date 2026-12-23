//! Portado de lwgeodetic.c / lwspheroid.c / lwgeodetic_tree.c: operaciones
//! geodésicas sobre el modelo `Geom`.
#![allow(dead_code)]

use super::geodesic::{GeodPolygon, Geodesic};
use super::geodetic::*;
use crate::lw::*;
use std::f64::consts::PI;

pub const WGS84_MAJOR_AXIS: f64 = 6378137.0;
pub const WGS84_INVERSE_FLATTENING: f64 = 298.257223563;
pub const FLT_MAX: f64 = f32::MAX as f64;

pub fn wgs84_minor_axis() -> f64 {
    WGS84_MAJOR_AXIS - WGS84_MAJOR_AXIS / WGS84_INVERSE_FLATTENING
}
pub fn wgs84_radius() -> f64 {
    (2.0 * WGS84_MAJOR_AXIS + wgs84_minor_axis()) / 3.0
}

#[derive(Clone, Copy, Debug)]
pub struct Spheroid {
    pub a: f64,
    pub b: f64,
    pub f: f64,
    pub e_sq: f64,
    pub radius: f64,
}

impl Spheroid {
    pub fn new(a: f64, b: f64) -> Spheroid {
        Spheroid {
            a,
            b,
            f: (a - b) / a,
            e_sq: (a * a - b * b) / (a * a),
            radius: (2.0 * a + b) / 3.0,
        }
    }
    pub fn wgs84() -> Spheroid {
        Spheroid::new(WGS84_MAJOR_AXIS, wgs84_minor_axis())
    }
    pub fn sphere_of(&self) -> Spheroid {
        Spheroid::new(self.radius, self.radius)
    }
}

// ---------------------------------------------------------------------------
// lwspheroid.c (rama PROJ_GEODESIC)
// ---------------------------------------------------------------------------

pub fn spheroid_distance(a: &GPt, b: &GPt, s: &Spheroid) -> f64 {
    if geographic_point_equals(a, b) {
        return 0.0;
    }
    let gd = Geodesic::new(s.a, s.f);
    let lat1 = a.lat * 180.0 / PI;
    let lon1 = a.lon * 180.0 / PI;
    let lat2 = b.lat * 180.0 / PI;
    let lon2 = b.lon * 180.0 / PI;
    let (s12, _, _) = gd.inverse(lat1, lon1, lat2, lon2);
    s12
}

pub fn spheroid_direction(a: &GPt, b: &GPt, s: &Spheroid) -> f64 {
    let gd = Geodesic::new(s.a, s.f);
    let lat1 = a.lat * 180.0 / PI;
    let lon1 = a.lon * 180.0 / PI;
    let lat2 = b.lat * 180.0 / PI;
    let lon2 = b.lon * 180.0 / PI;
    let (_, azi1, _) = gd.inverse(lat1, lon1, lat2, lon2);
    azi1 * PI / 180.0
}

pub fn spheroid_project(r: &GPt, s: &Spheroid, distance: f64, azimuth: f64) -> GPt {
    let gd = Geodesic::new(s.a, s.f);
    let lat1 = r.lat * 180.0 / PI;
    let lon1 = r.lon * 180.0 / PI;
    let (lat2, lon2, _) = gd.direct(lat1, lon1, azimuth * 180.0 / PI, distance);
    GPt { lat: lat2 * PI / 180.0, lon: lon2 * PI / 180.0 }
}

fn ptarray_area_spheroid(pa: &PtArray, s: &Spheroid) -> f64 {
    if pa.npoints() < 4 {
        return 0.0;
    }
    let gd = Geodesic::new(s.a, s.f);
    let mut poly = GeodPolygon::new(false);
    for i in 0..pa.npoints() - 1 {
        let p = pa.point(i);
        poly.addpoint(&gd, p[1], p[0]);
    }
    let (_, area, _) = poly.compute(&gd, false, true);
    area.abs()
}

pub fn lwgeom_area_spheroid(g: &Geom, s: &Spheroid) -> LwResult<f64> {
    if g.is_empty() {
        return Ok(0.0);
    }
    if !(g.typ == POLYGONTYPE || g.typ == MULTIPOLYGONTYPE || g.typ == COLLECTIONTYPE) {
        return Ok(0.0);
    }
    match &g.body {
        Body::Rings(rings) if g.typ == POLYGONTYPE => {
            if rings.is_empty() {
                return Ok(0.0);
            }
            let mut area = 0.0;
            area += ptarray_area_spheroid(&rings[0], s);
            for r in &rings[1..] {
                area -= ptarray_area_spheroid(r, s);
            }
            Ok(area)
        }
        Body::Coll(c) => {
            let mut area = 0.0;
            for sub in c {
                area += lwgeom_area_spheroid(sub, s)?;
            }
            Ok(area)
        }
        _ => Ok(0.0),
    }
}

pub fn lwgeom_area_sphere(g: &Geom) -> LwResult<f64> {
    lwgeom_area_spheroid(g, &Spheroid::new(wgs84_radius(), wgs84_radius()))
}

// ---------------------------------------------------------------------------
// Longitudes / medidas
// ---------------------------------------------------------------------------

pub fn ptarray_length_spheroid(pa: &PtArray, s: &Spheroid) -> f64 {
    if pa.npoints() < 2 {
        return 0.0;
    }
    let hasz = pa.z;
    let p = pa.point(0);
    let mut a = geographic_point_init(p[0], p[1]);
    let mut za = if hasz { p[2] } else { 0.0 };
    let mut zb = 0.0;
    let mut length = 0.0;
    for i in 1..pa.npoints() {
        let p = pa.point(i);
        let b = geographic_point_init(p[0], p[1]);
        if hasz {
            zb = p[2];
        }
        let mut seglength = if s.a == s.b {
            s.radius * sphere_distance(&a, &b)
        } else {
            spheroid_distance(&a, &b, s)
        };
        if hasz {
            seglength = ((zb - za) * (zb - za) + seglength * seglength).sqrt();
        }
        length += seglength;
        a = b;
        za = zb;
    }
    length
}

pub fn lwgeom_length_spheroid(g: &Geom, s: &Spheroid) -> LwResult<f64> {
    if g.is_empty() {
        return Ok(0.0);
    }
    let t = g.typ;
    if matches!(
        t,
        POINTTYPE | MULTIPOINTTYPE | POLYGONTYPE | MULTIPOLYGONTYPE | TRIANGLETYPE | TINTYPE | POLYHEDRALSURFACETYPE | CURVEPOLYTYPE | MULTISURFACETYPE
    ) {
        return Ok(0.0);
    }
    match &g.body {
        Body::Pts(pa) if t == LINETYPE => Ok(ptarray_length_spheroid(pa, s)),
        Body::Coll(c) if lwtype_is_collection(t) => {
            let mut length = 0.0;
            for sub in c {
                length += lwgeom_length_spheroid(sub, s)?;
            }
            Ok(length)
        }
        _ => lwerr("unsupported type passed to lwgeom_length_spheroid"),
    }
}

pub fn lwgeom_perimeter_spheroid(g: &Geom, s: &Spheroid) -> f64 {
    if g.is_empty() {
        return 0.0;
    }
    match (&g.body, g.typ) {
        (Body::Rings(r), POLYGONTYPE) => {
            let mut p = 0.0;
            for ring in r {
                p += ptarray_length_spheroid(ring, s);
            }
            p
        }
        (Body::Pts(pa), TRIANGLETYPE) => ptarray_length_spheroid(pa, s),
        (Body::Coll(c), t) if lwtype_is_collection(t) => {
            let mut p = 0.0;
            for sub in c {
                p += lwgeom_perimeter_spheroid(sub, s);
            }
            p
        }
        _ => 0.0,
    }
}

fn pt_x(g: &Geom) -> (f64, f64) {
    match &g.body {
        Body::Pts(pa) => {
            let p = pa.point(0);
            (p[0], p[1])
        }
        _ => (0.0, 0.0),
    }
}

pub fn lwgeom_azumith_spheroid(r: &Geom, sg: &Geom, s: &Spheroid) -> f64 {
    let (x1, y1) = pt_x(r);
    let g1 = geographic_point_init(x1, y1);
    let (x2, y2) = pt_x(sg);
    let g2 = geographic_point_init(x2, y2);
    if fp_equals(x1, x2) && fp_equals(y1, y2) {
        return f64::NAN;
    }
    let az = spheroid_direction(&g1, &g2, s);
    if az < -0.0 {
        2.0 * PI + az
    } else {
        az
    }
}

pub fn lwgeom_project_spheroid(r: &Geom, s: &Spheroid, mut distance: f64, mut azimuth: f64) -> LwResult<Geom> {
    if distance < 0.0 {
        distance = -distance;
        azimuth += PI;
    }
    azimuth -= 2.0 * PI * (azimuth / (2.0 * PI)).floor();
    if distance > (PI * s.radius) {
        return lwerr(format!("Distance must not be greater than {}", fmt_g(PI * s.radius)));
    }
    let (x, y) = pt_x(r);
    let (has_z, has_m) = (r.z, r.m);
    let geo_source = geographic_point_init(x, y);
    let geo_dest = spheroid_project(&geo_source, s, distance, azimuth);
    let px = rad2deg(longitude_radians_normalize(geo_dest.lon));
    let py = rad2deg(latitude_radians_normalize(geo_dest.lat));
    let mut pts = vec![px, py];
    if let Body::Pts(pa) = &r.body {
        let p = pa.point(0);
        let mut k = 2;
        if has_z {
            pts.push(p[k]);
            k += 1;
        }
        if has_m {
            pts.push(p[k]);
        }
    }
    Ok(Geom {
        typ: POINTTYPE,
        srid: r.srid,
        z: has_z,
        m: has_m,
        body: Body::Pts(PtArray { z: has_z, m: has_m, pts }),
    })
}

/// printf("%g") de C.
pub fn fmt_g(v: f64) -> String {
    if v == 0.0 {
        return if v.is_sign_negative() { "-0" } else { "0" }.to_string();
    }
    if !v.is_finite() {
        return if v.is_nan() { "nan".into() } else if v > 0.0 { "inf".into() } else { "-inf".into() };
    }
    let exp = v.abs().log10().floor() as i32;
    let s = format!("{:.5e}", v);
    // exponente tras redondear a 6 cifras significativas
    let (mant, e) = s.split_once('e').unwrap();
    let e: i32 = e.parse().unwrap();
    let _ = exp;
    if e < -4 || e >= 6 {
        let mant = mant.trim_end_matches('0').trim_end_matches('.');
        let sign = if e < 0 { '-' } else { '+' };
        format!("{}e{}{:02}", mant, sign, e.abs())
    } else {
        let decimals = (5 - e).max(0) as usize;
        let t = format!("{:.*}", decimals, v);
        if t.contains('.') {
            t.trim_end_matches('0').trim_end_matches('.').to_string()
        } else {
            t
        }
    }
}

// ---------------------------------------------------------------------------
// Aristas: intersecciones
// ---------------------------------------------------------------------------

fn point3d_equals(p1: &P3, p2: &P3) -> bool {
    fp_equals(p1.x, p2.x) && fp_equals(p1.y, p2.y) && fp_equals(p1.z, p2.z)
}

fn point_in_cone(a1: &P3, a2: &P3, p: &P3) -> bool {
    if point3d_equals(a1, p) || point3d_equals(a2, p) {
        return true;
    }
    let mut ac = vector_sum(a1, a2);
    normalize(&mut ac);
    let min_similarity = dot_product(a1, &ac);
    if (1.0 - min_similarity).abs() > 1e-10 {
        let similarity = dot_product(p, &ac);
        similarity > min_similarity
    } else {
        let mut pa1 = vector_difference(p, a1);
        let mut pa2 = vector_difference(p, a2);
        normalize(&mut pa1);
        normalize(&mut pa2);
        dot_product(&pa1, &pa2) < 0.0
    }
}

fn dot_product_side(p: &P3, q: &P3) -> i32 {
    let dp = dot_product(p, q);
    if fp_is_zero(dp) {
        return 0;
    }
    if dp < 0.0 {
        -1
    } else {
        1
    }
}

pub fn edge_intersects(a1: &P3, a2: &P3, b1: &P3, b2: &P3) -> i32 {
    let an = unit_normal(a1, a2);
    let bn = unit_normal(b1, b2);
    let ab_dot = dot_product(&an, &bn);
    let mut rv = PIR_NO_INTERACT;
    if 1.0 - ab_dot.abs() <= 10e-16 {
        if point_in_cone(a1, a2, b1) || point_in_cone(a1, a2, b2) || point_in_cone(b1, b2, a1) || point_in_cone(b1, b2, a2) {
            rv |= PIR_INTERSECTS;
            rv |= PIR_COLINEAR;
        }
        return rv;
    }
    let a1_side = dot_product_side(&bn, a1);
    let a2_side = dot_product_side(&bn, a2);
    let b1_side = dot_product_side(&an, b1);
    let b2_side = dot_product_side(&an, b2);
    if a1_side == a2_side && a1_side != 0 {
        return PIR_NO_INTERACT;
    }
    if b1_side == b2_side && b1_side != 0 {
        return PIR_NO_INTERACT;
    }
    if a1_side != a2_side && (a1_side + a2_side) == 0 && b1_side != b2_side && (b1_side + b2_side) == 0 {
        let mut vn = unit_normal(&an, &bn);
        if point_in_cone(a1, a2, &vn) && point_in_cone(b1, b2, &vn) {
            return PIR_INTERSECTS;
        }
        vector_scale(&mut vn, -1.0);
        if point_in_cone(a1, a2, &vn) && point_in_cone(b1, b2, &vn) {
            return PIR_INTERSECTS;
        }
        return PIR_NO_INTERACT;
    }
    rv |= PIR_INTERSECTS;
    if a1_side == 0 {
        rv |= if a2_side < 0 { PIR_A_TOUCH_RIGHT } else { PIR_A_TOUCH_LEFT };
    } else if a2_side == 0 {
        rv |= if a1_side < 0 { PIR_A_TOUCH_RIGHT } else { PIR_A_TOUCH_LEFT };
    }
    if b1_side == 0 {
        rv |= if b2_side < 0 { PIR_B_TOUCH_RIGHT } else { PIR_B_TOUCH_LEFT };
    } else if b2_side == 0 {
        rv |= if b1_side < 0 { PIR_B_TOUCH_RIGHT } else { PIR_B_TOUCH_LEFT };
    }
    rv
}

pub fn ptarray_contains_point_sphere(pa: &PtArray, pt_outside: (f64, f64), pt_to_test: (f64, f64)) -> bool {
    if pa.npoints() < 4 {
        return false;
    }
    let s1 = ll2cart(pt_to_test.0, pt_to_test.1);
    let s2 = ll2cart(pt_outside.0, pt_outside.1);
    let p = pa.point(0);
    let mut e1 = ll2cart(p[0], p[1]);
    let mut count = 0u32;
    for i in 1..pa.npoints() {
        let p = pa.point(i);
        let e2 = ll2cart(p[0], p[1]);
        if point3d_equals(&e1, &e2) {
            continue;
        }
        if point3d_equals(&s1, &e1) {
            return true;
        }
        let inter = edge_intersects(&s1, &s2, &e1, &e2);
        if inter & PIR_INTERSECTS != 0 {
            if (inter & PIR_A_TOUCH_RIGHT) != 0 || (inter & PIR_A_TOUCH_LEFT) != 0 {
                return true;
            }
            if inter & PIR_B_TOUCH_RIGHT != 0 || inter & PIR_COLINEAR != 0 {
            } else {
                count += 1;
            }
        }
        e1 = e2;
    }
    count % 2 == 1
}

// ---------------------------------------------------------------------------
// Cajas geodésicas
// ---------------------------------------------------------------------------

pub type GRes<T> = Result<T, String>;

fn ptarray_gbox_geodetic(pa: &PtArray) -> GRes<Option<GB>> {
    let n = pa.npoints();
    if n == 0 {
        return Ok(None);
    }
    if n == 1 {
        let p = pa.point(0);
        let a1 = ll2cart(p[0], p[1]);
        return Ok(Some(gb_init_point3d(&a1)));
    }
    let p = pa.point(0);
    let mut a1 = ll2cart(p[0], p[1]);
    let mut out: Option<GB> = None;
    for i in 1..n {
        let p = pa.point(i);
        let a2 = ll2cart(p[0], p[1]);
        let eb = edge_calculate_gbox(&a1, &a2)?;
        match &mut out {
            None => out = Some(eb),
            Some(g) => gb_merge(&eb, g),
        }
        a1 = a2;
    }
    Ok(out)
}

/// `lwgeom_calculate_gbox_geodetic`: Ok(None) = LW_FAILURE.
pub fn gbox_geodetic(g: &Geom) -> GRes<Option<GB>> {
    match &g.body {
        Body::Pts(pa) => match g.typ {
            POINTTYPE | LINETYPE | TRIANGLETYPE => ptarray_gbox_geodetic(pa),
            _ => Err(format!(
                "lwgeom_calculate_gbox_geodetic: unsupported input geometry type: {} - {}",
                g.typ,
                lwtype_name(g.typ)
            )),
        },
        Body::Rings(rings) => {
            if rings.is_empty() {
                return Ok(None);
            }
            let mut out: Option<GB> = None;
            for r in rings {
                match ptarray_gbox_geodetic(r)? {
                    None => return Ok(None),
                    Some(rb) => match &mut out {
                        None => out = Some(rb),
                        Some(g) => gb_merge(&rb, g),
                    },
                }
            }
            let mut o = out.unwrap();
            gbox_check_poles(&mut o);
            Ok(Some(o))
        }
        Body::Coll(c) => {
            if c.is_empty() {
                return Ok(None);
            }
            let mut out: Option<GB> = None;
            for sub in c {
                if let Some(sb) = gbox_geodetic(sub)? {
                    match &mut out {
                        None => out = Some(sb),
                        Some(g) => gb_merge(&sb, g),
                    }
                }
            }
            Ok(out)
        }
    }
}

/// GBOX almacenado (floats) como GB.
pub fn gb_from_floats(f: &[f32]) -> Option<GB> {
    if f.len() < 6 {
        return None;
    }
    Some(GB {
        xmin: f[0] as f64,
        xmax: f[1] as f64,
        ymin: f[2] as f64,
        ymax: f[3] as f64,
        zmin: f[4] as f64,
        zmax: f[5] as f64,
    })
}

fn lwpoly_pt_outside_hack(poly: &[PtArray]) -> Option<(f64, f64)> {
    if poly.is_empty() {
        return None;
    }
    let pa = &poly[0];
    if pa.npoints() < 2 {
        return None;
    }
    let p1 = pa.point(0);
    let g1 = geographic_point_init(p1[0], p1[1]);
    let p2 = pa.point(1);
    let g2 = geographic_point_init(p2[0], p2[1]);
    let q1 = geog2cart(&g1);
    let q2 = geog2cart(&g2);
    let mut qmid = vector_sum(&q1, &q2);
    normalize(&mut qmid);
    let mut qcross = cross_product(&q1, &q2);
    normalize(&mut qcross);
    vector_scale(&mut qcross, -0.2);
    let mut qsum = vector_sum(&qmid, &qcross);
    normalize(&mut qsum);
    let gsum = cart2geog(&qsum);
    Some((rad2deg(gsum.lon), rad2deg(gsum.lat)))
}

/// `lwpoly_pt_outside`; `stored` = caja almacenada del polígono, si la hay.
pub fn lwpoly_pt_outside(rings: &[PtArray], poly: &Geom, stored: Option<GB>) -> GRes<Option<(f64, f64)>> {
    let gbox = match stored {
        Some(b) => Some(b),
        None => gbox_geodetic(poly)?,
    };
    let rv = match gbox {
        Some(b) => gbox_pt_outside(&b),
        None => None,
    };
    if rv.is_none() {
        return Ok(lwpoly_pt_outside_hack(rings));
    }
    Ok(rv)
}

// ---------------------------------------------------------------------------
// Cobertura
// ---------------------------------------------------------------------------

fn rings_of(g: &Geom) -> &[PtArray] {
    match &g.body {
        Body::Rings(r) => r,
        _ => &[],
    }
}

fn pts_of(g: &Geom) -> &PtArray {
    match &g.body {
        Body::Pts(p) => p,
        _ => panic!("pts_of"),
    }
}

pub fn lwpoly_covers_point2d(poly: &Geom, pt: (f64, f64), stored: Option<GB>) -> GRes<bool> {
    if poly.is_empty() {
        return Ok(false);
    }
    let gbox = match stored {
        Some(b) => b,
        None => match gbox_geodetic(poly)? {
            Some(b) => b,
            None => GB::default(),
        },
    };
    let gpt = geographic_point_init(pt.0, pt.1);
    let p = geog2cart(&gpt);
    if !gb_contains_point3d(&gbox, &p) {
        return Ok(false);
    }
    let rings = rings_of(poly);
    let pt_outside = match lwpoly_pt_outside(rings, poly, stored)? {
        Some(o) => o,
        None => (0.0, 0.0),
    };
    if !ptarray_contains_point_sphere(&rings[0], pt_outside, pt) {
        return Ok(false);
    }
    let mut in_hole_count = 0;
    for r in &rings[1..] {
        if ptarray_contains_point_sphere(r, pt_outside, pt) {
            in_hole_count += 1;
        }
    }
    Ok(in_hole_count % 2 == 0)
}

fn lwpoly_covers_pointarray(poly: &Geom, pta: &PtArray) -> GRes<bool> {
    for i in 0..pta.npoints() {
        let p = pta.point(i);
        if !lwpoly_covers_point2d(poly, (p[0], p[1]), None)? {
            return Ok(false);
        }
    }
    Ok(true)
}

fn lwpoly_intersects_line(poly: &Geom, line: &PtArray) -> bool {
    for ring in rings_of(poly) {
        for j in 0..ring.npoints().saturating_sub(1) {
            let a1 = ring.point(j);
            let a2 = ring.point(j + 1);
            let pa1 = ll2cart(a1[0], a1[1]);
            let pa2 = ll2cart(a2[0], a2[1]);
            for k in 0..line.npoints().saturating_sub(1) {
                let b1 = line.point(k);
                let b2 = line.point(k + 1);
                let pb1 = ll2cart(b1[0], b1[1]);
                let pb2 = ll2cart(b2[0], b2[1]);
                let inter = edge_intersects(&pa1, &pa2, &pb1, &pb2);
                if inter & PIR_INTERSECTS != 0 && !(inter & PIR_B_TOUCH_RIGHT != 0 || inter & PIR_COLINEAR != 0) {
                    return true;
                }
            }
        }
    }
    false
}

fn lwpoly_covers_lwpoly(p1: &Geom, p2: &Geom) -> GRes<bool> {
    if p1.is_empty() || p2.is_empty() {
        return Ok(false);
    }
    for r in rings_of(p2) {
        if !lwpoly_covers_pointarray(p1, r)? {
            return Ok(false);
        }
    }
    for r in rings_of(p2) {
        if lwpoly_intersects_line(p1, r) {
            return Ok(false);
        }
    }
    Ok(true)
}

fn lwpoly_covers_lwline(poly: &Geom, line: &Geom) -> GRes<bool> {
    if poly.is_empty() || line.is_empty() {
        return Ok(false);
    }
    let pa = pts_of(line);
    if !lwpoly_covers_pointarray(poly, pa)? {
        return Ok(false);
    }
    if lwpoly_intersects_line(poly, pa) {
        return Ok(false);
    }
    Ok(true)
}

fn lwline_covers_point(line: &PtArray, x: f64, y: f64) -> bool {
    for i in 0..line.npoints().saturating_sub(1) {
        let a1 = line.point(i);
        let a2 = line.point(i + 1);
        let e = GEdge { start: geographic_point_init(a1[0], a1[1]), end: geographic_point_init(a2[0], a2[1]) };
        let p = geographic_point_init(x, y);
        if edge_contains_point(&e, &p) {
            return true;
        }
    }
    false
}

fn lwline_covers_lwline(l1: &PtArray, l2: &PtArray) -> bool {
    let first = l2.point(0);
    if !lwline_covers_point(l1, first[0], first[1]) {
        return false;
    }
    let last = l2.point(l2.npoints() - 1);
    if !lwline_covers_point(l1, last[0], last[1]) {
        return false;
    }
    let mut start = false;
    let mut j = 0usize;
    let mut i = 0usize;
    while i < l1.npoints() - 1 && j < l2.npoints() - 1 {
        let mut changed = false;
        let a1 = l1.point(i);
        let a2 = l1.point(i + 1);
        let b1 = l2.point(j);
        let b2 = l2.point(j + 1);
        let e1 = GEdge { start: geographic_point_init(a1[0], a1[1]), end: geographic_point_init(a2[0], a2[1]) };
        let p2 = geographic_point_init(b1[0], b1[1]);
        if j == l2.npoints() - 1 {
            return true;
        } else if start {
            if edge_contains_point(&e1, &p2) {
                j += 1;
                changed = true;
            }
            let e2 = GEdge { start: geographic_point_init(a1[0], a1[1]), end: geographic_point_init(a2[0], b2[1]) };
            let p1 = geographic_point_init(a1[0], a1[1]);
            if edge_contains_point(&e2, &p1) {
                i += 1;
                changed = true;
            }
            if !changed {
                return false;
            } else {
                continue;
            }
        }
        if edge_contains_point(&e1, &p2) {
            start = true;
        }
        i += 1;
    }
    true
}

fn lwpoint_same(a: &Geom, b: &Geom) -> bool {
    pts_of(a).pts == pts_of(b).pts && pts_of(a).z == pts_of(b).z && pts_of(a).m == pts_of(b).m
}

/// `lwgeom_covers_lwgeom_sphere`; `s1`/`s2` = cajas almacenadas del nivel superior.
pub fn lwgeom_covers_lwgeom_sphere(g1: &Geom, g2: &Geom, s1: Option<GB>, s2: Option<GB>) -> GRes<bool> {
    let (t1, t2) = (g1.typ, g2.typ);
    if (t1 == POINTTYPE && t2 == LINETYPE)
        || (t1 == POINTTYPE && t2 == POLYGONTYPE)
        || (t1 == LINETYPE && t2 == POLYGONTYPE)
    {
        return Ok(false);
    }
    if s1.is_none() {
        gbox_geodetic(g1)?;
    }
    if s2.is_none() {
        gbox_geodetic(g2)?;
    }
    if t1 == POLYGONTYPE && t2 == POINTTYPE {
        let p = pts_of(g2).point(0);
        return lwpoly_covers_point2d(g1, (p[0], p[1]), s1);
    } else if t1 == POLYGONTYPE && t2 == LINETYPE {
        return lwpoly_covers_lwline(g1, g2);
    } else if t1 == POLYGONTYPE && t2 == POLYGONTYPE {
        return lwpoly_covers_lwpoly(g1, g2);
    } else if t1 == LINETYPE && t2 == POINTTYPE {
        let p = pts_of(g2).point(0);
        return Ok(lwline_covers_point(pts_of(g1), p[0], p[1]));
    } else if t1 == LINETYPE && t2 == LINETYPE {
        return Ok(lwline_covers_lwline(pts_of(g1), pts_of(g2)));
    } else if t1 == POINTTYPE && t2 == POINTTYPE {
        return Ok(lwpoint_same(g1, g2));
    }
    if lwtype_is_collection(t1) {
        if let Body::Coll(c) = &g1.body {
            for sub in c {
                if lwgeom_covers_lwgeom_sphere(sub, g2, None, s2)? {
                    return Ok(true);
                }
            }
        }
        return Ok(false);
    }
    if lwtype_is_collection(t2) {
        if let Body::Coll(c) = &g2.body {
            for sub in c {
                if !lwgeom_covers_lwgeom_sphere(g1, sub, s1, None)? {
                    return Ok(false);
                }
            }
        }
        return Ok(true);
    }
    Err("lwgeom_covers_lwgeom_sphere: reached end of function without resolution".to_string())
}

// ---------------------------------------------------------------------------
// Distancia esferoidal (fuerza bruta)
// ---------------------------------------------------------------------------

fn ptarray_distance_spheroid(pa1: &PtArray, pa2: &PtArray, s: &Spheroid, tolerance: f64, check_intersection: bool) -> f64 {
    let use_sphere = s.a == s.b;
    let mut distance = FLT_MAX;
    let (n1, n2) = (pa1.npoints(), pa2.npoints());
    if n1 == 0 || n2 == 0 {
        return -1.0;
    }
    let gpi = |pa: &PtArray, i: usize| {
        let p = pa.point(i);
        geographic_point_init(p[0], p[1])
    };
    if n1 == 1 && n2 == 1 {
        let g1 = gpi(pa1, 0);
        let g2 = gpi(pa2, 0);
        let distance = s.radius * sphere_distance(&g1, &g2);
        if use_sphere {
            return distance;
        } else if distance < 0.95 * tolerance {
            return distance;
        } else {
            return spheroid_distance(&g1, &g2, s);
        }
    }
    if n1 == 1 || n2 == 1 {
        let (pa_one, pa_many) = if n1 == 1 { (pa1, pa2) } else { (pa2, pa1) };
        let g1 = gpi(pa_one, 0);
        let mut e1 = GEdge { start: gpi(pa_many, 0), end: GPt::default() };
        let mut nearest2 = GPt::default();
        for i in 1..pa_many.npoints() {
            e1.end = gpi(pa_many, i);
            let mut g2 = GPt::default();
            let mut d = s.radius * edge_distance_to_point(&e1, &g1, Some(&mut g2));
            if d < distance {
                distance = d;
                nearest2 = g2;
            }
            if d <= tolerance {
                if use_sphere {
                    return d;
                } else if d <= tolerance * 0.95 {
                    return d;
                } else {
                    d = spheroid_distance(&g1, &nearest2, s);
                    if d <= tolerance {
                        return d;
                    }
                }
            }
            e1.start = e1.end;
        }
        if use_sphere {
            return distance;
        } else {
            return spheroid_distance(&g1, &nearest2, s);
        }
    }
    let mut e1 = GEdge { start: gpi(pa1, 0), end: GPt::default() };
    let mut a1 = geog2cart(&e1.start);
    let mut nearest1 = GPt::default();
    let mut nearest2 = GPt::default();
    for i in 1..n1 {
        e1.end = gpi(pa1, i);
        let a2 = geog2cart(&e1.end);
        let mut e2 = GEdge { start: gpi(pa2, 0), end: GPt::default() };
        let mut b1 = geog2cart(&e2.start);
        for j in 1..n2 {
            e2.end = gpi(pa2, j);
            let b2 = geog2cart(&e2.end);
            if check_intersection && edge_intersects(&a1, &a2, &b1, &b2) != 0 {
                return 0.0;
            }
            let mut g1 = GPt::default();
            let mut g2 = GPt::default();
            let mut d = s.radius * edge_distance_to_edge(&e1, &e2, Some(&mut g1), Some(&mut g2));
            if d < distance {
                distance = d;
                nearest1 = g1;
                nearest2 = g2;
            }
            if d <= tolerance {
                if use_sphere {
                    return d;
                } else {
                    d = spheroid_distance(&nearest1, &nearest2, s);
                    if d <= tolerance {
                        return d;
                    }
                }
            }
            e2.start = e2.end;
            b1 = b2;
        }
        e1.start = e1.end;
        a1 = a2;
    }
    if use_sphere {
        distance
    } else {
        spheroid_distance(&nearest1, &nearest2, s)
    }
}

fn first_pt(g: &Geom) -> (f64, f64) {
    match &g.body {
        Body::Pts(pa) => {
            let p = pa.point(0);
            (p[0], p[1])
        }
        Body::Rings(r) => {
            let p = r[0].point(0);
            (p[0], p[1])
        }
        _ => (0.0, 0.0),
    }
}

/// `lwgeom_distance_spheroid`; `s1`/`s2` = cajas almacenadas del nivel superior.
pub fn lwgeom_distance_spheroid(g1: &Geom, g2: &Geom, s: &Spheroid, tolerance: f64, s1: Option<GB>, s2: Option<GB>) -> GRes<f64> {
    if g1.is_empty() || g2.is_empty() {
        return Ok(-1.0);
    }
    let (t1, t2) = (g1.typ, g2.typ);
    let gb1 = match s1 {
        Some(b) => Some(b),
        None => gbox_geodetic(g1)?,
    };
    let gb2 = match s2 {
        Some(b) => Some(b),
        None => gbox_geodetic(g2)?,
    };
    let check_intersection = match (gb1, gb2) {
        (Some(a), Some(b)) => gb_overlaps(&a, &b),
        _ => false,
    };
    if (t1 == POINTTYPE || t1 == LINETYPE) && (t2 == POINTTYPE || t2 == LINETYPE) {
        return Ok(ptarray_distance_spheroid(pts_of(g1), pts_of(g2), s, tolerance, check_intersection));
    }
    if (t1 == POLYGONTYPE && t2 == POINTTYPE) || (t2 == POLYGONTYPE && t1 == POINTTYPE) {
        let (pt, poly, stored) = if t1 == POINTTYPE { (g1, g2, s2) } else { (g2, g1, s1) };
        let p = first_pt(pt);
        if lwpoly_covers_point2d(poly, p, stored)? {
            return Ok(0.0);
        }
        let mut distance = FLT_MAX;
        for ring in rings_of(poly) {
            let rd = ptarray_distance_spheroid(ring, pts_of(pt), s, tolerance, check_intersection);
            if rd < distance {
                distance = rd;
            }
            if distance <= tolerance {
                return Ok(distance);
            }
        }
        return Ok(distance);
    }
    if (t1 == POLYGONTYPE && t2 == LINETYPE) || (t2 == POLYGONTYPE && t1 == LINETYPE) {
        let (line, poly, stored) = if t1 == LINETYPE { (g1, g2, s2) } else { (g2, g1, s1) };
        let p = first_pt(line);
        if lwpoly_covers_point2d(poly, p, stored)? {
            return Ok(0.0);
        }
        let mut distance = FLT_MAX;
        for ring in rings_of(poly) {
            let rd = ptarray_distance_spheroid(ring, pts_of(line), s, tolerance, check_intersection);
            if rd < distance {
                distance = rd;
            }
            if distance <= tolerance {
                return Ok(distance);
            }
        }
        return Ok(distance);
    }
    if t1 == POLYGONTYPE && t2 == POLYGONTYPE {
        let r1 = rings_of(g1);
        let r2 = rings_of(g2);
        let p = r1[0].point(0);
        if lwpoly_covers_point2d(g2, (p[0], p[1]), s2)? {
            return Ok(0.0);
        }
        let p = r2[0].point(0);
        if lwpoly_covers_point2d(g1, (p[0], p[1]), s1)? {
            return Ok(0.0);
        }
        let mut distance = FLT_MAX;
        for a in r1 {
            for b in r2 {
                let rd = ptarray_distance_spheroid(a, b, s, tolerance, check_intersection);
                if rd < distance {
                    distance = rd;
                }
                if distance <= tolerance {
                    return Ok(distance);
                }
            }
        }
        return Ok(distance);
    }
    if lwtype_is_collection(t1) {
        let mut distance = FLT_MAX;
        if let Body::Coll(c) = &g1.body {
            for sub in c {
                let gd = lwgeom_distance_spheroid(sub, g2, s, tolerance, None, s2)?;
                if gd < distance {
                    distance = gd;
                }
                if distance <= tolerance {
                    return Ok(distance);
                }
            }
        }
        return Ok(distance);
    }
    if lwtype_is_collection(t2) {
        let mut distance = FLT_MAX;
        if let Body::Coll(c) = &g2.body {
            for sub in c {
                let gd = lwgeom_distance_spheroid(g1, sub, s, tolerance, s1, None)?;
                if gd < distance {
                    distance = gd;
                }
                if distance <= tolerance {
                    return Ok(distance);
                }
            }
        }
        return Ok(distance);
    }
    Err(format!(
        "arguments include unsupported geometry type ({}, {})",
        lwtype_name(t1),
        lwtype_name(t1)
    ))
}

// ---------------------------------------------------------------------------
// Chequeos / ajustes geodésicos de coordenadas
// ---------------------------------------------------------------------------

fn pa_mut_points(pa: &mut PtArray, mut f: impl FnMut(&mut [f64]) -> bool) -> bool {
    let nd = pa.ndims();
    let mut changed = false;
    for chunk in pa.pts.chunks_mut(nd) {
        if f(chunk) {
            changed = true;
        }
    }
    changed
}

fn ptarray_force_geodetic(pa: &mut PtArray) -> bool {
    pa_mut_points(pa, |p| {
        if p[0] < -180.0 || p[0] > 180.0 || p[1] < -90.0 || p[1] > 90.0 {
            p[0] = longitude_degrees_normalize(p[0]);
            p[1] = latitude_degrees_normalize(p[1]);
            true
        } else {
            false
        }
    })
}

/// `lwgeom_force_geodetic`.
pub fn lwgeom_force_geodetic(g: &mut Geom) -> LwResult<bool> {
    match g.typ {
        POINTTYPE | LINETYPE | POLYGONTYPE | MULTIPOINTTYPE | MULTILINETYPE | MULTIPOLYGONTYPE | COLLECTIONTYPE => {}
        t => return lwerr(format!("unsupported input geometry type: {}", t)),
    }
    let mut changed = false;
    match &mut g.body {
        Body::Pts(pa) => changed = ptarray_force_geodetic(pa),
        Body::Rings(r) => {
            for ring in r {
                if ptarray_force_geodetic(ring) {
                    changed = true;
                }
            }
        }
        Body::Coll(c) => {
            for sub in c {
                if lwgeom_force_geodetic(sub)? {
                    changed = true;
                }
            }
        }
    }
    Ok(changed)
}

fn ptarray_nudge_geodetic(pa: &mut PtArray) -> bool {
    let tolerance = 1e-10;
    pa_mut_points(pa, |p| {
        let mut altered = false;
        if p[0] < -180.0 && (-180.0 - p[0] <= tolerance) {
            p[0] = -180.0;
            altered = true;
        }
        if p[0] > 180.0 && (p[0] - 180.0 <= tolerance) {
            p[0] = 180.0;
            altered = true;
        }
        if p[1] < -90.0 && (-90.0 - p[1] <= tolerance) {
            p[1] = -90.0;
            altered = true;
        }
        if p[1] > 90.0 && (p[1] - 90.0 <= tolerance) {
            p[1] = 90.0;
            altered = true;
        }
        altered
    })
}

pub fn lwgeom_nudge_geodetic(g: &mut Geom) -> LwResult<bool> {
    if g.is_empty() {
        return Ok(false);
    }
    let mut rv = false;
    let ok = matches!(g.typ, POINTTYPE | LINETYPE | POLYGONTYPE | TRIANGLETYPE) || lwtype_is_collection(g.typ);
    if !ok {
        return lwerr(format!("unsupported type ({}) passed to lwgeom_nudge_geodetic", lwtype_name(g.typ)));
    }
    match &mut g.body {
        Body::Pts(pa) => return Ok(ptarray_nudge_geodetic(pa)),
        Body::Rings(r) => {
            for ring in r {
                let n = ptarray_nudge_geodetic(ring);
                rv = if rv { rv } else { n };
            }
        }
        Body::Coll(c) => {
            for sub in c {
                let n = lwgeom_nudge_geodetic(sub)?;
                rv = if rv { rv } else { n };
            }
        }
    }
    Ok(rv)
}

// ---------------------------------------------------------------------------
// Segmentación
// ---------------------------------------------------------------------------

fn p4(pa: &PtArray, i: usize) -> [f64; 4] {
    let p = pa.point(i);
    let mut o = [0.0; 4];
    o[0] = p[0];
    o[1] = p[1];
    let mut k = 2;
    if pa.z {
        o[2] = p[k];
        k += 1;
    }
    if pa.m {
        o[3] = p[k];
    }
    o
}

fn push4(pa: &mut PtArray, p: &[f64; 4]) {
    pa.pts.push(p[0]);
    pa.pts.push(p[1]);
    if pa.z {
        pa.pts.push(p[2]);
    }
    if pa.m {
        pa.pts.push(p[3]);
    }
}

fn seg_recursive(p1: &P3, p2: &P3, v1: &[f64; 4], v2: &[f64; 4], d: f64, max_seg_length: f64, pa: &mut PtArray) {
    if d <= max_seg_length {
        let _g = cart2geog(p1);
        push4(pa, v1);
    } else {
        let mut mid = P3 { x: (p1.x + p2.x) / 2.0, y: (p1.y + p2.y) / 2.0, z: (p1.z + p2.z) / 2.0 };
        normalize(&mut mid);
        let g = cart2geog(&mid);
        let midv = [rad2deg(g.lon), rad2deg(g.lat), (v1[2] + v2[2]) / 2.0, (v1[3] + v2[3]) / 2.0];
        seg_recursive(p1, &mid, v1, &midv, d / 2.0, max_seg_length, pa);
        seg_recursive(&mid, p2, &midv, v2, d / 2.0, max_seg_length, pa);
    }
}

fn ptarray_segmentize_sphere(pa_in: &PtArray, max_seg_length: f64) -> LwResult<PtArray> {
    if max_seg_length <= 0.0 {
        return lwerr("ptarray_segmentize_sphere: maximum segment length must be positive");
    }
    let mut out = PtArray::new(pa_in.z, pa_in.m);
    let n = pa_in.npoints();
    let mut p2 = [0.0; 4];
    for i in 1..n {
        let p1 = p4(pa_in, i - 1);
        p2 = p4(pa_in, i);
        let g1 = geographic_point_init(p1[0], p1[1]);
        let g2 = geographic_point_init(p2[0], p2[1]);
        if n > 2 && p1 == p2 {
            continue;
        }
        let d = sphere_distance(&g1, &g2);
        if d > max_seg_length {
            let q1 = geog2cart(&g1);
            let q2 = geog2cart(&g2);
            seg_recursive(&q1, &q2, &p1, &p2, d, max_seg_length, &mut out);
        } else {
            push4(&mut out, &p1);
        }
    }
    push4(&mut out, &p2);
    Ok(out)
}

pub fn lwgeom_segmentize_sphere(g: &Geom, max_seg_length: f64) -> LwResult<Geom> {
    if g.is_empty() {
        return Ok(g.clone());
    }
    match g.typ {
        MULTIPOINTTYPE | POINTTYPE => Ok(g.clone()),
        LINETYPE => {
            let pa = ptarray_segmentize_sphere(pts_of(g), max_seg_length)?;
            Ok(Geom { typ: LINETYPE, srid: g.srid, z: g.z, m: g.m, body: Body::Pts(pa) })
        }
        POLYGONTYPE => {
            let mut rings = Vec::new();
            for r in rings_of(g) {
                rings.push(ptarray_segmentize_sphere(r, max_seg_length)?);
            }
            Ok(Geom { typ: POLYGONTYPE, srid: g.srid, z: g.z, m: g.m, body: Body::Rings(rings) })
        }
        MULTILINETYPE | MULTIPOLYGONTYPE | COLLECTIONTYPE => {
            let mut out = Geom::empty(g.typ, g.srid, g.z, g.m);
            if let Body::Coll(c) = &g.body {
                for sub in c {
                    let s = lwgeom_segmentize_sphere(sub, max_seg_length)?;
                    out.add_geom(s)?;
                }
            }
            Ok(out)
        }
        t => lwerr(format!(
            "lwgeom_segmentize_sphere: unsupported input geometry type: {} - {}",
            t,
            lwtype_name(t)
        )),
    }
}

// ---------------------------------------------------------------------------
// Árbol de círculos (lwgeodetic_tree.c)
// ---------------------------------------------------------------------------

const CIRC_NODE_SIZE: usize = 8;

#[derive(Clone, Debug)]
pub struct CNode {
    is_point: bool,
    p1: (f64, f64),
    p2: (f64, f64),
    center: GPt,
    radius: f64,
    children: Vec<usize>,
    edge_num: i32,
    geom_type: u8,
    pt_outside: (f64, f64),
}

#[derive(Default, Debug)]
pub struct Tree {
    nodes: Vec<CNode>,
    pub root: usize,
}

fn geohash_point_as_int(x: f64, y: f64) -> u32 {
    let mut is_even = true;
    let mut lat = [-90.0f64, 90.0];
    let mut lon = [-180.0f64, 180.0];
    let mut ch: u32 = 0;
    let mut bit = 32i32;
    loop {
        bit -= 1;
        if bit < 0 {
            break;
        }
        if is_even {
            let mid = (lon[0] + lon[1]) / 2.0;
            if x > mid {
                ch |= 1u32 << bit;
                lon[0] = mid;
            } else {
                lon[1] = mid;
            }
        } else {
            let mid = (lat[0] + lat[1]) / 2.0;
            if y > mid {
                ch |= 1u32 << bit;
                lat[0] = mid;
            } else {
                lat[1] = mid;
            }
        }
        is_even = !is_even;
    }
    ch
}

impl Tree {
    fn leaf_new(&mut self, pa: &PtArray, i: usize) -> Option<usize> {
        let a = pa.point(i);
        let b = pa.point(i + 1);
        let g1 = geographic_point_init(a[0], a[1]);
        let g2 = geographic_point_init(b[0], b[1]);
        let diameter = sphere_distance(&g1, &g2);
        if fp_equals(diameter, 0.0) {
            return None;
        }
        let q1 = geog2cart(&g1);
        let q2 = geog2cart(&g2);
        let mut c = vector_sum(&q1, &q2);
        normalize(&mut c);
        let gc = cart2geog(&c);
        self.nodes.push(CNode {
            is_point: false,
            p1: (a[0], a[1]),
            p2: (b[0], b[1]),
            center: gc,
            radius: diameter / 2.0,
            children: vec![],
            edge_num: i as i32,
            geom_type: 0,
            pt_outside: (0.0, 0.0),
        });
        Some(self.nodes.len() - 1)
    }

    fn leaf_point_new(&mut self, pa: &PtArray) -> usize {
        let p = pa.point(0);
        self.nodes.push(CNode {
            is_point: true,
            p1: (p[0], p[1]),
            p2: (p[0], p[1]),
            center: geographic_point_init(p[0], p[1]),
            radius: 0.0,
            children: vec![],
            edge_num: 0,
            geom_type: POINTTYPE,
            pt_outside: (0.0, 0.0),
        });
        self.nodes.len() - 1
    }

    fn internal_new(&mut self, c: Vec<usize>) -> usize {
        let mut new_center = self.nodes[c[0]].center;
        let mut new_radius = self.nodes[c[0]].radius;
        let mut new_geom_type = self.nodes[c[0]].geom_type;
        for i in 1..c.len() {
            let c1 = new_center;
            let r1 = new_radius;
            let ci = &self.nodes[c[i]];
            let dist = sphere_distance(&c1, &ci.center);
            let ri = ci.radius;
            if new_geom_type == 0 {
                new_geom_type = ci.geom_type;
            } else if !lwtype_is_collection(new_geom_type) {
                if new_geom_type != ci.geom_type {
                    new_geom_type = COLLECTIONTYPE;
                } else {
                    new_geom_type = lwtype_multitype(new_geom_type);
                }
            } else if new_geom_type != lwtype_multitype(ci.geom_type) {
                new_geom_type = COLLECTIONTYPE;
            }
            if fp_equals(dist, 0.0) {
                new_radius = r1 + 2.0 * dist;
                new_center = c1;
            } else if dist < (r1 - ri).abs() {
                if r1 > ri {
                    new_center = c1;
                    new_radius = r1;
                } else {
                    new_center = ci.center;
                    new_radius = ri;
                }
            } else {
                let d_big = dist + r1 + ri;
                new_radius = d_big / 2.0;
                let offset1 = ri + (d_big - (2.0 * r1 + 2.0 * ri)) / 2.0;
                match circ_center_spherical(&c1, &ci.center, dist, offset1) {
                    Some(nc) => new_center = nc,
                    None => {
                        new_center = circ_center_cartesian(&c1, &ci.center, dist, offset1);
                        new_radius *= 1.1;
                    }
                }
            }
        }
        self.nodes.push(CNode {
            is_point: false,
            p1: (0.0, 0.0),
            p2: (0.0, 0.0),
            center: new_center,
            radius: new_radius,
            children: c,
            edge_num: -1,
            geom_type: new_geom_type,
            pt_outside: (0.0, 0.0),
        });
        self.nodes.len() - 1
    }

    fn sort_nodes(&self, nodes: &mut Vec<usize>) {
        nodes.sort_by(|a, b| {
            let ca = &self.nodes[*a].center;
            let cb = &self.nodes[*b].center;
            let u1 = geohash_point_as_int(rad2deg(ca.lon), rad2deg(ca.lat));
            let u2 = geohash_point_as_int(rad2deg(cb.lon), rad2deg(cb.lat));
            u1.cmp(&u2)
        });
    }

    fn merge(&mut self, mut nodes: Vec<usize>) -> usize {
        let mut num_children = nodes.len();
        while num_children > 1 {
            let mut parents: Vec<usize> = Vec::new();
            let mut inodes: Vec<usize> = Vec::new();
            let mut inode_num = 0usize;
            for j in 0..num_children {
                inode_num = j % CIRC_NODE_SIZE;
                if inode_num == 0 {
                    inodes = Vec::new();
                }
                inodes.push(nodes[j]);
                if inode_num == CIRC_NODE_SIZE - 1 {
                    let n = self.internal_new(std::mem::take(&mut inodes));
                    parents.push(n);
                }
            }
            if inode_num == 0 {
                parents.push(inodes[0]);
            } else if inode_num < CIRC_NODE_SIZE - 1 {
                let n = self.internal_new(std::mem::take(&mut inodes));
                parents.push(n);
            }
            num_children = parents.len();
            nodes = parents;
        }
        nodes[0]
    }

    fn circ_tree_new(&mut self, pa: &PtArray) -> Option<usize> {
        let n = pa.npoints();
        if n < 1 {
            return None;
        }
        if n == 1 {
            return Some(self.leaf_point_new(pa));
        }
        let mut nodes = Vec::new();
        for i in 0..n - 1 {
            if let Some(nd) = self.leaf_new(pa, i) {
                nodes.push(nd);
            }
        }
        if nodes.is_empty() {
            return Some(self.leaf_point_new(pa));
        }
        Some(self.merge(nodes))
    }

    pub fn get_point(&self, ni: usize) -> (f64, f64) {
        let n = &self.nodes[ni];
        if n.children.is_empty() {
            n.p1
        } else {
            self.get_point(n.children[0])
        }
    }

    pub fn get_point_outside(&self) -> (f64, f64) {
        let mut c = geog2cart(&self.nodes[self.root].center);
        vector_scale(&mut c, -1.0);
        let g = cart2geog(&c);
        (rad2deg(g.lon), rad2deg(g.lat))
    }

    pub fn contains_point(&self, ni: usize, pt: (f64, f64), pt_outside: (f64, f64)) -> i32 {
        let node = &self.nodes[ni];
        let stab = GEdge { start: geographic_point_init(pt.0, pt.1), end: geographic_point_init(pt_outside.0, pt_outside.1) };
        let s1 = geog2cart(&stab.start);
        let s2 = geog2cart(&stab.end);
        let d = edge_distance_to_point(&stab, &node.center, None);
        if (d - FPT) <= node.radius {
            if node.children.is_empty() {
                let e = GEdge {
                    start: geographic_point_init(node.p1.0, node.p1.1),
                    end: geographic_point_init(node.p2.0, node.p2.1),
                };
                let e1 = geog2cart(&e.start);
                let e2 = geog2cart(&e.end);
                let inter = edge_intersects(&s1, &s2, &e1, &e2);
                if inter & PIR_INTERSECTS != 0 {
                    if inter & PIR_B_TOUCH_RIGHT != 0 || inter & PIR_COLINEAR != 0 {
                        return 0;
                    }
                    return 1;
                }
            } else {
                let mut c = 0;
                for &ch in &node.children {
                    c += self.contains_point(ch, pt, pt_outside);
                }
                return c % 2;
            }
        }
        0
    }

    fn collection_tree(&mut self, g: &Geom, stored: Option<GB>) -> GRes<Option<usize>> {
        if g.is_empty() {
            return Ok(None);
        }
        match (&g.body, g.typ) {
            (Body::Pts(pa), POINTTYPE) => {
                let n = self.circ_tree_new(pa).ok_or("empty")?;
                self.nodes[n].geom_type = POINTTYPE;
                Ok(Some(n))
            }
            (Body::Pts(pa), LINETYPE) => {
                let n = self.circ_tree_new(pa).ok_or("empty")?;
                self.nodes[n].geom_type = LINETYPE;
                Ok(Some(n))
            }
            (Body::Rings(rings), POLYGONTYPE) => {
                let node;
                if rings.len() == 1 {
                    node = self.circ_tree_new(&rings[0]).ok_or("empty")?;
                } else {
                    let mut nodes = Vec::new();
                    for r in rings {
                        if let Some(n) = self.circ_tree_new(r) {
                            nodes.push(n);
                        }
                    }
                    let mut nodes = nodes;
                    let mut sorted = nodes.clone();
                    self.sort_nodes(&mut sorted);
                    nodes = sorted;
                    node = self.merge(nodes);
                }
                self.nodes[node].geom_type = POLYGONTYPE;
                let out = lwpoly_pt_outside(rings, g, stored)?;
                self.nodes[node].pt_outside = out.unwrap_or((0.0, 0.0));
                Ok(Some(node))
            }
            (Body::Coll(c), t) if matches!(t, MULTIPOINTTYPE | MULTILINETYPE | MULTIPOLYGONTYPE | COLLECTIONTYPE) => {
                if c.len() == 1 {
                    return self.collection_tree(&c[0], None);
                }
                let mut nodes = Vec::new();
                for sub in c {
                    if let Some(n) = self.collection_tree(sub, None)? {
                        nodes.push(n);
                    }
                }
                self.sort_nodes(&mut nodes);
                if nodes.is_empty() {
                    return Ok(None);
                }
                let node = self.merge(nodes);
                self.nodes[node].geom_type = t;
                Ok(Some(node))
            }
            _ => Err(format!(
                "Unable to calculate spherical index tree for type {}",
                lwtype_name(g.typ)
            )),
        }
    }

    /// `lwgeom_calculate_circ_tree`.
    pub fn from_geom(g: &Geom, stored: Option<GB>) -> GRes<Option<Tree>> {
        let mut t = Tree::default();
        match t.collection_tree(g, stored)? {
            Some(r) => {
                t.root = r;
                Ok(Some(t))
            }
            None => Ok(None),
        }
    }
}

fn circ_center_spherical(c1: &GPt, c2: &GPt, distance: f64, offset: f64) -> Option<GPt> {
    let dir = sphere_direction(c1, c2, distance);
    if dir.is_nan() {
        return None;
    }
    sphere_project(c1, offset, dir)
}

fn circ_center_cartesian(c1: &GPt, c2: &GPt, distance: f64, offset: f64) -> GPt {
    let proportion = offset / distance;
    let p1 = geog2cart(c1);
    let p2 = geog2cart(c2);
    let mut p1p2 = P3 { x: p2.x - p1.x, y: p2.y - p1.y, z: p2.z - p1.z };
    p1p2.x *= proportion;
    p1p2.y *= proportion;
    p1p2.z *= proportion;
    let mut pc = P3 { x: p1.x + p1p2.x, y: p1.y + p1p2.y, z: p1.z + p1p2.z };
    normalize(&mut pc);
    cart2geog(&pc)
}

fn circ_node_min_distance(n1: &CNode, n2: &CNode) -> f64 {
    let d = sphere_distance(&n1.center, &n2.center);
    let (r1, r2) = (n1.radius, n2.radius);
    if d < r1 + r2 {
        return 0.0;
    }
    d - r1 - r2
}

fn circ_node_max_distance(n1: &CNode, n2: &CNode) -> f64 {
    sphere_distance(&n1.center, &n2.center) + n1.radius + n2.radius
}

fn internal_nodes_sort(t: &mut Tree, ni: usize, target_center: GPt) {
    let children = t.nodes[ni].children.clone();
    let mut v: Vec<(usize, f64)> = children
        .iter()
        .map(|&c| (c, sphere_distance(&t.nodes[c].center, &target_center)))
        .collect();
    v.sort_by(|a, b| {
        if a.1 < b.1 {
            std::cmp::Ordering::Less
        } else if a.1 > b.1 {
            std::cmp::Ordering::Greater
        } else {
            std::cmp::Ordering::Equal
        }
    });
    t.nodes[ni].children = v.into_iter().map(|x| x.0).collect();
}

pub struct DistState {
    pub min_dist: f64,
    pub max_dist: f64,
    pub closest1: GPt,
    pub closest2: GPt,
}

pub fn circ_tree_distance_tree_internal(
    t1: &mut Tree,
    i1: usize,
    t2: &mut Tree,
    i2: usize,
    threshold: f64,
    st: &mut DistState,
) -> f64 {
    if st.min_dist < threshold || st.min_dist == 0.0 {
        return st.min_dist;
    }
    if circ_node_min_distance(&t1.nodes[i1], &t2.nodes[i2]) > st.max_dist {
        return FLT_MAX;
    }
    let max = circ_node_max_distance(&t1.nodes[i1], &t2.nodes[i2]);
    if max < st.max_dist {
        st.max_dist = max;
    }
    let (gt1, gt2) = (t1.nodes[i1].geom_type, t2.nodes[i2].geom_type);
    if gt1 == POLYGONTYPE && gt2 != 0 && !lwtype_is_collection(gt2) {
        let pt = t2.get_point(i2);
        if t1.contains_point(i1, pt, t1.nodes[i1].pt_outside) != 0 {
            st.min_dist = 0.0;
            st.closest1 = geographic_point_init(pt.0, pt.1);
            st.closest2 = geographic_point_init(pt.0, pt.1);
            return st.min_dist;
        }
    }
    if gt2 == POLYGONTYPE && gt1 != 0 && !lwtype_is_collection(gt1) {
        let pt = t1.get_point(i1);
        if t2.contains_point(i2, pt, t2.nodes[i2].pt_outside) != 0 {
            st.closest1 = geographic_point_init(pt.0, pt.1);
            st.closest2 = geographic_point_init(pt.0, pt.1);
            st.min_dist = 0.0;
            return st.min_dist;
        }
    }
    let leaf1 = t1.nodes[i1].children.is_empty();
    let leaf2 = t2.nodes[i2].children.is_empty();
    if leaf1 && leaf2 {
        let n1 = t1.nodes[i1].clone();
        let n2 = t2.nodes[i2].clone();
        let d;
        let close1;
        let close2;
        if n1.is_point || n2.is_point {
            if n1.is_point && n2.is_point {
                let gp1 = geographic_point_init(n1.p1.0, n1.p1.1);
                let gp2 = geographic_point_init(n2.p1.0, n2.p1.1);
                close1 = gp1;
                close2 = gp2;
                d = sphere_distance(&gp1, &gp2);
            } else if n1.is_point {
                let gp1 = geographic_point_init(n1.p1.0, n1.p1.1);
                let e = GEdge {
                    start: geographic_point_init(n2.p1.0, n2.p1.1),
                    end: geographic_point_init(n2.p2.0, n2.p2.1),
                };
                close1 = gp1;
                let mut c2 = GPt::default();
                d = edge_distance_to_point(&e, &gp1, Some(&mut c2));
                close2 = c2;
            } else {
                let gp2 = geographic_point_init(n2.p1.0, n2.p1.1);
                let e = GEdge {
                    start: geographic_point_init(n1.p1.0, n1.p1.1),
                    end: geographic_point_init(n1.p2.0, n1.p2.1),
                };
                close2 = gp2;
                let mut c1 = GPt::default();
                d = edge_distance_to_point(&e, &gp2, Some(&mut c1));
                close1 = c1;
            }
        } else {
            let e1 = GEdge {
                start: geographic_point_init(n1.p1.0, n1.p1.1),
                end: geographic_point_init(n1.p2.0, n1.p2.1),
            };
            let e2 = GEdge {
                start: geographic_point_init(n2.p1.0, n2.p1.1),
                end: geographic_point_init(n2.p2.0, n2.p2.1),
            };
            let a1 = geog2cart(&e1.start);
            let a2 = geog2cart(&e1.end);
            let b1 = geog2cart(&e2.start);
            let b2 = geog2cart(&e2.end);
            if edge_intersects(&a1, &a2, &b1, &b2) != 0 {
                d = 0.0;
                let mut g = GPt::default();
                edge_intersection(&e1, &e2, &mut g);
                close1 = g;
                close2 = g;
            } else {
                let mut c1 = GPt::default();
                let mut c2 = GPt::default();
                d = edge_distance_to_edge(&e1, &e2, Some(&mut c1), Some(&mut c2));
                close1 = c1;
                close2 = c2;
            }
        }
        if d < st.min_dist {
            st.min_dist = d;
            st.closest1 = close1;
            st.closest2 = close2;
        }
        return d;
    }
    let mut d_min = FLT_MAX;
    let fmin = |a: f64, b: f64| if a < b { a } else { b };
    if gt1 != 0 && lwtype_is_collection(gt1) {
        let c2 = t2.nodes[i2].center;
        internal_nodes_sort(t1, i1, c2);
        for ch in t1.nodes[i1].children.clone() {
            let d = circ_tree_distance_tree_internal(t1, ch, t2, i2, threshold, st);
            d_min = fmin(d_min, d);
        }
    } else if gt2 != 0 && lwtype_is_collection(gt2) {
        let c1 = t1.nodes[i1].center;
        internal_nodes_sort(t2, i2, c1);
        for ch in t2.nodes[i2].children.clone() {
            let d = circ_tree_distance_tree_internal(t1, i1, t2, ch, threshold, st);
            d_min = fmin(d_min, d);
        }
    } else if !leaf1 {
        let c2 = t2.nodes[i2].center;
        internal_nodes_sort(t1, i1, c2);
        for ch in t1.nodes[i1].children.clone() {
            let d = circ_tree_distance_tree_internal(t1, ch, t2, i2, threshold, st);
            d_min = fmin(d_min, d);
        }
    } else if !leaf2 {
        let c1 = t1.nodes[i1].center;
        internal_nodes_sort(t2, i2, c1);
        for ch in t2.nodes[i2].children.clone() {
            let d = circ_tree_distance_tree_internal(t1, i1, t2, ch, threshold, st);
            d_min = fmin(d_min, d);
        }
    }
    d_min
}

pub fn circ_tree_distance_tree(t1: &mut Tree, t2: &mut Tree, s: &Spheroid, threshold: f64) -> f64 {
    let threshold_radians = 0.95 * threshold / s.radius;
    let mut st = DistState {
        min_dist: FLT_MAX,
        max_dist: FLT_MAX,
        closest1: GPt::default(),
        closest2: GPt::default(),
    };
    let (r1, r2) = (t1.root, t2.root);
    circ_tree_distance_tree_internal(t1, r1, t2, r2, threshold_radians, &mut st);
    if s.a == s.b {
        s.radius * sphere_distance(&st.closest1, &st.closest2)
    } else {
        spheroid_distance(&st.closest1, &st.closest2, s)
    }
}

/// `CircTreePIP`: `stored` = caja almacenada de la geometría del árbol.
pub fn circ_tree_pip(tree: &Tree, g: &Geom, stored: Option<GB>, in_point: (f64, f64)) -> GRes<bool> {
    if g.typ == POLYGONTYPE || g.typ == MULTIPOLYGONTYPE {
        let gbox1 = match stored {
            Some(b) => b,
            None => gbox_geodetic(g)?.unwrap_or_default(),
        };
        let in_g = geographic_point_init(in_point.0, in_point.1);
        let in3 = geog2cart(&in_g);
        if !gb_contains_point3d(&gbox1, &in3) {
            return Ok(false);
        }
        let outside = match gbox_pt_outside(&gbox1) {
            Some(o) => o,
            None => tree.get_point_outside(),
        };
        Ok(tree.contains_point(tree.root, in_point, outside) != 0)
    } else {
        Ok(false)
    }
}

/// `lwgeom_startpoint` (2D).
pub fn geom_startpoint(g: &Geom) -> Option<(f64, f64)> {
    if g.is_empty() {
        return None;
    }
    match &g.body {
        Body::Pts(pa) => {
            let p = pa.point(0);
            Some((p[0], p[1]))
        }
        Body::Rings(r) => {
            let p = r.first()?.point(0);
            Some((p[0], p[1]))
        }
        Body::Coll(c) => {
            for sub in c {
                if let Some(p) = geom_startpoint(sub) {
                    return Some(p);
                }
            }
            None
        }
    }
}

/// `geography_tree_distance`.
pub fn geography_tree_distance(
    g1: &Geom,
    st1: Option<GB>,
    g2: &Geom,
    st2: Option<GB>,
    s: &Spheroid,
    tolerance: f64,
) -> GRes<f64> {
    let t1 = Tree::from_geom(g1, st1)?;
    let t2 = Tree::from_geom(g2, st2)?;
    let (mut t1, mut t2) = match (t1, t2) {
        (Some(a), Some(b)) => (a, b),
        _ => return Err("circ tree of empty geometry".into()),
    };
    let pt1 = geom_startpoint(g1);
    let pt2 = geom_startpoint(g2);
    let in1 = match pt2 {
        Some(p) => circ_tree_pip(&t1, g1, st1, p)?,
        None => false,
    };
    let in2 = if in1 {
        true
    } else {
        match pt1 {
            Some(p) => circ_tree_pip(&t2, g2, st2, p)?,
            None => false,
        }
    };
    if in1 || in2 {
        Ok(0.0)
    } else {
        Ok(circ_tree_distance_tree(&mut t1, &mut t2, s, tolerance))
    }
}
