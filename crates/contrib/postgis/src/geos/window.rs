//! Funciones de ventana (`lwgeom_window.c`): ST_ClusterDBSCAN, ST_ClusterKMeans,
//! ST_ClusterIntersectingWin, ST_ClusterWithinWin, ST_CoverageSimplify,
//! ST_CoverageInvalidEdges y ST_CoverageClean. El objeto de ventana lo da el
//! núcleo en `fcinfo->context`; el estado de la partición vive en
//! `partition_memory` (C: `WinGetPartitionLocalMemory`).

use std::any::Any;

use datum::{Datum, NullableDatum};
use types_error::PgResult;
use types_fmgr::{FunctionCallInfoBaseData as Fcinfo, LocalFcinfo, PGFunction, WindowApi, WindowSeek};

use super::cluster::{mem_gbox, union_dbscan, union_dbscan_general, union_intersecting_pairs, UnionFind};
use super::kmeans::{self, Pt};
use super::predicates::{handle_geos_error, postgis2geos};
use super::rest::{check_interrupt, pgerr};
use super::{ffi, geos_to_lwgeom, gfn, handle, lwgeom_to_geos, G};
use crate::geography::ops::fmt_g;
use crate::lw::*;
use crate::{arg_bytes, gser, lwe, ret_geom, ret_null};

type Win<'a> = &'a mut (dyn WindowApi + 'a);

/// `PG_WINDOW_OBJECT()`.
fn window<'a>(fcinfo: &Fcinfo) -> PgResult<Win<'a>> {
    // SAFETY: el núcleo arma `context` para esta llamada; solo se usa este préstamo.
    match unsafe { fcinfo.window_object() } {
        Some(w) => Ok(w),
        None => pgerr("window function called outside a window context"),
    }
}

/// Bytes (sin cabecera, destoastados) de un datum `geometry` o `text` no nulo.
fn datum_bytes(fcinfo: &Fcinfo, value: Datum) -> PgResult<Vec<u8>> {
    let mut one = LocalFcinfo::<1>::new(0);
    one.args[0] = NullableDatum { value, isnull: false };
    // SAFETY: el contexto de resultado de la llamada vive más que `one`.
    unsafe { one.set_result_mcx(fcinfo.result_mcx()) };
    arg_bytes(&one, 0)
}

/// Geometría de la fila `i` de la partición; `None` si es NULL.
fn row_bytes(fcinfo: &Fcinfo, win: &mut Win<'_>, i: i64) -> PgResult<Option<Vec<u8>>> {
    postgres_seams::check_for_interrupts::call()?;
    match win.arg_in_partition(0, i, WindowSeek::Head)? {
        Some(d) if !d.isnull => datum_bytes(fcinfo, d.value).map(Some),
        _ => Ok(None),
    }
}

/// El estado de la partición, calculado en su primera llamada.
fn partition_state<'w, T: Any>(
    win: &'w mut Win<'_>,
    compute: impl FnOnce(&mut Win<'_>) -> PgResult<T>,
) -> PgResult<&'w T> {
    if win.partition_memory().is_none() {
        let state = compute(win)?;
        *win.partition_memory() = Some(Box::new(state));
    }
    match win.partition_memory().as_ref().and_then(|m| m.downcast_ref::<T>()) {
        Some(s) => Ok(s),
        None => pgerr("window function: unexpected partition state"),
    }
}

// ---------------------------------------------------------------------------
// Clustering
// ---------------------------------------------------------------------------

/// Id de grupo por fila de la partición; `None` es NULL.
type Ids = Vec<Option<i32>>;

fn ret_id(fcinfo: &mut Fcinfo, id: Option<i32>) -> PgResult<Datum> {
    match id {
        Some(i) => Ok(Datum::from_i32(i)),
        None => Ok(ret_null(fcinfo)),
    }
}

/// `read_lwgeom_from_partition` de toda la partición: un NULL entra como punto vacío.
fn partition_geoms(fcinfo: &Fcinfo, win: &mut Win<'_>) -> PgResult<(Vec<(Vec<u8>, Geom)>, Vec<bool>)> {
    let n = win.partition_row_count()?;
    let mut inputs = Vec::new();
    let mut null = Vec::new();
    for i in 0..n {
        let input = match row_bytes(fcinfo, win, i)? {
            Some(b) => {
                let g = gser::deserialize(&b).map_err(lwe)?;
                null.push(false);
                (b, g)
            }
            None => {
                null.push(true);
                (Vec::new(), Geom::empty(POINTTYPE, 0, false, false))
            }
        };
        inputs.push(input);
    }
    Ok((inputs, null))
}

/// Tolerancia de DBSCAN y WithinWin (un NULL vale 0 en el mensaje, como en C).
fn tolerance(win: &mut Win<'_>) -> PgResult<f64> {
    let d = win.arg_current(1)?;
    let tol = if d.isnull { 0.0 } else { f64::from_bits(d.value.as_u64()) };
    if d.isnull || tol < 0.0 {
        return pgerr(format!("Tolerance must be a positive number, got {}", fmt_g(tol)));
    }
    Ok(tol)
}

fn dbscan_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let mut win = window(fcinfo)?;
    let row = win.current_position() as usize;
    let f: &Fcinfo = fcinfo;
    let ids: &Ids = partition_state(&mut win, |win| {
        let eps = tolerance(win)?;
        let m = win.arg_current(2)?;
        let min_points = if m.isnull { 0 } else { m.value.as_i32() };
        if m.isnull || min_points < 0 {
            return pgerr(format!("Minpoints must be a positive number, got {min_points}"));
        }
        let (inputs, null) = partition_geoms(f, win)?;
        let mut uf = UnionFind::new(inputs.len());
        let clustered = if min_points > 1 {
            match union_dbscan_general(&inputs, eps, min_points as usize, &mut uf)? {
                Some(c) => Some(c),
                None => return pgerr("Error during clustering"),
            }
        } else if union_dbscan(&inputs, eps, &mut uf)? {
            None
        } else {
            return pgerr("Error during clustering");
        };
        let ids = uf.collapsed_ids(clustered.as_deref());
        Ok((0..inputs.len())
            .map(|i| match &clustered {
                Some(c) => c[i].then_some(ids[i]),
                None => (!null[i]).then_some(ids[i]),
            })
            .collect())
    })?;
    let id = ids[row];
    ret_id(fcinfo, id)
}
gfn!(fc_dbscan, dbscan_fc);

fn within_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let mut win = window(fcinfo)?;
    let row = win.current_position() as usize;
    let f: &Fcinfo = fcinfo;
    let ids: &Ids = partition_state(&mut win, |win| {
        let eps = tolerance(win)?;
        let (inputs, null) = partition_geoms(f, win)?;
        let mut uf = UnionFind::new(inputs.len());
        if !union_dbscan(&inputs, eps, &mut uf)? {
            return pgerr("Error during clustering");
        }
        let ids = uf.collapsed_ids(None);
        Ok((0..inputs.len()).map(|i| (!null[i]).then_some(ids[i])).collect())
    })?;
    let id = ids[row];
    ret_id(fcinfo, id)
}
gfn!(fc_within, within_fc);

/// `read_geos_from_partition`.
fn geos_of(bytes: Option<&[u8]>) -> PgResult<G> {
    let (g, autofix) = match bytes {
        Some(b) => (gser::deserialize(b).map_err(lwe)?, true),
        None => (Geom::empty(POINTTYPE, 0, false, false), false),
    };
    match lwgeom_to_geos(&g, autofix).map_err(lwe)? {
        Some(g) => Ok(g),
        None => pgerr("Error reading geometry."),
    }
}

fn intersecting_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let mut win = window(fcinfo)?;
    let row = win.current_position() as usize;
    let f: &Fcinfo = fcinfo;
    let ids: &Ids = partition_state(&mut win, |win| {
        let n = win.partition_row_count()?;
        let mut geoms = Vec::new();
        let mut null = Vec::new();
        for i in 0..n {
            let b = row_bytes(f, win, i)?;
            null.push(b.is_none());
            geoms.push(geos_of(b.as_deref())?);
        }
        let mut uf = UnionFind::new(geoms.len());
        if !union_intersecting_pairs(&geoms, &mut uf)? {
            return pgerr("Error during clustering");
        }
        let ids = uf.collapsed_ids(None);
        Ok((0..geoms.len()).map(|i| (!null[i]).then_some(ids[i])).collect())
    })?;
    let id = ids[row];
    ret_id(fcinfo, id)
}
gfn!(fc_intersecting, intersecting_fc);

// ---------------------------------------------------------------------------
// K-means
// ---------------------------------------------------------------------------

/// El punto que representa a `g` en `lwgeom_cluster_kmeans`; `None`: no agrupable.
fn kmeans_point(bytes: &[u8], g: &Geom) -> PgResult<Option<Pt>> {
    if g.is_empty() {
        return Ok(None);
    }
    let mut out = Pt { m: 1.0, ..Pt::default() };
    if let (POINTTYPE, Body::Pts(pa)) = (g.typ, &g.body) {
        let p = pa.point(0);
        out.x = p[0];
        out.y = p[1];
        if g.z {
            out.z = p[2];
        }
        if g.m {
            out.m = p[2 + g.z as usize];
            if out.m <= 0.0 {
                return pgerr("lwgeom_cluster_kmeans has an input point geometry with weight in M less or equal to 0");
            }
        }
    } else if !g.z {
        let c = super::ops::lw_centroid_like(g, true).map_err(lwe)?;
        match &c.body {
            Body::Pts(pa) if !c.is_empty() => {
                out.x = pa.point(0)[0];
                out.y = pa.point(0)[1];
            }
            _ => return Ok(None),
        }
    } else {
        // `lwgeom_get_bbox`: la caja float guardada o la calculada
        let stored = gser::read_float_box(bytes).map_err(lwe)?;
        let b = match stored {
            Some(f) if f.len() >= 6 => [f[0] as f64, f[1] as f64, f[2] as f64, f[3] as f64, f[4] as f64, f[5] as f64],
            _ => match mem_gbox(None, g) {
                Some(b) => [b.xmin, b.xmax, b.ymin, b.ymax, b.zmin, b.zmax],
                None => return Ok(None),
            },
        };
        out.x = (b[1] + b[0]) / 2.0;
        out.y = (b[3] + b[2]) / 2.0;
        out.z = (b[5] + b[4]) / 2.0;
    }
    Ok(Some(out))
}

/// `lwgeom_cluster_kmeans`: -1 para NULL y vacías.
fn cluster_kmeans(inputs: &[Option<Vec<u8>>], mut k: usize, max_radius: f64) -> PgResult<Vec<i32>> {
    let n = inputs.len();
    let mut out = vec![-1; n];
    let mut objs = Vec::new();
    let mut at = Vec::new();
    for (i, b) in inputs.iter().enumerate() {
        postgres_seams::check_for_interrupts::call()?;
        let Some(b) = b else { continue };
        let g = gser::deserialize(b).map_err(lwe)?;
        if let Some(p) = kmeans_point(b, &g)? {
            objs.push(p);
            at.push(i);
        }
    }
    if objs.len() < k {
        notice(format!(
            "lwgeom_cluster_kmeans: number of non-empty geometries ({}) is less than the number of clusters ({}) requested, not all clusters will get data",
            objs.len(),
            k
        ));
        k = objs.len();
    }
    if !objs.is_empty() {
        let mut clusters = vec![0; objs.len()];
        let mut centers = vec![Pt::default(); n];
        let mut radii = vec![0.0; n];
        let mut notices = Vec::new();
        let r = kmeans::run(&objs, &mut clusters, &mut centers, &mut radii, k, max_radius, &mut notices);
        notices.into_iter().for_each(notice);
        r?;
        for (&i, &c) in at.iter().zip(&clusters) {
            out[i] = c as i32;
        }
    }
    Ok(out)
}

fn notice(msg: String) {
    let _ = elog::ereport(types_error::NOTICE).errmsg(msg).finish(crate::loc("lwgeom_cluster_kmeans"));
}

fn kmeans_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let mut win = window(fcinfo)?;
    let row = win.current_position() as usize;
    let f: &Fcinfo = fcinfo;
    let ids: &Option<Vec<i32>> = partition_state(&mut win, |win| {
        let n = win.partition_row_count()?;
        let kd = win.arg_current(1)?;
        let k = if kd.isnull { 0 } else { kd.value.as_i32() };
        if k <= 0 || n <= 0 {
            return Ok(None);
        }
        let r = win.arg_current(2)?;
        let max_radius = if r.isnull { 0.0 } else { f64::from_bits(r.value.as_u64()) };
        let max_radius = if max_radius < 0.0 { 0.0 } else { max_radius };
        if n < k as i64 {
            return pgerr(format!("K ({k}) must be smaller than the number of rows in the group ({n})"));
        }
        let mut inputs = Vec::new();
        for i in 0..n {
            inputs.push(row_bytes(f, win, i)?);
        }
        cluster_kmeans(&inputs, k as usize, max_radius).map(Some)
    })?;
    let id = ids.as_ref().map(|v| v[row]);
    ret_id(fcinfo, id)
}
gfn!(fc_kmeans, kmeans_fc);

// ---------------------------------------------------------------------------
// Coberturas
// ---------------------------------------------------------------------------

#[derive(Clone, Copy, PartialEq)]
enum Mode {
    Simplify,
    IsValid,
    Clean,
}

/// El resultado de la partición y, por fila, su posición en él (`None`: no entró).
struct Coverage {
    geom: Geom,
    index: Vec<Option<usize>>,
}

const MERGE_STRATEGIES: [&[u8]; 4] = [b"MERGE_LONGEST_BORDER", b"MERGE_MAX_AREA", b"MERGE_MIN_AREA", b"MERGE_MIN_INDEX"];

/// Argumento `float8`; NULL vale `default`.
fn float_arg(win: &mut Win<'_>, i: usize, default: f64) -> PgResult<f64> {
    let d = win.arg_current(i)?;
    Ok(if d.isnull { default } else { f64::from_bits(d.value.as_u64()) })
}

/// `coverage_read_partition_into_collection`: polígonos no vacíos, en orden.
fn coverage_input(fcinfo: &Fcinfo, win: &mut Win<'_>) -> PgResult<(G, Vec<Option<usize>>)> {
    let n = win.partition_row_count()?;
    let mut index = Vec::new();
    let mut geoms = Vec::new();
    for i in 0..n {
        let mut at = None;
        if let Some(b) = row_bytes(fcinfo, win, i)? {
            let t = gser::get_type(&b).map_err(lwe)? as u8;
            if !gser::is_empty(&b).map_err(lwe)? && (t == POLYGONTYPE || t == MULTIPOLYGONTYPE) {
                match postgis2geos(&b)? {
                    Some(g) => {
                        at = Some(geoms.len());
                        geoms.push(g);
                    }
                    None => check_interrupt()?,
                }
            }
        }
        index.push(at);
    }
    let mut raw: Vec<*mut ffi::Geometry> = geoms.into_iter().map(|g| g.into_raw()).collect();
    // SAFETY: la colección toma posesión de los miembros.
    let col = unsafe {
        ffi::GEOSGeom_createCollection_r(handle(), ffi::GEOS_GEOMETRYCOLLECTION, raw.as_mut_ptr(), raw.len() as u32)
    };
    match G::from_raw(col) {
        Some(c) => Ok((c, index)),
        None => {
            handle_geos_error("Failed to create collection")?;
            pgerr("Failed to create collection")
        }
    }
}

/// `coverage_window_calculation`, la parte de la primera llamada. `None`: interrumpida.
fn coverage_compute(fcinfo: &Fcinfo, win: &mut Win<'_>, mode: Mode) -> PgResult<Option<Coverage>> {
    let (input, index) = coverage_input(fcinfo, win)?;
    let h = handle();
    let output = match mode {
        Mode::Simplify => {
            let tol = float_arg(win, 1, 0.0)?;
            let d = win.arg_current(2)?;
            // C lee el bool como float8: cualquier bit puesto es verdadero.
            let boundary = d.isnull || d.value.as_u64() != 0;
            // SAFETY: entrada viva.
            unsafe { ffi::GEOSCoverageSimplifyVW_r(h, input.ptr(), tol, (!boundary) as i32) }
        }
        Mode::IsValid => {
            let tol = float_arg(win, 1, 0.0)?;
            let mut invalid = std::ptr::null_mut();
            // SAFETY: entrada viva; `invalid` recibe una geometría propia.
            unsafe { ffi::GEOSCoverageIsValid_r(h, input.ptr(), tol, &mut invalid) };
            invalid
        }
        Mode::Clean => {
            let gap = float_arg(win, 1, 0.0)?;
            let snap = float_arg(win, 2, 0.0)?;
            let d = win.arg_current(3)?;
            let strategy = if d.isnull {
                Some(0)
            } else {
                let name = datum_bytes(fcinfo, d.value)?;
                let name = name.split(|&c| c == 0).next().unwrap_or_default();
                MERGE_STRATEGIES.iter().position(|s| s.eq_ignore_ascii_case(name))
            };
            match strategy {
                Some(s) => match clean(&input, gap, snap, s as i32) {
                    Some(p) => p,
                    None => return handle_geos_error("Invalid OverlapMergeStrategy").map(|_| None),
                },
                None => return handle_geos_error("Invalid OverlapMergeStrategy").map(|_| None),
            }
        }
    };
    drop(input);
    let Some(output) = G::from_raw(output) else {
        return handle_geos_error("Failed to process collection").map(|_| None);
    };
    let z = unsafe { ffi::GEOSHasZ_r(h, output.ptr()) } == 1;
    let geom = geos_to_lwgeom(output.ptr(), z).map_err(lwe)?;
    Ok(Some(Coverage { geom, index }))
}

/// `GEOSCoverageCleanWithParams`; `None`: GEOS no admite la estrategia.
fn clean(input: &G, gap: f64, snap: f64, strategy: i32) -> Option<*mut ffi::Geometry> {
    let h = handle();
    // SAFETY: parámetros propios, destruidos antes de salir; entrada viva.
    unsafe {
        let params = ffi::GEOSCoverageCleanParams_create_r(h);
        ffi::GEOSCoverageCleanParams_setGapMaximumWidth_r(h, params, gap);
        ffi::GEOSCoverageCleanParams_setSnappingDistance_r(h, params, snap);
        let ok = ffi::GEOSCoverageCleanParams_setOverlapMergeStrategy_r(h, params, strategy);
        let out = (ok != 0).then(|| ffi::GEOSCoverageCleanWithParams_r(h, input.ptr(), params));
        ffi::GEOSCoverageCleanParams_destroy_r(h, params);
        out
    }
}

fn coverage(fcinfo: &mut Fcinfo, mode: Mode) -> PgResult<Datum> {
    let mut win = window(fcinfo)?;
    let row = win.current_position() as usize;
    let f: &Fcinfo = fcinfo;
    let state: &Option<Coverage> = partition_state(&mut win, |win| coverage_compute(f, win, mode))?;
    let sub = state.as_ref().and_then(|c| {
        let i = c.index[row]?;
        match &c.geom.body {
            Body::Coll(subs) => subs.get(i),
            _ => None,
        }
    });
    match sub {
        Some(g) if !(mode == Mode::IsValid && g.is_empty()) => ret_geom(fcinfo, g),
        _ => Ok(ret_null(fcinfo)),
    }
}

fn simplify_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    coverage(fcinfo, Mode::Simplify)
}
gfn!(fc_simplify, simplify_fc);

fn invalid_edges_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    coverage(fcinfo, Mode::IsValid)
}
gfn!(fc_invalid_edges, invalid_edges_fc);

fn clean_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    coverage(fcinfo, Mode::Clean)
}
gfn!(fc_clean, clean_fc);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "ST_ClusterDBSCAN" => fc_dbscan,
        "ST_ClusterWithinWin" => fc_within,
        "ST_ClusterIntersectingWin" => fc_intersecting,
        "ST_ClusterKMeans" => fc_kmeans,
        "ST_CoverageSimplify" => fc_simplify,
        "ST_CoverageInvalidEdges" => fc_invalid_edges,
        "ST_CoverageClean" => fc_clean,
        _ => return None,
    })
}
