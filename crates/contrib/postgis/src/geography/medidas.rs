//! ST_ClosestPoint y ST_ShortestLine sobre `geography`
//! (`geography_measurement.c`, `lwgeodetic_tree.c`).

use datum::Datum;
use types_error::PgResult;
use types_fmgr::{FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};

use super::geodetic::{rad2deg, GPt};
use super::ops::*;
use super::{
    error_if_srid_mismatch, geog_to_sphere, load, pgerr, ret_geog, spheroid_for_srid, Loaded,
    FP_TOLERANCE,
};
use crate::lw::*;
use crate::ret_null;

/// Puntos más cercanos sobre la esfera (grados), como
/// `circ_tree_distance_tree_internal` con umbral `FP_TOLERANCE / radio`.
fn closest_points(a: &Loaded, b: &Loaded, radius: f64) -> PgResult<[(f64, f64); 2]> {
    let t1 = Tree::from_geom(&a.g, a.stored).map_err(pgerr)?;
    let t2 = Tree::from_geom(&b.g, b.stored).map_err(pgerr)?;
    let (Some(mut t1), Some(mut t2)) = (t1, t2) else {
        return Err(pgerr("circ tree of empty geometry"));
    };
    let mut st = DistState {
        min_dist: f32::MAX as f64,
        max_dist: f32::MAX as f64,
        closest1: GPt::default(),
        closest2: GPt::default(),
    };
    let (r1, r2) = (t1.root, t2.root);
    circ_tree_distance_tree_internal(&mut t1, r1, &mut t2, r2, FP_TOLERANCE / radius, &mut st);
    Ok([st.closest1, st.closest2].map(|p| (rad2deg(p.lon), rad2deg(p.lat))))
}

fn closestpoint(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = load(fcinfo, 0)?;
    let b = load(fcinfo, 1)?;
    error_if_srid_mismatch(&a, &b, "geography_closestpoint")?;
    if a.g.is_empty() || b.g.is_empty() {
        return Ok(ret_null(fcinfo));
    }
    let [p, _] = closest_points(&a, &b, Spheroid::wgs84().radius)?;
    ret_geog(fcinfo, &Geom::point2d(a.g.srid, p.0, p.1))
}

fn shortestline(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = load(fcinfo, 0)?;
    let b = load(fcinfo, 1)?;
    let use_spheroid = fcinfo.arg_bool(2);
    error_if_srid_mismatch(&a, &b, "geography_shortestline")?;
    if a.g.is_empty() || b.g.is_empty() {
        return Ok(ret_null(fcinfo));
    }
    let mut s = spheroid_for_srid(a.srid);
    if !use_spheroid {
        geog_to_sphere(&mut s);
    }
    let [p, q] = closest_points(&a, &b, s.radius)?;
    let pa = PtArray { z: false, m: false, pts: vec![p.0, p.1, q.0, q.1] };
    let line = Geom { typ: LINETYPE, srid: a.g.srid, z: false, m: false, body: Body::Pts(pa) };
    ret_geog(fcinfo, &line)
}

fn fc_closestpoint(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    take_notices();
    let r = closestpoint(fcinfo);
    crate::flush_notices();
    r
}

fn fc_shortestline(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    take_notices();
    let r = shortestline(fcinfo);
    crate::flush_notices();
    r
}

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "geography_closestpoint" => fc_closestpoint,
        "geography_shortestline" => fc_shortestline,
        _ => return None,
    })
}
