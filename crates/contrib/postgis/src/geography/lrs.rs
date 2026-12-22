//! Referencia lineal sobre `geography` (`lwgeodetic_measures.c`,
//! `geography_measurement.c`).
//!
//! En C, `interpolate_point4d_spheroid` solo escribe x e y: las Z/M de los
//! puntos interpolados son memoria sin inicializar. Aquí valen 0.

use datum::Datum;
use types_error::PgResult;
use types_fmgr::{FunctionCallInfoBaseData as Fcinfo, PGFunction};

use super::geodetic::*;
use super::ops::*;
use super::{
    error_if_srid_mismatch, geog_to_sphere, load, pgerr, ret_geog, spheroid_for_srid, FP_TOLERANCE,
};
use crate::fcutil::gfn;
use crate::lrs::{self, P4};
use crate::lw::*;
use crate::{lwe, ret_null};

fn seg_length(a: &GPt, b: &GPt, s: &Spheroid) -> f64 {
    if s.a == s.b {
        s.radius * sphere_distance(a, b)
    } else {
        spheroid_distance(a, b, s)
    }
}

fn gp(p: &P4) -> GPt {
    geographic_point_init(p.x, p.y)
}

/// `interpolate_point4d_spheroid`.
fn interpolate_spheroid(p1: &P4, p2: &P4, s: &Spheroid, f: f64) -> P4 {
    let (g1, g2) = (gp(p1), gp(p2));
    let g = if s.a == s.b {
        let dist = sphere_distance(&g1, &g2);
        let dir = sphere_direction(&g1, &g2, dist);
        sphere_project(&g1, dist * f, dir)
    } else {
        let dist = spheroid_distance(&g1, &g2, s);
        let dir = spheroid_direction(&g1, &g2, s);
        Some(spheroid_project(&g1, s, dist * f, dir))
    };
    let mut p = P4::default();
    if let Some(g) = g {
        p.x = rad2deg(longitude_radians_normalize(g.lon));
        p.y = rad2deg(latitude_radians_normalize(g.lat));
    }
    p
}

fn interpolate_points(ipa: &PtArray, fraction: f64, s: &Spheroid, repeat: bool) -> LwResult<PtArray> {
    let mut opa = PtArray::new(ipa.z, ipa.m);
    let np = ipa.npoints();
    if fraction == 0.0 || fraction == 1.0 {
        lrs::push(&mut opa, &lrs::p4(ipa, if fraction == 0.0 { 0 } else { np - 1 }));
        return Ok(opa);
    }
    let length = ptarray_length_spheroid(ipa, s);
    let want = lrs::interpolation_count(fraction, repeat, ipa.ndims())?;
    let increment = fraction;
    let mut fraction = fraction;
    let mut consumed = 0.0;
    let mut found = 0;
    let mut p1 = lrs::p4(ipa, 0);
    let mut i = 0;
    while i + 1 < np && found < want {
        let p2 = lrs::p4(ipa, i + 1);
        let seg = seg_length(&gp(&p1), &gp(&p2), s) / length;
        while fraction < consumed + seg && found < want {
            let pt = interpolate_spheroid(&p1, &p2, s, (fraction - consumed) / seg);
            lrs::push(&mut opa, &pt);
            found += 1;
            fraction += increment;
        }
        consumed += seg;
        p1 = p2;
        i += 1;
    }
    if found < want {
        lrs::push(&mut opa, &lrs::p4(ipa, np - 1));
    }
    Ok(opa)
}

/// `geography_substring`.
fn substring(ipa: &PtArray, s: &Spheroid, from: f64, to: f64) -> PtArray {
    let tol = FP_TOLERANCE;
    let mut dpa = PtArray::new(ipa.z, ipa.m);
    let np = ipa.npoints();
    let length = ptarray_length_spheroid(ipa, s);
    let from = length * from;
    let to = length * to;
    let mut tlength = 0.0;
    let mut inside = false;
    let mut p1 = lrs::p4(ipa, 0);
    for i in 0..np.saturating_sub(1) {
        let p2 = lrs::p4(ipa, i + 1);
        let slength = seg_length(&gp(&p1), &gp(&p2), s);
        'seg: {
            if !inside {
                if (from - (tlength + slength)).abs() <= tol {
                    lrs::push_dedup(&mut dpa, &p2);
                    inside = true;
                    break 'seg;
                } else if (from - tlength).abs() <= tol {
                    lrs::push_dedup(&mut dpa, &p1);
                    inside = true;
                } else if from > tlength + slength {
                    break 'seg;
                } else {
                    let pt = interpolate_spheroid(&p1, &p2, s, (from - tlength) / slength);
                    lrs::push_dedup(&mut dpa, &pt);
                    inside = true;
                }
            }
            if (to - (tlength + slength)).abs() <= tol {
                lrs::push_dedup(&mut dpa, &p2);
                return dpa;
            } else if (to - tlength).abs() <= tol {
                lrs::push_dedup(&mut dpa, &p1);
                return dpa;
            } else if to > tlength + slength {
                lrs::push_dedup(&mut dpa, &p2);
            } else if to < tlength + slength {
                let pt = interpolate_spheroid(&p1, &p2, s, (to - tlength) / slength);
                lrs::push_dedup(&mut dpa, &pt);
                return dpa;
            }
        }
        tlength += slength;
        p1 = p2;
    }
    dpa
}

/// `ptarray_locate_point_spheroid` (solo la fracción).
fn locate_point(pa: &PtArray, p4d: &P4, s: &Spheroid, tolerance: f64) -> f64 {
    let np = pa.npoints();
    if np <= 1 {
        return 0.0;
    }
    let a = gp(p4d);
    let use_sphere = s.a == s.b;
    let mut distance = f32::MAX as f64;
    let mut nearest = GPt::default();
    let mut seg = 0;
    let mut e = GEdge::default();
    e.start = gp(&lrs::p4(pa, 0));
    for i in 1..np {
        e.end = gp(&lrs::p4(pa, i));
        let mut b = GPt::default();
        let mut d = s.radius * edge_distance_to_point(&e, &a, Some(&mut b));
        if d < distance {
            distance = d;
            nearest = b;
            seg = i - 1;
        }
        if d < tolerance {
            if use_sphere || d < tolerance * 0.95 {
                break;
            }
            d = spheroid_distance(&a, &nearest, s);
            if d < tolerance {
                break;
            }
        }
        e.start = e.end;
    }
    let hasz = pa.z;
    let p1 = lrs::p4(pa, 0);
    let mut a = gp(&p1);
    let mut za = if hasz { p1.z } else { 0.0 };
    let mut zb = 0.0;
    let (mut totlength, mut partlength, mut seglength) = (0.0, 0.0, 0.0);
    for i in 1..np {
        let p1 = lrs::p4(pa, i);
        let b = gp(&p1);
        if hasz {
            zb = p1.z;
        }
        let mut length = seg_length(&a, &b, s);
        if hasz {
            length = ((zb - za) * (zb - za) + length * length).sqrt();
        }
        totlength += length;
        if i - 1 < seg {
            partlength += length;
        } else if i - 1 == seg {
            seglength = length;
        }
        a = b;
        za = zb;
    }
    let proj = (rad2deg(nearest.lon), rad2deg(nearest.lat));
    let p1 = lrs::p4(pa, seg);
    let mut length = seg_length(&gp(&p1), &geographic_point_init(proj.0, proj.1), s);
    if hasz {
        let f = length / seglength;
        let p2 = lrs::p4(pa, seg + 1);
        let z = p1.z + ((p2.z - p1.z) * f);
        length = ((z - p1.z) * (z - p1.z) + length * length).sqrt();
    }
    partlength += length;
    if partlength == 0.0 || totlength == 0.0 {
        return 0.0;
    }
    let first = lrs::p4(pa, 0);
    if seg == 0 && proj.0 == first.x && proj.1 == first.y {
        return 0.0;
    }
    let last = lrs::p4(pa, np - 1);
    if seg >= np - 2 && proj.0 == last.x && proj.1 == last.y {
        return 1.0;
    }
    partlength / totlength
}

fn line_of<'a>(g: &'a Geom, func: &str) -> PgResult<&'a PtArray> {
    match &g.body {
        Body::Pts(p) if g.typ == LINETYPE => Ok(p),
        _ => Err(pgerr(format!("{func}: first arg is not a line"))),
    }
}

fn spheroid_arg(srid: i32, use_spheroid: bool) -> Spheroid {
    let mut s = spheroid_for_srid(srid);
    if !use_spheroid {
        geog_to_sphere(&mut s);
    }
    s
}

fn line_interpolate_point(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = load(fcinfo, 0)?;
    let fraction = fcinfo.arg_f64(1);
    let use_spheroid = fcinfo.arg_bool(2);
    let repeat = fcinfo.nargs() > 3 && fcinfo.arg_bool(3);
    if a.g.is_empty() {
        return Ok(ret_null(fcinfo));
    }
    if fraction < 0.0 || fraction > 1.0 {
        return Err(pgerr("geography_line_interpolate_point: second arg is not within [0,1]"));
    }
    let pa = line_of(&a.g, "geography_line_interpolate_point")?;
    let s = spheroid_arg(a.srid, use_spheroid);
    let opa = interpolate_points(pa, fraction, &s, repeat).map_err(lwe)?;
    let r = if opa.npoints() <= 1 {
        lrs::pts_geom(POINTTYPE, a.g.srid, opa)
    } else {
        lrs::mpoint(a.g.srid, &opa)
    };
    ret_geog(fcinfo, &r)
}
gfn!(fc_line_interpolate_point, line_interpolate_point);

fn line_substring(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = load(fcinfo, 0)?;
    let from = fcinfo.arg_f64(1);
    let to = fcinfo.arg_f64(2);
    let use_spheroid = !(fcinfo.nargs() > 3 && !fcinfo.argisnull(3)) || fcinfo.arg_bool(3);
    if a.g.is_empty() {
        return Ok(ret_null(fcinfo));
    }
    let f = "geography_line_substring";
    if from < 0.0 || from > 1.0 {
        return Err(pgerr(format!("{f}: second argument is not within [0,1]")));
    }
    if to < 0.0 || to > 1.0 {
        return Err(pgerr(format!("{f}: argument arg is not within [0,1]")));
    }
    if from > to {
        return Err(pgerr(format!("{f}: second argument must be smaller than third argument")));
    }
    let pa = match &a.g.body {
        Body::Pts(p) if a.g.typ == LINETYPE => p,
        _ => return Err(pgerr(format!("{f}: first argument is not a line"))),
    };
    let s = spheroid_arg(a.srid, use_spheroid);
    let dpa = substring(pa, &s, from, to);
    let t = if dpa.npoints() <= 1 { POINTTYPE } else { LINETYPE };
    ret_geog(fcinfo, &lrs::pts_geom(t, a.g.srid, dpa))
}
gfn!(fc_line_substring, line_substring);

fn line_locate_point(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = load(fcinfo, 0)?;
    let b = load(fcinfo, 1)?;
    let use_spheroid = fcinfo.arg_bool(2);
    error_if_srid_mismatch(&a, &b, "geography_line_locate_point")?;
    if a.g.is_empty() || b.g.is_empty() {
        return Ok(ret_null(fcinfo));
    }
    let f = "geography_line_locate_point";
    let line = match &a.g.body {
        Body::Pts(p) if a.g.typ == LINETYPE => p,
        _ => return Err(pgerr(format!("{f}: 1st arg is not a line"))),
    };
    let point = match &b.g.body {
        Body::Pts(p) if b.g.typ == POINTTYPE => p,
        _ => return Err(pgerr(format!("{f}: 2nd arg is not a point"))),
    };
    // Sin esferoide C usa un radio sin inicializar; aquí el de WGS84.
    let s = if use_spheroid { spheroid_for_srid(a.srid) } else { Spheroid::wgs84().sphere_of() };
    let r = locate_point(line, &lrs::p4(point, 0), &s, FP_TOLERANCE);
    Ok(Datum::from_f64(r))
}
gfn!(fc_line_locate_point, line_locate_point);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "geography_line_interpolate_point" => fc_line_interpolate_point,
        "geography_line_substring" => fc_line_substring,
        "geography_line_locate_point" => fc_line_locate_point,
        _ => return None,
    })
}
