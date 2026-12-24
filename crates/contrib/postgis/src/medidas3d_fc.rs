//! Funciones SQL 3D de `lwgeom_functions_basic.c` que devuelven distancias,
//! líneas y puntos: ST_3DDistance, ST_3DMaxDistance, ST_3DClosestPoint,
//! ST_3DShortestLine y ST_3DLongestLine.

use datum::Datum;
use types_error::PgResult;
use types_fmgr::{FunctionCallInfoBaseData as Fcinfo, PGFunction};

use crate::fcutil::gfn;
use crate::measures::{DIST_MAX, DIST_MIN};
use crate::measures3d::{distanceline3d, distancepoint3d, maxdistance3d_tolerance};
use crate::measures3d_fc::{mindistance, two};
use crate::pgutil::srid_mismatch;
use crate::{ret_geom, ret_null};

const FLT_MAX: f64 = f32::MAX as f64;

fn distance3d(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let (a, b) = two(fcinfo)?;
    srid_mismatch(&a.bytes, &b.bytes, "ST_3DDistance")?;
    let d = mindistance(&a, &b, 0.0)?;
    Ok(if d < FLT_MAX { Datum::from_f64(d) } else { ret_null(fcinfo) })
}
gfn!(fc_distance3d, distance3d);

fn maxdistance3d(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let (a, b) = two(fcinfo)?;
    srid_mismatch(&a.bytes, &b.bytes, "LWGEOM_maxdistance3d")?;
    let d = maxdistance3d_tolerance(&a.g, &b.g, 0.0)?;
    Ok(if d > -1.0 { Datum::from_f64(d) } else { ret_null(fcinfo) })
}
gfn!(fc_maxdistance3d, maxdistance3d);

fn closest(fcinfo: &mut Fcinfo, mode: i32, point: bool, func: &str) -> PgResult<Datum> {
    let (a, b) = two(fcinfo)?;
    srid_mismatch(&a.bytes, &b.bytes, func)?;
    let r = if point {
        distancepoint3d(&a.g, &b.g, mode)?
    } else {
        distanceline3d(&a.g, &b.g, mode)?
    };
    if r.is_empty() {
        return Ok(ret_null(fcinfo));
    }
    ret_geom(fcinfo, &r)
}

fn closestpoint3d(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    closest(fcinfo, DIST_MIN, true, "LWGEOM_closestpoint3d")
}
gfn!(fc_closestpoint3d, closestpoint3d);

fn shortestline3d(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    closest(fcinfo, DIST_MIN, false, "LWGEOM_shortestline3d")
}
gfn!(fc_shortestline3d, shortestline3d);

fn longestline3d(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    closest(fcinfo, DIST_MAX, false, "LWGEOM_longestline3d")
}
gfn!(fc_longestline3d, longestline3d);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "ST_3DDistance" => fc_distance3d,
        "LWGEOM_maxdistance3d" => fc_maxdistance3d,
        "LWGEOM_closestpoint3d" => fc_closestpoint3d,
        "LWGEOM_shortestline3d" => fc_shortestline3d,
        "LWGEOM_longestline3d" => fc_longestline3d,
        _ => return None,
    })
}
