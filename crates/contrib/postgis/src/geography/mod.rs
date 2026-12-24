//! Tipo `geography` de PostGIS 3.6.4: E/S, casts y medidas geodésicas.
//!
//! Los símbolos C son los de geography_inout.c, geography_measurement.c y
//! gserialized_typmod.c. La matemática está en `geodesic` (Karney, PROJ),
//! `geodetic` / `ops` (lwgeodetic.c, lwspheroid.c, lwgeodetic_tree.c).

pub mod centroid;
pub mod geodesic;
pub mod geodetic;
pub mod lrs;
pub mod medidas;
pub mod ops;
pub mod srids;
#[cfg(test)]
mod ops_tests;

use datum::Datum;
use types_error::{PgError, PgResult, ERRCODE_INVALID_PARAMETER_VALUE};
use types_fmgr::{FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};

use crate::lw::*;
use crate::{
    arg_bytes, flush_notices, lwe, parse_error, ret_cstring, ret_null, ret_varlena, tm_err,
    typmod_array_elems, wkb, wkt_in,
};
use crate::{gser, typmod};
use geodetic::*;
use ops::*;

pub const SRID_DEFAULT: i32 = 4326;
// lwgeodetic.h redefine FP_TOLERANCE como 5e-14 (verificado con ST_Project).
const FP_TOLERANCE: f64 = 5e-14;
const INVMINDIST: f64 = 1.0e8;

macro_rules! gw {
    ($f:ident) => {{
        fn wrapped(f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
            take_notices();
            let r = $f(f, fcinfo);
            flush_notices();
            r
        }
        wrapped as PGFunction
    }};
}

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "geography_typmod_in" => gw!(fc_geography_typmod_in),
        "geography_in" => gw!(fc_geography_in),
        "geography_out" => gw!(fc_geography_out),
        "geography_recv" => gw!(fc_geography_recv),
        "geography_send" => gw!(fc_geography_send),
        "geography_enforce_typmod" => gw!(fc_geography_enforce_typmod),
        "geography_from_binary" => gw!(fc_geography_from_binary),
        "geography_from_text" => gw!(fc_geography_from_text),
        "geography_from_geometry" => gw!(fc_geography_from_geometry),
        "geometry_from_geography" => gw!(fc_geometry_from_geography),
        "geography_distance" => gw!(fc_geography_distance),
        "geography_distance_uncached" => gw!(fc_geography_distance_uncached),
        "geography_distance_tree" => gw!(fc_geography_distance_tree),
        "geography_distance_knn" => gw!(fc_geography_distance_knn),
        "geography_expand" => gw!(fc_geography_expand),
        "geography_dwithin" => gw!(fc_geography_dwithin),
        "geography_dwithin_uncached" => gw!(fc_geography_dwithin_uncached),
        "geography_intersects" => gw!(fc_geography_intersects),
        "geography_covers" => gw!(fc_geography_covers),
        "geography_coveredby" => gw!(fc_geography_coveredby),
        "geography_area" => gw!(fc_geography_area),
        "geography_length" => gw!(fc_geography_length),
        "geography_perimeter" => gw!(fc_geography_perimeter),
        "geography_azimuth" => gw!(fc_geography_azimuth),
        "geography_project" => gw!(fc_geography_project),
        "geography_project_geography" => gw!(fc_geography_project_geography),
        "geography_segmentize" => gw!(fc_geography_segmentize),
        "geography_point_outside" => gw!(fc_geography_point_outside),
        _ => return None,
    })
}

// ---------------------------------------------------------------------------
// Ayudas
// ---------------------------------------------------------------------------

fn pgerr(msg: impl Into<String>) -> Box<PgError> {
    Box::new(PgError::error(msg.into()))
}

/// `srid_check_latlong`.
fn srid_check_latlong(srid: i32) -> PgResult<()> {
    if srid == SRID_DEFAULT || srid == SRID_UNKNOWN {
        return Ok(());
    }
    if srids::GEOG_SRIDS.binary_search_by_key(&srid, |e| e.0).is_ok() {
        return Ok(());
    }
    if srids::OTHER_SRIDS.binary_search(&srid).is_ok() {
        return Err(Box::new(
            PgError::error("Only lon/lat coordinate systems are supported in geography.")
                .with_sqlstate(ERRCODE_INVALID_PARAMETER_VALUE),
        ));
    }
    Err(pgerr(format!("Cannot find SRID ({}) in spatial_ref_sys", srid)))
}

/// `spheroid_init_from_srid` (SRID geográficos de spatial_ref_sys).
fn spheroid_for_srid(srid: i32) -> Spheroid {
    if let Ok(i) = srids::GEOG_SRIDS.binary_search_by_key(&srid, |e| e.0) {
        let (_, a, rf) = srids::GEOG_SRIDS[i];
        let b = if rf == 0.0 { a } else { a * (1.0 - 1.0 / rf) };
        return Spheroid::new(a, b);
    }
    Spheroid::wgs84()
}

fn geog_to_sphere(s: &mut Spheroid) {
    s.a = s.radius;
    s.b = s.radius;
}

/// `geography_valid_type`.
fn geography_valid_type(t: u8) -> PgResult<()> {
    if !matches!(
        t,
        POINTTYPE | LINETYPE | POLYGONTYPE | MULTIPOINTTYPE | MULTILINETYPE | MULTIPOLYGONTYPE | COLLECTIONTYPE
    ) {
        return Err(Box::new(
            PgError::error(format!("Geography type does not support {}", lwtype_name(t)))
                .with_sqlstate(ERRCODE_INVALID_PARAMETER_VALUE),
        ));
    }
    Ok(())
}

fn gbox_err(e: String) -> Box<PgError> {
    pgerr(e)
}

/// `geography_serialize`: bandera geodésica + caja geocéntrica.
pub fn serialize_geog(g: &Geom) -> LwResult<Vec<u8>> {
    let mut bbox = None;
    if g.needs_bbox() && !g.is_empty() {
        let b = match gbox_geodetic(g) {
            Ok(b) => b,
            Err(e) => return lwerr(e),
        };
        let b = b.unwrap_or_default();
        bbox = Some([b.xmin, b.xmax, b.ymin, b.ymax, b.zmin, b.zmax]);
    }
    gser::serialize_geodetic(g, bbox)
}

fn ret_geog(fcinfo: &Fcinfo, g: &Geom) -> PgResult<Datum> {
    let b = serialize_geog(g).map_err(lwe)?;
    ret_varlena(fcinfo, &b)
}

struct Loaded {
    bytes: Vec<u8>,
    g: Geom,
    stored: Option<GB>,
    srid: i32,
}

fn load(fcinfo: &Fcinfo, i: usize) -> PgResult<Loaded> {
    let bytes = arg_bytes(fcinfo, i)?;
    let g = gser::deserialize(&bytes).map_err(lwe)?;
    let stored = match gser::read_float_box(&bytes).map_err(lwe)? {
        Some(f) if f.len() == 6 => gb_from_floats(&f),
        _ => None,
    };
    let srid = gser::get_srid_from_bytes(&bytes);
    Ok(Loaded { bytes, g, stored, srid })
}

fn error_if_srid_mismatch(a: &Loaded, b: &Loaded, func: &str) -> PgResult<()> {
    if a.srid != b.srid {
        return Err(pgerr(format!(
            "{}: Operation on mixed SRID geometries ({}, {}) != ({}, {})",
            func,
            lwtype_name(a.g.typ),
            a.srid,
            lwtype_name(b.g.typ),
            b.srid
        )));
    }
    Ok(())
}

/// `lwgeom_set_geodetic(g, true)`: error en tipos no soportados.
fn set_geodetic_check(g: &Geom) -> LwResult<()> {
    match g.typ {
        POINTTYPE | LINETYPE | POLYGONTYPE => Ok(()),
        MULTIPOINTTYPE | MULTILINETYPE | MULTIPOLYGONTYPE | COLLECTIONTYPE => {
            if let Body::Coll(c) = &g.body {
                for s in c {
                    set_geodetic_check(s)?;
                }
            }
            Ok(())
        }
        t => lwerr(format!("lwgeom_set_geodetic: unsupported geom type: {}", lwtype_name(t))),
    }
}

/// `gserialized_geography_from_lwgeom`.
fn geography_from_lwgeom(mut g: Geom, typmod_arg: i32) -> PgResult<Vec<u8>> {
    set_geodetic_check(&g).map_err(lwe)?;
    geography_valid_type(g.typ)?;
    lwgeom_nudge_geodetic(&mut g).map_err(lwe)?;
    if lwgeom_force_geodetic(&mut g).map_err(lwe)? {
        push_notice("Coordinate values were coerced into range [-180 -90, 180 90] for GEOGRAPHY".to_string());
    }
    if g.srid <= 0 {
        g.srid = SRID_DEFAULT;
    }
    let b = serialize_geog(&g).map_err(lwe)?;
    if typmod_arg >= 0 {
        return typmod::valid_typmod(b, typmod_arg).map_err(tm_err);
    }
    Ok(b)
}

// ---------------------------------------------------------------------------
// E/S
// ---------------------------------------------------------------------------

fn fc_geography_typmod_in(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let elems = typmod_array_elems(fcinfo)?;
    let mut tm = typmod::typmod_in(&elems).map_err(tm_err)?;
    if typmod::typmod_srid(tm) == SRID_UNKNOWN {
        tm = typmod::typmod_set_srid(tm, SRID_DEFAULT);
    }
    srid_check_latlong(typmod::typmod_srid(tm))?;
    Ok(Datum::from_i32(tm))
}

fn fc_geography_in(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: arg 0 es cstring por catálogo.
    let input = unsafe { fcinfo.arg_cstring(0) }.to_bytes().to_vec();
    let tm = if fcinfo.nargs > 2 && !fcinfo.argisnull(2) { fcinfo.arg_i32(2) } else { -1 };
    if input.is_empty() {
        return Err(pgerr("parse error - invalid geometry"));
    }
    let g = if input[0] == b'0' {
        let raw = wkb::bytes_from_hex(&input).map_err(lwe)?;
        match wkb::from_wkb(&raw, wkb::CHECK_NONE).map_err(lwe)? {
            Some(g) => g,
            None => return Err(pgerr("parse error - invalid geometry")),
        }
    } else {
        wkt_in::parse(&input, wkb::CHECK_ALL).map_err(|e| parse_error(&input, e))?
    };
    srid_check_latlong(g.srid)?;
    let out = geography_from_lwgeom(g, tm)?;
    ret_varlena(fcinfo, &out)
}

fn fc_geography_out(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let g = gser::deserialize(&b).map_err(lwe)?;
    let hex = wkb::to_hexwkb(&g, wkb::WKB_EXTENDED).map_err(lwe)?;
    ret_cstring(fcinfo, &hex)
}

fn fc_geography_recv(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let tm = if fcinfo.nargs > 2 && !fcinfo.argisnull(2) { fcinfo.arg_i32(2) } else { -1 };
    // SAFETY: arg 0 es el StringInfo vivo del protocolo recv.
    let buf = unsafe { fcinfo.arg_stringinfo(0) };
    let data = buf.as_bytes().to_vec();
    let g = match wkb::from_wkb(&data, wkb::CHECK_ALL).map_err(lwe)? {
        Some(g) => g,
        None => return Err(pgerr("recv error - invalid geometry")),
    };
    srid_check_latlong(g.srid)?;
    let out = geography_from_lwgeom(g, tm);
    buf.cursor = buf.len();
    ret_varlena(fcinfo, &out?)
}

fn fc_geography_send(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let g = gser::deserialize(&b).map_err(lwe)?;
    let w = wkb::to_wkb(&g, wkb::WKB_EXTENDED).map_err(lwe)?;
    ret_varlena(fcinfo, &w)
}

fn fc_geography_enforce_typmod(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let tm = fcinfo.arg_i32(1);
    let out = typmod::valid_typmod(b, tm).map_err(tm_err)?;
    ret_varlena(fcinfo, &out)
}

fn fc_geography_from_binary(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let raw = arg_bytes(fcinfo, 0)?;
    let g = match wkb::from_wkb(&raw, wkb::CHECK_NONE).map_err(lwe)? {
        Some(g) => g,
        None => return Err(pgerr("Unable to parse WKB")),
    };
    srid_check_latlong(g.srid)?;
    let out = geography_from_lwgeom(g, -1)?;
    ret_varlena(fcinfo, &out)
}

fn fc_geography_from_text(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let t = arg_bytes(fcinfo, 0)?;
    let end = t.iter().position(|&c| c == 0).unwrap_or(t.len());
    let wkt = &t[..end];
    let g = wkt_in::parse(wkt, wkb::CHECK_ALL).map_err(|e| parse_error(wkt, e))?;
    srid_check_latlong(g.srid)?;
    let out = geography_from_lwgeom(g, -1)?;
    ret_varlena(fcinfo, &out)
}

fn fc_geography_from_geometry(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let mut g = gser::deserialize(&b).map_err(lwe)?;
    geography_valid_type(g.typ)?;
    if g.srid <= 0 {
        g.srid = SRID_DEFAULT;
    }
    srid_check_latlong(g.srid)?;
    lwgeom_nudge_geodetic(&mut g).map_err(lwe)?;
    if lwgeom_force_geodetic(&mut g).map_err(lwe)? {
        push_notice("Coordinate values were coerced into range [-180 -90, 180 90] for GEOGRAPHY".to_string());
    }
    set_geodetic_check(&g).map_err(lwe)?;
    ret_geog(fcinfo, &g)
}

fn fc_geometry_from_geography(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let mut g = gser::deserialize(&b).map_err(lwe)?;
    if g.srid <= 0 {
        g.srid = SRID_DEFAULT;
    }
    let out = gser::serialize(&g).map_err(lwe)?;
    ret_varlena(fcinfo, &out)
}

// ---------------------------------------------------------------------------
// Distancia
// ---------------------------------------------------------------------------

fn round_nm(d: f64) -> f64 {
    (d * INVMINDIST).round() / INVMINDIST
}

fn opt_f64(fcinfo: &Fcinfo, i: usize, default: f64) -> f64 {
    if fcinfo.nargs() > i && !fcinfo.argisnull(i) {
        fcinfo.arg_f64(i)
    } else {
        default
    }
}

fn opt_bool(fcinfo: &Fcinfo, i: usize, default: bool) -> bool {
    if fcinfo.nargs() > i && !fcinfo.argisnull(i) {
        fcinfo.arg_bool(i)
    } else {
        default
    }
}

fn fc_geography_distance(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = load(fcinfo, 0)?;
    let b = load(fcinfo, 1)?;
    let use_spheroid = if fcinfo.nargs() > 2 { fcinfo.arg_bool(2) } else { true };
    error_if_srid_mismatch(&a, &b, "geography_distance")?;
    let mut s = spheroid_for_srid(a.srid);
    if !use_spheroid {
        geog_to_sphere(&mut s);
    }
    if a.g.is_empty() || b.g.is_empty() {
        return Ok(ret_null(fcinfo));
    }
    let d = geography_tree_distance(&a.g, a.stored, &b.g, b.stored, &s, FP_TOLERANCE).map_err(gbox_err)?;
    let d = round_nm(d);
    if d < 0.0 {
        return Err(pgerr("distance returned negative!"));
    }
    Ok(Datum::from_f64(d))
}

fn fc_geography_distance_uncached(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = load(fcinfo, 0)?;
    let b = load(fcinfo, 1)?;
    let tolerance = opt_f64(fcinfo, 2, FP_TOLERANCE);
    let use_spheroid = opt_bool(fcinfo, 3, true);
    error_if_srid_mismatch(&a, &b, "geography_distance_uncached")?;
    let mut s = spheroid_for_srid(a.srid);
    if !use_spheroid {
        geog_to_sphere(&mut s);
    }
    if a.g.is_empty() || b.g.is_empty() {
        return Ok(ret_null(fcinfo));
    }
    let d = lwgeom_distance_spheroid(&a.g, &b.g, &s, tolerance, a.stored, b.stored).map_err(gbox_err)?;
    if d < 0.0 {
        return Ok(ret_null(fcinfo));
    }
    Ok(Datum::from_f64(d))
}

/// `geography_distance_knn` (`<->`): siempre sobre la esfera, tolerancia FP_TOLERANCE.
fn fc_geography_distance_knn(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = load(fcinfo, 0)?;
    let b = load(fcinfo, 1)?;
    error_if_srid_mismatch(&a, &b, "geography_distance_knn")?;
    let mut s = spheroid_for_srid(a.srid);
    geog_to_sphere(&mut s);
    if a.g.is_empty() || b.g.is_empty() {
        return Ok(ret_null(fcinfo));
    }
    let d = lwgeom_distance_spheroid(&a.g, &b.g, &s, FP_TOLERANCE, a.stored, b.stored).map_err(gbox_err)?;
    if d < 0.0 {
        return Ok(ret_null(fcinfo));
    }
    Ok(Datum::from_f64(d))
}

/// `geography_expand`: no expande la geometría, solo reescribe la caja
/// geocéntrica guardada con un margen (`unit_distance` en la esfera unitaria);
/// sirve solo para pasarla al operador `&&`.
fn fc_geography_expand(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    const WGS84_RADIUS: f64 = 6371008.7714150598325213;
    let bytes = arg_bytes(fcinfo, 0)?;
    let distance = fcinfo.arg_f64(1);
    let unit_distance = 1.01 * distance / WGS84_RADIUS;
    let h = gser::header(&bytes).map_err(lwe)?;
    // gserialized_get_gbox_p: caja guardada, o calculada (con redondeo a float).
    let mut b: [f64; 6] = if h.has_bbox() {
        match gser::read_float_box(&bytes).map_err(lwe)? {
            Some(f) if f.len() == 6 => [f[0], f[1], f[2], f[3], f[4], f[5]].map(|v| v as f64),
            _ => return ret_varlena(fcinfo, &bytes),
        }
    } else {
        let g = gser::deserialize(&bytes).map_err(lwe)?;
        let Some(gb) = crate::gist::bbox::geodetic_gbox_rounded(&g) else {
            return ret_varlena(fcinfo, &bytes);
        };
        [gb.xmin, gb.xmax, gb.ymin, gb.ymax, gb.zmin, gb.zmax]
    };
    // gbox_expand (geodetic: también z).
    for i in 0..3 {
        b[2 * i] -= unit_distance;
        b[2 * i + 1] += unit_distance;
    }
    let floats: Vec<u8> = b.iter().flat_map(|v| (*v as f32).to_le_bytes()).collect();
    let mut out = bytes.clone();
    let start = 4 + if h.has_extended() { 8 } else { 0 };
    if h.has_bbox() {
        out[start..start + 24].copy_from_slice(&floats);
    } else {
        out[3] |= 0x04;
        for (i, byte) in floats.iter().enumerate() {
            out.insert(start + i, *byte);
        }
    }
    ret_varlena(fcinfo, &out)
}

fn fc_geography_distance_tree(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = load(fcinfo, 0)?;
    let b = load(fcinfo, 1)?;
    error_if_srid_mismatch(&a, &b, "geography_distance_tree")?;
    if a.g.is_empty() || b.g.is_empty() {
        return Ok(Datum::from_f64(0.0));
    }
    let tolerance = opt_f64(fcinfo, 2, 0.0);
    let use_spheroid = opt_bool(fcinfo, 3, true);
    let mut s = spheroid_for_srid(a.srid);
    if !use_spheroid {
        geog_to_sphere(&mut s);
    }
    let d = geography_tree_distance(&a.g, a.stored, &b.g, b.stored, &s, tolerance).map_err(gbox_err)?;
    Ok(Datum::from_f64(round_nm(d)))
}

fn dwithin_impl(fcinfo: &mut Fcinfo, default_tol: f64, func: &str) -> PgResult<bool> {
    let a = load(fcinfo, 0)?;
    let b = load(fcinfo, 1)?;
    error_if_srid_mismatch(&a, &b, func)?;
    let tolerance = opt_f64(fcinfo, 2, default_tol);
    let use_spheroid = opt_bool(fcinfo, 3, true);
    let mut s = spheroid_for_srid(a.srid);
    if !use_spheroid {
        geog_to_sphere(&mut s);
    }
    if a.g.is_empty() || b.g.is_empty() {
        return Ok(false);
    }
    let d = lwgeom_distance_spheroid(&a.g, &b.g, &s, tolerance, a.stored, b.stored).map_err(gbox_err)?;
    if d < 0.0 {
        return Err(pgerr("lwgeom_distance_spheroid returned negative!"));
    }
    Ok(d <= tolerance)
}

fn fc_geography_dwithin(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(Datum::from_bool(dwithin_impl(fcinfo, FP_TOLERANCE, "geography_dwithin")?))
}

fn fc_geography_dwithin_uncached(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(Datum::from_bool(dwithin_impl(fcinfo, 0.0, "geography_dwithin_uncached")?))
}

fn fc_geography_intersects(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(Datum::from_bool(dwithin_impl(fcinfo, FP_TOLERANCE, "geography_dwithin")?))
}

fn covers_impl(fcinfo: &Fcinfo, swap: bool, func: &str) -> PgResult<bool> {
    let (i1, i2) = if swap { (1, 0) } else { (0, 1) };
    let a = load(fcinfo, i1)?;
    let b = load(fcinfo, i2)?;
    error_if_srid_mismatch(&a, &b, func)?;
    if a.g.is_empty() || b.g.is_empty() {
        return Ok(false);
    }
    lwgeom_covers_lwgeom_sphere(&a.g, &b.g, a.stored, b.stored).map_err(gbox_err)
}

fn fc_geography_covers(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(Datum::from_bool(covers_impl(fcinfo, false, "geography_covers")?))
}

fn fc_geography_coveredby(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(Datum::from_bool(covers_impl(fcinfo, true, "geography_coveredby")?))
}

// ---------------------------------------------------------------------------
// Áreas, longitudes
// ---------------------------------------------------------------------------

fn fc_geography_area(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = load(fcinfo, 0)?;
    let use_spheroid = fcinfo.arg_bool(1);
    let mut s = spheroid_for_srid(a.srid);
    if a.g.is_empty() {
        return Ok(Datum::from_f64(0.0));
    }
    if !use_spheroid {
        geog_to_sphere(&mut s);
    }
    let area = lwgeom_area_spheroid(&a.g, &s).map_err(lwe)?;
    if area < 0.0 {
        return Err(pgerr("lwgeom_area_spher(oid) returned area < 0.0"));
    }
    Ok(Datum::from_f64(area))
}

fn fc_geography_perimeter(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = load(fcinfo, 0)?;
    if !(a.g.typ == POLYGONTYPE || a.g.typ == MULTIPOLYGONTYPE || a.g.typ == COLLECTIONTYPE) {
        return Ok(Datum::from_f64(0.0));
    }
    if a.g.is_empty() {
        return Ok(Datum::from_f64(0.0));
    }
    let use_spheroid = fcinfo.arg_bool(1);
    let mut s = spheroid_for_srid(a.srid);
    if !use_spheroid {
        geog_to_sphere(&mut s);
    }
    let l = lwgeom_perimeter_spheroid(&a.g, &s);
    if l < 0.0 {
        return Err(pgerr("lwgeom_perimeter_spheroid returned length < 0.0"));
    }
    Ok(Datum::from_f64(l))
}

fn fc_geography_length(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = load(fcinfo, 0)?;
    if a.g.is_empty() || a.g.typ == POLYGONTYPE || a.g.typ == MULTIPOLYGONTYPE {
        return Ok(Datum::from_f64(0.0));
    }
    let use_spheroid = fcinfo.arg_bool(1);
    let mut s = spheroid_for_srid(a.srid);
    if !use_spheroid {
        geog_to_sphere(&mut s);
    }
    let l = lwgeom_length_spheroid(&a.g, &s).map_err(lwe)?;
    if l < 0.0 {
        return Err(pgerr("lwgeom_length_spheroid returned length < 0.0"));
    }
    Ok(Datum::from_f64(l))
}

// ---------------------------------------------------------------------------
// Azimut y proyección
// ---------------------------------------------------------------------------

fn fc_geography_azimuth(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = load(fcinfo, 0)?;
    let b = load(fcinfo, 1)?;
    if a.g.typ != POINTTYPE || b.g.typ != POINTTYPE {
        return Err(pgerr("ST_Azimuth(geography, geography) is only valid for point inputs"));
    }
    if a.g.is_empty() || b.g.is_empty() {
        return Err(pgerr("ST_Azimuth(geography, geography) cannot work with empty points"));
    }
    let s = spheroid_for_srid(a.srid);
    let az = lwgeom_azumith_spheroid(&a.g, &b.g, &s);
    if !az.is_finite() {
        return Ok(ret_null(fcinfo));
    }
    Ok(Datum::from_f64(az))
}

fn fc_geography_project(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    if fcinfo.nargs() < 2 || fcinfo.argisnull(0) || fcinfo.argisnull(1) {
        return Ok(ret_null(fcinfo));
    }
    let a = load(fcinfo, 0)?;
    if a.g.typ != POINTTYPE {
        return Err(pgerr("ST_Project(geography) is only valid for point inputs"));
    }
    let distance = fcinfo.arg_f64(1);
    if a.g.is_empty() {
        return Err(pgerr("ST_Project(geography) cannot project from an empty start point"));
    }
    let azimuth = opt_f64(fcinfo, 2, 0.0);
    let s = spheroid_for_srid(a.srid);
    if (distance - 0.0).abs() <= FP_TOLERANCE {
        return ret_varlena(fcinfo, &a.bytes);
    }
    let p = lwgeom_project_spheroid(&a.g, &s, distance, azimuth).map_err(lwe)?;
    ret_geog(fcinfo, &p)
}

fn fc_geography_project_geography(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = load(fcinfo, 0)?;
    let b = load(fcinfo, 1)?;
    if a.g.typ != POINTTYPE || b.g.typ != POINTTYPE {
        return Err(pgerr("ST_Project(geography) is only valid for point inputs"));
    }
    let distance = fcinfo.arg_f64(2);
    if (distance - 0.0).abs() <= FP_TOLERANCE {
        return ret_varlena(fcinfo, &b.bytes);
    }
    if a.g.is_empty() || b.g.is_empty() {
        return Err(pgerr("ST_Project(geography) cannot project from an empty point"));
    }
    let s = spheroid_for_srid(a.g.srid);
    let az = lwgeom_azumith_spheroid(&a.g, &b.g, &s);
    let p = lwgeom_project_spheroid(&b.g, &s, distance, az).map_err(lwe)?;
    ret_geog(fcinfo, &p)
}

fn fc_geography_segmentize(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = load(fcinfo, 0)?;
    let max_seg_length = fcinfo.arg_f64(1) / wgs84_radius();
    if a.g.typ == POINTTYPE || a.g.typ == MULTIPOINTTYPE || a.g.is_empty() {
        return ret_varlena(fcinfo, &a.bytes);
    }
    let out = lwgeom_segmentize_sphere(&a.g, max_seg_length).map_err(lwe)?;
    ret_geog(fcinfo, &out)
}

fn fc_geography_point_outside(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = load(fcinfo, 0)?;
    let gbox = match a.stored {
        Some(b) => b,
        None => match gbox_geodetic(&a.g).map_err(gbox_err)? {
            Some(mut b) => {
                // gbox_float_round (x,y siempre; z solo si la geometría tiene Z)
                b.xmin = next_float_down(b.xmin) as f64;
                b.xmax = next_float_up(b.xmax) as f64;
                b.ymin = next_float_down(b.ymin) as f64;
                b.ymax = next_float_up(b.ymax) as f64;
                if a.g.z {
                    b.zmin = next_float_down(b.zmin) as f64;
                    b.zmax = next_float_up(b.zmax) as f64;
                }
                b
            }
            None => return Err(pgerr("Error in gserialized_datum_get_gbox_p calculation.")),
        },
    };
    let (x, y) = gbox_pt_outside(&gbox).unwrap_or((0.0, 0.0));
    let p = Geom::point2d(4326, x, y);
    ret_geog(fcinfo, &p)
}
