//! Funciones SQL de medidas (`lwgeom_functions_basic.c`): ST_Distance,
//! ST_DWithin, ST_Length, ST_Perimeter, ST_Area, ST_Azimuth, ST_MaxDistance,
//! ST_ClosestPoint, ST_ShortestLine y ST_LongestLine sobre `geometry`.

use datum::Datum;
use types_error::{PgError, PgResult};
use types_fmgr::{FunctionCallInfoBaseData as Fcinfo, PGFunction};

use crate::fcutil::gfn;
use crate::pgutil::srid_mismatch;
use crate::lw::*;
use crate::{arg_bytes, arg_geom, lwe, ret_geom, ret_null};

const FLT_MAX: f64 = f32::MAX as f64;

fn pgerr<T>(msg: impl Into<String>) -> PgResult<T> {
    Err(Box::new(PgError::error(msg.into())))
}

fn two(fcinfo: &Fcinfo) -> PgResult<(Geom, Geom, Vec<u8>, Vec<u8>)> {
    let b1 = arg_bytes(fcinfo, 0)?;
    let b2 = arg_bytes(fcinfo, 1)?;
    let g1 = arg_geom(fcinfo, 0)?;
    let g2 = arg_geom(fcinfo, 1)?;
    Ok((g1, g2, b1, b2))
}

fn st_distance(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let (g1, g2, b1, b2) = two(fcinfo)?;
    srid_mismatch(&b1, &b2, "ST_Distance")?;
    let d = crate::measures::mindistance2d_tolerance(&g1, &g2, 0.0).map_err(lwe)?;
    if d < FLT_MAX {
        Ok(Datum::from_f64(d))
    } else {
        Ok(ret_null(fcinfo))
    }
}
gfn!(fc_st_distance, st_distance);

fn dwithin(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let (g1, g2, b1, b2) = two(fcinfo)?;
    let tol = fcinfo.arg_f64(2);
    if tol < 0.0 {
        return pgerr("Tolerance cannot be less than zero\n");
    }
    srid_mismatch(&b1, &b2, "LWGEOM_dwithin")?;
    if g1.is_empty() || g2.is_empty() {
        return Ok(Datum::from_bool(false));
    }
    let d = crate::measures::mindistance2d_tolerance(&g1, &g2, tol).map_err(lwe)?;
    Ok(Datum::from_bool(tol >= d))
}
gfn!(fc_dwithin, dwithin);

fn maxdistance(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let (g1, g2, b1, b2) = two(fcinfo)?;
    srid_mismatch(&b1, &b2, "LWGEOM_maxdistance2d_linestring")?;
    let d = crate::measures::maxdistance2d(&g1, &g2).map_err(lwe)?;
    if d > -1.0 {
        Ok(Datum::from_f64(d))
    } else {
        Ok(ret_null(fcinfo))
    }
}
gfn!(fc_maxdistance, maxdistance);

fn closest(fcinfo: &mut Fcinfo, mode: i32, point: bool, name: &str) -> PgResult<Datum> {
    let (g1, g2, b1, b2) = two(fcinfo)?;
    srid_mismatch(&b1, &b2, name)?;
    let r = if point {
        crate::measures::distancepoint(&g1, &g2, g1.srid, mode)
    } else {
        crate::measures::distanceline(&g1, &g2, g1.srid, mode)
    }
    .map_err(lwe)?;
    if r.is_empty() {
        return Ok(ret_null(fcinfo));
    }
    ret_geom(fcinfo, &r)
}
gfn!(fc_closestpoint, |f: &mut Fcinfo| closest(f, crate::measures::DIST_MIN, true, "LWGEOM_closestpoint"));
gfn!(fc_shortestline, |f: &mut Fcinfo| closest(f, crate::measures::DIST_MIN, false, "LWGEOM_shortestline2d"));
gfn!(fc_longestline, |f: &mut Fcinfo| closest(f, crate::measures::DIST_MAX, false, "LWGEOM_longestline2d"));

fn area(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    Ok(Datum::from_f64(crate::measures::area(&g).map_err(lwe)?))
}
gfn!(fc_area, area);

fn length2d(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    Ok(Datum::from_f64(crate::measures::length(&g, true).map_err(lwe)?))
}
gfn!(fc_length2d, length2d);

fn length3d(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    Ok(Datum::from_f64(crate::measures::length(&g, false).map_err(lwe)?))
}
gfn!(fc_length3d, length3d);

fn perimeter2d(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    Ok(Datum::from_f64(crate::measures::perimeter(&g, true).map_err(lwe)?))
}
gfn!(fc_perimeter2d, perimeter2d);

fn perimeter3d(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    Ok(Datum::from_f64(crate::measures::perimeter(&g, false).map_err(lwe)?))
}
gfn!(fc_perimeter3d, perimeter3d);

fn azimuth(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g1 = arg_geom(fcinfo, 0)?;
    if g1.typ != POINTTYPE {
        return pgerr("Argument must be POINT geometries");
    }
    let srid = g1.srid;
    let p1 = match &g1.body {
        Body::Pts(pa) if pa.npoints() > 0 => (pa.pts[0], pa.pts[1]),
        _ => return pgerr("Error extracting point"),
    };
    let g2 = arg_geom(fcinfo, 1)?;
    if g2.typ != POINTTYPE {
        return pgerr("Argument must be POINT geometries");
    }
    if g2.srid != srid {
        return pgerr("Operation on mixed SRID geometries");
    }
    let p2 = match &g2.body {
        Body::Pts(pa) if pa.npoints() > 0 => (pa.pts[0], pa.pts[1]),
        _ => return pgerr("Error extracting point"),
    };
    if p1.0 == p2.0 && p1.1 == p2.1 {
        return Ok(ret_null(fcinfo));
    }
    let pi = std::f64::consts::PI;
    let r = (2.0 * pi + pi / 2.0 - (p2.1 - p1.1).atan2(p2.0 - p1.0)) % (2.0 * pi);
    Ok(Datum::from_f64(r))
}
gfn!(fc_azimuth, azimuth);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "ST_Distance" => fc_st_distance,
        "LWGEOM_dwithin" => fc_dwithin,
        "LWGEOM_maxdistance2d_linestring" => fc_maxdistance,
        "LWGEOM_closestpoint" => fc_closestpoint,
        "LWGEOM_shortestline2d" => fc_shortestline,
        "LWGEOM_longestline2d" => fc_longestline,
        "ST_Area" => fc_area,
        "LWGEOM_length2d_linestring" => fc_length2d,
        "LWGEOM_length_linestring" => fc_length3d,
        "LWGEOM_perimeter2d_poly" => fc_perimeter2d,
        "LWGEOM_perimeter_poly" => fc_perimeter3d,
        "LWGEOM_azimuth" => fc_azimuth,
        _ => return None,
    })
}
