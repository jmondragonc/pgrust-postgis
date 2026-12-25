//! Trayectorias (`lwlinearreferencing.c`: CPA) y las distancias ND de los
//! operadores `<<->>` (`gserialized_distance_nd`) y `|=|`.

use datum::Datum;
use types_error::PgResult;
use types_fmgr::{FunctionCallInfoBaseData as Fcinfo, PGFunction};

use crate::fcutil::gfn;
use crate::geography::ops::fmt_g;
use crate::lrs::{self, P4};
use crate::lrs_fc::pgerr;
use crate::lw::*;
use crate::measures::DIST_MIN;
use crate::{arg_bytes, arg_geom, gser, lwe, ret_null};

const FLT_MAX: f64 = f32::MAX as f64;

fn line_of(g: &Geom) -> Option<&PtArray> {
    match &g.body {
        Body::Pts(p) if g.typ == LINETYPE => Some(p),
        _ => None,
    }
}

/// `segments_tcpa`: mueve p0 y q0 a sus puntos en el instante devuelto.
fn segments_tcpa(p0: &mut P4, p1: &P4, q0: &mut P4, q1: &P4, t0: f64, t1: f64) -> f64 {
    let pv = (p1.x - p0.x, p1.y - p0.y, p1.z - p0.z);
    let qv = (q1.x - q0.x, q1.y - q0.y, q1.z - q0.z);
    let dv = (pv.0 - qv.0, pv.1 - qv.1, pv.2 - qv.2);
    let dv2 = dv.0 * dv.0 + dv.1 * dv.1 + dv.2 * dv.2;
    if dv2 == 0.0 {
        return t0;
    }
    let w0 = (p0.x - q0.x, p0.y - q0.y, p0.z - q0.z);
    let mut t = -(w0.0 * dv.0 + w0.1 * dv.1 + w0.2 * dv.2) / dv2;
    if t > 1.0 {
        t = 1.0;
    } else if t < 0.0 {
        t = 0.0;
    }
    p0.x += pv.0 * t;
    p0.y += pv.1 * t;
    p0.z += pv.2 * t;
    q0.x += qv.0 * t;
    q0.y += qv.1 * t;
    q0.z += qv.2 * t;
    t0 + (t1 - t0) * t
}

/// `ptarray_locate_along_linear`: (segmento, punto).
fn locate_linear(pa: &PtArray, m: f64, from: usize) -> Option<(usize, P4)> {
    let mut p1 = lrs::p4(pa, from);
    let mut p = P4::default();
    for i in from + 1..pa.npoints() {
        let p2 = lrs::p4(pa, i);
        if lrs::segment_locate_along(&p1, &p2, m, 0.0, &mut p) {
            return Some((i - 1, p));
        }
        p1 = p2;
    }
    None
}

fn dist3d(a: &P4, b: &P4) -> f64 {
    let (hside, vside, zside) = (b.x - a.x, b.y - a.y, b.z - a.z);
    (hside * hside + vside * vside + zside * zside).sqrt()
}

struct Track<'a> {
    l1: &'a PtArray,
    l2: &'a PtArray,
    /// Rango común de M y sus instantes (ordenados, sin repetidos).
    mvals: Vec<f64>,
    tmin: f64,
}

/// Comprobaciones comunes de `lwgeom_tcpa` y `lwgeom_cpa_within`. `None`: los
/// rangos de tiempo no se solapan.
fn track<'a>(g1: &'a Geom, g2: &'a Geom) -> PgResult<Option<Track<'a>>> {
    if !g1.m || !g2.m {
        return Err(pgerr("Both input geometries must have a measure dimension"));
    }
    let (Some(l1), Some(l2)) = (line_of(g1), line_of(g2)) else {
        return Err(pgerr("Both input geometries must be linestrings"));
    };
    if l1.npoints() < 2 || l2.npoints() < 2 {
        return Err(pgerr("Both input lines must have at least 2 points"));
    }
    let b1 = calc_gbox(g1).unwrap_or_default();
    let b2 = calc_gbox(g2).unwrap_or_default();
    let tmin = if b1.mmin > b2.mmin { b1.mmin } else { b2.mmin };
    let tmax = if b1.mmax < b2.mmax { b1.mmax } else { b2.mmax };
    if tmax < tmin {
        return Ok(None);
    }
    let mut mvals = Vec::new();
    for pa in [l1, l2] {
        for i in 0..pa.npoints() {
            let m = lrs::p4(pa, i).m;
            if m >= tmin && m <= tmax {
                mvals.push(m);
            }
        }
    }
    mvals.sort_by(|a, b| a.partial_cmp(b).unwrap_or(std::cmp::Ordering::Equal));
    mvals.dedup_by(|a, b| a == b);
    Ok(Some(Track { l1, l2, mvals, tmin }))
}

/// Posiciones en los instantes t0 y t1 de ambas líneas.
fn segment_at(t: &Track, t0: f64, t1: f64) -> Option<[P4; 4]> {
    let (seg, p0) = locate_linear(t.l1, t0, 0)?;
    let (_, p1) = locate_linear(t.l1, t1, seg)?;
    let (seg, q0) = locate_linear(t.l2, t0, 0)?;
    let (_, q1) = locate_linear(t.l2, t1, seg)?;
    Some([p0, p1, q0, q1])
}

fn dist_sqr(p: &P4, q: &P4) -> f64 {
    (q.x - p.x) * (q.x - p.x) + (q.y - p.y) * (q.y - p.y) + (q.z - p.z) * (q.z - p.z)
}

/// `lwgeom_tcpa`: (instante, distancia mínima). Instante -2 si no coinciden
/// en el tiempo.
fn tcpa(g1: &Geom, g2: &Geom) -> PgResult<(f64, f64)> {
    let Some(t) = track(g1, g2)? else { return Ok((-2.0, 0.0)) };
    if t.mvals.len() < 2 {
        let t0 = t.mvals.first().copied().unwrap_or(t.tmin);
        let Some((_, p0)) = locate_linear(t.l1, t0, 0) else {
            return Err(pgerr(format!("Could not find point with M={} on first geom", fmt_g(t0))));
        };
        let Some((_, p1)) = locate_linear(t.l2, t0, 0) else {
            return Err(pgerr(format!("Could not find point with M={} on second geom", fmt_g(t0))));
        };
        return Ok((t0, dist3d(&p0, &p1)));
    }
    let mut mintime = t.tmin;
    let mut mindist2 = FLT_MAX;
    for i in 1..t.mvals.len() {
        crate::measures3d::check_interrupts()?;
        let (t0, t1) = (t.mvals[i - 1], t.mvals[i]);
        let Some([mut p0, p1, mut q0, q1]) = segment_at(&t, t0, t1) else { continue };
        let time = segments_tcpa(&mut p0, &p1, &mut q0, &q1, t0, t1);
        let d = dist_sqr(&p0, &q0);
        if d < mindist2 {
            mindist2 = d;
            mintime = time;
        }
    }
    Ok((mintime, mindist2.sqrt()))
}

/// `lwgeom_cpa_within`.
fn cpa_within(g1: &Geom, g2: &Geom, maxdist: f64) -> PgResult<bool> {
    let maxdist2 = maxdist * maxdist;
    let Some(t) = track(g1, g2)? else { return Ok(false) };
    if t.mvals.len() < 2 {
        let t0 = t.mvals.first().copied().unwrap_or(t.tmin);
        let Some((_, p0)) = locate_linear(t.l1, t0, 0) else {
            push_notice(format!("Could not find point with M={} on first geom", fmt_g(t0)));
            return Ok(false);
        };
        let Some((_, p1)) = locate_linear(t.l2, t0, 0) else {
            push_notice(format!("Could not find point with M={} on second geom", fmt_g(t0)));
            return Ok(false);
        };
        return Ok(dist3d(&p0, &p1) <= maxdist);
    }
    for i in 1..t.mvals.len() {
        crate::measures3d::check_interrupts()?;
        let (t0, t1) = (t.mvals[i - 1], t.mvals[i]);
        let Some([mut p0, p1, mut q0, q1]) = segment_at(&t, t0, t1) else { continue };
        segments_tcpa(&mut p0, &p1, &mut q0, &q1, t0, t1);
        if dist_sqr(&p0, &q0) <= maxdist2 {
            return Ok(true);
        }
    }
    Ok(false)
}

fn closest_point_of_approach(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g1 = arg_geom(fcinfo, 0)?;
    let g2 = arg_geom(fcinfo, 1)?;
    let (t, _) = tcpa(&g1, &g2)?;
    Ok(if t < 0.0 { ret_null(fcinfo) } else { Datum::from_f64(t) })
}
gfn!(fc_closest_point_of_approach, closest_point_of_approach);

fn distance_cpa(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g1 = arg_geom(fcinfo, 0)?;
    let g2 = arg_geom(fcinfo, 1)?;
    let (t, d) = tcpa(&g1, &g2)?;
    Ok(if t < 0.0 { ret_null(fcinfo) } else { Datum::from_f64(d) })
}
gfn!(fc_distance_cpa, distance_cpa);

fn cpa_within_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g1 = arg_geom(fcinfo, 0)?;
    let g2 = arg_geom(fcinfo, 1)?;
    let maxdist = fcinfo.arg_f64(2);
    Ok(Datum::from_bool(cpa_within(&g1, &g2, maxdist)?))
}
gfn!(fc_cpa_within, cpa_within_fc);

/// `lwgeom_is_trajectory`.
fn is_trajectory(g: &Geom) -> bool {
    let Some(pa) = line_of(g) else {
        push_notice("Geometry is not a LINESTRING".to_string());
        return false;
    };
    if !g.m {
        push_notice("Line does not have M dimension".to_string());
        return false;
    }
    if pa.npoints() < 2 {
        return true;
    }
    let mut m = -FLT_MAX;
    for i in 0..pa.npoints() {
        let pm = lrs::p4(pa, i).m;
        if pm <= m {
            push_notice(format!(
                "Measure of vertex {} ({}) not bigger than measure of vertex {} ({})",
                i,
                fmt_g(pm),
                i as i64 - 1,
                fmt_g(m)
            ));
            return false;
        }
        m = pm;
    }
    true
}

fn is_valid_trajectory(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    Ok(Datum::from_bool(is_trajectory(&g)))
}
gfn!(fc_is_valid_trajectory, is_valid_trajectory);

/// `gserialized_distance_nd`.
fn distance_nd(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b1 = arg_bytes(fcinfo, 0)?;
    let b2 = arg_bytes(fcinfo, 1)?;
    let g1 = gser::deserialize(&b1).map_err(lwe)?;
    let g2 = gser::deserialize(&b2).map_err(lwe)?;
    let closest = if g1.z && g2.z {
        crate::measures3d::distanceline3d(&g1, &g2, DIST_MIN)?
    } else {
        crate::measures::distanceline(&g1, &g2, g1.srid, DIST_MIN).map_err(lwe)?
    };
    let mut distance = crate::measures::length(&closest, !(g1.z && g2.z)).map_err(lwe)?;
    if g1.m && g2.m {
        distance *= distance;
        let mut usebox = false;
        let mut measure = |g: &Geom, end: usize| -> PgResult<f64> {
            Ok(match (g.typ, &g.body) {
                (POINTTYPE, Body::Pts(pa)) => lrs::p4(pa, 0).m,
                (LINETYPE, Body::Pts(line)) => {
                    // C se cae si no hay línea más corta (argumento vacío).
                    let Body::Pts(cl) = &closest.body else { return Err(pgerr("Input geometry is empty")) };
                    if g.is_empty() {
                        return Err(pgerr("Input geometry is empty"));
                    }
                    lrs::locate_point(line, &lrs::p4(cl, end)).1.m
                }
                _ => {
                    usebox = true;
                    0.0
                }
            })
        };
        let m1 = measure(&g1, 0)?;
        let m2 = measure(&g2, 1)?;
        if usebox {
            let x = crate::varios::full_box(&b1, &g1, true)?;
            let y = crate::varios::full_box(&b2, &g2, true)?;
            if let (Some((lo1, hi1)), Some((lo2, hi2))) = (x, y) {
                let d = if lo1.m > hi2.m {
                    lo1.m - hi2.m
                } else if lo2.m > hi1.m {
                    lo2.m - hi1.m
                } else {
                    0.0
                };
                distance += d * d;
            }
        } else {
            distance += (m2 - m1) * (m2 - m1);
        }
        distance = distance.sqrt();
    }
    Ok(Datum::from_f64(distance))
}
gfn!(fc_distance_nd, distance_nd);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "ST_ClosestPointOfApproach" => fc_closest_point_of_approach,
        "ST_DistanceCPA" => fc_distance_cpa,
        "ST_CPAWithin" => fc_cpa_within,
        "ST_IsValidTrajectory" => fc_is_valid_trajectory,
        "gserialized_distance_nd" => fc_distance_nd,
        _ => return None,
    })
}
