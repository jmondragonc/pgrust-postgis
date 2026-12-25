//! `ST_Transform` y relacionadas (port de `postgis/lwgeom_transform.c`,
//! `libpgcommon/lwgeom_transform.c` y `liblwgeom/lwgeom_transform.c`).
//!
//! Los backends de pgrust son hilos de un mismo proceso: PostGIS C usa el
//! contexto PROJ por defecto (global), aquí cada hilo tiene el suyo
//! (`proj_context_create`) junto con su caché de proyecciones (128 entradas,
//! como `PROJSRSCache`) y las constantes de instalación (esquema de
//! `spatial_ref_sys`). `spatial_ref_sys` se lee por SPI, igual que C.

pub mod ffi;
mod srs;

use std::cell::RefCell;
use std::ffi::{CStr, CString};

use datum::Datum;
use mcx::Mcx;
use types_error::{PgError, PgResult};
use types_fmgr::{FunctionCallInfoBaseData as Fcinfo, PGFunction};

use crate::fcutil::gfn;
use crate::lw::*;
use crate::{arg_bytes, arg_geom, gser, ret_geom, ret_varlena};

const PROJ_CACHE_ITEMS: usize = 128;
const MAXPROJLEN: usize = 512;

const SRID_RESERVE_OFFSET: i32 = 999000;
const SRID_WORLD_MERCATOR: i32 = 999000;
const SRID_NORTH_UTM_START: i32 = 999001;
const SRID_NORTH_UTM_END: i32 = 999060;
const SRID_NORTH_LAMBERT: i32 = 999061;
const SRID_NORTH_STEREO: i32 = 999062;
const SRID_SOUTH_UTM_START: i32 = 999101;
const SRID_SOUTH_UTM_END: i32 = 999160;
const SRID_SOUTH_LAMBERT: i32 = 999161;
const SRID_SOUTH_STEREO: i32 = 999162;
const SRID_LAEA_START: i32 = 999163;
const SRID_LAEA_END: i32 = 999283;

fn pgerr<T>(msg: impl Into<String>) -> PgResult<T> {
    Err(Box::new(PgError::error(msg.into())))
}

fn cstr(s: &str) -> CString {
    // `text_to_cstring`: la cadena de C termina en el primer NUL.
    let end = s.bytes().position(|b| b == 0).unwrap_or(s.len());
    CString::new(&s.as_bytes()[..end]).unwrap()
}

// ---------------------------------------------------------------------------
// Estado por hilo: contexto PROJ + caché de proyecciones
// ---------------------------------------------------------------------------

/// `LWPROJ`: una operación PROJ ya normalizada (orden lon/lat) y los datos del
/// CRS de origen que usa geography.
#[derive(Clone, Copy)]
pub struct LwProj {
    pub pj: *mut ffi::PJ,
    pub pipeline_is_forward: bool,
    pub source_is_latlong: bool,
    pub source_semi_major_metre: f64,
    pub source_semi_minor_metre: f64,
}

struct Entry {
    srid_from: i32,
    srid_to: i32,
    hits: u32,
    proj: LwProj,
}

struct Consts {
    install_nsp_oid: u32,
    spatial_ref_sys: String,
}

struct State {
    ctx: *mut ffi::Ctx,
    cache: Vec<Entry>,
    consts: Option<Consts>,
}

impl Drop for State {
    fn drop(&mut self) {
        // Primero los PJ y después el contexto al que pertenecen.
        for e in self.cache.drain(..) {
            // SAFETY: PJ creados con este contexto en este hilo.
            unsafe { ffi::proj_destroy(e.proj.pj) };
        }
        if !self.ctx.is_null() {
            unsafe { ffi::proj_context_destroy(self.ctx) };
        }
    }
}

thread_local! {
    static STATE: RefCell<State> = const { RefCell::new(State { ctx: std::ptr::null_mut(), cache: Vec::new(), consts: None }) };
}

/// Contexto PROJ del hilo (se crea al primer uso).
pub fn context() -> *mut ffi::Ctx {
    STATE.with(|s| {
        let mut s = s.borrow_mut();
        if s.ctx.is_null() {
            // SAFETY: crea un contexto nuevo, propiedad de este hilo.
            s.ctx = unsafe { ffi::proj_context_create() };
        }
        s.ctx
    })
}

// ---------------------------------------------------------------------------
// liblwgeom/lwgeom_transform.c
// ---------------------------------------------------------------------------

fn pj_errstring(code: i32) -> String {
    // SAFETY: devuelve una cadena estática de PROJ (o NULL).
    unsafe {
        let p = ffi::proj_errno_string(code);
        if p.is_null() {
            String::new()
        } else {
            CStr::from_ptr(p).to_string_lossy().into_owned()
        }
    }
}

/// `lwproj_from_str`: `Ok(None)` si PROJ no puede crear la operación.
pub fn lwproj_from_str(str_in: &str, str_out: &str) -> PgResult<Option<LwProj>> {
    let ctx = context();
    let (cin, cout) = (cstr(str_in), cstr(str_out));
    let mut source_is_latlong = false;
    let (mut semi_major, mut semi_minor) = (f64::MAX, f64::MAX);
    // SAFETY: cadenas C válidas durante la llamada.
    let pj = unsafe { ffi::proj_create_crs_to_crs(ctx, cin.as_ptr(), cout.as_ptr(), std::ptr::null_mut()) };
    if pj.is_null() {
        return Ok(None);
    }
    if cin == cout {
        unsafe {
            let src = ffi::proj_get_source_crs(ctx, pj);
            let ty = ffi::proj_get_type(src);
            if ty == ffi::PJ_TYPE_UNKNOWN {
                ffi::proj_destroy(pj);
                return pgerr("lwproj_from_str: unable to access source crs type");
            }
            source_is_latlong = ty == ffi::PJ_TYPE_GEOGRAPHIC_2D_CRS || ty == ffi::PJ_TYPE_GEOGRAPHIC_3D_CRS;
            let ell = ffi::proj_get_ellipsoid(ctx, src);
            ffi::proj_destroy(src);
            if ell.is_null() {
                ffi::proj_destroy(pj);
                return pgerr("lwproj_from_str: unable to access source crs ellipsoid");
            }
            if ffi::proj_ellipsoid_get_parameters(
                ctx,
                ell,
                &mut semi_major,
                &mut semi_minor,
                std::ptr::null_mut(),
                std::ptr::null_mut(),
            ) == 0
            {
                ffi::proj_destroy(ell);
                ffi::proj_destroy(pj);
                return pgerr("lwproj_from_str: unable to access source crs ellipsoid parameters");
            }
            ffi::proj_destroy(ell);
        }
    }
    Ok(Some(LwProj {
        pj: normalize(ctx, pj),
        pipeline_is_forward: true,
        source_is_latlong,
        source_semi_major_metre: semi_major,
        source_semi_minor_metre: semi_minor,
    }))
}

/// `proj_normalize_for_visualization` con la misma salida de emergencia que C.
fn normalize(ctx: *mut ffi::Ctx, pj: *mut ffi::PJ) -> *mut ffi::PJ {
    // SAFETY: pj es un PJ vivo de este contexto.
    let norm = unsafe { ffi::proj_normalize_for_visualization(ctx, pj) };
    if norm.is_null() {
        pj
    } else {
        if norm != pj {
            unsafe { ffi::proj_destroy(pj) };
        }
        norm
    }
}

/// `lwproj_from_str_pipeline`.
fn lwproj_from_str_pipeline(pipeline: &str, is_forward: bool) -> Option<LwProj> {
    let ctx = context();
    let c = cstr(pipeline);
    let pj = unsafe { ffi::proj_create(ctx, c.as_ptr()) };
    if pj.is_null() {
        return None;
    }
    // Tiene que ser una transformación, no un CRS.
    if unsafe { ffi::proj_is_crs(pj) } != 0 {
        // C pierde el PJ aquí; lo liberamos.
        unsafe { ffi::proj_destroy(pj) };
        return None;
    }
    Some(LwProj {
        pj: normalize(ctx, pj),
        pipeline_is_forward: is_forward,
        source_is_latlong: false,
        source_semi_major_metre: f64::MAX,
        source_semi_minor_metre: f64::MAX,
    })
}

/// `proj_errno_reset(NULL)` de C limpia el contexto por defecto; aquí el
/// contexto es el del hilo, que se alcanza con un PJ cualquiera suyo.
fn reset_ctx_errno() {
    let ctx = context();
    // SAFETY: PJ temporal del contexto del hilo.
    unsafe {
        let p = ffi::proj_create(ctx, c"+proj=noop".as_ptr());
        if !p.is_null() {
            ffi::proj_errno_reset(p);
            ffi::proj_destroy(p);
        }
    }
}

pub(crate) fn free_proj(lp: &LwProj) {
    unsafe { ffi::proj_destroy(lp.pj) };
}

/// `ptarray_transform` sobre un arreglo intercalado.
pub(crate) fn ptarray_transform(pa: &mut PtArray, pj: &LwProj) -> PgResult<()> {
    let n_points = pa.npoints();
    let nd = pa.ndims();
    let point_size = nd * std::mem::size_of::<f64>();
    let has_z = pa.z;
    let dir = if pj.pipeline_is_forward { ffi::PJ_FWD } else { ffi::PJ_INV };

    // SAFETY: pj.pj vivo en este hilo.
    if unsafe { ffi::proj_angular_input(pj.pj, dir) } != 0 {
        for i in 0..n_points {
            pa.pts[i * nd] *= std::f64::consts::PI / 180.0;
            pa.pts[i * nd + 1] *= std::f64::consts::PI / 180.0;
        }
    }

    if n_points == 1 {
        let c = ffi::PjCoord { v: [pa.pts[0], pa.pts[1], if has_z { pa.pts[2] } else { 0.0 }, 0.0] };
        let t = unsafe { ffi::proj_trans(pj.pj, dir, c) };
        let errno = unsafe { ffi::proj_errno_reset(pj.pj) };
        if errno != 0 {
            return pgerr(format!("transform: {} ({})", pj_errstring(errno), errno));
        }
        pa.pts[0] = t.v[0];
        pa.pts[1] = t.v[1];
        if has_z {
            pa.pts[2] = t.v[2];
        }
    } else {
        let base = pa.pts.as_mut_ptr();
        // SAFETY: los punteros recorren el buffer intercalado con paso point_size.
        let n_converted = unsafe {
            ffi::proj_trans_generic(
                pj.pj,
                dir,
                base,
                point_size,
                n_points,
                base.add(1),
                point_size,
                n_points,
                if has_z { base.add(2) } else { std::ptr::null_mut() },
                if has_z { point_size } else { 0 },
                if has_z { n_points } else { 0 },
                std::ptr::null_mut(),
                0,
                0,
            )
        };
        if n_converted != n_points {
            return pgerr(format!("ptarray_transform: converted ({}) != input ({})", n_converted, n_points));
        }
        let errno = unsafe { ffi::proj_errno_reset(pj.pj) };
        if errno != 0 {
            return pgerr(format!("transform: {} ({})", pj_errstring(errno), errno));
        }
    }

    if unsafe { ffi::proj_angular_output(pj.pj, dir) } != 0 {
        for i in 0..n_points {
            pa.pts[i * nd] *= 180.0 / std::f64::consts::PI;
            pa.pts[i * nd + 1] *= 180.0 / std::f64::consts::PI;
        }
    }
    Ok(())
}

/// `lwgeom_transform`.
pub fn lwgeom_transform(g: &mut Geom, pj: &LwProj) -> PgResult<()> {
    if g.is_empty() {
        return Ok(());
    }
    match &mut g.body {
        Body::Pts(pa) => ptarray_transform(pa, pj)?,
        Body::Rings(rings) => {
            for r in rings.iter_mut() {
                ptarray_transform(r, pj)?;
            }
        }
        Body::Coll(subs) => {
            for s in subs.iter_mut() {
                lwgeom_transform(s, pj)?;
            }
        }
    }
    Ok(())
}

/// `lwgeom_transform_from_str`.
pub fn lwgeom_transform_from_str(g: &mut Geom, instr: &str, outstr: &str) -> PgResult<()> {
    let lp = match lwproj_from_str(instr, outstr)? {
        Some(lp) => lp,
        None => {
            let ctx = context();
            for s in [instr, outstr] {
                let c = cstr(s);
                let p = unsafe { ffi::proj_create(ctx, c.as_ptr()) };
                if p.is_null() {
                    reset_ctx_errno();
                    return pgerr(format!("could not parse proj string '{}'", s));
                }
                unsafe { ffi::proj_destroy(p) };
            }
            return pgerr("lwgeom_transform_from_str: Failed to transform");
        }
    };
    let r = lwgeom_transform(g, &lp);
    free_proj(&lp);
    r
}

/// `lwgeom_transform_pipeline`.
pub fn lwgeom_transform_pipeline(g: &mut Geom, pipeline: &str, is_forward: bool) -> PgResult<()> {
    let lp = match lwproj_from_str_pipeline(pipeline, is_forward) {
        Some(lp) => lp,
        None => {
            let ctx = context();
            let c = cstr(pipeline);
            let p = unsafe { ffi::proj_create(ctx, c.as_ptr()) };
            if p.is_null() {
                reset_ctx_errno();
                return pgerr(format!("could not parse coordinate operation '{}'", pipeline));
            }
            unsafe { ffi::proj_destroy(p) };
            return pgerr("lwgeom_transform_pipeline: Failed to transform");
        }
    };
    let r = lwgeom_transform(g, &lp);
    free_proj(&lp);
    r
}

// ---------------------------------------------------------------------------
// libpgcommon/lwgeom_transform.c: spatial_ref_sys por SPI + caché
// ---------------------------------------------------------------------------

#[derive(Default)]
struct PjStrs {
    authtext: Option<String>,
    srtext: Option<String>,
    proj4text: Option<String>,
}

impl PjStrs {
    fn has_entry(&self) -> bool {
        [&self.proj4text, &self.authtext, &self.srtext].iter().any(|s| s.as_ref().is_some_and(|s| !s.is_empty()))
    }
    fn entry(&self, n: usize) -> Option<&str> {
        match n {
            0 => self.authtext.as_deref(),
            1 => self.srtext.as_deref(),
            _ => self.proj4text.as_deref(),
        }
    }
}

/// Ejecuta una consulta de solo lectura y devuelve las filas como texto.
/// Requiere un `SPI_connect` previo.
fn spi_rows(mcx: Mcx<'_>, sql: &str, limit: i64, ncols: i32) -> PgResult<(i32, Vec<Vec<Option<String>>>)> {
    let ret = spi::SPI_execute(sql, true, limit)?;
    let proc = spi::SPI_processed();
    let mut out = Vec::new();
    if ret == spi::SPI_OK_SELECT && proc > 0 {
        let h = spi::SPI_tuptable().expect("SELECT deja una tuptable");
        out = spi::tuptable_with(h, |t| -> PgResult<Vec<Vec<Option<String>>>> {
            let mut rows = Vec::with_capacity(proc as usize);
            for i in 0..proc as usize {
                let mut row = Vec::with_capacity(ncols as usize);
                for c in 1..=ncols {
                    row.push(
                        spi::SPI_getvalue(mcx, &t.vals[i], &t.tupdesc, c)?
                            .map(|b| String::from_utf8_lossy(b).into_owned()),
                    );
                }
                rows.push(row);
            }
            Ok(rows)
        })?;
    }
    Ok((ret, out))
}

/// `getPostgisConstants`: esquema de instalación y nombre calificado de `spatial_ref_sys`.
fn ensure_consts(mcx: Mcx<'_>) -> PgResult<()> {
    if STATE.with(|s| s.borrow().consts.is_some()) {
        return Ok(());
    }
    if spi::SPI_connect()? != spi::SPI_OK_CONNECT {
        return pgerr("postgis_get_extension_schema: could not connect to SPI manager");
    }
    let (_, rows) = spi_rows(
        mcx,
        "SELECT n.oid::pg_catalog.text, pg_catalog.quote_ident(n.nspname) FROM pg_catalog.pg_extension e \
         JOIN pg_catalog.pg_namespace n ON n.oid = e.extnamespace WHERE e.extname = 'postgis'",
        0,
        2,
    )?;
    let mut found = rows.into_iter().next();
    if found.is_none() {
        let (ret, rows) = spi_rows(
            mcx,
            "SELECT n.oid::pg_catalog.text, pg_catalog.quote_ident(n.nspname) FROM pg_catalog.pg_proc p \
             JOIN pg_catalog.pg_namespace n ON n.oid = p.pronamespace WHERE p.proname = 'postgis_full_version'",
            0,
            2,
        )?;
        if ret != spi::SPI_OK_SELECT {
            spi::SPI_finish()?;
            return pgerr(format!("postgis_get_full_version_schema: error executing query {}", ret));
        }
        if rows.len() == 1 {
            found = rows.into_iter().next();
        } else {
            spi::SPI_finish()?;
            return pgerr("Cannot determine install schema of postgis_full_version function.");
        }
    }
    spi::SPI_finish()?;
    let row = match found {
        Some(r) => r,
        None => return pgerr("Unable to determine 'postgis' install schema"),
    };
    let oid: u32 = row[0].as_deref().and_then(|s| s.parse().ok()).unwrap_or(0);
    let nsp = row[1].clone().unwrap_or_default();
    STATE.with(|s| {
        s.borrow_mut().consts = Some(Consts { install_nsp_oid: oid, spatial_ref_sys: format!("{}.spatial_ref_sys", nsp) })
    });
    Ok(())
}

/// `GetProjStringsSPI`.
fn proj_strings_spi(mcx: Mcx<'_>, srid: i32) -> PgResult<PjStrs> {
    let mut strs = PjStrs::default();
    if spi::SPI_connect()? != spi::SPI_OK_CONNECT {
        return pgerr("Could not connect to database using SPI");
    }
    let (nsp_oid, srs) = STATE.with(|s| {
        let s = s.borrow();
        let c = s.consts.as_ref().unwrap();
        (c.install_nsp_oid, c.spatial_ref_sys.clone())
    });
    let (ret, rows) = spi_rows(
        mcx,
        &format!(
            "SELECT 1 FROM pg_class WHERE relname = 'spatial_ref_sys' AND relnamespace = {}",
            nsp_oid
        ),
        1,
        1,
    )?;
    let srs_exists = ret == spi::SPI_OK_SELECT && !rows.is_empty();
    let mut srs_populated = false;
    if srs_exists {
        let (ret, rows) = spi_rows(mcx, &format!("SELECT 1 FROM {} LIMIT 1", srs), 1, 1)?;
        srs_populated = ret == spi::SPI_OK_SELECT && !rows.is_empty();
    }
    if !srs_exists || !srs_populated {
        strs.authtext = Some(format!("EPSG:{}", srid));
        spi::SPI_finish()?;
        return Ok(strs);
    }
    let (ret, rows) = spi_rows(
        mcx,
        &format!("SELECT proj4text, auth_name, auth_srid, srtext FROM {} WHERE srid = {} LIMIT 1", srs, srid),
        1,
        4,
    )?;
    if ret == spi::SPI_OK_SELECT && !rows.is_empty() {
        let row = &rows[0];
        if let Some(p) = &row[0] {
            if !p.is_empty() {
                strs.proj4text = Some(p.clone());
            }
        }
        if let (Some(a), Some(s)) = (&row[1], &row[2]) {
            if !a.is_empty() && !s.is_empty() {
                strs.authtext = Some(format!("{}:{}", a, s));
            }
        }
        if let Some(t) = &row[3] {
            if !t.is_empty() {
                strs.srtext = Some(t.clone());
            }
        }
    } else {
        return pgerr(format!("Cannot find SRID ({}) in spatial_ref_sys", srid));
    }
    if spi::SPI_finish()? != spi::SPI_OK_FINISH {
        return pgerr("Could not disconnect from database using SPI");
    }
    Ok(strs)
}

/// C `%g` para las latitudes y longitudes de las zonas LAEA (siempre de la
/// forma `n` o `n.5`, `n.25`...).
fn fmt_g(v: f64) -> String {
    let s = format!("{}", v);
    s
}

/// `GetProjStrings`.
fn proj_strings(mcx: Mcx<'_>, srid: i32) -> PgResult<PjStrs> {
    if srid < SRID_RESERVE_OFFSET {
        return proj_strings_spi(mcx, srid);
    }
    let id = srid;
    let text = if (SRID_NORTH_UTM_START..=SRID_NORTH_UTM_END).contains(&id) {
        format!("+proj=utm +zone={} +ellps=WGS84 +datum=WGS84 +units=m +no_defs", id - SRID_NORTH_UTM_START + 1)
    } else if (SRID_SOUTH_UTM_START..=SRID_SOUTH_UTM_END).contains(&id) {
        format!("+proj=utm +zone={} +south +ellps=WGS84 +datum=WGS84 +units=m +no_defs", id - SRID_SOUTH_UTM_START + 1)
    } else if (SRID_LAEA_START..=SRID_LAEA_END).contains(&id) {
        let zone = id - SRID_LAEA_START;
        let xzone = zone % 20;
        let yzone = zone / 20;
        let lat_0 = 30.0 * (yzone as f64 - 3.0) + 15.0;
        let lon_0 = if yzone == 2 || yzone == 3 {
            30.0 * (xzone as f64 - 6.0) + 15.0
        } else if yzone == 1 || yzone == 4 {
            45.0 * (xzone as f64 - 4.0) + 22.5
        } else if yzone == 0 || yzone == 5 {
            90.0 * (xzone as f64 - 2.0) + 45.0
        } else {
            return pgerr("Unknown yzone encountered!");
        };
        format!(
            "+proj=laea +ellps=WGS84 +datum=WGS84 +lat_0={} +lon_0={} +units=m +no_defs",
            fmt_g(lat_0),
            fmt_g(lon_0)
        )
    } else if id == SRID_SOUTH_LAMBERT {
        "+proj=laea +lat_0=-90 +lon_0=0 +x_0=0 +y_0=0 +ellps=WGS84 +datum=WGS84 +units=m +no_defs".into()
    } else if id == SRID_SOUTH_STEREO {
        "+proj=stere +lat_0=-90 +lat_ts=-71 +lon_0=0 +k=1 +x_0=0 +y_0=0 +ellps=WGS84 +datum=WGS84 +units=m +no_defs".into()
    } else if id == SRID_NORTH_LAMBERT {
        "+proj=laea +lat_0=90 +lon_0=-40 +x_0=0 +y_0=0 +ellps=WGS84 +datum=WGS84 +units=m +no_defs".into()
    } else if id == SRID_NORTH_STEREO {
        "+proj=stere +lat_0=90 +lat_ts=71 +lon_0=0 +k=1 +x_0=0 +y_0=0 +ellps=WGS84 +datum=WGS84 +units=m +no_defs".into()
    } else if id == SRID_WORLD_MERCATOR {
        "+proj=merc +lon_0=0 +k=1 +x_0=0 +y_0=0 +ellps=WGS84 +datum=WGS84 +units=m +no_defs".into()
    } else {
        return pgerr(format!("Invalid reserved SRID ({})", srid));
    };
    debug_assert!(text.len() < MAXPROJLEN);
    Ok(PjStrs { proj4text: Some(text), ..Default::default() })
}

/// `AddToPROJSRSCache`.
fn add_to_cache(mcx: Mcx<'_>, srid_from: i32, srid_to: i32) -> PgResult<LwProj> {
    let from = proj_strings(mcx, srid_from)?;
    if !from.has_entry() {
        return pgerr(format!("got NULL for SRID ({})", srid_from));
    }
    let to = proj_strings(mcx, srid_to)?;
    if !to.has_entry() {
        return pgerr(format!("got NULL for SRID ({})", srid_to));
    }
    // AUTH:CODE sobre SRTEXT y SRTEXT sobre PROJ4TEXT: 3 x 3 combinaciones.
    let mut projection = None;
    for i in 0..9 {
        if let (Some(a), Some(b)) = (from.entry(i / 3), to.entry(i % 3)) {
            if let Some(p) = lwproj_from_str(a, b)? {
                projection = Some(p);
                break;
            }
        }
    }
    let projection = match projection {
        Some(p) => p,
        None => {
            return pgerr(format!(
                "could not form projection (LWPROJ) from 'srid={}' to 'srid={}'",
                srid_from, srid_to
            ))
        }
    };
    STATE.with(|s| {
        let mut s = s.borrow_mut();
        let mut position = s.cache.len();
        let mut hits = 1u32;
        if position == PROJ_CACHE_ITEMS {
            position = 0;
            hits = s.cache[0].hits;
            for i in 1..PROJ_CACHE_ITEMS {
                if s.cache[i].hits < hits {
                    position = i;
                    hits = s.cache[i].hits;
                }
            }
            // La entrada evictada libera su PJ ya, no al salir del contexto.
            unsafe { ffi::proj_destroy(s.cache[position].proj.pj) };
            hits += 5;
            s.cache[position] = Entry { srid_from, srid_to, hits, proj: projection };
        } else {
            s.cache.push(Entry { srid_from, srid_to, hits, proj: projection });
        }
    });
    Ok(projection)
}

/// `lwproj_lookup`.
pub fn lwproj_lookup(mcx: Mcx<'_>, srid_from: i32, srid_to: i32) -> PgResult<LwProj> {
    context();
    ensure_consts(mcx)?;
    let hit = STATE.with(|s| {
        let mut s = s.borrow_mut();
        for e in s.cache.iter_mut() {
            if e.srid_from == srid_from && e.srid_to == srid_to {
                e.hits += 1;
                return Some(e.proj);
            }
        }
        None
    });
    match hit {
        Some(p) => Ok(p),
        None => add_to_cache(mcx, srid_from, srid_to),
    }
}

// ---------------------------------------------------------------------------
// Funciones SQL (postgis/lwgeom_transform.c)
// ---------------------------------------------------------------------------

/// `transform(geometry, int)`.
fn transform_impl(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let srid_to = fcinfo.arg_i32(1);
    if srid_to == SRID_UNKNOWN {
        return pgerr(format!("ST_Transform: {} is an invalid target SRID", SRID_UNKNOWN));
    }
    let bytes = arg_bytes(fcinfo, 0)?;
    let srid_from = gser::get_srid_from_bytes(&bytes);
    if srid_from == SRID_UNKNOWN {
        return pgerr(format!("ST_Transform: Input geometry has unknown ({}) SRID", SRID_UNKNOWN));
    }
    if srid_from == srid_to {
        return ret_varlena(fcinfo, &bytes);
    }
    let mcx = fcinfo.result_mcx();
    let pj = lwproj_lookup(mcx, srid_from, srid_to)?;
    let mut g = gser::deserialize(&bytes).map_err(crate::lwe)?;
    lwgeom_transform(&mut g, &pj)?;
    g.srid = srid_to;
    ret_geom(fcinfo, &g)
}

/// `transform_geom(geometry, text, text, int)`.
fn transform_geom_impl(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let mut g = arg_geom(fcinfo, 0)?;
    let input_srs = String::from_utf8_lossy(&arg_bytes(fcinfo, 1)?).into_owned();
    let output_srs = String::from_utf8_lossy(&arg_bytes(fcinfo, 2)?).into_owned();
    let result_srid = fcinfo.arg_i32(3);
    lwgeom_transform_from_str(&mut g, &input_srs, &output_srs)?;
    g.srid = result_srid;
    ret_geom(fcinfo, &g)
}

/// `transform_pipeline_geom(geometry, text, bool, int)`.
fn transform_pipeline_impl(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let mut g = arg_geom(fcinfo, 0)?;
    let pipeline = String::from_utf8_lossy(&arg_bytes(fcinfo, 1)?).into_owned();
    let is_forward = fcinfo.arg_bool(2);
    let result_srid = fcinfo.arg_i32(3);
    lwgeom_transform_pipeline(&mut g, &pipeline, is_forward)?;
    g.srid = result_srid;
    ret_geom(fcinfo, &g)
}

fn text_result(fcinfo: &Fcinfo, s: &str) -> PgResult<Datum> {
    ret_varlena(fcinfo, s.as_bytes())
}

/// `postgis_proj_version()`.
fn proj_version_impl(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let ctx = context();
    // SAFETY: cadenas estáticas o propias del contexto, copiadas enseguida.
    let s = unsafe {
        let info = ffi::proj_info();
        let mut s = CStr::from_ptr(info.version).to_string_lossy().into_owned();
        s.push_str(&format!(
            " NETWORK_ENABLED={}",
            if ffi::proj_context_is_network_enabled(ctx) != 0 { "ON" } else { "OFF" }
        ));
        let p = ffi::proj_context_get_url_endpoint(ctx);
        if !p.is_null() {
            s.push_str(&format!(" URL_ENDPOINT={}", CStr::from_ptr(p).to_string_lossy()));
        }
        let p = ffi::proj_context_get_user_writable_directory(ctx, 0);
        if !p.is_null() {
            s.push_str(&format!(" USER_WRITABLE_DIRECTORY={}", CStr::from_ptr(p).to_string_lossy()));
        }
        let p = ffi::proj_context_get_database_path(ctx);
        if !p.is_null() {
            s.push_str(&format!(" DATABASE_PATH={}", CStr::from_ptr(p).to_string_lossy()));
        }
        s
    };
    text_result(fcinfo, &s)
}

/// `postgis_proj_compiled_version()`: la versión con la que se compiló PostGIS
/// de referencia (9.6.0); aquí no hay compilación contra cabeceras de PROJ.
fn proj_compiled_version_impl(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    text_result(fcinfo, "9.6.0")
}

gfn!(fc_transform, transform_impl);
gfn!(fc_transform_geom, transform_geom_impl);
gfn!(fc_transform_pipeline_geom, transform_pipeline_impl);
gfn!(fc_postgis_proj_version, proj_version_impl);
gfn!(fc_postgis_proj_compiled_version, proj_compiled_version_impl);

/// Registro de símbolos C de este módulo.
pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "transform" => fc_transform,
        "transform_geom" => fc_transform_geom,
        "transform_pipeline_geom" => fc_transform_pipeline_geom,
        "postgis_proj_version" => fc_postgis_proj_version,
        "postgis_proj_compiled_version" => fc_postgis_proj_compiled_version,
        _ => return srs::lookup(name),
    })
}
