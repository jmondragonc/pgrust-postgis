//! Portado de liblwgeom/lwgeodetic.c (primera parte: matemática esférica,
//! predicados de arista, cajas geocéntricas y segmentación). Las constantes de
//! tolerancia son las de lwgeodetic.h (FP_TOLERANCE = 5e-14).
#![allow(dead_code)]

use std::f64::consts::{FRAC_PI_2, PI};

pub const FPT: f64 = 5e-14;

#[inline]
pub fn fp_equals(a: f64, b: f64) -> bool {
    (a - b).abs() <= FPT
}
#[inline]
pub fn fp_is_zero(a: f64) -> bool {
    a.abs() <= FPT
}
#[inline]
fn fp_min(a: f64, b: f64) -> f64 {
    if a < b {
        a
    } else {
        b
    }
}
#[inline]
fn fp_max(a: f64, b: f64) -> f64 {
    if a > b {
        a
    } else {
        b
    }
}
#[inline]
pub fn signum(n: f64) -> f64 {
    ((n > 0.0) as i32 - (n < 0.0) as i32) as f64
}
#[inline]
pub fn deg2rad(d: f64) -> f64 {
    PI * d / 180.0
}
#[inline]
pub fn rad2deg(r: f64) -> f64 {
    180.0 * r / PI
}

extern "C" {
    fn remainder(x: f64, y: f64) -> f64;
}
fn rem(x: f64, y: f64) -> f64 {
    unsafe { remainder(x, y) }
}

#[derive(Clone, Copy, Debug, Default, PartialEq)]
pub struct P3 {
    pub x: f64,
    pub y: f64,
    pub z: f64,
}

/// GEOGRAPHIC_POINT (radianes).
#[derive(Clone, Copy, Debug, Default)]
pub struct GPt {
    pub lon: f64,
    pub lat: f64,
}

#[derive(Clone, Copy, Debug, Default)]
pub struct GEdge {
    pub start: GPt,
    pub end: GPt,
}

/// GBOX geocéntrico (solo xyz).
#[derive(Clone, Copy, Debug, Default)]
pub struct GB {
    pub xmin: f64,
    pub xmax: f64,
    pub ymin: f64,
    pub ymax: f64,
    pub zmin: f64,
    pub zmax: f64,
}

pub const PIR_NO_INTERACT: i32 = 0x00;
pub const PIR_INTERSECTS: i32 = 0x01;
pub const PIR_COLINEAR: i32 = 0x02;
pub const PIR_A_TOUCH_RIGHT: i32 = 0x04;
pub const PIR_A_TOUCH_LEFT: i32 = 0x08;
pub const PIR_B_TOUCH_RIGHT: i32 = 0x10;
pub const PIR_B_TOUCH_LEFT: i32 = 0x20;

pub fn longitude_radians_normalize(mut lon: f64) -> f64 {
    if lon == -1.0 * PI {
        return PI;
    }
    if lon == -2.0 * PI {
        return 0.0;
    }
    if lon > 2.0 * PI {
        lon = rem(lon, 2.0 * PI);
    }
    if lon < -2.0 * PI {
        lon = rem(lon, -2.0 * PI);
    }
    if lon > PI {
        lon = -2.0 * PI + lon;
    }
    if lon < -1.0 * PI {
        lon = 2.0 * PI + lon;
    }
    if lon == -2.0 * PI {
        lon *= -1.0;
    }
    lon
}

pub fn latitude_radians_normalize(mut lat: f64) -> f64 {
    if lat > 2.0 * PI {
        lat = rem(lat, 2.0 * PI);
    }
    if lat < -2.0 * PI {
        lat = rem(lat, -2.0 * PI);
    }
    if lat > PI {
        lat = PI - lat;
    }
    if lat < -1.0 * PI {
        lat = -1.0 * PI - lat;
    }
    if lat > FRAC_PI_2 {
        lat = PI - lat;
    }
    if lat < -1.0 * FRAC_PI_2 {
        lat = -1.0 * PI - lat;
    }
    lat
}

pub fn longitude_degrees_normalize(mut lon: f64) -> f64 {
    if lon > 360.0 {
        lon = rem(lon, 360.0);
    }
    if lon < -360.0 {
        lon = rem(lon, -360.0);
    }
    if lon > 180.0 {
        lon = -360.0 + lon;
    }
    if lon < -180.0 {
        lon = 360.0 + lon;
    }
    if lon == -180.0 {
        return 180.0;
    }
    if lon == -360.0 {
        return 0.0;
    }
    lon
}

pub fn latitude_degrees_normalize(mut lat: f64) -> f64 {
    if lat > 360.0 {
        lat = rem(lat, 360.0);
    }
    if lat < -360.0 {
        lat = rem(lat, -360.0);
    }
    if lat > 180.0 {
        lat = 180.0 - lat;
    }
    if lat < -180.0 {
        lat = -180.0 - lat;
    }
    if lat > 90.0 {
        lat = 180.0 - lat;
    }
    if lat < -90.0 {
        lat = -180.0 - lat;
    }
    lat
}

pub fn point_shift(p: &mut GPt, shift: f64) {
    let lon = p.lon + shift;
    if lon > PI {
        p.lon = -1.0 * PI + (lon - PI);
    } else {
        p.lon = lon;
    }
}

pub fn geographic_point_equals(g1: &GPt, g2: &GPt) -> bool {
    fp_equals(g1.lat, g2.lat) && fp_equals(g1.lon, g2.lon)
}

pub fn geographic_point_init(lon: f64, lat: f64) -> GPt {
    GPt {
        lat: latitude_radians_normalize(deg2rad(lat)),
        lon: longitude_radians_normalize(deg2rad(lon)),
    }
}

pub fn geog2cart(g: &GPt) -> P3 {
    P3 { x: g.lat.cos() * g.lon.cos(), y: g.lat.cos() * g.lon.sin(), z: g.lat.sin() }
}

pub fn cart2geog(p: &P3) -> GPt {
    GPt { lon: p.y.atan2(p.x), lat: p.z.asin() }
}

pub fn ll2cart(x: f64, y: f64) -> P3 {
    let x_rad = PI * x / 180.0;
    let y_rad = PI * y / 180.0;
    let cos_y_rad = y_rad.cos();
    P3 { x: cos_y_rad * x_rad.cos(), y: cos_y_rad * x_rad.sin(), z: y_rad.sin() }
}

pub fn dot_product(p1: &P3, p2: &P3) -> f64 {
    (p1.x * p2.x) + (p1.y * p2.y) + (p1.z * p2.z)
}

pub fn cross_product(a: &P3, b: &P3) -> P3 {
    P3 { x: a.y * b.z - a.z * b.y, y: a.z * b.x - a.x * b.z, z: a.x * b.y - a.y * b.x }
}

pub fn vector_sum(a: &P3, b: &P3) -> P3 {
    P3 { x: a.x + b.x, y: a.y + b.y, z: a.z + b.z }
}

pub fn vector_difference(a: &P3, b: &P3) -> P3 {
    P3 { x: a.x - b.x, y: a.y - b.y, z: a.z - b.z }
}

pub fn vector_scale(n: &mut P3, scale: f64) {
    n.x *= scale;
    n.y *= scale;
    n.z *= scale;
}

pub fn normalize(p: &mut P3) {
    let d = (p.x * p.x + p.y * p.y + p.z * p.z).sqrt();
    if fp_is_zero(d) {
        p.x = 0.0;
        p.y = 0.0;
        p.z = 0.0;
        return;
    }
    p.x /= d;
    p.y /= d;
    p.z /= d;
}

fn normalize2d(p: &mut (f64, f64)) {
    let d = (p.0 * p.0 + p.1 * p.1).sqrt();
    if fp_is_zero(d) {
        p.0 = 0.0;
        p.1 = 0.0;
        return;
    }
    p.0 /= d;
    p.1 /= d;
}

pub fn vector_angle(v1: &P3, v2: &P3) -> f64 {
    let mut normal = cross_product(v1, v2);
    normalize(&mut normal);
    let v3 = cross_product(&normal, v1);
    let x = dot_product(v1, v2);
    let y = dot_product(v2, &v3);
    y.atan2(x)
}

pub fn unit_normal(p1: &P3, p2: &P3) -> P3 {
    let p_dot = dot_product(p1, p2);
    let p3 = if p_dot < 0.0 {
        let mut p3 = vector_sum(p1, p2);
        normalize(&mut p3);
        p3
    } else if p_dot > 0.95 {
        let mut p3 = vector_difference(p2, p1);
        normalize(&mut p3);
        p3
    } else {
        *p2
    };
    let mut normal = cross_product(p1, &p3);
    normalize(&mut normal);
    normal
}

pub fn vector_rotate(v1: &P3, v2: &P3, angle: f64) -> P3 {
    let cos_a = angle.cos();
    let sin_a = angle.sin();
    let u = unit_normal(v1, v2);
    let uxuy = u.x * u.y;
    let uxuz = u.x * u.z;
    let uyuz = u.y * u.z;
    let ux2 = u.x * u.x;
    let uy2 = u.y * u.y;
    let uz2 = u.z * u.z;
    let rxx = cos_a + ux2 * (1.0 - cos_a);
    let rxy = uxuy * (1.0 - cos_a) - u.z * sin_a;
    let rxz = uxuz * (1.0 - cos_a) + u.y * sin_a;
    let ryx = uxuy * (1.0 - cos_a) + u.z * sin_a;
    let ryy = cos_a + uy2 * (1.0 - cos_a);
    let ryz = uyuz * (1.0 - cos_a) - u.x * sin_a;
    let rzx = uxuz * (1.0 - cos_a) - u.y * sin_a;
    let rzy = uyuz * (1.0 - cos_a) + u.x * sin_a;
    let rzz = cos_a + uz2 * (1.0 - cos_a);
    let mut n = P3 {
        x: rxx * v1.x + rxy * v1.y + rxz * v1.z,
        y: ryx * v1.x + ryy * v1.y + ryz * v1.z,
        z: rzx * v1.x + rzy * v1.y + rzz * v1.z,
    };
    normalize(&mut n);
    n
}

pub fn robust_cross_product(p: &GPt, q: &GPt) -> P3 {
    let lon_qpp = (q.lon + p.lon) / -2.0;
    let lon_qmp = (q.lon - p.lon) / 2.0;
    let sin_p_lat_minus_q_lat = (p.lat - q.lat).sin();
    let sin_p_lat_plus_q_lat = (p.lat + q.lat).sin();
    let sin_lon_qpp = lon_qpp.sin();
    let sin_lon_qmp = lon_qmp.sin();
    let cos_lon_qpp = lon_qpp.cos();
    let cos_lon_qmp = lon_qmp.cos();
    P3 {
        x: sin_p_lat_minus_q_lat * sin_lon_qpp * cos_lon_qmp - sin_p_lat_plus_q_lat * cos_lon_qpp * sin_lon_qmp,
        y: sin_p_lat_minus_q_lat * cos_lon_qpp * cos_lon_qmp + sin_p_lat_plus_q_lat * sin_lon_qpp * sin_lon_qmp,
        z: p.lat.cos() * q.lat.cos() * (q.lon - p.lon).sin(),
    }
}

pub fn x_to_z(p: &mut P3) {
    let tmp = p.z;
    p.z = p.x;
    p.x = tmp;
}

pub fn y_to_z(p: &mut P3) {
    let tmp = p.z;
    p.z = p.y;
    p.y = tmp;
}

pub fn crosses_dateline(s: &GPt, e: &GPt) -> bool {
    let sign_s = signum(s.lon);
    let sign_e = signum(e.lon);
    let ss = s.lon.abs();
    let ee = e.lon.abs();
    if sign_s == sign_e {
        false
    } else {
        let dl = ss + ee;
        if dl < PI {
            false
        } else if fp_equals(dl, PI) {
            false
        } else {
            true
        }
    }
}

pub fn edge_point_side(e: &GEdge, p: &GPt) -> i32 {
    let mut normal = robust_cross_product(&e.start, &e.end);
    normalize(&mut normal);
    let pt = geog2cart(p);
    let w = dot_product(&normal, &pt);
    if fp_is_zero(w) {
        return 0;
    }
    if w < 0.0 {
        -1
    } else {
        1
    }
}

pub fn edge_point_on_plane(e: &GEdge, p: &GPt) -> bool {
    edge_point_side(e, p) == 0
}

pub fn edge_point_in_cone(e: &GEdge, p: &GPt) -> bool {
    let vs = geog2cart(&e.start);
    let ve = geog2cart(&e.end);
    if vs.x == -1.0 * ve.x && vs.y == -1.0 * ve.y && vs.z == -1.0 * ve.z {
        return true;
    }
    let vp = geog2cart(p);
    let mut vcp = vector_sum(&vs, &ve);
    normalize(&mut vcp);
    let vs_dot_vcp = dot_product(&vs, &vcp);
    let vp_dot_vcp = dot_product(&vp, &vcp);
    vp_dot_vcp > vs_dot_vcp || (vp_dot_vcp - vs_dot_vcp).abs() < 2e-16
}

pub fn edge_contains_coplanar_point(e: &GEdge, p: &GPt) -> bool {
    let slon = e.start.lon.abs() + e.end.lon.abs();
    let dlon = (e.start.lon.abs() - e.end.lon.abs()).abs();
    let slat = e.start.lat + e.end.lat;
    let mut g = *e;
    let mut q = *p;

    if fp_equals(g.start.lon, g.end.lon) {
        if !fp_equals(q.lon, g.start.lon) {
            return false;
        }
        return (g.start.lat <= q.lat && q.lat <= g.end.lat) || (g.end.lat <= q.lat && q.lat <= g.start.lat);
    }

    if fp_equals(slon, PI) && (signum(g.start.lon) != signum(g.end.lon) || fp_equals(dlon, PI)) {
        if fp_equals(slat, 0.0) {
            return true;
        }
        if slat > 0.0 && fp_equals(q.lat, FRAC_PI_2) {
            return true;
        }
        if slat < 0.0 && fp_equals(q.lat, -1.0 * FRAC_PI_2) {
            return true;
        }
        if !fp_equals(q.lon, g.start.lon) {
            return false;
        }
        if slat > 0.0 {
            return q.lat > fp_min(g.start.lat, g.end.lat);
        } else {
            return q.lat < fp_max(g.start.lat, g.end.lat);
        }
    } else if slon > PI && signum(g.start.lon) != signum(g.end.lon) {
        if g.start.lon > 0.0 {
            g.start.lon -= PI;
        } else {
            g.start.lon += PI;
        }
        if g.end.lon > 0.0 {
            g.end.lon -= PI;
        } else {
            g.end.lon += PI;
        }
        if q.lon > 0.0 {
            q.lon -= PI;
        } else {
            q.lon += PI;
        }
    }

    (g.start.lon <= q.lon && q.lon <= g.end.lon) || (g.end.lon <= q.lon && q.lon <= g.start.lon)
}

pub fn sphere_distance(s: &GPt, e: &GPt) -> f64 {
    if fp_equals(s.lat, e.lat) && fp_equals(s.lon, e.lon) {
        return 0.0;
    }
    let d_lon = e.lon - s.lon;
    let cos_d_lon = d_lon.cos();
    let cos_lat_e = e.lat.cos();
    let sin_lat_e = e.lat.sin();
    let cos_lat_s = s.lat.cos();
    let sin_lat_s = s.lat.sin();
    let a1 = pow2(cos_lat_e * d_lon.sin());
    let a2 = pow2(cos_lat_s * sin_lat_e - sin_lat_s * cos_lat_e * cos_d_lon);
    let a = (a1 + a2).sqrt();
    let b = sin_lat_s * sin_lat_e + cos_lat_s * cos_lat_e * cos_d_lon;
    a.atan2(b)
}

#[inline]
fn pow2(x: f64) -> f64 {
    x * x
}

pub fn sphere_distance_cartesian(s: &P3, e: &P3) -> f64 {
    fp_min(1.0, dot_product(s, e)).acos()
}

pub fn sphere_direction(s: &GPt, e: &GPt, d: f64) -> f64 {
    if fp_is_zero(s.lat.cos()) {
        return if s.lat > 0.0 { PI } else { 0.0 };
    }
    let f = (e.lat.sin() - s.lat.sin() * d.cos()) / (d.sin() * s.lat.cos());
    let mut heading;
    if fp_equals(f, 1.0) {
        heading = 0.0;
    } else if fp_equals(f, -1.0) {
        heading = PI;
    } else {
        heading = f.acos();
    }
    if (e.lon - s.lon).sin() < 0.0 {
        heading = -1.0 * heading;
    }
    heading
}

pub fn edge_contains_point(e: &GEdge, p: &GPt) -> bool {
    edge_point_in_cone(e, p) && edge_point_on_plane(e, p)
}

pub fn z_to_latitude(z: f64, top: bool) -> f64 {
    let sign = signum(z);
    let mut tlat = z.acos();
    if fp_is_zero(z) {
        return if top { FRAC_PI_2 } else { -1.0 * FRAC_PI_2 };
    }
    if tlat.abs() > FRAC_PI_2 {
        tlat = sign * (PI - tlat.abs());
    } else {
        tlat = sign * tlat;
    }
    tlat
}

/// Devuelve 0 (no), 1 (sí) o 2 (cruce colineal).
pub fn edge_intersection(e1: &GEdge, e2: &GEdge, g: &mut GPt) -> i32 {
    if geographic_point_equals(&e1.start, &e2.start) {
        *g = e1.start;
        return 1;
    }
    if geographic_point_equals(&e1.end, &e2.end) {
        *g = e1.end;
        return 1;
    }
    if geographic_point_equals(&e1.end, &e2.start) {
        *g = e1.end;
        return 1;
    }
    if geographic_point_equals(&e1.start, &e2.end) {
        *g = e1.start;
        return 1;
    }

    let mut ea = robust_cross_product(&e1.start, &e1.end);
    normalize(&mut ea);
    let mut eb = robust_cross_product(&e2.start, &e2.end);
    normalize(&mut eb);
    if fp_equals(dot_product(&ea, &eb).abs(), 1.0) {
        if edge_contains_point(e1, &e2.start) {
            *g = e2.start;
            return 2;
        }
        if edge_contains_point(e1, &e2.end) {
            *g = e2.end;
            return 2;
        }
        if edge_contains_point(e2, &e1.start) {
            *g = e1.start;
            return 2;
        }
        if edge_contains_point(e2, &e1.end) {
            *g = e1.end;
            return 2;
        }
    }
    let v = unit_normal(&ea, &eb);
    g.lat = v.z.atan2((v.x * v.x + v.y * v.y).sqrt());
    g.lon = v.y.atan2(v.x);
    if edge_contains_point(e1, g) && edge_contains_point(e2, g) {
        return 1;
    } else {
        g.lat = -1.0 * g.lat;
        g.lon = g.lon + PI;
        if g.lon > PI {
            g.lon = -1.0 * (2.0 * PI - g.lon);
        }
        if edge_contains_point(e1, g) && edge_contains_point(e2, g) {
            return 1;
        }
    }
    0
}

pub fn edge_distance_to_point(e: &GEdge, gp: &GPt, closest: Option<&mut GPt>) -> f64 {
    let mut d1 = 1000000000.0;
    if geographic_point_equals(&e.start, &e.end) {
        if let Some(c) = closest {
            *c = e.start;
        }
        return sphere_distance(&e.start, gp);
    }
    let mut n = robust_cross_product(&e.start, &e.end);
    normalize(&mut n);
    let p = geog2cart(gp);
    let dp = dot_product(&p, &n);
    vector_scale(&mut n, dp);
    let mut k = vector_difference(&p, &n);
    normalize(&mut k);
    let gk = cart2geog(&k);
    if edge_point_in_cone(e, &gk) {
        d1 = sphere_distance(gp, &gk);
    }
    let d2 = sphere_distance(gp, &e.start);
    let d3 = sphere_distance(gp, &e.end);
    let mut d_nearest = d1;
    let mut g_nearest = gk;
    if d2 < d_nearest {
        d_nearest = d2;
        g_nearest = e.start;
    }
    if d3 < d_nearest {
        d_nearest = d3;
        g_nearest = e.end;
    }
    if let Some(c) = closest {
        *c = g_nearest;
    }
    d_nearest
}

pub fn edge_distance_to_edge(e1: &GEdge, e2: &GEdge, closest1: Option<&mut GPt>, closest2: Option<&mut GPt>) -> f64 {
    let mut gcp1s = GPt::default();
    let mut gcp1e = GPt::default();
    let mut gcp2s = GPt::default();
    let mut gcp2e = GPt::default();
    let d1s = edge_distance_to_point(e1, &e2.start, Some(&mut gcp1s));
    let d1e = edge_distance_to_point(e1, &e2.end, Some(&mut gcp1e));
    let d2s = edge_distance_to_point(e2, &e1.start, Some(&mut gcp2s));
    let d2e = edge_distance_to_point(e2, &e1.end, Some(&mut gcp2e));
    let mut d = d1s;
    let mut c1 = gcp1s;
    let mut c2 = e2.start;
    if d1e < d {
        d = d1e;
        c1 = gcp1e;
        c2 = e2.end;
    }
    if d2s < d {
        d = d2s;
        c1 = e1.start;
        c2 = gcp2s;
    }
    if d2e < d {
        d = d2e;
        c1 = e1.end;
        c2 = gcp2e;
    }
    if let Some(c) = closest1 {
        *c = c1;
    }
    if let Some(c) = closest2 {
        *c = c2;
    }
    d
}

pub fn sphere_project(r: &GPt, distance: f64, azimuth: f64) -> Option<GPt> {
    let d = distance;
    let lat1 = r.lat;
    let lon1 = r.lon;
    let lat2 = (lat1.sin() * d.cos() + lat1.cos() * d.sin() * azimuth.cos()).asin();
    let lon2 = if fp_equals(azimuth, PI) || fp_equals(azimuth, 0.0) {
        r.lon
    } else {
        lon1 + (azimuth.sin() * d.sin() * lat1.cos()).atan2(d.cos() - lat1.sin() * lat2.sin())
    };
    if lat2.is_nan() || lon2.is_nan() {
        return None;
    }
    Some(GPt { lat: lat2, lon: lon2 })
}

// ---------------------------------------------------------------------------
// Cajas
// ---------------------------------------------------------------------------

pub fn gb_init_point3d(p: &P3) -> GB {
    GB { xmin: p.x, xmax: p.x, ymin: p.y, ymax: p.y, zmin: p.z, zmax: p.z }
}

pub fn gb_merge_point3d(p: &P3, g: &mut GB) {
    if g.xmin > p.x {
        g.xmin = p.x;
    }
    if g.ymin > p.y {
        g.ymin = p.y;
    }
    if g.zmin > p.z {
        g.zmin = p.z;
    }
    if g.xmax < p.x {
        g.xmax = p.x;
    }
    if g.ymax < p.y {
        g.ymax = p.y;
    }
    if g.zmax < p.z {
        g.zmax = p.z;
    }
}

pub fn gb_contains_point3d(g: &GB, p: &P3) -> bool {
    !(g.xmin > p.x || g.ymin > p.y || g.zmin > p.z || g.xmax < p.x || g.ymax < p.y || g.zmax < p.z)
}

pub fn gb_merge(new_box: &GB, m: &mut GB) {
    if new_box.xmin < m.xmin {
        m.xmin = new_box.xmin;
    }
    if new_box.ymin < m.ymin {
        m.ymin = new_box.ymin;
    }
    if new_box.xmax > m.xmax {
        m.xmax = new_box.xmax;
    }
    if new_box.ymax > m.ymax {
        m.ymax = new_box.ymax;
    }
    if new_box.zmin < m.zmin {
        m.zmin = new_box.zmin;
    }
    if new_box.zmax > m.zmax {
        m.zmax = new_box.zmax;
    }
}

/// `gbox_overlaps` para cajas geodésicas.
pub fn gb_overlaps(g1: &GB, g2: &GB) -> bool {
    if g1.xmax < g2.xmin || g1.ymax < g2.ymin || g1.xmin > g2.xmax || g1.ymin > g2.ymax {
        return false;
    }
    !(g1.zmax < g2.zmin || g1.zmin > g2.zmax)
}

fn d6(g: &GB) -> [f64; 6] {
    [g.xmin, g.xmax, g.ymin, g.ymax, g.zmin, g.zmax]
}

pub fn gbox_angular_height(g: &GB) -> f64 {
    let d = d6(g);
    let mut zmin = f32::MAX as f64;
    let mut zmax = -1.0 * f32::MAX as f64;
    for i in 0..8usize {
        let mut pt = P3 { x: d[i / 4], y: d[2 + (i % 4) / 2], z: d[4 + (i % 2)] };
        normalize(&mut pt);
        if pt.z < zmin {
            zmin = pt.z;
        }
        if pt.z > zmax {
            zmax = pt.z;
        }
    }
    zmax.asin() - zmin.asin()
}

pub fn gbox_angular_width(g: &GB) -> f64 {
    let d = d6(g);
    let mut pt = [P3::default(); 3];
    pt[0].x = g.xmin;
    pt[0].y = g.ymin;
    let magnitude = (pt[0].x * pt[0].x + pt[0].y * pt[0].y).sqrt();
    pt[0].x /= magnitude;
    pt[0].y /= magnitude;
    let mut maxangle = 0.0;
    for j in 0..2usize {
        maxangle = -1.0 * f32::MAX as f64;
        for i in 0..4usize {
            let mut pt_n = P3 { x: d[i / 2], y: d[2 + (i % 2)], z: 0.0 };
            let magnitude = (pt_n.x * pt_n.x + pt_n.y * pt_n.y).sqrt();
            pt_n.x /= magnitude;
            pt_n.y /= magnitude;
            pt_n.z = 0.0;
            let dotprod = pt_n.x * pt[j].x + pt_n.y * pt[j].y;
            let angle = (if dotprod > 1.0 { 1.0 } else { dotprod }).acos();
            if angle > maxangle {
                pt[j + 1] = pt_n;
                maxangle = angle;
            }
        }
    }
    maxangle
}

pub fn gbox_centroid(g: &GB) -> (f64, f64) {
    let d = d6(g);
    let mut pt = P3::default();
    for i in 0..8usize {
        let mut pt_n = P3 { x: d[i / 4], y: d[2 + ((i % 4) / 2)], z: d[4 + (i % 2)] };
        normalize(&mut pt_n);
        pt.x += pt_n.x;
        pt.y += pt_n.y;
        pt.z += pt_n.z;
    }
    pt.x /= 8.0;
    pt.y /= 8.0;
    pt.z /= 8.0;
    normalize(&mut pt);
    let g = cart2geog(&pt);
    (longitude_degrees_normalize(rad2deg(g.lon)), latitude_degrees_normalize(rad2deg(g.lat)))
}

pub fn gbox_check_poles(g: &mut GB) -> bool {
    let mut rv = false;
    if g.xmin < 0.0 && g.xmax > 0.0 && g.ymin < 0.0 && g.ymax > 0.0 {
        if g.zmin > 0.0 && g.zmax > 0.0 {
            g.zmax = 1.0;
        } else if g.zmin < 0.0 && g.zmax < 0.0 {
            g.zmin = -1.0;
        } else {
            g.zmin = -1.0;
            g.zmax = 1.0;
        }
        rv = true;
    }
    if g.xmin < 0.0 && g.xmax > 0.0 && g.zmin < 0.0 && g.zmax > 0.0 {
        if g.ymin > 0.0 && g.ymax > 0.0 {
            g.ymax = 1.0;
        } else if g.ymin < 0.0 && g.ymax < 0.0 {
            g.ymin = -1.0;
        } else {
            g.ymax = 1.0;
            g.ymin = -1.0;
        }
        rv = true;
    }
    if g.ymin < 0.0 && g.ymax > 0.0 && g.zmin < 0.0 && g.zmax > 0.0 {
        if g.xmin > 0.0 && g.xmax > 0.0 {
            g.xmax = 1.0;
        } else if g.xmin < 0.0 && g.xmax < 0.0 {
            g.xmin = -1.0;
        } else {
            g.xmax = 1.0;
            g.xmin = -1.0;
        }
        rv = true;
    }
    rv
}

fn lw_segment_side(p1: (f64, f64), p2: (f64, f64), q: (f64, f64)) -> i32 {
    let side = (q.0 - p1.0) * (p2.1 - p1.1) - (p2.0 - p1.0) * (q.1 - p1.1);
    if side == 0.0 {
        0
    } else {
        signum(side) as i32
    }
}

fn p3d_same(a: &P3, b: &P3) -> bool {
    a.x == b.x && a.y == b.y && a.z == b.z
}

/// Err si la arista es antipodal ("Antipodal (180 degrees long) edge detected!").
pub fn edge_calculate_gbox(a1: &P3, a2: &P3) -> Result<GB, String> {
    let mut gbox = gb_init_point3d(a1);
    gb_merge_point3d(a2, &mut gbox);
    if p3d_same(a1, a2) {
        return Ok(gbox);
    }
    if fp_equals(a1.x, -1.0 * a2.x) && fp_equals(a1.y, -1.0 * a2.y) && fp_equals(a1.z, -1.0 * a2.z) {
        return Err("Antipodal (180 degrees long) edge detected!".to_string());
    }
    let an = unit_normal(a1, a2);
    let a3 = unit_normal(&an, a1);
    let r1 = (1.0, 0.0);
    let r2 = (dot_product(a2, a1), dot_product(a2, &a3));
    let mut x = [P3::default(); 6];
    x[0].x = 1.0;
    x[2].y = 1.0;
    x[4].z = 1.0;
    x[1].x = -1.0;
    x[3].y = -1.0;
    x[5].z = -1.0;
    let o = (0.0, 0.0);
    let o_side = lw_segment_side(r1, r2, o);
    for xi in x.iter() {
        let mut rx = (dot_product(xi, a1), dot_product(xi, &a3));
        normalize2d(&mut rx);
        if lw_segment_side(r1, r2, rx) != o_side {
            let xn = P3 {
                x: rx.0 * a1.x + rx.1 * a3.x,
                y: rx.0 * a1.y + rx.1 * a3.y,
                z: rx.0 * a1.z + rx.1 * a3.z,
            };
            gb_merge_point3d(&xn, &mut gbox);
        }
    }
    Ok(gbox)
}

pub fn gbox_pt_outside(gbox: &GB) -> Option<(f64, f64)> {
    let mut grow = PI / 180.0 / 60.0;
    while grow < PI {
        let mut ge = *gbox;
        if ge.xmin > -1.0 {
            ge.xmin -= grow;
        }
        if ge.ymin > -1.0 {
            ge.ymin -= grow;
        }
        if ge.zmin > -1.0 {
            ge.zmin -= grow;
        }
        if ge.xmax < 1.0 {
            ge.xmax += grow;
        }
        if ge.ymax < 1.0 {
            ge.ymax += grow;
        }
        if ge.zmax < 1.0 {
            ge.zmax += grow;
        }
        let mut corners = [
            P3 { x: ge.xmin, y: ge.ymin, z: ge.zmin },
            P3 { x: ge.xmin, y: ge.ymax, z: ge.zmin },
            P3 { x: ge.xmin, y: ge.ymin, z: ge.zmax },
            P3 { x: ge.xmax, y: ge.ymin, z: ge.zmin },
            P3 { x: ge.xmax, y: ge.ymax, z: ge.zmin },
            P3 { x: ge.xmax, y: ge.ymin, z: ge.zmax },
            P3 { x: ge.xmin, y: ge.ymax, z: ge.zmax },
            P3 { x: ge.xmax, y: ge.ymax, z: ge.zmax },
        ];
        for c in corners.iter_mut() {
            normalize(c);
            if !gb_contains_point3d(gbox, c) {
                let mut pt = *c;
                normalize(&mut pt);
                let g = cart2geog(&pt);
                return Some((rad2deg(g.lon), rad2deg(g.lat)));
            }
        }
        grow *= 2.0;
    }
    None
}

/// `gbox_geocentric_get_gbox_cartesian`: caja plana (lon/lat en grados) que
/// contiene el volumen geocéntrico `g`. Devuelve (xmin, ymin, xmax, ymax).
pub fn gbox_geocentric_get_gbox_cartesian(g: &GB) -> (f64, f64, f64, f64) {
    let corners_raw = [
        (g.xmin, g.ymin, g.zmin),
        (g.xmax, g.ymin, g.zmin),
        (g.xmin, g.ymax, g.zmin),
        (g.xmax, g.ymax, g.zmin),
        (g.xmin, g.ymin, g.zmax),
        (g.xmax, g.ymin, g.zmax),
        (g.xmin, g.ymax, g.zmax),
        (g.xmax, g.ymax, g.zmax),
    ];
    let mut corners = [P3::default(); 8];
    let mut cap_center = P3::default();
    for (i, c) in corners_raw.iter().enumerate() {
        corners[i] = P3 { x: c.0, y: c.1, z: c.2 };
        normalize(&mut corners[i]);
        cap_center.x += corners[i].x;
        cap_center.y += corners[i].y;
        cap_center.z += corners[i].z;
    }
    normalize(&mut cap_center);
    let mut furthest_angle = 0.0f64;
    for c in corners.iter() {
        let angle = vector_angle(&cap_center, c);
        if angle > furthest_angle {
            furthest_angle = angle;
        }
    }
    let cap_angle = furthest_angle;
    let cap_center_g = cart2geog(&cap_center);
    let mut all_longitudes = false;
    let (mut lon0, mut lon1) = (-PI, PI);
    let mut lat0 = cap_center_g.lat - cap_angle;
    if lat0 <= -FRAC_PI_2 {
        lat0 = -FRAC_PI_2;
        all_longitudes = true;
    }
    let mut lat1 = cap_center_g.lat + cap_angle;
    if lat1 >= FRAC_PI_2 {
        lat1 = FRAC_PI_2;
        all_longitudes = true;
    }
    if !all_longitudes {
        let sin_a = cap_angle.sin();
        let sin_c = cap_center_g.lat.cos();
        if sin_a <= sin_c {
            let angle_a = (sin_a / sin_c).asin();
            lon0 = rem(cap_center_g.lon - angle_a, 2.0 * PI);
            lon1 = rem(cap_center_g.lon + angle_a, 2.0 * PI);
        }
    }
    (rad2deg(lon0), rad2deg(lat0), rad2deg(lon1), rad2deg(lat1))
}
