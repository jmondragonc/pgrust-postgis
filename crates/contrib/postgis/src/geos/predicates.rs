//! Predicados espaciales (`lwgeom_geos_predicates.c`): mismos atajos que C
//! (cajas flotantes, punto en polígono con el árbol de intervalos) y GEOS en el
//! resto. No se usa la caché de geometrías preparadas: GEOS da el mismo
//! resultado con y sin ella.

use datum::Datum;
use types_error::{PgError, PgResult};
use types_fmgr::{FunctionCallInfoBaseData as Fcinfo, PGFunction};

use super::{ffi, geos_fail_pg, gfn, handle, lwgeom_to_geos, G};
use crate::lw::*;
use crate::pgutil::{box_contains, box_overlaps, box_same_float, gbox2d, srid_mismatch};
use crate::{arg_bytes, gser, lwe, ret_varlena};

fn is_poly(b: &[u8]) -> PgResult<bool> {
    let t = gser::get_type(b).map_err(lwe)? as u8;
    Ok(t == POLYGONTYPE || t == MULTIPOLYGONTYPE)
}

fn is_point(b: &[u8]) -> PgResult<bool> {
    let t = gser::get_type(b).map_err(lwe)? as u8;
    Ok(t == POINTTYPE || t == MULTIPOINTTYPE)
}

// ---------------------------------------------------------------------------
// Punto en polígono: árbol de intervalos (intervaltree.c) sin la estructura
// de árbol (el resultado depende solo de las aristas visitadas).
// ---------------------------------------------------------------------------

const FP_TOL: f64 = 1e-12;

fn fp_lteq(a: f64, b: f64) -> bool {
    (a - FP_TOL) <= b
}

#[derive(PartialEq, Clone, Copy)]
pub enum Pip {
    Outside,
    Boundary,
    Inside,
}

struct Itree {
    /// Por polígono: anillos utilizables (>= 4 puntos).
    polys: Vec<Vec<PtArray>>,
}

fn itree_from_geom(g: &Geom) -> Itree {
    let mut polys = Vec::new();
    let mut add_poly = |rings: &Vec<PtArray>| {
        let mut v = Vec::new();
        for r in rings {
            if r.npoints() >= 4 {
                v.push(r.clone());
            }
        }
        polys.push(v);
    };
    match (&g.typ, &g.body) {
        (&POLYGONTYPE, Body::Rings(r)) => {
            if !r.is_empty() {
                add_poly(r)
            }
        }
        (&MULTIPOLYGONTYPE, Body::Coll(c)) => {
            for p in c {
                if p.is_empty() {
                    continue;
                }
                if let Body::Rings(r) = &p.body {
                    add_poly(r);
                }
            }
        }
        _ => {}
    }
    Itree { polys }
}

fn edge_invalid(a: &[f64], b: &[f64]) -> bool {
    if a[0] == b[0] && a[1] == b[1] {
        return true;
    }
    !(a[0].is_finite() && a[1].is_finite() && b[0].is_finite() && b[1].is_finite())
}

fn point_in_ring(pa: &PtArray, pt: (f64, f64)) -> Pip {
    let mut winding = 0i32;
    let n = pa.npoints();
    for i in 0..n - 1 {
        let s1 = pa.point(i);
        let s2 = pa.point(i + 1);
        if edge_invalid(s1, s2) {
            continue;
        }
        let ymin = if s1[1] < s2[1] { s1[1] } else { s2[1] };
        let ymax = if s1[1] > s2[1] { s1[1] } else { s2[1] };
        if !(fp_lteq(ymin, pt.1) && fp_lteq(pt.1, ymax)) {
            continue;
        }
        let side = (s2[0] - s1[0]) * (pt.1 - s1[1]) - (pt.0 - s1[0]) * (s2[1] - s1[1]);
        if side == 0.0 {
            let maxx = if s1[0] > s2[0] { s1[0] } else { s2[0] };
            let maxy = if s1[1] > s2[1] { s1[1] } else { s2[1] };
            let minx = if s1[0] < s2[0] { s1[0] } else { s2[0] };
            let miny = if s1[1] < s2[1] { s1[1] } else { s2[1] };
            if pt.0 >= minx && pt.0 <= maxx && pt.1 >= miny && pt.1 <= maxy {
                return Pip::Boundary;
            }
        }
        if s1[1] <= pt.1 && pt.1 < s2[1] && side > 0.0 {
            winding += 1;
        } else if s2[1] <= pt.1 && pt.1 < s1[1] && side < 0.0 {
            winding -= 1;
        }
    }
    if winding == 0 {
        Pip::Outside
    } else {
        Pip::Inside
    }
}

fn point_in_multipolygon(t: &Itree, pt: &Geom) -> Pip {
    if pt.is_empty() {
        return Pip::Outside;
    }
    let p = match &pt.body {
        Body::Pts(pa) => pa.point(0),
        _ => return Pip::Outside,
    };
    if !(p[0].is_finite() && p[1].is_finite()) {
        return Pip::Outside;
    }
    let xy = (p[0], p[1]);
    for rings in &t.polys {
        if rings.is_empty() {
            continue;
        }
        let r = point_in_ring(&rings[0], xy);
        if r == Pip::Boundary {
            return Pip::Boundary;
        }
        if r == Pip::Inside {
            let mut in_hole = false;
            for hole in &rings[1..] {
                let hr = point_in_ring(hole, xy);
                if hr == Pip::Boundary {
                    return Pip::Boundary;
                }
                if hr == Pip::Inside {
                    in_hole = true;
                    break;
                }
            }
            if !in_hole {
                return Pip::Inside;
            }
        }
    }
    Pip::Outside
}

fn point_members(g: &Geom) -> Vec<&Geom> {
    match (&g.typ, &g.body) {
        (&POINTTYPE, _) => vec![g],
        (&MULTIPOINTTYPE, Body::Coll(c)) => c.iter().collect(),
        _ => vec![],
    }
}

/// `itree_pip_contains`
fn pip_contains(t: &Itree, pts: &Geom) -> bool {
    if pts.typ == POINTTYPE {
        return point_in_multipolygon(t, pts) == Pip::Inside;
    }
    let mut inside = false;
    for p in point_members(pts) {
        if p.is_empty() {
            continue;
        }
        match point_in_multipolygon(t, p) {
            Pip::Inside => inside = true,
            Pip::Outside => return false,
            Pip::Boundary => {}
        }
    }
    inside
}

/// `itree_pip_covers`
fn pip_covers(t: &Itree, pts: &Geom) -> bool {
    if pts.typ == POINTTYPE {
        return point_in_multipolygon(t, pts) != Pip::Outside;
    }
    for p in point_members(pts) {
        if p.is_empty() {
            continue;
        }
        if point_in_multipolygon(t, p) == Pip::Outside {
            return false;
        }
    }
    true
}

/// `itree_pip_intersects`
fn pip_intersects(t: &Itree, pts: &Geom) -> bool {
    if pts.typ == POINTTYPE {
        return point_in_multipolygon(t, pts) != Pip::Outside;
    }
    for p in point_members(pts) {
        if p.is_empty() {
            continue;
        }
        if point_in_multipolygon(t, p) != Pip::Outside {
            return true;
        }
    }
    false
}

// ---------------------------------------------------------------------------
// Conversión y manejo de errores de GEOS
// ---------------------------------------------------------------------------

/// `POSTGIS2GEOS`: `Ok(None)` si GEOS no pudo construirla.
pub fn postgis2geos(bytes: &[u8]) -> PgResult<Option<G>> {
    let g = gser::deserialize(bytes).map_err(lwe)?;
    lwgeom_to_geos(&g, false).map_err(lwe)
}

/// `HANDLE_GEOS_ERROR(label)`: error "label: msg" salvo interrupción.
pub fn handle_geos_error(label: &str) -> PgResult<Datum> {
    geos_fail_pg(label)
}

fn bool_ret(v: bool) -> PgResult<Datum> {
    Ok(Datum::from_bool(v))
}

type GeosPred = unsafe extern "C" fn(ffi::Handle, *const ffi::Geometry, *const ffi::Geometry) -> std::os::raw::c_char;

/// Cuerpo común de la llamada GEOS binaria con los dos mensajes de conversión.
fn geos_binary(b1: &[u8], b2: &[u8], f: GeosPred, label: &str) -> PgResult<Datum> {
    let g1 = match postgis2geos(b1)? {
        Some(g) => g,
        None => return handle_geos_error("First argument geometry could not be converted to GEOS"),
    };
    let g2 = match postgis2geos(b2)? {
        Some(g) => g,
        None => return handle_geos_error("Second argument geometry could not be converted to GEOS"),
    };
    // SAFETY: ambas geometrías son válidas.
    let r = unsafe { f(handle(), g1.ptr(), g2.ptr()) };
    drop(g1);
    drop(g2);
    if r == 2 {
        return handle_geos_error(label);
    }
    bool_ret(r == 1)
}

#[derive(Clone, Copy, PartialEq)]
enum Kind {
    Intersects,
    Disjoint,
    Touches,
    Crosses,
    Overlaps,
    Contains,
    Within,
    Covers,
    CoveredBy,
    ContainsProperly,
}

fn two_geoms(fcinfo: &Fcinfo) -> PgResult<(Vec<u8>, Vec<u8>)> {
    Ok((arg_bytes(fcinfo, 0)?, arg_bytes(fcinfo, 1)?))
}

fn predicate(fcinfo: &mut Fcinfo, kind: Kind, cname: &'static str, geos_label: &'static str) -> PgResult<Datum> {
    let (b1, b2) = two_geoms(fcinfo)?;
    // `covers` comprueba vacíos antes que el SRID; el resto, al revés.
    let e1 = gser::is_empty(&b1).map_err(lwe)?;
    let e2 = gser::is_empty(&b2).map_err(lwe)?;
    if kind == Kind::Covers {
        if e1 || e2 {
            return bool_ret(false);
        }
        srid_mismatch(&b1, &b2, cname)?;
    } else {
        srid_mismatch(&b1, &b2, cname)?;
        if e1 || e2 {
            return bool_ret(kind == Kind::Disjoint);
        }
    }
    let boxes = match (gbox2d(&b1)?, gbox2d(&b2)?) {
        (Some(x), Some(y)) => Some((x, y)),
        _ => None,
    };
    if let Some((x, y)) = &boxes {
        match kind {
            Kind::Intersects | Kind::Touches | Kind::Crosses | Kind::Overlaps => {
                if !box_overlaps(x, y) {
                    return bool_ret(false);
                }
            }
            Kind::Disjoint => {
                if !box_overlaps(x, y) {
                    return bool_ret(true);
                }
            }
            Kind::Contains | Kind::Covers | Kind::ContainsProperly => {
                if !box_contains(x, y) {
                    return bool_ret(false);
                }
            }
            Kind::Within | Kind::CoveredBy => {
                if !box_contains(y, x) {
                    return bool_ret(false);
                }
            }
        }
    }
    // Punto en polígono
    match kind {
        Kind::Intersects => {
            let (p1, p2) = (is_point(&b1)?, is_point(&b2)?);
            let (y1, y2) = (is_poly(&b1)?, is_poly(&b2)?);
            if (p1 && y2) || (p2 && y1) {
                let (pb, gb) = if y1 { (&b2, &b1) } else { (&b1, &b2) };
                let pt = arg_geom_from(pb)?;
                let poly = arg_geom_from(gb)?;
                return bool_ret(pip_intersects(&itree_from_geom(&poly), &pt));
            }
        }
        Kind::Contains | Kind::Covers => {
            if is_poly(&b1)? && is_point(&b2)? {
                let pt = arg_geom_from(&b2)?;
                let poly = arg_geom_from(&b1)?;
                let t = itree_from_geom(&poly);
                return bool_ret(if kind == Kind::Contains { pip_contains(&t, &pt) } else { pip_covers(&t, &pt) });
            }
        }
        Kind::Within | Kind::CoveredBy => {
            let ok = if kind == Kind::Within {
                is_poly(&b2)? && is_point(&b1)?
            } else {
                is_point(&b1)? && is_poly(&b2)?
            };
            if ok {
                let pt = arg_geom_from(&b1)?;
                let poly = arg_geom_from(&b2)?;
                let t = itree_from_geom(&poly);
                return bool_ret(if kind == Kind::Within { pip_contains(&t, &pt) } else { pip_covers(&t, &pt) });
            }
        }
        _ => {}
    }
    if kind == Kind::ContainsProperly || kind == Kind::Covers {
        // Sin geometría preparada C usa GEOSRelatePattern.
        let pat: &[u8] = if kind == Kind::Covers { b"******FF*\0" } else { b"T**FF*FF*\0" };
        let g1 = match postgis2geos(&b1)? {
            Some(g) => g,
            None => return handle_geos_error("First argument geometry could not be converted to GEOS"),
        };
        let g2 = match postgis2geos(&b2)? {
            Some(g) => g,
            None => return handle_geos_error("Second argument geometry could not be converted to GEOS"),
        };
        // SAFETY: geometrías válidas, patrón con NUL.
        let r = unsafe { ffi::GEOSRelatePattern_r(handle(), g1.ptr(), g2.ptr(), pat.as_ptr() as *const _) };
        drop(g1);
        drop(g2);
        if r == 2 {
            return handle_geos_error(geos_label);
        }
        return bool_ret(r == 1);
    }
    let f: GeosPred = match kind {
        Kind::Intersects => ffi::GEOSIntersects_r,
        Kind::Disjoint => ffi::GEOSDisjoint_r,
        Kind::Touches => ffi::GEOSTouches_r,
        Kind::Crosses => ffi::GEOSCrosses_r,
        Kind::Overlaps => ffi::GEOSOverlaps_r,
        Kind::Contains => ffi::GEOSContains_r,
        Kind::Within => ffi::GEOSWithin_r,
        Kind::Covers => unreachable!(),
        Kind::CoveredBy => ffi::GEOSCoveredBy_r,
        Kind::ContainsProperly => unreachable!(),
    };
    geos_binary(&b1, &b2, f, geos_label)
}

fn arg_geom_from(b: &[u8]) -> PgResult<Geom> {
    gser::deserialize(b).map_err(lwe)
}

gfn!(fc_intersects, |f: &mut Fcinfo| predicate(f, Kind::Intersects, "ST_Intersects", "GEOSIntersects"));
gfn!(fc_disjoint, |f: &mut Fcinfo| predicate(f, Kind::Disjoint, "disjoint", "GEOSDisjoint"));
gfn!(fc_touches, |f: &mut Fcinfo| predicate(f, Kind::Touches, "touches", "GEOSTouches"));
gfn!(fc_crosses, |f: &mut Fcinfo| predicate(f, Kind::Crosses, "crosses", "GEOSCrosses"));
gfn!(fc_overlaps, |f: &mut Fcinfo| predicate(f, Kind::Overlaps, "overlaps", "GEOSOverlaps"));
gfn!(fc_contains, |f: &mut Fcinfo| predicate(f, Kind::Contains, "contains", "GEOSContains"));
gfn!(fc_within, |f: &mut Fcinfo| predicate(f, Kind::Within, "within", "GEOSWithin"));
gfn!(fc_covers, |f: &mut Fcinfo| predicate(f, Kind::Covers, "covers", "GEOSCovers"));
gfn!(fc_coveredby, |f: &mut Fcinfo| predicate(f, Kind::CoveredBy, "coveredby", "GEOSCoveredBy"));
gfn!(fc_containsproperly, |f: &mut Fcinfo| predicate(f, Kind::ContainsProperly, "containsproperly", "GEOSContainProperly"));

fn equals_impl(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let (b1, b2) = two_geoms(fcinfo)?;
    srid_mismatch(&b1, &b2, "ST_Equals")?;
    let e1 = gser::is_empty(&b1).map_err(lwe)?;
    let e2 = gser::is_empty(&b2).map_err(lwe)?;
    if e1 && e2 {
        return bool_ret(true);
    }
    if let (Some(x), Some(y)) = (gbox2d(&b1)?, gbox2d(&b2)?) {
        if !box_same_float(&x, &y) {
            return bool_ret(false);
        }
    }
    if b1 == b2 {
        return bool_ret(true);
    }
    geos_binary(&b1, &b2, ffi::GEOSEquals_r, "GEOSEquals")
}

gfn!(fc_equals, equals_impl);

// ---------------------------------------------------------------------------
// ST_DFullyWithin: el segundo argumento cubierto por el buffer del primero
// ---------------------------------------------------------------------------

fn dfullywithin_impl(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let (b1, b2) = two_geoms(fcinfo)?;
    let lwg1 = arg_geom_from(&b1)?;
    let lwg2 = arg_geom_from(&b2)?;
    let radius = fcinfo.arg_f64(2);
    if radius < 0.0 {
        return Err(Box::new(PgError::error("Tolerance cannot be less than zero\n")));
    }
    srid_mismatch(&b1, &b2, "LWGEOM_dfullywithin")?;
    if lwg1.is_empty() || lwg2.is_empty() {
        return bool_ret(false);
    }
    if !(super::ops::isfinite(&lwg1) && super::ops::isfinite(&lwg2)) {
        return bool_ret(false);
    }
    let geos1 = lwgeom_to_geos(&lwg1, true).map_err(lwe)?;
    let geos2 = lwgeom_to_geos(&lwg2, true).map_err(lwe)?;
    let (geos1, geos2) = match (geos1, geos2) {
        (Some(a), Some(b)) => (a, b),
        _ => return handle_geos_error("Geometry could not be converted to GEOS"),
    };
    // SAFETY: geometría válida; el resultado es propiedad de `G`.
    let buffer = G::from_raw(unsafe { ffi::GEOSBuffer_r(handle(), geos1.ptr(), radius, 16) });
    drop(geos1);
    let buffer = match buffer {
        Some(g) => g,
        None => return handle_geos_error("Buffer operation failed"),
    };
    // SAFETY: ambas geometrías son válidas.
    let r = unsafe { ffi::GEOSCovers_r(handle(), buffer.ptr(), geos2.ptr()) };
    drop(buffer);
    drop(geos2);
    if r == 2 {
        return handle_geos_error("GEOSContains");
    }
    bool_ret(r == 1)
}

gfn!(fc_dfullywithin, dfullywithin_impl);

// ---------------------------------------------------------------------------
// ST_Relate
// ---------------------------------------------------------------------------

fn relate_pattern_impl(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let (b1, b2) = two_geoms(fcinfo)?;
    let raw = arg_bytes(fcinfo, 2)?;
    // text_left(.., 9): primeros 9 caracteres
    let s = String::from_utf8_lossy(&raw).into_owned();
    let mut im: String = s.chars().take(9).collect();
    srid_mismatch(&b1, &b2, "relate_pattern")?;
    im = im.to_uppercase_ascii();
    let g1 = match postgis2geos(&b1)? {
        Some(g) => g,
        None => return handle_geos_error("First argument geometry could not be converted to GEOS"),
    };
    let g2 = match postgis2geos(&b2)? {
        Some(g) => g,
        None => return handle_geos_error("Second argument geometry could not be converted to GEOS"),
    };
    let cpat = std::ffi::CString::new(im).unwrap_or_default();
    // SAFETY: geometrías válidas.
    let r = unsafe { ffi::GEOSRelatePattern_r(handle(), g1.ptr(), g2.ptr(), cpat.as_ptr()) };
    drop(g1);
    drop(g2);
    if r == 2 {
        return handle_geos_error("GEOSRelatePattern");
    }
    bool_ret(r == 1)
}

trait UpperAscii {
    fn to_uppercase_ascii(&self) -> String;
}
impl UpperAscii for String {
    fn to_uppercase_ascii(&self) -> String {
        self.chars().map(|c| c.to_ascii_uppercase()).collect()
    }
}

gfn!(fc_relate_pattern, relate_pattern_impl);

fn relate_full_impl(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let (b1, b2) = two_geoms(fcinfo)?;
    srid_mismatch(&b1, &b2, "relate_full")?;
    let bnr = if fcinfo.nargs > 2 { fcinfo.arg_i32(2) } else { 1 };
    let g1 = match postgis2geos(&b1)? {
        Some(g) => g,
        None => return handle_geos_error("First argument geometry could not be converted to GEOS"),
    };
    let g2 = match postgis2geos(&b2)? {
        Some(g) => g,
        None => return handle_geos_error("Second argument geometry could not be converted to GEOS"),
    };
    // SAFETY: geometrías válidas.
    let p = unsafe { ffi::GEOSRelateBoundaryNodeRule_r(handle(), g1.ptr(), g2.ptr(), bnr) };
    if p.is_null() {
        return handle_geos_error("GEOSRelate");
    }
    // SAFETY: cadena C devuelta por GEOS.
    let s = unsafe { std::ffi::CStr::from_ptr(p) }.to_bytes().to_vec();
    unsafe { ffi::GEOSFree_r(handle(), p as *mut _) };
    ret_varlena_text(fcinfo, &s)
}

pub(crate) fn ret_varlena_text(fcinfo: &Fcinfo, s: &[u8]) -> PgResult<Datum> {
    ret_varlena(fcinfo, s)
}

gfn!(fc_relate_full, relate_full_impl);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "ST_Intersects" => fc_intersects,
        "disjoint" => fc_disjoint,
        "touches" => fc_touches,
        "crosses" => fc_crosses,
        "overlaps" => fc_overlaps,
        "contains" => fc_contains,
        "within" => fc_within,
        "covers" => fc_covers,
        "coveredby" => fc_coveredby,
        "containsproperly" => fc_containsproperly,
        "LWGEOM_dfullywithin" => fc_dfullywithin,
        "ST_Equals" => fc_equals,
        "relate_pattern" => fc_relate_pattern,
        "relate_full" => fc_relate_full,
        _ => return None,
    })
}
