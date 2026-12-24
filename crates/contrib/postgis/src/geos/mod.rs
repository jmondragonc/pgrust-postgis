//! Capa GEOS del contrib postgis: contexto por hilo, manejo de errores/avisos
//! de GEOS, interrupciones y conversión `Geom` <-> `GEOSGeometry` (port de
//! `LWGEOM2GEOS` / `GEOS2LWGEOM` de lwgeom_geos.c).
//!
//! Los backends de pgrust son hilos de un mismo proceso: el contexto GEOS
//! (`GEOS_init_r`) es uno por hilo, en un `thread_local!`.

pub mod cluster;
pub mod ffi;
mod kmeans;
pub mod ops;
pub mod predicates;
pub mod rest;
pub mod window;

use std::cell::{Cell, RefCell};
use std::ffi::{c_char, c_void, CStr};

use crate::lw::*;

pub use ffi::Handle;
pub(crate) use crate::fcutil::gfn;

/// Tamaño del buffer `lwgeom_geos_errmsg` de C (255 bytes útiles).
const ERRMSG_MAX: usize = 256;

struct Ctx {
    h: Handle,
}

impl Drop for Ctx {
    fn drop(&mut self) {
        // SAFETY: el contexto se creó con GEOS_init_r en este mismo hilo.
        unsafe { ffi::GEOS_finish_r(self.h) };
    }
}

thread_local! {
    static CTX: Ctx = Ctx::new();
    /// `lwgeom_geos_errmsg` del hilo.
    static ERRMSG: RefCell<String> = const { RefCell::new(String::new()) };
    /// La llamada GEOS en curso fue interrumpida por una señal de pgrust.
    static INTERRUPTED: Cell<bool> = const { Cell::new(false) };
}

/// Mensaje de error de GEOS (`lwgeom_geos_error`): `vsnprintf` en 256 bytes.
unsafe extern "C" fn on_geos_error(msg: *const c_char, _ud: *mut c_void) {
    if msg.is_null() {
        return;
    }
    let s = CStr::from_ptr(msg).to_bytes();
    let n = s.len().min(ERRMSG_MAX - 1);
    let text = String::from_utf8_lossy(&s[..n]).into_owned();
    ERRMSG.with(|e| *e.borrow_mut() = text);
}

/// `lwpgnotice`: aviso de GEOS reenviado como NOTICE de Postgres.
unsafe extern "C" fn on_geos_notice(msg: *const c_char, _ud: *mut c_void) {
    if msg.is_null() {
        return;
    }
    let s = CStr::from_ptr(msg).to_string_lossy().into_owned();
    push_notice(s);
}

/// Se invoca desde dentro de GEOS (en el hilo que ejecuta la operación) en puntos
/// de interrupción posibles. Devuelve distinto de cero —GEOS lanza
/// `InterruptedException`— solo si el backend de ESTE hilo tiene un abort
/// pendiente (cancelación, die, statement_timeout). Se registra por contexto
/// (`GEOSContext_setInterruptCallback_r`), así que la cancelación de una sesión
/// nunca corta la operación GEOS de otra.
unsafe extern "C" fn interrupt_cb(_ud: *mut c_void) -> std::ffi::c_int {
    // Clase "abortar": lo que C comprueba con QueryCancelPending || ProcDiePending. En pgrust
    // las señales entre hilos se publican en el indicador atómico del hilo, no en las
    // globales, hasta que ProcessInterrupts las procesa.
    if init_small::globals::AbortPending()
        || init_small::globals::QueryCancelPending()
        || init_small::globals::ProcDiePending()
    {
        INTERRUPTED.with(|i| i.set(true));
        1
    } else {
        0
    }
}

impl Ctx {
    fn new() -> Ctx {
        // SAFETY: crea un contexto nuevo para este hilo.
        let h = unsafe { ffi::GEOS_init_r() };
        unsafe {
            ffi::GEOSContext_setNoticeMessageHandler_r(h, Some(on_geos_notice), std::ptr::null_mut());
            ffi::GEOSContext_setErrorMessageHandler_r(h, Some(on_geos_error), std::ptr::null_mut());
            ffi::GEOSContext_setInterruptCallback_r(h, Some(interrupt_cb), std::ptr::null_mut());
        }
        Ctx { h }
    }
}

/// Contexto GEOS del hilo actual (`initGEOS` de C).
pub fn handle() -> Handle {
    CTX.with(|c| c.h)
}

/// Último mensaje de error de GEOS (`lwgeom_geos_errmsg`).
pub fn errmsg() -> String {
    ERRMSG.with(|e| e.borrow().clone())
}

pub fn clear_errmsg() {
    ERRMSG.with(|e| e.borrow_mut().clear());
}

/// ¿Terminó la última llamada GEOS por una interrupción de pgrust? (y limpia).
pub fn take_null() -> bool {
    crate::fcutil::take_null()
}

pub fn take_interrupted() -> bool {
    INTERRUPTED.with(|i| i.replace(false))
}

/// Versión de GEOS en ejecución.
pub fn version() -> String {
    // SAFETY: devuelve una cadena estática.
    unsafe { CStr::from_ptr(ffi::GEOSversion()).to_string_lossy().into_owned() }
}

// ---------------------------------------------------------------------------
// Geometría GEOS con dueño
// ---------------------------------------------------------------------------

/// `GEOSGeometry*` propio: se destruye al soltarse.
pub struct G(pub *mut ffi::Geometry);

impl Drop for G {
    fn drop(&mut self) {
        if !self.0.is_null() {
            // SAFETY: puntero propio devuelto por GEOS en este hilo.
            unsafe { ffi::GEOSGeom_destroy_r(handle(), self.0) };
        }
    }
}

impl G {
    pub fn ptr(&self) -> *const ffi::Geometry {
        self.0
    }
    /// Entrega el puntero (el llamador pasa a ser dueño).
    pub fn into_raw(self) -> *mut ffi::Geometry {
        let p = self.0;
        std::mem::forget(self);
        p
    }
    pub fn set_srid(&self, srid: i32) {
        // SAFETY: puntero válido.
        unsafe { ffi::GEOSSetSRID_r(handle(), self.0, srid) };
    }
    pub fn from_raw(p: *mut ffi::Geometry) -> Option<G> {
        if p.is_null() {
            None
        } else {
            Some(G(p))
        }
    }
}

// ---------------------------------------------------------------------------
// Geom -> GEOS
// ---------------------------------------------------------------------------

fn ptarray_closed_2d(pa: &PtArray) -> bool {
    let n = pa.npoints();
    if n == 0 {
        return true;
    }
    let (a, b) = (pa.point(0), pa.point(n - 1));
    a[0] == b[0] && a[1] == b[1]
}

/// `ptarray_to_GEOSCoordSeq`. `None` = fallo de GEOS (mensaje en `errmsg`).
fn ptarray_to_coordseq(pa: &PtArray, fix_ring: bool) -> LwResult<Option<*mut ffi::CoordSeq>> {
    let h = handle();
    let dims: u32 = if pa.z { 3 } else { 2 };
    let mut append = 0usize;
    if fix_ring {
        let np = pa.npoints();
        if np < 1 {
            return lwerr("ptarray_to_GEOSCoordSeq called with fix_ring and 0 vertices in ring, cannot fix");
        }
        if np < 4 {
            append = 4 - np;
        }
        if !ptarray_closed_2d(pa) && append == 0 {
            append = 1;
        }
    }
    if append == 0 {
        // SAFETY: buffer intercalado de npoints*ndims doubles.
        let sq = unsafe {
            ffi::GEOSCoordSeq_copyFromBuffer_r(h, pa.pts.as_ptr(), pa.npoints() as u32, pa.z as i32, pa.m as i32)
        };
        if sq.is_null() {
            return Ok(None);
        }
        return Ok(Some(sq));
    }
    let np = pa.npoints();
    // SAFETY: crea una secuencia de np+append puntos.
    let sq = unsafe { ffi::GEOSCoordSeq_create_r(h, (np + append) as u32, dims) };
    if sq.is_null() {
        return Ok(None);
    }
    for i in 0..np {
        let p = pa.point(i);
        unsafe {
            if dims == 3 {
                ffi::GEOSCoordSeq_setXYZ_r(h, sq, i as u32, p[0], p[1], p[2]);
            } else {
                ffi::GEOSCoordSeq_setXY_r(h, sq, i as u32, p[0], p[1]);
            }
        }
    }
    let p0 = pa.point(0);
    for i in np..np + append {
        unsafe {
            if dims == 3 {
                ffi::GEOSCoordSeq_setXYZ_r(h, sq, i as u32, p0[0], p0[1], p0[2]);
            } else {
                ffi::GEOSCoordSeq_setXY_r(h, sq, i as u32, p0[0], p0[1]);
            }
        }
    }
    Ok(Some(sq))
}

fn ptarray_to_linearring(pa: &PtArray, autofix: bool) -> LwResult<Option<G>> {
    match ptarray_to_coordseq(pa, autofix)? {
        None => Ok(None),
        Some(sq) => {
            // SAFETY: GEOS toma posesión de sq (también si falla).
            Ok(G::from_raw(unsafe { ffi::GEOSGeom_createLinearRing_r(handle(), sq) }))
        }
    }
}

/// `LWGEOM2GEOS`. `Ok(None)` cuando GEOS falla (el texto queda en `errmsg`);
/// `Err` solo para los `lwerror` propios de liblwgeom.
pub fn lwgeom_to_geos(g: &Geom, autofix: bool) -> LwResult<Option<G>> {
    if autofix {
        if let Some(r) = lwgeom_to_geos(g, false)? {
            return Ok(Some(r));
        }
    }
    let h = handle();
    if matches!(g.typ, CIRCSTRINGTYPE | COMPOUNDTYPE | CURVEPOLYTYPE | MULTICURVETYPE | MULTISURFACETYPE) {
        return lwerr(format!(
            "{}: curved geometries are not supported by this build (lwgeom_stroke not ported)",
            lwtype_name(g.typ)
        ));
    }
    let is_empty = g.is_empty();
    let out: Option<G> = match g.typ {
        POINTTYPE => {
            let r = if is_empty {
                unsafe { ffi::GEOSGeom_createEmptyPoint_r(h) }
            } else if let Body::Pts(pa) = &g.body {
                if g.z {
                    match ptarray_to_coordseq(pa, false)? {
                        Some(sq) => unsafe { ffi::GEOSGeom_createPoint_r(h, sq) },
                        None => std::ptr::null_mut(),
                    }
                } else {
                    let p = pa.point(0);
                    unsafe { ffi::GEOSGeom_createPointFromXY_r(h, p[0], p[1]) }
                }
            } else {
                std::ptr::null_mut()
            };
            match G::from_raw(r) {
                Some(g) => Some(g),
                None => return Ok(None),
            }
        }
        LINETYPE => {
            let r = if is_empty {
                unsafe { ffi::GEOSGeom_createEmptyLineString_r(h) }
            } else if let Body::Pts(pa) = &g.body {
                let dup;
                let pa = if pa.npoints() == 1 {
                    // Punto duplicado para que GEOS acepte la línea.
                    let mut d = pa.clone();
                    let first = pa.point(0).to_vec();
                    d.pts.extend_from_slice(&first);
                    dup = d;
                    &dup
                } else {
                    pa
                };
                match ptarray_to_coordseq(pa, false)? {
                    Some(sq) => unsafe { ffi::GEOSGeom_createLineString_r(h, sq) },
                    None => std::ptr::null_mut(),
                }
            } else {
                std::ptr::null_mut()
            };
            match G::from_raw(r) {
                Some(g) => Some(g),
                None => return Ok(None),
            }
        }
        POLYGONTYPE => {
            let r = if is_empty {
                unsafe { ffi::GEOSGeom_createEmptyPolygon_r(h) }
            } else if let Body::Rings(rings) = &g.body {
                let shell = match ptarray_to_linearring(&rings[0], autofix)? {
                    Some(s) => s,
                    None => return Ok(None),
                };
                let mut holes: Vec<G> = Vec::new();
                for ring in &rings[1..] {
                    match ptarray_to_linearring(ring, autofix)? {
                        Some(r) => holes.push(r),
                        None => return Ok(None),
                    }
                }
                let mut raw: Vec<*mut ffi::Geometry> = holes.into_iter().map(|g| g.into_raw()).collect();
                let hp = if raw.is_empty() { std::ptr::null_mut() } else { raw.as_mut_ptr() };
                unsafe { ffi::GEOSGeom_createPolygon_r(h, shell.into_raw(), hp, raw.len() as u32) }
            } else {
                std::ptr::null_mut()
            };
            match G::from_raw(r) {
                Some(g) => Some(g),
                None => return Ok(None),
            }
        }
        TRIANGLETYPE => {
            let r = if is_empty {
                unsafe { ffi::GEOSGeom_createEmptyPolygon_r(h) }
            } else if let Body::Pts(pa) = &g.body {
                let shell = match ptarray_to_linearring(pa, autofix)? {
                    Some(s) => s,
                    None => return Ok(None),
                };
                unsafe { ffi::GEOSGeom_createPolygon_r(h, shell.into_raw(), std::ptr::null_mut(), 0) }
            } else {
                std::ptr::null_mut()
            };
            match G::from_raw(r) {
                Some(g) => Some(g),
                None => return Ok(None),
            }
        }
        MULTIPOINTTYPE | MULTILINETYPE | MULTIPOLYGONTYPE | TINTYPE | COLLECTIONTYPE => {
            let geostype = match g.typ {
                MULTIPOINTTYPE => ffi::GEOS_MULTIPOINT,
                MULTILINETYPE => ffi::GEOS_MULTILINESTRING,
                MULTIPOLYGONTYPE => ffi::GEOS_MULTIPOLYGON,
                _ => ffi::GEOS_GEOMETRYCOLLECTION,
            };
            let mut raw: Vec<*mut ffi::Geometry> = Vec::new();
            if let Body::Coll(c) = &g.body {
                let mut owned: Vec<G> = Vec::new();
                for sub in c {
                    match lwgeom_to_geos(sub, false)? {
                        Some(s) => owned.push(s),
                        None => return Ok(None),
                    }
                }
                raw = owned.into_iter().map(|g| g.into_raw()).collect();
            }
            let hp = if raw.is_empty() { std::ptr::null_mut() } else { raw.as_mut_ptr() };
            match G::from_raw(unsafe { ffi::GEOSGeom_createCollection_r(h, geostype, hp, raw.len() as u32) }) {
                Some(g) => Some(g),
                None => return Ok(None),
            }
        }
        t => {
            return lwerr(format!("Unknown geometry type: {} - {}", t, lwtype_name(t)));
        }
    };
    let gg = out.unwrap();
    gg.set_srid(g.srid);
    Ok(Some(gg))
}

// ---------------------------------------------------------------------------
// GEOS -> Geom
// ---------------------------------------------------------------------------

fn ptarray_from_coordseq(cs: *const ffi::CoordSeq, want3d: bool) -> LwResult<PtArray> {
    let h = handle();
    let mut size: u32 = 0;
    // SAFETY: cs válido mientras viva su geometría.
    if unsafe { ffi::GEOSCoordSeq_getSize_r(h, cs, &mut size) } == 0 {
        return lwerr("Exception thrown");
    }
    let mut dims: u32 = 2;
    if want3d {
        if unsafe { ffi::GEOSCoordSeq_getDimensions_r(h, cs, &mut dims) } == 0 {
            return lwerr("Exception thrown");
        }
        if dims > 3 {
            dims = 3;
        }
    }
    let z = dims == 3;
    let nd = if z { 3 } else { 2 };
    let mut pts = vec![0.0f64; size as usize * nd];
    if size > 0 {
        unsafe { ffi::GEOSCoordSeq_copyToBuffer_r(h, cs, pts.as_mut_ptr(), z as i32, 0) };
    }
    Ok(PtArray { z, m: false, pts })
}

/// `GEOS2LWGEOM`.
pub fn geos_to_lwgeom(geom: *const ffi::Geometry, mut want3d: bool) -> LwResult<Geom> {
    let h = handle();
    // SAFETY: geom es una geometría GEOS viva.
    let ty = unsafe { ffi::GEOSGeomTypeId_r(h, geom) };
    let mut srid = unsafe { ffi::GEOSGetSRID_r(h, geom) };
    if srid == 0 {
        srid = SRID_UNKNOWN;
    }
    if want3d && unsafe { ffi::GEOSHasZ_r(h, geom) } == 0 {
        want3d = false;
    }
    let empty = unsafe { ffi::GEOSisEmpty_r(h, geom) } == 1;
    match ty {
        ffi::GEOS_POINT => {
            if empty {
                return Ok(Geom::empty(POINTTYPE, srid, want3d, false));
            }
            let cs = unsafe { ffi::GEOSGeom_getCoordSeq_r(h, geom) };
            let pa = ptarray_from_coordseq(cs, want3d)?;
            Ok(Geom { typ: POINTTYPE, srid, z: pa.z, m: false, body: Body::Pts(pa) })
        }
        ffi::GEOS_LINESTRING | ffi::GEOS_LINEARRING => {
            if empty {
                return Ok(Geom::empty(LINETYPE, srid, want3d, false));
            }
            let cs = unsafe { ffi::GEOSGeom_getCoordSeq_r(h, geom) };
            let pa = ptarray_from_coordseq(cs, want3d)?;
            Ok(Geom { typ: LINETYPE, srid, z: pa.z, m: false, body: Body::Pts(pa) })
        }
        ffi::GEOS_POLYGON => {
            if empty {
                return Ok(Geom::empty(POLYGONTYPE, srid, want3d, false));
            }
            let n = unsafe { ffi::GEOSGetNumInteriorRings_r(h, geom) };
            let mut rings = Vec::with_capacity(n as usize + 1);
            let ext = unsafe { ffi::GEOSGetExteriorRing_r(h, geom) };
            let cs = unsafe { ffi::GEOSGeom_getCoordSeq_r(h, ext) };
            rings.push(ptarray_from_coordseq(cs, want3d)?);
            for i in 0..n {
                let r = unsafe { ffi::GEOSGetInteriorRingN_r(h, geom, i) };
                let cs = unsafe { ffi::GEOSGeom_getCoordSeq_r(h, r) };
                rings.push(ptarray_from_coordseq(cs, want3d)?);
            }
            let z = rings[0].z;
            if rings.iter().any(|r| r.z != z) {
                return lwerr("lwpoly_construct: mixed dimensioned rings");
            }
            Ok(Geom { typ: POLYGONTYPE, srid, z, m: false, body: Body::Rings(rings) })
        }
        ffi::GEOS_MULTIPOINT | ffi::GEOS_MULTILINESTRING | ffi::GEOS_MULTIPOLYGON | ffi::GEOS_GEOMETRYCOLLECTION => {
            let typ = match ty {
                ffi::GEOS_MULTIPOINT => MULTIPOINTTYPE,
                ffi::GEOS_MULTILINESTRING => MULTILINETYPE,
                ffi::GEOS_MULTIPOLYGON => MULTIPOLYGONTYPE,
                _ => COLLECTIONTYPE,
            };
            let n = unsafe { ffi::GEOSGetNumGeometries_r(h, geom) };
            let mut subs = Vec::with_capacity(n.max(0) as usize);
            for i in 0..n {
                let g = unsafe { ffi::GEOSGetGeometryN_r(h, geom, i) };
                subs.push(geos_to_lwgeom(g, want3d)?);
            }
            crate::acc::check_zm(&subs)?;
            // lwcollection_construct: banderas Z/M de la primera hija (o `want3d`).
            let z = subs.first().map(|f| f.z).unwrap_or(false);
            Ok(Geom { typ, srid, z, m: false, body: Body::Coll(subs) })
        }
        t => lwerr(format!("GEOS2LWGEOM: unknown geometry type: {}", t)),
    }
}

/// `lwgeom_geos_error` + `lwerror`: error "<func>: GEOS Error: <msg>".
pub fn geos_fail<T>(func: &str) -> LwResult<T> {
    lwerr(format!("{}: GEOS Error: {}", func, errmsg()))
}

/// `HANDLE_GEOS_ERROR(label)`: error `label: <mensaje de GEOS>`, salvo que sea
/// una interrupción (entonces se deja a Postgres: se procesan las
/// interrupciones pendientes y se devuelve NULL).
pub fn geos_fail_pg(label: &str) -> types_error::PgResult<datum::Datum> {
    if take_interrupted() {
        postgres_seams::check_for_interrupts::call()?;
    }
    let m = errmsg();
    if !m.contains("InterruptedException") {
        return Err(Box::new(types_error::PgError::error(format!("{}: {}", label, m))));
    }
    crate::fcutil::set_null();
    Ok(datum::Datum::null())
}

/// Convierte un `LwErr` en error de Postgres (`lwerror`).
pub fn lwerr_pg(e: LwErr) -> Box<types_error::PgError> {
    Box::new(types_error::PgError::error(e.0))
}


/// Registro de símbolos C de este módulo.
pub fn lookup(name: &str) -> Option<types_fmgr::PGFunction> {
    if let Some(f) = predicates::lookup(name) {
        return Some(f);
    }
    ops::lookup(name).or_else(|| rest::lookup(name)).or_else(|| cluster::lookup(name)).or_else(|| window::lookup(name))
}
