//! Operaciones GEOS sobre conjuntos de geometrías: ST_Polygonize,
//! ST_ClusterIntersecting, ST_ClusterWithin y ST_CoverageUnion (funciones y
//! agregados), además de ST_Subdivide y ST_GeneratePoints
//! (`lwgeom_geos.c`, `lwgeom_accum.c`, `lwgeom_geos_cluster.c`, `lwunionfind.c`).

use std::cell::Cell;
use std::ffi::c_void;

use datum::Datum;
use types_error::PgResult;
use types_fmgr::{byref_result, FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};

use super::predicates::{handle_geos_error, postgis2geos};
use super::rest::{check_interrupt, fail, pgerr};
use super::{errmsg, ffi, geos_to_lwgeom, gfn, handle, lwgeom_to_geos, G};
use crate::lw::*;
use crate::{acc, acc_fc, arg_bytes, gser, lwe, ret_geom, ret_null, ret_varlena};

type Items = [Option<Vec<u8>>];

// ---------------------------------------------------------------------------
// Arreglos
// ---------------------------------------------------------------------------

/// SRID común de los elementos no nulos (`gserialized_error_if_srid_mismatch_reference`).
fn check_srid(b: &[u8], srid: &mut Option<i32>, func: &str) -> PgResult<()> {
    let s = gser::get_srid_from_bytes(b);
    match *srid {
        None => *srid = Some(s),
        Some(r) if r != s => {
            let t = gser::get_type(b).map_err(lwe)? as u8;
            return pgerr(format!("{}: Operation on mixed SRID geometries {} {} != {}", func, lwtype_name(t), s, r));
        }
        _ => {}
    }
    Ok(())
}

struct GeosArray {
    geoms: Vec<G>,
    srid: i32,
    is3d: bool,
}

/// `ARRAY2GEOS`: los no nulos; las geometrías se liberan solas ante un error.
fn array2geos(items: &Items) -> PgResult<GeosArray> {
    let mut srid = None;
    let mut is3d = false;
    let mut geoms = Vec::new();
    for b in items.iter().flatten() {
        is3d = is3d || gser::header(b).map_err(lwe)?.z();
        let g = match postgis2geos(b)? {
            Some(g) => g,
            None => {
                check_interrupt()?;
                return pgerr("Geometry could not be converted to GEOS");
            }
        };
        check_srid(b, &mut srid, "ARRAY2GEOS")?;
        geoms.push(g);
    }
    Ok(GeosArray { geoms, srid: srid.unwrap_or(SRID_UNKNOWN), is3d })
}

fn not_null(items: &Items) -> usize {
    items.iter().flatten().count()
}

/// Imagen de `geometry[]` con las geometrías dadas (cargas útiles).
fn ret_geom_array(fcinfo: &Fcinfo, elemtype: types_core::Oid, geoms: &[Vec<u8>]) -> PgResult<Datum> {
    let mcx = fcinfo.result_mcx();
    let mut elems = Vec::with_capacity(geoms.len());
    for g in geoms {
        elems.push(ret_varlena(fcinfo, g)?);
    }
    let dims = [elems.len() as i32];
    let img = arrayfuncs::construct::construct_md_array(mcx, &elems, None, 1, &dims, &[1], elemtype, -1, false, b'd')?;
    byref_result(mcx, &img)
}

/// Tipo de elemento del `geometry[]` que devuelve un `finalfn`.
fn result_elemtype(flinfo: Option<&mut FmgrInfo>) -> PgResult<types_core::Oid> {
    let flinfo = match flinfo {
        Some(f) => f,
        None => return pgerr("could not determine result type"),
    };
    lsyscache::typ::get_element_type(::funcapi::get_fn_expr_rettype(flinfo))
}

fn array_arg(fcinfo: &Fcinfo) -> PgResult<(Vec<Option<Vec<u8>>>, types_core::Oid)> {
    let image = acc_fc::arg_array_image(fcinfo, 0)?;
    let elemtype = arrayfuncs::foundation::arr_elemtype(&image);
    let items = if acc_fc::array_ndim_items(&image) == 0 { Vec::new() } else { acc_fc::geom_array_elems(&image)? };
    Ok((items, elemtype))
}

// ---------------------------------------------------------------------------
// Polygonize
// ---------------------------------------------------------------------------

fn polygonize(fcinfo: &mut Fcinfo, items: &Items) -> PgResult<Datum> {
    if not_null(items) == 0 {
        return Ok(ret_null(fcinfo));
    }
    let a = array2geos(items)?;
    let raw: Vec<*const ffi::Geometry> = a.geoms.iter().map(|g| g.ptr()).collect();
    let r = unsafe { ffi::GEOSPolygonize_r(handle(), raw.as_ptr(), raw.len() as u32) };
    drop(a.geoms);
    let g = match G::from_raw(r) {
        Some(g) => g,
        None => {
            check_interrupt()?;
            return Ok(ret_null(fcinfo));
        }
    };
    g.set_srid(a.srid);
    let out = geos_to_lwgeom(g.ptr(), a.is3d).map_err(lwe)?;
    ret_geom(fcinfo, &out)
}

fn polygonize_garray_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let (items, _) = array_arg(fcinfo)?;
    polygonize(fcinfo, &items)
}
gfn!(fc_polygonize_garray, polygonize_garray_fc);

// ---------------------------------------------------------------------------
// Union-find (`lwunionfind.c`)
// ---------------------------------------------------------------------------

pub(super) struct UnionFind {
    clusters: Vec<usize>,
    sizes: Vec<usize>,
}

impl UnionFind {
    pub(super) fn new(n: usize) -> UnionFind {
        UnionFind { clusters: (0..n).collect(), sizes: vec![1; n] }
    }
    pub(super) fn find(&mut self, mut i: usize) -> usize {
        let base = i;
        while self.clusters[i] != i {
            i = self.clusters[i];
        }
        let mut j = base;
        while self.clusters[j] != i {
            let next = self.clusters[j];
            self.clusters[j] = i;
            j = next;
        }
        i
    }
    fn union(&mut self, i: usize, j: usize) {
        let a = self.find(i);
        let b = self.find(j);
        if a == b {
            return;
        }
        if self.sizes[a] < self.sizes[b] || (self.sizes[a] == self.sizes[b] && a > b) {
            self.clusters[a] = self.clusters[b];
            self.sizes[b] += self.sizes[a];
            self.sizes[a] = 0;
        } else {
            self.clusters[b] = self.clusters[a];
            self.sizes[a] += self.sizes[b];
            self.sizes[b] = 0;
        }
    }
    /// Grupos en orden de raíz; dentro de cada uno, por índice.
    /// `UF_get_collapsed_cluster_ids`: ids 0.. en orden de raíz; los que no están en un grupo (`is_in`) no cuentan.
    pub(super) fn collapsed_ids(&mut self, is_in: Option<&[bool]>) -> Vec<i32> {
        let mut ids = vec![0i32; self.clusters.len()];
        let (mut current, mut last) = (0, None);
        for group in self.groups() {
            for j in group {
                if is_in.is_some_and(|v| !v[j]) {
                    continue;
                }
                let root = self.find(j);
                if last.is_some_and(|l| l != root) {
                    current += 1;
                }
                ids[j] = current;
                last = Some(root);
            }
        }
        ids
    }
    fn groups(&mut self) -> Vec<Vec<usize>> {
        let n = self.clusters.len();
        let mut order: Vec<(usize, usize)> = (0..n).map(|i| (self.find(i), i)).collect();
        order.sort_unstable();
        let mut out: Vec<Vec<usize>> = Vec::new();
        let mut last = usize::MAX;
        for (root, i) in order {
            if root != last {
                out.push(Vec::new());
                last = root;
            }
            out.last_mut().expect("grupo abierto").push(i);
        }
        out
    }
}

// ---------------------------------------------------------------------------
// STRtree
// ---------------------------------------------------------------------------

const STRTREE_NODE_CAPACITY: usize = 10;

struct Tree(*mut ffi::STRtree);

impl Drop for Tree {
    fn drop(&mut self) {
        // SAFETY: árbol propio de este hilo.
        unsafe { ffi::GEOSSTRtree_destroy_r(handle(), self.0) };
    }
}

unsafe extern "C" fn accumulate(item: *mut c_void, userdata: *mut c_void) {
    let found = &mut *(userdata as *mut Vec<usize>);
    found.push(item as usize - 1);
}

impl Tree {
    fn new<'a>(geoms: impl Iterator<Item = &'a G>) -> PgResult<Tree> {
        let h = handle();
        let t = unsafe { ffi::GEOSSTRtree_create_r(h, STRTREE_NODE_CAPACITY) };
        if t.is_null() {
            return pgerr("could not create STRtree");
        }
        for (i, g) in geoms.enumerate() {
            unsafe { ffi::GEOSSTRtree_insert_r(h, t, g.ptr(), (i + 1) as *mut c_void) };
        }
        Ok(Tree(t))
    }
    fn query(&self, g: &G, found: &mut Vec<usize>) {
        found.clear();
        // SAFETY: `found` vive durante la consulta.
        unsafe {
            ffi::GEOSSTRtree_query_r(handle(), self.0, g.ptr(), accumulate, found as *mut Vec<usize> as *mut c_void)
        };
    }
}

struct Prep(*const ffi::Prepared);

impl Drop for Prep {
    fn drop(&mut self) {
        // SAFETY: preparada propia.
        unsafe { ffi::GEOSPreparedGeom_destroy_r(handle(), self.0) };
    }
}

fn prepare(g: &G) -> PgResult<Prep> {
    let p = unsafe { ffi::GEOSPrepare_r(handle(), g.ptr()) };
    if p.is_null() {
        return fail("GEOSPrepare");
    }
    Ok(Prep(p))
}

// ---------------------------------------------------------------------------
// ST_ClusterIntersecting
// ---------------------------------------------------------------------------

pub(super) fn union_intersecting_pairs(geoms: &[G], uf: &mut UnionFind) -> PgResult<bool> {
    if geoms.len() <= 1 {
        return Ok(true);
    }
    let h = handle();
    let tree = Tree::new(geoms.iter())?;
    let mut found = Vec::new();
    for p in 0..geoms.len() {
        postgres_seams::check_for_interrupts::call()?;
        if unsafe { ffi::GEOSisEmpty_r(h, geoms[p].ptr()) } != 0 {
            continue;
        }
        tree.query(&geoms[p], &mut found);
        let mut prep: Option<Prep> = None;
        for &q in &found {
            if p == q || uf.find(p) == uf.find(q) {
                continue;
            }
            let ty = unsafe { ffi::GEOSGeomTypeId_r(h, geoms[p].ptr()) };
            let r = if ty != ffi::GEOS_POINT && ty != ffi::GEOS_MULTIPOINT {
                if prep.is_none() {
                    prep = Some(prepare(&geoms[p])?);
                }
                let pr = prep.as_ref().expect("preparada").0;
                unsafe { ffi::GEOSPreparedIntersects_r(h, pr, geoms[q].ptr()) }
            } else {
                unsafe { ffi::GEOSIntersects_r(h, geoms[p].ptr(), geoms[q].ptr()) }
            };
            if r as u8 > 1 {
                check_interrupt()?;
                return Ok(false);
            } else if r != 0 {
                uf.union(p, q);
            }
        }
    }
    Ok(true)
}

fn cluster_intersecting(fcinfo: &mut Fcinfo, items: &Items, elemtype: types_core::Oid) -> PgResult<Datum> {
    if not_null(items) == 0 {
        return Ok(ret_null(fcinfo));
    }
    let a = array2geos(items)?;
    let mut uf = UnionFind::new(a.geoms.len());
    if !union_intersecting_pairs(&a.geoms, &mut uf)? {
        return pgerr("clusterintersecting: Error performing clustering");
    }
    let h = handle();
    let mut slots: Vec<Option<G>> = a.geoms.into_iter().map(Some).collect();
    let mut out = Vec::new();
    for group in uf.groups() {
        let members: Vec<G> = group.iter().map(|&i| slots[i].take().expect("un solo grupo")).collect();
        let srid = unsafe { ffi::GEOSGetSRID_r(h, members[0].ptr()) };
        let mut raw: Vec<*mut ffi::Geometry> = members.into_iter().map(|g| g.into_raw()).collect();
        // La colección toma posesión de los miembros.
        let col = unsafe {
            ffi::GEOSGeom_createCollection_r(h, ffi::GEOS_GEOMETRYCOLLECTION, raw.as_mut_ptr(), raw.len() as u32)
        };
        let col = match G::from_raw(col) {
            Some(c) => c,
            None => return fail("GEOSGeom_createCollection"),
        };
        col.set_srid(srid);
        let g = geos_to_lwgeom(col.ptr(), a.is3d).map_err(lwe)?;
        out.push(gser::serialize(&g).map_err(lwe)?);
    }
    ret_geom_array(fcinfo, elemtype, &out)
}

fn clusterintersecting_garray_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let (items, elemtype) = array_arg(fcinfo)?;
    cluster_intersecting(fcinfo, &items, elemtype)
}
gfn!(fc_clusterintersecting_garray, clusterintersecting_garray_fc);

// ---------------------------------------------------------------------------
// ST_ClusterWithin (`union_dbscan_minpoints_1`)
// ---------------------------------------------------------------------------

/// Caja que `lwgeom_get_bbox` vería: la guardada o la calculada.
pub(crate) fn mem_gbox(bytes: Option<&[u8]>, g: &Geom) -> Option<GBox> {
    if let Some(b) = bytes {
        if gser::header(b).map(|h| h.has_bbox()).unwrap_or(false) {
            if let Ok(Some(f)) = gser::read_float_box(b) {
                return Some(GBox {
                    xmin: f[0] as f64,
                    xmax: f[1] as f64,
                    ymin: f[2] as f64,
                    ymax: f[3] as f64,
                    ..Default::default()
                });
            }
        }
    }
    crate::lw::calc_gbox(g)
}

fn point_xy(g: &Geom) -> (f64, f64) {
    match &g.body {
        Body::Pts(pa) => (pa.point(0)[0], pa.point(0)[1]),
        _ => (0.0, 0.0),
    }
}

fn segment(x1: f64, y1: f64, x2: f64, y2: f64) -> PgResult<G> {
    let line = acc::line_from_pa(SRID_UNKNOWN, PtArray { z: false, m: false, pts: vec![x1, y1, x2, y2] });
    match lwgeom_to_geos(&line, false).map_err(lwe)? {
        Some(g) => Ok(g),
        None => fail("make_geos_segment"),
    }
}

/// `geos_envelope_surrogate`.
fn envelope_surrogate(bytes: &[u8], g: &Geom) -> PgResult<G> {
    let h = handle();
    let p = if g.is_empty() {
        unsafe { ffi::GEOSGeom_createEmptyPolygon_r(h) }
    } else if g.typ == POINTTYPE {
        let (x, y) = point_xy(g);
        unsafe { ffi::GEOSGeom_createPointFromXY_r(h, x, y) }
    } else {
        let b = mem_gbox(Some(bytes), g).unwrap_or_default();
        return segment(b.xmin, b.ymin, b.xmax, b.ymax);
    };
    match G::from_raw(p) {
        Some(g) => Ok(g),
        None => fail("geos_envelope_surrogate"),
    }
}

/// Árbol de `geos_envelope_surrogate` de las entradas (con la geometría GEOS que lo sostiene).
struct DbscanTree {
    tree: Tree,
    _envelopes: Vec<G>,
}

impl DbscanTree {
    fn new(inputs: &[(Vec<u8>, Geom)]) -> PgResult<DbscanTree> {
        let mut envelopes = Vec::with_capacity(inputs.len());
        for (b, g) in inputs {
            postgres_seams::check_for_interrupts::call()?;
            envelopes.push(envelope_surrogate(b, g)?);
        }
        let tree = Tree::new(envelopes.iter())?;
        Ok(DbscanTree { tree, _envelopes: envelopes })
    }

    /// `dbscan_update_context`: las entradas cuya caja toca la de `p` ampliada en `eps`.
    fn around(&self, (bytes, g): &(Vec<u8>, Geom), eps: f64, found: &mut Vec<usize>) -> PgResult<()> {
        postgres_seams::check_for_interrupts::call()?;
        let query = if g.typ == POINTTYPE {
            let (x, y) = point_xy(g);
            segment(x - eps, y - eps, x + eps, y + eps)?
        } else {
            let b = mem_gbox(Some(bytes), g).unwrap_or_default();
            segment(b.xmin - eps, b.ymin - eps, b.xmax + eps, b.ymax + eps)?
        };
        self.tree.query(&query, found);
        Ok(())
    }
}

/// Distancia `p`-`q`; `None` es el `FLT_MAX` de error de C.
fn dbscan_distance(a: &Geom, b: &Geom, eps: f64) -> PgResult<Option<f64>> {
    let d = crate::measures::mindistance2d_tolerance(a, b, eps).map_err(lwe)?;
    Ok((d != f32::MAX as f64).then_some(d))
}

/// `union_dbscan_minpoints_1`.
pub(super) fn union_dbscan(inputs: &[(Vec<u8>, Geom)], eps: f64, uf: &mut UnionFind) -> PgResult<bool> {
    if inputs.len() <= 1 {
        return Ok(true);
    }
    let tree = DbscanTree::new(inputs)?;
    let mut found = Vec::new();
    for (p, input) in inputs.iter().enumerate() {
        if input.1.is_empty() {
            continue;
        }
        tree.around(input, eps, &mut found)?;
        for &q in &found {
            if uf.find(p) != uf.find(q) {
                postgres_seams::check_for_interrupts::call()?;
                match dbscan_distance(&input.1, &inputs[q].1, eps)? {
                    None => return Ok(false),
                    Some(d) if d <= eps => uf.union(p, q),
                    Some(_) => {}
                }
            }
        }
    }
    Ok(true)
}

/// `union_if_available`.
fn union_if_available(uf: &mut UnionFind, p: usize, q: usize, core: &[bool], clustered: &mut [bool]) {
    if !clustered[q] {
        uf.union(p, q);
        clustered[q] = true;
    } else if core[q] {
        uf.union(p, q);
    }
}

/// `union_dbscan_general` (minpoints > 1): devuelve qué entradas quedan en un grupo, o `None` si falla la distancia.
pub(super) fn union_dbscan_general(inputs: &[(Vec<u8>, Geom)], eps: f64, min_points: usize, uf: &mut UnionFind) -> PgResult<Option<Vec<bool>>> {
    let n = inputs.len();
    let mut clustered = vec![false; n];
    if n < min_points {
        return Ok(Some(clustered));
    }
    let tree = DbscanTree::new(inputs)?;
    let mut core = vec![false; n];
    let mut neighbors = Vec::new();
    let mut found = Vec::new();
    for (p, input) in inputs.iter().enumerate() {
        if input.1.is_empty() {
            continue;
        }
        tree.around(input, eps, &mut found)?;
        if found.len() < min_points {
            continue;
        }
        neighbors.clear();
        for &q in &found {
            postgres_seams::check_for_interrupts::call()?;
            if neighbors.len() >= min_points && (uf.find(p) == uf.find(q) || (clustered[q] && !core[q])) {
                continue;
            }
            let Some(d) = dbscan_distance(&input.1, &inputs[q].1, eps)? else { return Ok(None) };
            if d > eps {
                continue;
            }
            if neighbors.len() < min_points {
                neighbors.push(q);
                if neighbors.len() == min_points {
                    core[p] = true;
                    clustered[p] = true;
                    for &j in &neighbors {
                        union_if_available(uf, p, j, &core, &mut clustered);
                    }
                }
            } else {
                union_if_available(uf, p, q, &core, &mut clustered);
            }
        }
    }
    Ok(Some(clustered))
}

fn cluster_within(fcinfo: &mut Fcinfo, items: &Items, elemtype: types_core::Oid, tol: f64) -> PgResult<Datum> {
    if tol < 0.0 {
        return pgerr("Tolerance must be a positive number.");
    }
    if not_null(items) == 0 {
        return Ok(ret_null(fcinfo));
    }
    let mut srid = None;
    let mut inputs = Vec::new();
    for b in items.iter().flatten() {
        let g = gser::deserialize(b).map_err(lwe)?;
        check_srid(b, &mut srid, "ARRAY2LWGEOM")?;
        inputs.push((b.clone(), g));
    }
    let mut uf = UnionFind::new(inputs.len());
    if !union_dbscan(&inputs, tol, &mut uf)? {
        return pgerr("cluster_within: Error performing clustering");
    }
    let mut out = Vec::new();
    for group in uf.groups() {
        let members: Vec<Geom> = group.iter().map(|&i| inputs[i].1.clone()).collect();
        let first = &members[0];
        let (srid, z, m) = (first.srid, first.z, first.m);
        crate::acc::check_zm(&members).map_err(lwe)?;
        let col = Geom { typ: COLLECTIONTYPE, srid, z, m, body: Body::Coll(members) };
        out.push(gser::serialize(&col).map_err(lwe)?);
    }
    ret_geom_array(fcinfo, elemtype, &out)
}

fn cluster_within_garray_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let tol = fcinfo.arg_f64(1);
    let (items, elemtype) = array_arg(fcinfo)?;
    cluster_within(fcinfo, &items, elemtype, tol)
}
gfn!(fc_cluster_within_garray, cluster_within_garray_fc);

// ---------------------------------------------------------------------------
// ST_CoverageUnion
// ---------------------------------------------------------------------------

fn coverage_union(fcinfo: &mut Fcinfo, items: &Items) -> PgResult<Datum> {
    if items.is_empty() {
        return Ok(ret_null(fcinfo));
    }
    let h = handle();
    let mut geoms = Vec::new();
    for b in items.iter().flatten() {
        if gser::is_empty(b).map_err(lwe)? {
            continue;
        }
        match postgis2geos(b)? {
            Some(g) => geoms.push(g),
            None => check_interrupt()?,
        }
    }
    if geoms.is_empty() {
        return Ok(ret_null(fcinfo));
    }
    let mut raw: Vec<*mut ffi::Geometry> = geoms.into_iter().map(|g| g.into_raw()).collect();
    let col = unsafe {
        ffi::GEOSGeom_createCollection_r(h, ffi::GEOS_GEOMETRYCOLLECTION, raw.as_mut_ptr(), raw.len() as u32)
    };
    let col = match G::from_raw(col) {
        Some(c) => c,
        None => return handle_geos_error("Geometry could not be converted"),
    };
    let r = unsafe { ffi::GEOSCoverageUnion_r(h, col.ptr()) };
    drop(col);
    let g = match G::from_raw(r) {
        Some(g) => g,
        None => return handle_geos_error("Error computing coverage union"),
    };
    let out = geos_to_lwgeom(g.ptr(), false).map_err(lwe)?;
    ret_geom(fcinfo, &out)
}

fn coverage_union_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let (items, _) = array_arg(fcinfo)?;
    coverage_union(fcinfo, &items)
}
gfn!(fc_coverage_union, coverage_union_fc);

// ---------------------------------------------------------------------------
// Funciones finales de agregado
// ---------------------------------------------------------------------------

/// Elementos acumulados y argumento extra; `None` = estado NULL.
fn agg_items(fcinfo: &Fcinfo) -> Option<(Vec<Option<Vec<u8>>>, f64)> {
    let st = crate::agg::state_arg(fcinfo, 0)?;
    // SAFETY: estado vivo en el contexto del agregado.
    let s = unsafe { &*st };
    Some((s.items(), s.extra()))
}

fn polygonize_final_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    match agg_items(fcinfo) {
        Some((items, _)) => polygonize(fcinfo, &items),
        None => Ok(ret_null(fcinfo)),
    }
}
gfn!(fc_polygonize_final, polygonize_final_fc);

fn coverage_union_final_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    match agg_items(fcinfo) {
        Some((items, _)) => coverage_union(fcinfo, &items),
        None => Ok(ret_null(fcinfo)),
    }
}
gfn!(fc_coverage_union_final, coverage_union_final_fc);

thread_local! {
    static ELEMTYPE: Cell<types_core::Oid> = const { Cell::new(0) };
}

fn clusterintersecting_final_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    match agg_items(fcinfo) {
        Some((items, _)) => cluster_intersecting(fcinfo, &items, ELEMTYPE.get()),
        None => Ok(ret_null(fcinfo)),
    }
}
gfn!(fc_clusterintersecting_final, clusterintersecting_final_fc);

fn clusterwithin_final_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    match agg_items(fcinfo) {
        Some((items, tol)) => {
            // `!p->data[0]`: el Datum de 0.0 (o NULL) es cero.
            if tol.to_bits() == 0 {
                return pgerr("Tolerance not defined");
            }
            cluster_within(fcinfo, &items, ELEMTYPE.get(), tol)
        }
        None => Ok(ret_null(fcinfo)),
    }
}
gfn!(fc_clusterwithin_final, clusterwithin_final_fc);

fn with_elemtype(f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo, imp: PGFunction) -> PgResult<Datum> {
    ELEMTYPE.set(result_elemtype(f)?);
    imp(None, fcinfo)
}

fn clusterintersecting_finalfn(f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    with_elemtype(f, fcinfo, fc_clusterintersecting_final)
}

fn clusterwithin_finalfn(f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    with_elemtype(f, fcinfo, fc_clusterwithin_final)
}

// ---------------------------------------------------------------------------
// ST_Subdivide
// ---------------------------------------------------------------------------

const FP_TOLERANCE: f64 = 1e-12;
const MAXDEPTH: u32 = 50;

/// `fabs(ptarray_signed_area(pa))`.
fn ring_area(pa: &PtArray) -> f64 {
    let n = pa.npoints();
    if n < 3 {
        return 0.0;
    }
    let x0 = pa.point(0)[0];
    let mut sum = 0.0;
    for i in 2..n {
        let x = pa.point(i - 1)[0] - x0;
        sum += x * (pa.point(i - 2)[1] - pa.point(i)[1]);
    }
    (sum / 2.0).abs()
}

fn envelope(srid: i32, x1: f64, y1: f64, x2: f64, y2: f64) -> Geom {
    let ring = PtArray { z: false, m: false, pts: vec![x1, y1, x1, y2, x2, y2, x2, y1, x1, y1] };
    Geom { typ: POLYGONTYPE, srid, z: false, m: false, body: Body::Rings(vec![ring]) }
}

struct Subdivide {
    dimension: i32,
    maxvertices: u32,
    grid: f64,
    out: Vec<Vec<u8>>,
}

impl Subdivide {
    fn push(&mut self, g: &Geom, stored_box: bool) -> PgResult<()> {
        self.out.push(gser::serialize_ex(g, stored_box).map_err(lwe)?);
        Ok(())
    }

    /// `bytes`: imagen original si la geometría es la de entrada (trae caja).
    fn recurse(&mut self, geom: &Geom, bytes: Option<&[u8]>, depth: u32) -> PgResult<()> {
        let stored = bytes.map(|b| gser::header(b).map(|h| h.has_bbox()).unwrap_or(false)).unwrap_or(false);
        let mut clip = match mem_gbox(bytes, geom) {
            Some(b) => b,
            None => return Ok(()),
        };
        if geom.is_empty() {
            return Ok(());
        }
        postgres_seams::check_for_interrupts::call()?;
        let mut width = clip.xmax - clip.xmin;
        let mut height = clip.ymax - clip.ymin;
        if geom.typ == POLYHEDRALSURFACETYPE || geom.typ == TINTYPE {
            return pgerr(format!("lwgeom_subdivide_recursive: unsupported geometry type '{}'", lwtype_name(geom.typ)));
        }
        if width == 0.0 && height == 0.0 {
            if geom.typ == POINTTYPE && self.dimension == 0 {
                self.push(geom, stored)?;
            }
            return Ok(());
        }
        if width == 0.0 {
            clip.xmax += FP_TOLERANCE;
            clip.xmin -= FP_TOLERANCE;
            width = 2.0 * FP_TOLERANCE;
        }
        if height == 0.0 {
            clip.ymax += FP_TOLERANCE;
            clip.ymin -= FP_TOLERANCE;
            height = 2.0 * FP_TOLERANCE;
        }
        if acc::is_collection(geom) && geom.typ != MULTIPOINTTYPE {
            for sub in acc::coll_children(geom) {
                self.recurse(sub, None, depth)?;
            }
            return Ok(());
        }
        if acc::dimension(geom).map_err(lwe)? < self.dimension {
            return Ok(());
        }
        if depth > MAXDEPTH {
            return self.push(geom, stored);
        }
        let nvertices = geom.count_vertices();
        if nvertices == 0 {
            return Ok(());
        }
        if nvertices <= self.maxvertices {
            return self.push(geom, stored);
        }
        let by_x = width > height;
        let center = if by_x { (clip.xmin + clip.xmax) / 2.0 } else { (clip.ymin + clip.ymax) / 2.0 };
        let mut pivot = f64::MAX;
        if let (POLYGONTYPE, Body::Rings(rings)) = (geom.typ, &geom.body) {
            let mut trim = 0;
            let mut best_area = 0.0;
            let mut pivot_eps = f64::MAX;
            if nvertices as usize >= 2 * rings[0].npoints() {
                for (i, r) in rings.iter().enumerate().skip(1) {
                    let a = ring_area(r);
                    if a >= best_area {
                        best_area = a;
                        trim = i;
                    }
                }
            }
            let pa = &rings[trim];
            for i in 0..pa.npoints() {
                let pt = pa.point(i)[if by_x { 0 } else { 1 }];
                let eps = (pt - center).abs();
                if pivot_eps > eps {
                    pivot = pt;
                    pivot_eps = eps;
                }
            }
        }
        let (mut b1, mut b2) = (clip, clip);
        if pivot == f64::MAX {
            pivot = center;
        }
        let neq = |a: f64, b: f64| (a - b).abs() > FP_TOLERANCE;
        if by_x {
            let v = if neq(b1.xmax, pivot) && neq(b1.xmin, pivot) { pivot } else { center };
            b1.xmax = v;
            b2.xmin = v;
        } else {
            let v = if neq(b1.ymax, pivot) && neq(b1.ymin, pivot) { pivot } else { center };
            b1.ymax = v;
            b2.ymin = v;
        }
        for b in [b1, b2] {
            let env = envelope(geom.srid, b.xmin, b.ymin, b.xmax, b.ymax);
            let mut clipped = super::ops::lw_intersection(geom, &env, self.grid).map_err(lwe)?;
            check_interrupt()?;
            acc::simplify_in_place(&mut clipped, 0.0, true).map_err(lwe)?;
            if !clipped.is_empty() {
                self.recurse(&clipped, None, depth + 1)?;
            }
        }
        Ok(())
    }
}

fn subdivide_rows(fcinfo: &Fcinfo) -> PgResult<Vec<Vec<u8>>> {
    let bytes = arg_bytes(fcinfo, 0)?;
    let geom = gser::deserialize(&bytes).map_err(lwe)?;
    let maxvertices = if fcinfo.nargs() > 1 && !fcinfo.argisnull(1) { fcinfo.arg_i32(1) } else { 128 };
    let grid = if fcinfo.nargs() > 2 && !fcinfo.argisnull(2) { fcinfo.arg_f64(2) } else { -1.0 };
    if geom.is_empty() {
        return Ok(Vec::new());
    }
    // `uint32_t maxvertices`: los negativos pasan como números enormes.
    let maxvertices = maxvertices as u32;
    if maxvertices < 5 {
        return pgerr("lwgeom_subdivide_prec: cannot subdivide to fewer than 5 vertices per output");
    }
    let dimension = acc::dimension(&geom).map_err(lwe)?;
    let mut s = Subdivide { dimension, maxvertices, grid, out: Vec::new() };
    s.recurse(&geom, Some(&bytes), 0)?;
    Ok(s.out)
}

fn fc_subdivide(f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    crate::lw::take_notices();
    let flinfo = match f {
        Some(f) => f,
        None => return pgerr("ST_Subdivide: resolved FmgrInfo required"),
    };
    if !flinfo.has_fn_extra() {
        let rows = subdivide_rows(fcinfo)?;
        ::funcapi::init_MultiFuncCall(flinfo, fcinfo)?;
        ::funcapi::per_MultiFuncCall(flinfo).user_fctx = Some(Box::new(rows));
    }
    let item = {
        let fctx = ::funcapi::per_MultiFuncCall(flinfo);
        let idx = fctx.call_cntr as usize;
        let rows = fctx
            .user_fctx
            .as_ref()
            .expect("rows set on first call")
            .downcast_ref::<Vec<Vec<u8>>>()
            .expect("user_fctx is the row list");
        match rows.get(idx) {
            Some(g) => Some(ret_varlena(fcinfo, g)?),
            None => None,
        }
    };
    crate::flush_notices();
    Ok(match item {
        Some(d) => ::funcapi::srf_return_next(flinfo, fcinfo, d),
        None => ::funcapi::srf_return_done(flinfo, fcinfo),
    })
}

// ---------------------------------------------------------------------------
// ST_GeneratePoints (`lwpoly_to_points`, `lwrandom.c`)
// ---------------------------------------------------------------------------

#[derive(Clone, Copy)]
struct Random {
    s1: i32,
    s2: i32,
    set: bool,
}

thread_local! {
    static RANDOM: Cell<Random> = const { Cell::new(Random { s1: 0xabcd, s2: 0x1234, set: false }) };
}

fn random_set_seed(seed: i32) {
    let mut r = RANDOM.get();
    let mut seed = seed;
    if seed == 0 {
        if r.set {
            return;
        }
        let now = std::time::SystemTime::now()
            .duration_since(std::time::UNIX_EPOCH)
            .map(|d| d.as_secs())
            .unwrap_or(0);
        seed = (now as u32).wrapping_add(std::process::id()).wrapping_sub(0xbadd) as i32;
    }
    // Las restas y restos son de C (truncan hacia cero).
    r.s1 = (((seed as i64 + 0xfeed) % 2147483562) + 1) as i32;
    r.s2 = ((((seed as i64 + 0xdefeb) << 5) % 2147483398) + 1) as i32;
    r.set = true;
    RANDOM.set(r);
}

fn random_uniform() -> f64 {
    let mut r = RANDOM.get();
    let k = r.s1 / 53668;
    r.s1 = 40014i32.wrapping_mul(r.s1.wrapping_sub(k * 53668)).wrapping_sub(k.wrapping_mul(12211));
    if r.s1 < 0 {
        r.s1 = r.s1.wrapping_add(2147483563);
    }
    let k = r.s2 / 52774;
    r.s2 = 40692i32.wrapping_mul(r.s2.wrapping_sub(k * 52774)).wrapping_sub(k.wrapping_mul(3791));
    if r.s2 < 0 {
        r.s2 = r.s2.wrapping_add(2147483399);
    }
    let mut z = r.s1.wrapping_sub(r.s2);
    if z < 1 {
        z = z.wrapping_add(2147483562);
    }
    RANDOM.set(r);
    z as f64 / 2147483563.0
}

/// Puntos (x, y) dentro de un polígono. `None` = NULL.
fn poly_to_points(poly: &Geom, bytes: Option<&[u8]>, npoints: u32, seed: i32) -> PgResult<Option<Vec<(f64, f64)>>> {
    const FUNC: &str = "lwpoly_to_points";
    if npoints == 0 || poly.is_empty() {
        return Ok(None);
    }
    let bbox = mem_gbox(bytes, poly).unwrap_or_default();
    let area = crate::measures::area(poly).map_err(lwe)?;
    let bbox_width = bbox.xmax - bbox.xmin;
    let bbox_height = bbox.ymax - bbox.ymin;
    let bbox_area = bbox_width * bbox_height;
    if area == 0.0 || bbox_area == 0.0 {
        return pgerr(format!("{}: zero area input polygon, TBD", FUNC));
    }
    let ratio = bbox_area / area;
    let ratio = if ratio < 10000.0 { ratio } else { 10000.0 };
    let sample_npoints = (npoints as f64 * ratio) as u32;
    let sample_sqrt = (sample_npoints as f64).sqrt().ceil() as u32;
    let (width, height, cell) = if bbox_width > bbox_height {
        let w = sample_sqrt;
        let h = (sample_npoints as f64 / w as f64).ceil() as u32;
        (w, h, bbox_width / w as f64)
    } else {
        let h = sample_sqrt;
        let w = (sample_npoints as f64 / h as f64).ceil() as u32;
        (w, h, bbox_height / h as f64)
    };
    let h = handle();
    let g = match lwgeom_to_geos(poly, false).map_err(lwe)? {
        Some(g) => g,
        None => return pgerr(format!("{}: Geometry could not be converted to GEOS: {}", FUNC, errmsg())),
    };
    let prep = prepare(&g)?;
    // La rejilla de C se reserva entera: se limita como `lwalloc`.
    if (width as u64) * (height as u64) * 16 > 0x3fff_ffff {
        return pgerr(format!("invalid memory alloc request size {}", (width as u64) * (height as u64) * 16));
    }
    let mut cells: Vec<(f64, f64)> = Vec::new();
    for i in 0..width {
        postgres_seams::check_for_interrupts::call()?;
        for j in 0..height {
            let xmin = bbox.xmin + i as f64 * cell;
            let ymin = bbox.ymin + j as f64 * cell;
            let square = envelope_ccw(xmin, ymin, cell)?;
            let r = unsafe { ffi::GEOSPreparedIntersects_r(h, prep.0, square.ptr()) };
            if r == 2 {
                return pgerr(format!("{}: GEOS exception on GEOSPreparedIntersects: {}", FUNC, errmsg()));
            }
            if r == 1 {
                cells.push((xmin, ymin));
            }
        }
    }
    random_set_seed(seed);
    let n = cells.len();
    if n > 1 {
        for i in (1..n).rev() {
            let j = (random_uniform() * (i + 1) as f64) as usize;
            cells.swap(i, j);
        }
    }
    let mut out = Vec::new();
    let mut iterations = 0;
    let mut done = false;
    let mut tested = 0u32;
    while out.len() < npoints as usize {
        iterations += 1;
        for &(cx, cy) in &cells {
            let x = cx + random_uniform() * cell;
            let y = cy + random_uniform() * cell;
            if x >= bbox.xmax || y >= bbox.ymax {
                continue;
            }
            let r = unsafe { ffi::GEOSPreparedIntersectsXY_r(h, prep.0, x, y) };
            if r == 2 {
                return pgerr(format!("{}: GEOS exception on GEOSPreparedIntersects: {}", FUNC, errmsg()));
            }
            if r == 1 {
                out.push((x, y));
                if out.len() == npoints as usize {
                    done = true;
                    break;
                }
            }
            tested = tested.wrapping_add(1);
            if tested % 10000 == 0 {
                postgres_seams::check_for_interrupts::call()?;
            }
        }
        if done || iterations > 100 {
            break;
        }
    }
    Ok(Some(out))
}

/// `lwpoly_to_points_make_cell`.
fn envelope_ccw(xmin: f64, ymin: f64, size: f64) -> PgResult<G> {
    let (x2, y2) = (xmin + size, ymin + size);
    let ring = PtArray { z: false, m: false, pts: vec![xmin, ymin, x2, ymin, x2, y2, xmin, y2, xmin, ymin] };
    let p = Geom { typ: POLYGONTYPE, srid: SRID_UNKNOWN, z: false, m: false, body: Body::Rings(vec![ring]) };
    match lwgeom_to_geos(&p, false).map_err(lwe)? {
        Some(g) => Ok(g),
        None => fail("lwpoly_to_points"),
    }
}

fn generatepoints_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let bytes = arg_bytes(fcinfo, 0)?;
    let npoints = fcinfo.arg_i32(1);
    if npoints < 0 {
        return Ok(ret_null(fcinfo));
    }
    let mut seed = 0;
    if fcinfo.nargs() > 2 && !fcinfo.argisnull(2) {
        seed = fcinfo.arg_i32(2);
        if seed < 1 {
            return pgerr("ST_GeneratePoints: seed must be greater than zero");
        }
    }
    let g = gser::deserialize(&bytes).map_err(lwe)?;
    let npoints = npoints as u32;
    let points = match g.typ {
        POLYGONTYPE => poly_to_points(&g, Some(&bytes), npoints, seed)?,
        MULTIPOLYGONTYPE => {
            if npoints == 0 || g.is_empty() {
                None
            } else {
                let area = crate::measures::area(&g).map_err(lwe)?;
                let mut all: Option<Vec<(f64, f64)>> = None;
                for sub in acc::coll_children(&g) {
                    let sub_area = crate::measures::area(sub).map_err(lwe)?;
                    let n = (npoints as f64 * sub_area / area).round() as i64 as i32;
                    if n > 0 {
                        if let Some(p) = poly_to_points(sub, None, n as u32, seed)? {
                            all.get_or_insert_with(Vec::new).extend(p);
                        }
                    }
                }
                all
            }
        }
        t => return pgerr(format!("lwgeom_to_points: unsupported geometry type '{}'", lwtype_name(t))),
    };
    match points {
        Some(p) => {
            let pts = p.into_iter().map(|(x, y)| Geom::point2d(g.srid, x, y)).collect();
            let mp = Geom { typ: MULTIPOINTTYPE, srid: g.srid, z: false, m: false, body: Body::Coll(pts) };
            ret_geom(fcinfo, &mp)
        }
        None => Ok(ret_null(fcinfo)),
    }
}
gfn!(fc_generatepoints, generatepoints_fc);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "polygonize_garray" => fc_polygonize_garray,
        "clusterintersecting_garray" => fc_clusterintersecting_garray,
        "cluster_within_distance_garray" => fc_cluster_within_garray,
        "ST_CoverageUnion" => fc_coverage_union,
        "pgis_geometry_polygonize_finalfn" => fc_polygonize_final,
        "pgis_geometry_clusterintersecting_finalfn" => clusterintersecting_finalfn,
        "pgis_geometry_clusterwithin_finalfn" => clusterwithin_finalfn,
        "pgis_geometry_coverageunion_finalfn" => fc_coverage_union_final,
        "ST_Subdivide" => fc_subdivide,
        "ST_GeneratePoints" => fc_generatepoints,
        _ => return None,
    })
}
