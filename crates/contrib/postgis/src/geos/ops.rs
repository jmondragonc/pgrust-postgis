//! Operaciones GEOS (`lwgeom_geos.c`, `lwgeom_geos_clean.c`) y sus envoltorios SQL.

use datum::Datum;
use types_error::{PgError, PgResult};
use types_fmgr::{FunctionCallInfoBaseData as Fcinfo, PGFunction};

use super::predicates::{handle_geos_error, postgis2geos};
use super::{errmsg, ffi, geos_fail, geos_to_lwgeom, gfn, handle, lwerr_pg, lwgeom_to_geos, G};
use crate::lw::*;
use crate::{arg_bytes, gser, lwe, ret_geom, ret_null, ret_varlena};

const AUTOFIX: bool = true;

fn pgerr<T>(msg: impl Into<String>) -> PgResult<T> {
    Err(Box::new(PgError::error(msg.into())))
}

/// `RESULT_SRID(...)`: SRID común o error por SRID mezcladas.
fn result_srid(func: &str, gs: &[&Geom]) -> LwResult<i32> {
    let srid = gs[0].srid;
    for g in &gs[1..] {
        if g.srid != srid {
            return lwerr(format!(
                "{}: Operation on mixed SRID geometries ({} != {})",
                func, srid, g.srid
            ));
        }
    }
    Ok(srid)
}

fn clone_geom(g: &Geom) -> Geom {
    g.clone()
}

fn to_geos_or_fail(g: &Geom, func: &str) -> LwResult<G> {
    match lwgeom_to_geos(g, AUTOFIX)? {
        Some(x) => Ok(x),
        None => geos_fail(func),
    }
}

/// Resultado GEOS -> Geom con el SRID dado (o error `func: GEOS Error:`).
fn finish(g3: *mut ffi::Geometry, srid: i32, is3d: bool, func: &str) -> LwResult<Geom> {
    let g3 = match G::from_raw(g3) {
        Some(g) => g,
        None => return geos_fail(func),
    };
    g3.set_srid(srid);
    geos_to_lwgeom(g3.ptr(), is3d)
}

// ---------------------------------------------------------------------------
// Binarias con precisión
// ---------------------------------------------------------------------------

#[derive(Clone, Copy)]
enum Bin {
    Intersection,
    Union,
    Difference,
    SymDifference,
}

fn lw_binary(op: Bin, g1: &Geom, g2: &Geom, prec: f64) -> LwResult<Geom> {
    let func = match op {
        Bin::Intersection => "lwgeom_intersection_prec",
        Bin::Union => "lwgeom_union_prec",
        Bin::Difference => "lwgeom_difference_prec",
        Bin::SymDifference => "lwgeom_symdifference_prec",
    };
    let srid = result_srid(func, &[g1, g2])?;
    let is3d = g1.z || g2.z;
    match op {
        Bin::Intersection => {
            if g2.is_empty() {
                return Ok(clone_geom(g2));
            }
            if g1.is_empty() {
                return Ok(clone_geom(g1));
            }
        }
        Bin::Union => {
            if g1.is_empty() {
                return Ok(clone_geom(g2));
            }
            if g2.is_empty() {
                return Ok(clone_geom(g1));
            }
        }
        Bin::Difference => {
            if g2.is_empty() {
                return Ok(clone_geom(g1));
            }
            if g1.is_empty() {
                return Ok(clone_geom(g1));
            }
        }
        Bin::SymDifference => {
            if g2.is_empty() {
                return Ok(clone_geom(g1));
            }
            if g1.is_empty() {
                return Ok(clone_geom(g2));
            }
        }
    }
    let a = to_geos_or_fail(g1, func)?;
    let b = to_geos_or_fail(g2, func)?;
    let h = handle();
    // SAFETY: geometrías GEOS válidas.
    let r = unsafe {
        if prec >= 0.0 {
            match op {
                Bin::Intersection => ffi::GEOSIntersectionPrec_r(h, a.ptr(), b.ptr(), prec),
                Bin::Union => ffi::GEOSUnionPrec_r(h, a.ptr(), b.ptr(), prec),
                Bin::Difference => ffi::GEOSDifferencePrec_r(h, a.ptr(), b.ptr(), prec),
                Bin::SymDifference => ffi::GEOSSymDifferencePrec_r(h, a.ptr(), b.ptr(), prec),
            }
        } else {
            match op {
                Bin::Intersection => ffi::GEOSIntersection_r(h, a.ptr(), b.ptr()),
                Bin::Union => ffi::GEOSUnion_r(h, a.ptr(), b.ptr()),
                Bin::Difference => ffi::GEOSDifference_r(h, a.ptr(), b.ptr()),
                Bin::SymDifference => ffi::GEOSSymDifference_r(h, a.ptr(), b.ptr()),
            }
        }
    };
    finish(r, srid, is3d, func)
}

fn binary_fc(fcinfo: &mut Fcinfo, op: Bin) -> PgResult<Datum> {
    let g1 = crate::arg_geom(fcinfo, 0)?;
    let g2 = crate::arg_geom(fcinfo, 1)?;
    let mut prec = -1.0;
    if fcinfo.nargs > 2 && !fcinfo.argisnull(2) {
        prec = fcinfo.arg_f64(2);
    }
    let r = lw_binary(op, &g1, &g2, prec).map_err(lwe)?;
    ret_geom(fcinfo, &r)
}

gfn!(fc_intersection, |f: &mut Fcinfo| binary_fc(f, Bin::Intersection));
gfn!(fc_union, |f: &mut Fcinfo| binary_fc(f, Bin::Union));
gfn!(fc_difference, |f: &mut Fcinfo| binary_fc(f, Bin::Difference));
gfn!(fc_symdifference, |f: &mut Fcinfo| binary_fc(f, Bin::SymDifference));

// ---------------------------------------------------------------------------
// Unarias
// ---------------------------------------------------------------------------

pub(crate) fn lw_unaryunion(g: &Geom, prec: f64) -> LwResult<Geom> {
    let func = "lwgeom_unaryunion_prec";
    let srid = result_srid(func, &[g])?;
    if g.is_empty() {
        return Ok(clone_geom(g));
    }
    let a = to_geos_or_fail(g, func)?;
    let h = handle();
    let r = unsafe {
        if prec >= 0.0 {
            ffi::GEOSUnaryUnionPrec_r(h, a.ptr(), prec)
        } else {
            ffi::GEOSUnaryUnion_r(h, a.ptr())
        }
    };
    finish(r, srid, g.z, func)
}

fn unaryunion_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = crate::arg_geom(fcinfo, 0)?;
    let mut prec = -1.0;
    if fcinfo.nargs > 1 && !fcinfo.argisnull(1) {
        prec = fcinfo.arg_f64(1);
    }
    let r = lw_unaryunion(&g, prec).map_err(lwe)?;
    ret_geom(fcinfo, &r)
}
gfn!(fc_unaryunion, unaryunion_fc);

fn lw_centroid_like(g: &Geom, centroid: bool) -> LwResult<Geom> {
    let func = if centroid { "lwgeom_centroid" } else { "lwgeom_pointonsurface" };
    let srid = result_srid(func, &[g])?;
    if g.is_empty() {
        return Ok(Geom::empty(POINTTYPE, srid, g.z, g.m));
    }
    let a = to_geos_or_fail(g, func)?;
    let h = handle();
    let r = unsafe {
        if centroid {
            ffi::GEOSGetCentroid_r(h, a.ptr())
        } else {
            ffi::GEOSPointOnSurface_r(h, a.ptr())
        }
    };
    finish(r, srid, g.z, func)
}

fn centroid_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = crate::arg_geom(fcinfo, 0)?;
    let r = lw_centroid_like(&g, true).map_err(lwe)?;
    ret_geom(fcinfo, &r)
}
gfn!(fc_centroid, centroid_fc);

fn pointonsurface_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = crate::arg_geom(fcinfo, 0)?;
    let r = lw_centroid_like(&g, false).map_err(lwe)?;
    ret_geom(fcinfo, &r)
}
gfn!(fc_pointonsurface, pointonsurface_fc);

fn convexhull_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    if gser::is_empty(&b).map_err(lwe)? {
        return ret_varlena(fcinfo, &b);
    }
    let srid = gser::get_srid_from_bytes(&b);
    let g1 = match postgis2geos(&b)? {
        Some(g) => g,
        None => return handle_geos_error("First argument geometry could not be converted to GEOS"),
    };
    let r = unsafe { ffi::GEOSConvexHull_r(handle(), g1.ptr()) };
    drop(g1);
    let g3 = match G::from_raw(r) {
        Some(g) => g,
        None => return handle_geos_error("GEOSConvexHull"),
    };
    g3.set_srid(srid);
    let has_z = gser::header(&b).map_err(lwe)?.z();
    let out = geos_to_lwgeom(g3.ptr(), has_z).map_err(lwe)?;
    ret_geom(fcinfo, &out)
}
gfn!(fc_convexhull, convexhull_fc);

fn simplify_pt_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let tol = fcinfo.arg_f64(1);
    let lw = gser::deserialize(&b).map_err(lwe)?;
    if lw.is_empty() || lw.typ == TINTYPE || lw.typ == TRIANGLETYPE {
        return ret_varlena(fcinfo, &b);
    }
    if !isfinite(&lw) {
        return pgerr("Geometry contains invalid coordinates");
    }
    let g1 = match lwgeom_to_geos(&lw, true).map_err(lwe)? {
        Some(g) => g,
        None => return handle_geos_error("First argument geometry could not be converted to GEOS"),
    };
    let r = unsafe { ffi::GEOSTopologyPreserveSimplify_r(handle(), g1.ptr(), tol) };
    drop(g1);
    let g3 = match G::from_raw(r) {
        Some(g) => g,
        None => return handle_geos_error("GEOSTopologyPreserveSimplify"),
    };
    g3.set_srid(gser::get_srid_from_bytes(&b));
    let out = geos_to_lwgeom(g3.ptr(), lw.z).map_err(lwe)?;
    ret_geom(fcinfo, &out)
}
gfn!(fc_topologypreservesimplify, simplify_pt_fc);

/// `lwgeom_isfinite`
pub fn isfinite(g: &Geom) -> bool {
    fn pa_ok(pa: &PtArray) -> bool {
        let n = pa.ndims();
        (0..pa.npoints()).all(|i| {
            let p = pa.point(i);
            p[0].is_finite() && p[1].is_finite() && (!pa.z || p[2].is_finite()) && (!pa.m || p[n - 1].is_finite())
        })
    }
    match &g.body {
        Body::Pts(pa) => pa_ok(pa),
        Body::Rings(r) => r.iter().all(pa_ok),
        Body::Coll(c) => c.iter().all(isfinite),
    }
}

// ---------------------------------------------------------------------------
// buffer
// ---------------------------------------------------------------------------

fn atoi(s: &str) -> i32 {
    let (v, _, _) = crate::typmod::strtol10(s);
    v as i32
}

fn atof(s: &str) -> f64 {
    // strtod: prefijo numérico más largo
    let t = s.trim_start();
    let mut end = 0;
    let b = t.as_bytes();
    let mut best = 0.0;
    while end < b.len() {
        end += 1;
        if let Ok(v) = t[..end].parse::<f64>() {
            best = v;
        }
    }
    best
}

fn buffer_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let mut size = fcinfo.arg_f64(1);
    let params_text = if fcinfo.nargs > 2 { String::from_utf8_lossy(&arg_bytes(fcinfo, 2)?).into_owned() } else { String::new() };
    let (mut quadsegs, mut singleside) = (8i32, 0i32);
    let (mut mitre, mut endcap, mut join) = (5.0f64, 1i32, 1i32);
    if gser::is_empty(&b).map_err(lwe)? {
        let g = Geom::empty(POLYGONTYPE, gser::get_srid_from_bytes(&b), false, false);
        return ret_geom(fcinfo, &g);
    }
    let lwg = gser::deserialize(&b).map_err(lwe)?;
    if !isfinite(&lwg) {
        return pgerr("Geometry contains invalid coordinates");
    }
    let g1 = match postgis2geos(&b)? {
        Some(g) => g,
        None => return handle_geos_error("First argument geometry could not be converted to GEOS"),
    };
    if !params_text.is_empty() {
        for param in params_text.split(' ').filter(|s| !s.is_empty()) {
            let (key, val) = match param.find('=') {
                Some(i) if i + 1 < param.len() => (&param[..i], &param[i + 1..]),
                _ => return pgerr(format!("Missing value for buffer parameter {}", param)),
            };
            match key {
                "endcap" => {
                    endcap = match val {
                        "round" => 1,
                        "flat" | "butt" => 2,
                        "square" => 3,
                        _ => {
                            return pgerr(format!(
                                "Invalid buffer end cap style: {} (accept: 'round', 'flat', 'butt' or 'square')",
                                val
                            ))
                        }
                    }
                }
                "join" => {
                    join = match val {
                        "round" => 1,
                        "mitre" | "miter" => 2,
                        "bevel" => 3,
                        _ => {
                            return pgerr(format!(
                                "Invalid buffer end cap style: {} (accept: 'round', 'mitre', 'miter'  or 'bevel')",
                                val
                            ))
                        }
                    }
                }
                "mitre_limit" | "miter_limit" => mitre = atof(val),
                "quad_segs" => quadsegs = atoi(val),
                "side" => match val {
                    "both" => singleside = 0,
                    "left" => singleside = 1,
                    "right" => {
                        singleside = 1;
                        size *= -1.0;
                    }
                    _ => {
                        return pgerr(format!("Invalid side parameter: {} (accept: 'right', 'left', 'both')", val))
                    }
                },
                _ => {
                    return pgerr(format!(
                        "Invalid buffer parameter: {} (accept: 'endcap', 'join', 'mitre_limit', 'miter_limit', 'quad_segs' and 'side')",
                        key
                    ))
                }
            }
        }
    }
    let h = handle();
    let mut g3: *mut ffi::Geometry = std::ptr::null_mut();
    // SAFETY: parámetros creados y destruidos aquí.
    unsafe {
        let bp = ffi::GEOSBufferParams_create_r(h);
        if bp.is_null() {
            return pgerr("Error setting buffer parameters.");
        }
        if ffi::GEOSBufferParams_setEndCapStyle_r(h, bp, endcap) != 0
            && ffi::GEOSBufferParams_setJoinStyle_r(h, bp, join) != 0
            && ffi::GEOSBufferParams_setMitreLimit_r(h, bp, mitre) != 0
            && ffi::GEOSBufferParams_setQuadrantSegments_r(h, bp, quadsegs) != 0
            && ffi::GEOSBufferParams_setSingleSided_r(h, bp, singleside) != 0
        {
            g3 = ffi::GEOSBufferWithParams_r(h, g1.ptr(), bp, size);
        }
        ffi::GEOSBufferParams_destroy_r(h, bp);
    }
    drop(g1);
    let g3 = match G::from_raw(g3) {
        Some(g) => g,
        None => return handle_geos_error("GEOSBuffer"),
    };
    g3.set_srid(gser::get_srid_from_bytes(&b));
    let out = geos_to_lwgeom(g3.ptr(), lwg.z).map_err(lwe)?;
    ret_geom(fcinfo, &out)
}
gfn!(fc_buffer, buffer_fc);

// ---------------------------------------------------------------------------
// Validez
// ---------------------------------------------------------------------------

fn isvalid_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    if gser::is_empty(&b).map_err(lwe)? {
        return Ok(Datum::from_bool(true));
    }
    let lw = gser::deserialize(&b).map_err(lwe)?;
    let g1 = match lwgeom_to_geos(&lw, false).map_err(lwe)? {
        Some(g) => g,
        None => return Ok(Datum::from_bool(false)),
    };
    let r = unsafe { ffi::GEOSisValid_r(handle(), g1.ptr()) };
    drop(g1);
    if r == 2 {
        return pgerr("GEOS isvalid() threw an error!");
    }
    Ok(Datum::from_bool(r == 1))
}
gfn!(fc_isvalid, isvalid_fc);

fn cstr_take(p: *mut std::os::raw::c_char) -> Vec<u8> {
    // SAFETY: cadena devuelta por GEOS.
    let v = unsafe { std::ffi::CStr::from_ptr(p) }.to_bytes().to_vec();
    unsafe { ffi::GEOSFree_r(handle(), p as *mut _) };
    v
}

fn isvalidreason_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    match postgis2geos(&b)? {
        Some(g1) => {
            let p = unsafe { ffi::GEOSisValidReason_r(handle(), g1.ptr()) };
            drop(g1);
            if p.is_null() {
                return handle_geos_error("GEOSisValidReason");
            }
            let s = cstr_take(p);
            ret_varlena(fcinfo, &s)
        }
        None => {
            let m = errmsg();
            ret_varlena(fcinfo, m.as_bytes())
        }
    }
}
gfn!(fc_isvalidreason, isvalidreason_fc);

fn issimple_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    if gser::is_empty(&b).map_err(lwe)? {
        return Ok(Datum::from_bool(true));
    }
    let lw = gser::deserialize(&b).map_err(lwe)?;
    if lw.is_empty() {
        return Ok(Datum::from_bool(true));
    }
    let g = match lwgeom_to_geos(&lw, AUTOFIX).map_err(lwe)? {
        Some(g) => g,
        None => return Ok(ret_null(fcinfo)),
    };
    let r = unsafe { ffi::GEOSisSimple_r(handle(), g.ptr()) };
    drop(g);
    if r == 2 {
        return pgerr(format!("lwgeom_is_simple: {}", errmsg()));
    }
    Ok(Datum::from_bool(r == 1))
}
gfn!(fc_issimple, issimple_fc);

// ---------------------------------------------------------------------------
// MakeValid
// ---------------------------------------------------------------------------

fn strip_nan(pa: &mut PtArray) {
    let n = pa.ndims();
    let mut out = Vec::with_capacity(pa.pts.len());
    for i in 0..pa.npoints() {
        let p = pa.point(i);
        let nan = p[0].is_nan() || p[1].is_nan() || (n > 2 && p[2].is_nan()) || (n > 3 && p[3].is_nan());
        if !nan {
            out.extend_from_slice(p);
        }
    }
    pa.pts = out;
}

fn add_first_point(pa: &mut PtArray) {
    let first = pa.point(0).to_vec();
    pa.pts.extend_from_slice(&first);
}

fn ring_make_geos_friendly(ring: &mut PtArray) {
    strip_nan(ring);
    if ring.npoints() > 0 {
        let (a, b) = (ring.point(0).to_vec(), ring.point(ring.npoints() - 1).to_vec());
        if !(a[0] == b[0] && a[1] == b[1]) {
            add_first_point(ring);
        }
    }
    while ring.npoints() < 4 && ring.npoints() > 0 {
        add_first_point(ring);
    }
}

fn make_geos_friendly(g: &Geom) -> LwResult<Geom> {
    let mut g = g.clone();
    match g.typ {
        POINTTYPE => {
            if let Body::Pts(pa) = &mut g.body {
                strip_nan(pa);
            }
            Ok(g)
        }
        LINETYPE => {
            if let Body::Pts(pa) = &mut g.body {
                strip_nan(pa);
                if pa.npoints() == 1 {
                    add_first_point(pa);
                }
            }
            Ok(g)
        }
        POLYGONTYPE => {
            if let Body::Rings(rings) = &mut g.body {
                for r in rings.iter_mut() {
                    ring_make_geos_friendly(r);
                }
            }
            Ok(g)
        }
        MULTILINETYPE | MULTIPOLYGONTYPE | COLLECTIONTYPE | MULTIPOINTTYPE => {
            if let Body::Coll(c) = &mut g.body {
                let mut out = Vec::with_capacity(c.len());
                for sub in c.iter() {
                    out.push(make_geos_friendly(sub)?);
                }
                *c = out;
            }
            Ok(g)
        }
        t => lwerr(format!(
            "lwgeom_make_geos_friendly: unsupported input geometry type: {} ({})",
            lwtype_name(t),
            t
        )),
    }
}

fn make_valid(g: &Geom, params: Option<&str>) -> LwResult<Option<Geom>> {
    let is3d = g.z;
    let friendly = make_geos_friendly(g)?;
    let geosgeom = match lwgeom_to_geos(&friendly, true)? {
        Some(x) => x,
        None => return lwerr(format!("Couldn't convert POSTGIS geom to GEOS: {}", errmsg())),
    };
    let h = handle();
    let out: *mut ffi::Geometry = match params {
        None => unsafe { ffi::GEOSMakeValid_r(h, geosgeom.ptr()) },
        Some(p) => {
            let text: String = p.chars().take(127).collect();
            let mut kv: Vec<(String, String)> = Vec::new();
            for tok in text.split(' ').filter(|s| !s.is_empty()).take(64) {
                match tok.find('=') {
                    Some(i) => kv.push((tok[..i].to_ascii_lowercase(), tok[i + 1..].to_string())),
                    None => return lwerr(format!("Option string entry '{}' lacks separator '='", tok)),
                }
            }
            let search = |k: &str| kv.iter().find(|(a, _)| a == k).map(|(_, v)| v.clone());
            // SAFETY: parámetros creados y destruidos aquí.
            unsafe {
                let mp = ffi::GEOSMakeValidParams_create_r(h);
                if let Some(v) = search("method") {
                    if v.eq_ignore_ascii_case("linework") {
                        ffi::GEOSMakeValidParams_setMethod_r(h, mp, 0);
                    } else if v.eq_ignore_ascii_case("structure") {
                        ffi::GEOSMakeValidParams_setMethod_r(h, mp, 1);
                    } else {
                        ffi::GEOSMakeValidParams_destroy_r(h, mp);
                        return lwerr(format!("Unsupported value for 'method', '{}'. Use 'linework' or 'structure'.", v));
                    }
                }
                if let Some(v) = search("keepcollapsed") {
                    if v.eq_ignore_ascii_case("true") {
                        ffi::GEOSMakeValidParams_setKeepCollapsed_r(h, mp, 1);
                    } else if v.eq_ignore_ascii_case("false") {
                        ffi::GEOSMakeValidParams_setKeepCollapsed_r(h, mp, 0);
                    } else {
                        ffi::GEOSMakeValidParams_destroy_r(h, mp);
                        return lwerr(format!("Unsupported value for 'keepcollapsed', '{}'. Use 'true' or 'false'", v));
                    }
                }
                let r = ffi::GEOSMakeValidWithParams_r(h, geosgeom.ptr(), mp);
                ffi::GEOSMakeValidParams_destroy_r(h, mp);
                r
            }
        }
    };
    drop(geosgeom);
    let og = match G::from_raw(out) {
        Some(g) => g,
        None => return Ok(None),
    };
    let mut res = geos_to_lwgeom(og.ptr(), is3d)?;
    if lwtype_is_collection(g.typ) && !lwtype_is_collection(res.typ) {
        let mt = lwtype_multitype(res.typ);
        let z = res.z;
        res = Geom { typ: mt, srid: res.srid, z, m: false, body: Body::Coll(vec![res]) };
    }
    res.srid = g.srid;
    Ok(Some(res))
}

fn makevalid_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = crate::arg_geom(fcinfo, 0)?;
    match g.typ {
        POINTTYPE | MULTIPOINTTYPE | LINETYPE | POLYGONTYPE | MULTILINETYPE | MULTIPOLYGONTYPE | COLLECTIONTYPE => {}
        t => return pgerr(format!("ST_MakeValid: unsupported geometry type {}", lwtype_name(t))),
    }
    let params = if fcinfo.nargs > 1 && !fcinfo.argisnull(1) {
        Some(String::from_utf8_lossy(&arg_bytes(fcinfo, 1)?).into_owned())
    } else {
        None
    };
    match make_valid(&g, params.as_deref()).map_err(lwerr_pg)? {
        Some(out) => ret_geom(fcinfo, &out),
        None => Ok(ret_null(fcinfo)),
    }
}
gfn!(fc_makevalid, makevalid_fc);

// ---------------------------------------------------------------------------
// ST_IsRing y ST_Union(geometry[])
// ---------------------------------------------------------------------------

fn isring_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    if gser::is_empty(&b).map_err(lwe)? {
        return Ok(Datum::from_bool(false));
    }
    // Tras el stroke de C, estos tipos dejan de ser LINESTRING (el stroke de arcos no está portado).
    if matches!(crate::arg_geom(fcinfo, 0)?.typ, CURVEPOLYTYPE | MULTICURVETYPE | MULTISURFACETYPE) {
        return pgerr("ST_IsRing() should only be called on a linear feature");
    }
    let g1 = match postgis2geos(&b)? {
        Some(g) => g,
        None => return handle_geos_error("First argument geometry could not be converted to GEOS"),
    };
    if unsafe { ffi::GEOSGeomTypeId_r(handle(), g1.ptr()) } != ffi::GEOS_LINESTRING {
        drop(g1);
        return pgerr("ST_IsRing() should only be called on a linear feature");
    }
    let r = unsafe { ffi::GEOSisRing_r(handle(), g1.ptr()) };
    drop(g1);
    if r == 2 {
        return handle_geos_error("GEOSisRing");
    }
    Ok(Datum::from_bool(r == 1))
}
gfn!(fc_isring, isring_fc);

fn union_array_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let image = crate::acc_fc::arg_array_image(fcinfo, 0)?;
    let nelems = crate::acc_fc::array_ndim_items(&image);
    if nelems == 0 {
        return Ok(ret_null(fcinfo));
    }
    let elems = crate::acc_fc::geom_array_elems(&image)?;
    let count = elems.iter().flatten().count();
    if count == 0 {
        return Ok(ret_null(fcinfo));
    }
    let h = handle();
    if count == 1 && nelems == 1 {
        let b = elems[0].as_ref().unwrap();
        let g = match postgis2geos(b)? {
            Some(g) => g,
            None => return handle_geos_error("First argument geometry could not be converted to GEOS"),
        };
        let srid = gser::get_srid_from_bytes(b);
        let r = unsafe { ffi::GEOSUnaryUnion_r(h, g.ptr()) };
        drop(g);
        let u = match G::from_raw(r) {
            Some(u) => u,
            None => return handle_geos_error("GEOSUnaryUnion"),
        };
        u.set_srid(srid);
        let out = geos_to_lwgeom(u.ptr(), false).map_err(lwe)?;
        return ret_geom(fcinfo, &out);
    }
    let mut srid = SRID_UNKNOWN;
    let mut is3d = false;
    let mut gotsrid = false;
    let mut empty_type = 0u8;
    let mut geoms: Vec<*mut ffi::Geometry> = Vec::new();
    for b in elems.iter().flatten() {
        if gotsrid {
            let s = gser::get_srid_from_bytes(b);
            if s != srid {
                for p in &geoms {
                    unsafe { ffi::GEOSGeom_destroy_r(h, *p) };
                }
                let t = gser::get_type(b).map_err(lwe)? as u8;
                return pgerr(format!(
                    "pgis_union_geometry_array: Operation on mixed SRID geometries {} {} != {}",
                    lwtype_name(t),
                    s,
                    srid
                ));
            }
        } else {
            srid = gser::get_srid_from_bytes(b);
            is3d = gser::header(b).map_err(lwe)?.z();
            gotsrid = true;
        }
        if gser::is_empty(b).map_err(lwe)? {
            let t = gser::get_type(b).map_err(lwe)? as u8;
            if t > empty_type {
                empty_type = t;
            }
        } else {
            match postgis2geos(b)? {
                Some(g) => geoms.push(g.into_raw()),
                None => {
                    for p in &geoms {
                        unsafe { ffi::GEOSGeom_destroy_r(h, *p) };
                    }
                    return handle_geos_error("One of the geometries in the set could not be converted to GEOS");
                }
            }
        }
    }
    if !geoms.is_empty() {
        let n = geoms.len() as std::os::raw::c_uint;
        let col = unsafe { ffi::GEOSGeom_createCollection_r(h, ffi::GEOS_GEOMETRYCOLLECTION, geoms.as_mut_ptr(), n) };
        let col = match G::from_raw(col) {
            Some(c) => c,
            None => return handle_geos_error("Could not create GEOS COLLECTION from geometry array"),
        };
        let r = unsafe { ffi::GEOSUnaryUnion_r(h, col.ptr()) };
        drop(col);
        let u = match G::from_raw(r) {
            Some(u) => u,
            None => return handle_geos_error("GEOSUnaryUnion"),
        };
        u.set_srid(srid);
        let out = geos_to_lwgeom(u.ptr(), is3d).map_err(lwe)?;
        return ret_geom(fcinfo, &out);
    }
    if empty_type > 0 {
        let e = Geom::empty(empty_type, srid, is3d, false);
        return ret_geom(fcinfo, &e);
    }
    Ok(ret_null(fcinfo))
}
gfn!(fc_union_array, union_array_fc);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "ST_Intersection" => fc_intersection,
        "ST_Union" => fc_union,
        "ST_Difference" => fc_difference,
        "ST_SymDifference" => fc_symdifference,
        "ST_UnaryUnion" => fc_unaryunion,
        "centroid" => fc_centroid,
        "pointonsurface" => fc_pointonsurface,
        "convexhull" => fc_convexhull,
        "topologypreservesimplify" => fc_topologypreservesimplify,
        "buffer" => fc_buffer,
        "isvalid" => fc_isvalid,
        "isvalidreason" => fc_isvalidreason,
        "issimple" => fc_issimple,
        "ST_MakeValid" => fc_makevalid,
        "isring" => fc_isring,
        "pgis_union_geometry_array" => fc_union_array,
        _ => return None,
    })
}
