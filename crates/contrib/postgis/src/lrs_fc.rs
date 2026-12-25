//! Funciones SQL de referencia lineal sobre `geometry`
//! (`lwgeom_functions_analytic.c`, `lwgeom_functions_lrs.c`,
//! `LWGEOM_FilterByM`).

use datum::Datum;
use types_error::{PgError, PgResult};
use types_fmgr::{FunctionCallInfoBaseData as Fcinfo, PGFunction};

use crate::fcutil::gfn;
use crate::lrs::{self, Ord4};
use crate::lw::*;
use crate::pgutil::srid_mismatch;
use crate::{arg_bytes, arg_geom, gser, lwe, ret_geom, ret_null};

pub(crate) fn pgerr(msg: impl Into<String>) -> Box<PgError> {
    Box::new(PgError::error(msg.into()))
}

fn gtype(b: &[u8]) -> PgResult<u8> {
    Ok(gser::get_type(b).map_err(lwe)? as u8)
}

fn pts(g: &Geom) -> PgResult<&PtArray> {
    match &g.body {
        Body::Pts(p) => Ok(p),
        _ => Err(pgerr("unexpected geometry body")),
    }
}

fn geom_of(b: &[u8]) -> PgResult<Geom> {
    gser::deserialize(b).map_err(lwe)
}

/// `LWGEOM_line_interpolate_point` (también ST_LineInterpolatePoints).
fn interpolate_point(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let fraction = fcinfo.arg_f64(1);
    let repeat = fcinfo.nargs() > 2 && fcinfo.arg_bool(2);
    let srid = gser::get_srid_from_bytes(&b);
    if fraction < 0.0 || fraction > 1.0 {
        return Err(pgerr("line_interpolate_point: 2nd arg isn't within [0,1]"));
    }
    if gtype(&b)? != LINETYPE {
        return Err(pgerr("line_interpolate_point: 1st arg isn't a line"));
    }
    let g = geom_of(&b)?;
    let opa = lrs::interpolate_points(pts(&g)?, fraction, repeat).map_err(lwe)?;
    let r = if opa.npoints() <= 1 {
        lrs::pts_geom(POINTTYPE, srid, opa)
    } else {
        lrs::mpoint(srid, &opa)
    };
    ret_geom(fcinfo, &r)
}
gfn!(fc_interpolate_point, interpolate_point);

fn interpolate_point_3d(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let distance = fcinfo.arg_f64(1);
    if distance < 0.0 || distance > 1.0 {
        return Err(pgerr("line_interpolate_point: 2nd arg isn't within [0,1]"));
    }
    if gtype(&b)? != LINETYPE {
        return Err(pgerr("line_interpolate_point: 1st arg isn't a line"));
    }
    let g = geom_of(&b)?;
    let r = lrs::interpolate_point_3d(pts(&g)?, g.srid, distance);
    ret_geom(fcinfo, &r)
}
gfn!(fc_interpolate_point_3d, interpolate_point_3d);

fn line_locate_point(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = arg_bytes(fcinfo, 0)?;
    let b = arg_bytes(fcinfo, 1)?;
    if gtype(&a)? != LINETYPE {
        return Err(pgerr("line_locate_point: 1st arg isn't a line"));
    }
    if gtype(&b)? != POINTTYPE {
        return Err(pgerr("line_locate_point: 2nd arg isn't a point"));
    }
    srid_mismatch(&a, &b, "LWGEOM_line_locate_point")?;
    let line = geom_of(&a)?;
    let point = geom_of(&b)?;
    let p = lrs::p4(pts(&point)?, 0);
    Ok(Datum::from_f64(lrs::locate_point(pts(&line)?, &p).0))
}
gfn!(fc_line_locate_point, line_locate_point);

fn line_substring(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let from = fcinfo.arg_f64(1);
    let to = fcinfo.arg_f64(2);
    let typ = gtype(&b)?;
    if from < 0.0 || from > 1.0 {
        return Err(pgerr("line_interpolate_point: 2nd arg isn't within [0,1]"));
    }
    if to < 0.0 || to > 1.0 {
        return Err(pgerr("line_interpolate_point: 3rd arg isn't within [0,1]"));
    }
    if from > to {
        return Err(pgerr("2nd arg must be smaller then 3rd arg"));
    }
    let r = if typ == LINETYPE {
        let g = geom_of(&b)?;
        if g.is_empty() {
            return Ok(ret_null(fcinfo));
        }
        let opa = lrs::substring(pts(&g)?, from, to);
        let t = if opa.npoints() == 1 { POINTTYPE } else { LINETYPE };
        lrs::pts_geom(t, g.srid, opa)
    } else if typ == MULTILINETYPE {
        let g = geom_of(&b)?;
        if g.is_empty() {
            return Ok(ret_null(fcinfo));
        }
        substring_mline(&g, from, to)?
    } else {
        return Err(pgerr("line_substring: 1st arg isn't a line"));
    };
    ret_geom(fcinfo, &r)
}
gfn!(fc_line_substring, line_substring);

fn substring_mline(g: &Geom, from: f64, to: f64) -> PgResult<Geom> {
    let Body::Coll(subs) = &g.body else { return Err(pgerr("unexpected geometry body")) };
    let len = |s: &Geom| match &s.body {
        Body::Pts(p) if p.npoints() > 1 => crate::measures::ptarray_length_2d(p),
        _ => 0.0,
    };
    let mut length = 0.0;
    for s in subs {
        length += len(s);
    }
    let mut sublength = 0.0;
    let mut maxprop = 0.0;
    let mut homogeneous = true;
    let mut geoms: Vec<Geom> = Vec::new();
    for s in subs {
        let (mut subfrom, mut subto) = (0.0, 0.0);
        sublength += len(s);
        let minprop = maxprop;
        maxprop = sublength / length;
        if from > maxprop || to < minprop {
            continue;
        }
        if from <= minprop {
            subfrom = 0.0;
        }
        if to >= maxprop {
            subto = 1.0;
        }
        if from > minprop && from <= maxprop {
            subfrom = (from - minprop) / (maxprop - minprop);
        }
        if to < maxprop && to >= minprop {
            subto = (to - minprop) / (maxprop - minprop);
        }
        if pts(s)?.npoints() == 0 {
            return Err(pgerr("lwgeom_api.c [138] called with n=0 and npoints=0"));
        }
        let opa = lrs::substring(pts(s)?, subfrom, subto);
        if opa.npoints() > 0 {
            let t = if opa.npoints() == 1 {
                homogeneous = false;
                POINTTYPE
            } else {
                LINETYPE
            };
            geoms.push(lrs::pts_geom(t, SRID_UNKNOWN, opa));
        }
    }
    let typ = if homogeneous { MULTILINETYPE } else { COLLECTIONTYPE };
    let (z, m) = geoms.first().map_or((false, false), |s| (s.z, s.m));
    Ok(Geom { typ, srid: g.srid, z, m, body: Body::Coll(geoms) })
}

fn add_measure(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let start = fcinfo.arg_f64(1);
    let end = fcinfo.arg_f64(2);
    let typ = gtype(&b)?;
    if typ != LINETYPE && typ != MULTILINETYPE {
        return Err(pgerr("Only LINESTRING and MULTILINESTRING are supported"));
    }
    let g = geom_of(&b)?;
    let r = if typ == LINETYPE {
        lrs::measured_line(pts(&g)?, g.srid, start, end)
    } else {
        lrs::measured_mline(&g, start, end)
    };
    ret_geom(fcinfo, &r)
}
gfn!(fc_add_measure, add_measure);

fn locate_along_impl(fcinfo: &mut Fcinfo, g: &Geom, measure: f64, offset: f64) -> PgResult<Datum> {
    match lrs::locate_along(g, measure, offset).map_err(lwe)? {
        Some(r) => ret_geom(fcinfo, &r),
        None => Ok(ret_null(fcinfo)),
    }
}

fn locate_along(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    let measure = fcinfo.arg_f64(1);
    let offset = fcinfo.arg_f64(2);
    locate_along_impl(fcinfo, &g, measure, offset)
}
gfn!(fc_locate_along, locate_along);

/// Desplazamiento de `lwgeom_clip_to_ordinate_range`.
fn offset_clipped(clipped: Geom, offset: f64) -> PgResult<Geom> {
    if offset.abs() <= 1e-12 || clipped.is_empty() {
        return Ok(clipped);
    }
    let Body::Coll(subs) = &clipped.body else { return Ok(clipped) };
    // GEOS pierde Z y M al desplazar: la colección de salida es 2D.
    let mut out = Geom::empty(MULTILINETYPE, clipped.srid, false, false);
    for s in subs {
        match s.typ {
            POINTTYPE => push_notice("lwgeom_clip_to_ordinate_range cannot offset a clipped point".to_string()),
            LINETYPE => out.add_geom(offset_line(s, offset)?).map_err(lwe)?,
            t => {
                return Err(pgerr(format!(
                    "lwgeom_clip_to_ordinate_range found an unexpected type ({}) in the offset routine",
                    lwtype_name(t)
                )))
            }
        }
    }
    Ok(out)
}

/// `lwgeom_offsetcurve(line, offset, 8, round, 5.0)`.
#[cfg(feature = "geos")]
fn offset_line(line: &Geom, offset: f64) -> PgResult<Geom> {
    let p = crate::geos::rest::OffsetParams { quadsegs: 8, join: 1, mitre: 5.0 };
    match crate::geos::rest::offsetcurve(line, offset, &p)? {
        Some(g) => Ok(g),
        None => Err(pgerr("lwgeom_offsetcurve returned null")),
    }
}

#[cfg(not(feature = "geos"))]
fn offset_line(_line: &Geom, _offset: f64) -> PgResult<Geom> {
    Err(Box::new(
        PgError::error("ST_LocateBetween: offsetting clipped lines requires GEOS")
            .with_sqlstate(types_error::ERRCODE_FEATURE_NOT_SUPPORTED),
    ))
}

fn locate_between(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let from = fcinfo.arg_f64(1);
    let to = fcinfo.arg_f64(2);
    let offset = fcinfo.arg_f64(3);
    let g = geom_of(&b)?;
    if !g.m {
        return Err(pgerr("This function only accepts geometries that have an M dimension."));
    }
    if to == from {
        return locate_along_impl(fcinfo, &g, from, offset);
    }
    let r = offset_clipped(lrs::clip(&g, Ord4::M, from, to).map_err(lwe)?, offset)?;
    ret_geom(fcinfo, &r)
}
gfn!(fc_locate_between, locate_between);

fn locate_between_elevations(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    let from = fcinfo.arg_f64(1);
    let to = fcinfo.arg_f64(2);
    if !g.z {
        return Err(pgerr("This function only accepts geometries with Z dimensions."));
    }
    let r = lrs::clip(&g, Ord4::Z, from, to).map_err(lwe)?;
    ret_geom(fcinfo, &r)
}
gfn!(fc_locate_between_elevations, locate_between_elevations);

fn interpolate_measure(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = arg_bytes(fcinfo, 0)?;
    let b = arg_bytes(fcinfo, 1)?;
    if gtype(&a)? != LINETYPE {
        return Err(pgerr("ST_InterpolatePoint: 1st argument isn't a line"));
    }
    if gtype(&b)? != POINTTYPE {
        return Err(pgerr("ST_InterpolatePoint: 2nd argument isn't a point"));
    }
    srid_mismatch(&a, &b, "ST_InterpolatePoint")?;
    let line = geom_of(&a)?;
    if !line.m {
        return Err(pgerr("ST_InterpolatePoint only accepts geometries that have an M dimension"));
    }
    let point = geom_of(&b)?;
    if line.is_empty() || point.is_empty() {
        return Err(pgerr("Input geometry is empty"));
    }
    let p = lrs::p4(pts(&point)?, 0);
    Ok(Datum::from_f64(lrs::locate_point(pts(&line)?, &p).1.m))
}
gfn!(fc_interpolate_measure, interpolate_measure);

fn filter_by_m(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let n = fcinfo.nargs();
    let given = |f: &Fcinfo, i: usize| n > i && !f.argisnull(i);
    if !given(fcinfo, 0) {
        return Ok(ret_null(fcinfo));
    }
    let b = arg_bytes(fcinfo, 0)?;
    // DBL_MIN / DBL_MAX de C.
    let min = if given(fcinfo, 1) { fcinfo.arg_f64(1) } else { f64::MIN_POSITIVE };
    let max = if given(fcinfo, 2) { fcinfo.arg_f64(2) } else { f64::MAX };
    let returnm = given(fcinfo, 3) && fcinfo.arg_bool(3);
    if min > max {
        return Err(pgerr("Min-value cannot be larger than Max value\n"));
    }
    let g = geom_of(&b)?;
    if !g.m {
        push_notice("No M-value, No vertex removed\n".to_string());
        return crate::ret_varlena(fcinfo, &b);
    }
    let r = lrs::filter_m(&g, min, max, returnm).map_err(lwe)?;
    ret_geom(fcinfo, &r)
}
gfn!(fc_filter_by_m, filter_by_m);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "LWGEOM_line_interpolate_point" => fc_interpolate_point,
        "ST_3DLineInterpolatePoint" => fc_interpolate_point_3d,
        "LWGEOM_line_locate_point" => fc_line_locate_point,
        "LWGEOM_line_substring" => fc_line_substring,
        "ST_AddMeasure" => fc_add_measure,
        "ST_LocateAlong" => fc_locate_along,
        "ST_LocateBetween" => fc_locate_between,
        "ST_LocateBetweenElevations" => fc_locate_between_elevations,
        "ST_InterpolatePoint" => fc_interpolate_measure,
        "LWGEOM_FilterByM" => fc_filter_by_m,
        _ => return None,
    })
}
