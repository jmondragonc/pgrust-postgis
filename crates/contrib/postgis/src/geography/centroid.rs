//! `_ST_BestSRID(geography)` (`geography_measurement.c`) y
//! `ST_Centroid(geography)` (`geography_centroid.c`).

use std::f64::consts::PI;

use datum::Datum;
use types_error::{PgError, PgResult};
use types_fmgr::{FunctionCallInfoBaseData as Fcinfo, PGFunction};

use super::geodetic::*;
use super::ops::{lwgeom_area_spheroid, lwgeom_distance_spheroid, Spheroid};
use super::{serialize_geog, spheroid_for_srid};
use crate::fcutil::gfn;
use crate::lw::*;
use crate::{acc, arg_bytes, gser, lwe, ret_null, ret_varlena};

extern "C" {
    fn pgrust_geography_centroid_wpoints(points: *const f64, n: usize, out: *mut f64);
}

fn pgerr<T>(msg: impl Into<String>) -> PgResult<T> {
    Err(Box::new(PgError::error(msg.into())))
}

// ---------------------------------------------------------------------------
// _ST_BestSRID
// ---------------------------------------------------------------------------

const SRID_WORLD_MERCATOR: i32 = 999000;
const SRID_NORTH_UTM_START: i32 = 999001;
const SRID_NORTH_LAMBERT: i32 = 999061;
const SRID_SOUTH_UTM_START: i32 = 999101;
const SRID_SOUTH_LAMBERT: i32 = 999161;
const SRID_LAEA_START: i32 = 999163;

/// xmin, xmax, ymin, ymax, zmin, zmax.
type Box6 = [f64; 6];

fn angular_height(d: &Box6) -> f64 {
    let mut zmin = f32::MAX as f64;
    let mut zmax = -1.0 * f32::MAX as f64;
    for i in 0..8 {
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

fn angular_width(d: &Box6) -> f64 {
    let unit = |x: f64, y: f64| {
        let m = (x * x + y * y).sqrt();
        (x / m, y / m)
    };
    let mut pt = [unit(d[0], d[2]), (0.0, 0.0), (0.0, 0.0)];
    let mut maxangle = 0.0;
    for j in 0..2 {
        maxangle = -1.0 * f32::MAX as f64;
        for i in 0..4 {
            let n = unit(d[i / 2], d[2 + (i % 2)]);
            let dot = n.0 * pt[j].0 + n.1 * pt[j].1;
            let angle = if dot > 1.0 { 1.0f64 } else { dot }.acos();
            if angle > maxangle {
                pt[j + 1] = n;
                maxangle = angle;
            }
        }
    }
    maxangle
}

fn centroid_of_box(d: &Box6) -> (f64, f64) {
    let mut pt = P3 { x: 0.0, y: 0.0, z: 0.0 };
    for i in 0..8 {
        let mut n = P3 { x: d[i / 4], y: d[2 + ((i % 4) / 2)], z: d[4 + (i % 2)] };
        normalize(&mut n);
        pt.x += n.x;
        pt.y += n.y;
        pt.z += n.z;
    }
    pt.x /= 8.0;
    pt.y /= 8.0;
    pt.z /= 8.0;
    normalize(&mut pt);
    let g = cart2geog(&pt);
    (longitude_degrees_normalize(rad2deg(g.lon)), latitude_degrees_normalize(rad2deg(g.lat)))
}

/// Caja geocéntrica y vaciedad de un argumento.
fn box_arg(fcinfo: &Fcinfo, i: usize, which: &str) -> PgResult<(Box6, bool)> {
    let b = arg_bytes(fcinfo, i)?;
    let empty = gser::is_empty(&b).map_err(lwe)?;
    let g = gser::deserialize(&b).map_err(lwe)?;
    let mut d = [0.0; 6];
    if !empty {
        match crate::gist::bbox::get_gbox(&b) {
            Some(x) => d = [x.xmin, x.xmax, x.ymin, x.ymax, x.zmin, x.zmax],
            None => {
                let n = i + 1;
                return pgerr(format!(
                    "Error in geography_bestsrid calling gserialized_get_gbox_p(g{n}, &gbox{n})"
                ));
            }
        }
    }
    if !geom_isfinite(&g) {
        return pgerr(format!("Error in geography_bestsrid calling with {which}infinite coordinate geographies"));
    }
    Ok((d, empty))
}

fn best_srid(b: &Box6) -> i32 {
    let center = centroid_of_box(b);
    let xwidth = 180.0 * angular_width(b) / PI;
    let ywidth = 180.0 * angular_height(b) / PI;
    if center.1 > 70.0 && ywidth < 45.0 {
        return SRID_NORTH_LAMBERT;
    }
    if center.1 < -70.0 && ywidth < 45.0 {
        return SRID_SOUTH_LAMBERT;
    }
    if xwidth < 6.0 {
        let mut zone = ((center.0 + 180.0) / 6.0).floor() as i32;
        if zone > 59 {
            zone = 59;
        }
        return if center.1 < 0.0 { SRID_SOUTH_UTM_START + zone } else { SRID_NORTH_UTM_START + zone };
    }
    if ywidth < 25.0 {
        let mut xzone = -1;
        let yzone = (3.0 + (center.1 / 30.0).floor()) as i32;
        if (yzone == 2 || yzone == 3) && xwidth < 30.0 {
            xzone = (6.0 + (center.0 / 30.0).floor()) as i32;
        } else if (yzone == 1 || yzone == 4) && xwidth < 45.0 {
            xzone = (4.0 + (center.0 / 45.0).floor()) as i32;
        } else if (yzone == 0 || yzone == 5) && xwidth < 90.0 {
            xzone = (2.0 + (center.0 / 90.0).floor()) as i32;
        }
        if xzone != -1 {
            return SRID_LAEA_START + 20 * yzone + xzone;
        }
    }
    SRID_WORLD_MERCATOR
}

fn bestsrid_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let (b1, empty1) = box_arg(fcinfo, 0, "")?;
    let (b2, empty2) = if fcinfo.nargs() > 1 { box_arg(fcinfo, 1, "second arg ")? } else { (b1, false) };
    if empty1 && empty2 {
        return Ok(ret_null(fcinfo));
    }
    let gbox = if empty1 {
        b2
    } else if empty2 {
        b1
    } else {
        let mn = |a: f64, b: f64| if a < b { a } else { b };
        let mx = |a: f64, b: f64| if a > b { a } else { b };
        [
            mn(b1[0], b2[0]),
            mx(b1[1], b2[1]),
            mn(b1[2], b2[2]),
            mx(b1[3], b2[3]),
            mn(b1[4], b2[4]),
            mx(b1[5], b2[5]),
        ]
    };
    Ok(Datum::from_i32(best_srid(&gbox)))
}
gfn!(fc_bestsrid, bestsrid_fc);

// ---------------------------------------------------------------------------
// ST_Centroid(geography)
// ---------------------------------------------------------------------------

/// `geography_centroid_from_wpoints`: (lon, lat).
fn from_wpoints(points: &[[f64; 3]]) -> (f64, f64) {
    let mut out = [0.0f64; 2];
    // SAFETY: ternas contiguas y salida de dos doubles.
    unsafe { pgrust_geography_centroid_wpoints(points.as_ptr().cast(), points.len(), out.as_mut_ptr()) };
    (out[0], out[1])
}

fn xy(pa: &PtArray, i: usize) -> (f64, f64) {
    let p = pa.point(i);
    (p[0], p[1])
}

fn gbox_err(e: impl std::fmt::Display) -> Box<PgError> {
    Box::new(PgError::error(e.to_string()))
}

fn from_mline(srid: i32, lines: &[&PtArray], s: &Spheroid) -> PgResult<(f64, f64)> {
    let mut points = Vec::new();
    for pa in lines {
        for k in 0..pa.npoints().saturating_sub(1) {
            postgres_seams::check_for_interrupts::call()?;
            let (a, b) = (xy(pa, k), xy(pa, k + 1));
            let ga = Geom::point2d(srid, a.0, a.1);
            let gb = Geom::point2d(srid, b.0, b.1);
            let weight = lwgeom_distance_spheroid(&ga, &gb, s, 0.0, None, None).map_err(super::gbox_err)?;
            points.push([a.0, a.1, weight]);
            points.push([b.0, b.1, weight]);
        }
    }
    Ok(from_wpoints(&points))
}

fn from_mpoly(srid: i32, polys: &[&Vec<PtArray>], use_spheroid: bool, s: &Spheroid) -> PgResult<(f64, f64)> {
    // Punto de referencia: el primero del primer anillo.
    let reference = polys.iter().find_map(|r| r.first().filter(|pa| pa.npoints() > 0).map(|pa| xy(pa, 0)));
    let reference = match reference {
        Some(p) => p,
        None => return pgerr("ST_Centroid(geography) unhandled geography type"),
    };
    let sphere = Spheroid::new(super::ops::wgs84_radius(), super::ops::wgs84_radius());
    let mut points = Vec::new();
    for rings in polys {
        for pa in rings.iter() {
            for i in 0..pa.npoints().saturating_sub(1) {
                postgres_seams::check_for_interrupts::call()?;
                let (p1, p2) = (xy(pa, i), xy(pa, i + 1));
                let ring = PtArray {
                    z: false,
                    m: false,
                    pts: vec![p1.0, p1.1, p2.0, p2.1, reference.0, reference.1, p1.0, p1.1],
                };
                let tri = Geom { typ: POLYGONTYPE, srid, z: false, m: false, body: Body::Rings(vec![ring]) };
                let weight = lwgeom_area_spheroid(&tri, if use_spheroid { s } else { &sphere }).map_err(lwe)?;
                let c = from_wpoints(&[[p1.0, p1.1, 1.0], [p2.0, p2.1, 1.0], [reference.0, reference.1, 1.0]]);
                points.push([c.0, c.1, weight]);
            }
        }
    }
    Ok(from_wpoints(&points))
}

fn ret_geog(fcinfo: &Fcinfo, g: &Geom) -> PgResult<Datum> {
    let b = serialize_geog(g).map_err(gbox_err_lw)?;
    ret_varlena(fcinfo, &b)
}

fn gbox_err_lw(e: LwErr) -> Box<PgError> {
    gbox_err(e.0)
}

fn centroid_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let bytes = arg_bytes(fcinfo, 0)?;
    let g = gser::deserialize(&bytes).map_err(lwe)?;
    let srid = g.srid;
    if g.is_empty() {
        return ret_geog(fcinfo, &Geom::empty(COLLECTIONTYPE, srid, false, false));
    }
    let mut s = spheroid_for_srid(srid);
    let use_spheroid = fcinfo.arg_bool(1);
    if !use_spheroid {
        s.a = s.radius;
        s.b = s.radius;
    }
    let lines = |g: &Geom| -> Vec<PtArray> {
        acc::coll_children(g)
            .iter()
            .filter_map(|c| match &c.body {
                Body::Pts(pa) => Some(pa.clone()),
                _ => None,
            })
            .collect()
    };
    let c = match (g.typ, &g.body) {
        // El centroide de un punto es él mismo.
        (POINTTYPE, _) => return ret_varlena(fcinfo, &bytes),
        (MULTIPOINTTYPE, _) => {
            let points: Vec<[f64; 3]> = lines(&g)
                .iter()
                .map(|pa| if pa.npoints() > 0 { [pa.point(0)[0], pa.point(0)[1], 1.0] } else { [0.0, 0.0, 1.0] })
                .collect();
            from_wpoints(&points)
        }
        (LINETYPE, Body::Pts(pa)) => from_mline(srid, &[pa], &s)?,
        (MULTILINETYPE, _) => {
            let l = lines(&g);
            from_mline(srid, &l.iter().collect::<Vec<_>>(), &s)?
        }
        (POLYGONTYPE, Body::Rings(r)) => from_mpoly(srid, &[r], use_spheroid, &s)?,
        (MULTIPOLYGONTYPE, _) => {
            let polys: Vec<&Vec<PtArray>> = acc::coll_children(&g)
                .iter()
                .filter_map(|c| match &c.body {
                    Body::Rings(r) => Some(r),
                    _ => None,
                })
                .collect();
            from_mpoly(srid, &polys, use_spheroid, &s)?
        }
        _ => return pgerr("ST_Centroid(geography) unhandled geography type"),
    };
    ret_geog(fcinfo, &Geom::point2d(srid, c.0, c.1))
}
gfn!(fc_centroid, centroid_fc);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "geography_bestsrid" => fc_bestsrid,
        "geography_centroid" => fc_centroid,
        _ => return None,
    })
}
