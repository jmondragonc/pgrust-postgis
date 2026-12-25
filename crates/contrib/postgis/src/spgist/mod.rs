//! Clases de operadores SP-GiST de PostGIS: quad-tree de `box2df` en 4D
//! (`gserialized_spgist_2d.c`), oct-tree de `box3d` en 6D (`_3d.c`) y de
//! `gidx` en 2N dimensiones (`_nd.c`).

mod d2;
mod d3;
mod nd;

use datum::Datum;
use mcx::Mcx;
use types_error::PgResult;
use types_fmgr::{FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};
use types_scan::scankey::ScanKeyData;
use types_spgist::spgConfigOut;
use types_spgist::state::{
    spgChooseIn, spgChooseOut, spgInnerConsistentIn, spgInnerConsistentOut, spgLeafConsistentIn,
    spgLeafConsistentOut, spgPickSplitIn, spgPickSplitOut,
};

const VOIDOID: types_core::Oid = 2278;

pub fn lookup(name: &str) -> Option<PGFunction> {
    d2::lookup(name).or_else(|| d3::lookup(name)).or_else(|| nd::lookup(name))
}

/// `config`: prefijo y hoja del tipo de caja `boxtype` del esquema de la función.
fn config(f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo, boxtype: &str) -> PgResult<Datum> {
    let fn_oid = f.map(|f| f.fn_oid).unwrap_or_default();
    let nsp = lsyscache::get_func_namespace(fn_oid)?;
    let oid = syscache_seams::lookup_pg_type_oid_by_name::call(boxtype, nsp)?;
    // SAFETY: protocolo SP-GiST: el argumento 1 es el `spgConfigOut *` vivo.
    let cfg = unsafe { &mut *(fcinfo.arg(1).as_usize() as *mut spgConfigOut) };
    cfg.prefixType = oid;
    cfg.labelType = VOIDOID;
    cfg.leafType = oid;
    cfg.canReturnData = false;
    cfg.longValuesOK = false;
    Ok(Datum::null())
}

// SAFETY (todas): protocolo SP-GiST: los argumentos 0 y 1 son los punteros a las
// estructuras de entrada y salida de la función de soporte, vivas en la llamada.
unsafe fn choose_args<'a>(fcinfo: &Fcinfo) -> (&'a spgChooseIn, &'a mut spgChooseOut) {
    unsafe {
        (
            &*(fcinfo.arg(0).as_usize() as *const spgChooseIn),
            &mut *(fcinfo.arg(1).as_usize() as *mut spgChooseOut),
        )
    }
}
unsafe fn split_args<'a>(fcinfo: &Fcinfo) -> (&'a spgPickSplitIn, &'a mut spgPickSplitOut) {
    unsafe {
        (
            &*(fcinfo.arg(0).as_usize() as *const spgPickSplitIn),
            &mut *(fcinfo.arg(1).as_usize() as *mut spgPickSplitOut),
        )
    }
}
unsafe fn inner_args<'a>(
    fcinfo: &Fcinfo,
) -> (&'a spgInnerConsistentIn<'a>, &'a mut spgInnerConsistentOut) {
    unsafe {
        (
            &*(fcinfo.arg(0).as_usize() as *const spgInnerConsistentIn<'a>),
            &mut *(fcinfo.arg(1).as_usize() as *mut spgInnerConsistentOut),
        )
    }
}
unsafe fn leaf_args<'a>(fcinfo: &Fcinfo) -> (&'a spgLeafConsistentIn, &'a mut spgLeafConsistentOut) {
    unsafe {
        (
            &*(fcinfo.arg(0).as_usize() as *const spgLeafConsistentIn),
            &mut *(fcinfo.arg(1).as_usize() as *mut spgLeafConsistentOut),
        )
    }
}

fn scankeys<'a>(p: *const ScanKeyData, n: i32) -> &'a [ScanKeyData] {
    if n <= 0 {
        return &[];
    }
    // SAFETY: protocolo: `nkeys` claves de búsqueda.
    unsafe { core::slice::from_raw_parts(p, n as usize) }
}

fn datums<'a>(input: &spgPickSplitIn) -> &'a [Datum] {
    // SAFETY: protocolo: `nTuples` datums.
    unsafe { core::slice::from_raw_parts(input.datums, input.nTuples.max(0) as usize) }
}

/// Copia `v` a `mcx` (C: palloc) y devuelve su puntero.
fn leak<T: Copy>(mcx: Mcx<'_>, v: &[T]) -> PgResult<*mut T> {
    let mut out: mcx::PgVec<'_, T> = mcx::vec_with_capacity_in(mcx, v.len())?;
    for x in v {
        out.push(*x);
    }
    let p = out.as_mut_ptr();
    core::mem::forget(out);
    Ok(p)
}

/// `choose`: baja al nodo `node`; con `allTheSame` lo decide el núcleo.
fn set_match_node(out: &mut spgChooseOut, node: i32, leaf: Datum) {
    *out = spgChooseOut::MatchNode { nodeN: node, levelAdd: 0, restDatum: leaf };
}

fn set_split(
    out: &mut spgPickSplitOut,
    mcx: Mcx<'_>,
    prefix: Datum,
    n_nodes: i32,
    map: &[i32],
    leaves: &[Datum],
) -> PgResult<()> {
    out.hasPrefix = true;
    out.prefixDatum = prefix;
    out.nNodes = n_nodes;
    out.nodeLabels = core::ptr::null();
    out.mapTuplesToNodes = leak(mcx, map)?;
    out.leafTupleDatums = leak(mcx, leaves)?;
    Ok(())
}

/// Nodo interno `allTheSame`: se visitan todos.
fn visit_all(mcx: Mcx<'_>, n: i32, out: &mut spgInnerConsistentOut) -> PgResult<()> {
    let nodes: Vec<i32> = (0..n).collect();
    out.nNodes = n;
    out.nodeNumbers = leak(mcx, &nodes)?;
    Ok(())
}

fn set_visited(
    mcx: Mcx<'_>,
    out: &mut spgInnerConsistentOut,
    nodes: &[i32],
    traversal: &[usize],
) -> PgResult<()> {
    out.nNodes = nodes.len() as i32;
    out.nodeNumbers = leak(mcx, nodes)?;
    out.traversalValues = leak(mcx, traversal)?;
    Ok(())
}

fn set_leaf(input: &spgLeafConsistentIn, out: &mut spgLeafConsistentOut, flag: bool) -> Datum {
    out.recheck = false;
    out.leafValue = input.leafDatum;
    Datum::from_bool(flag)
}

/// `compareDoubles` / `compareFloats`.
fn compare<T: PartialOrd>(a: &T, b: &T) -> i32 {
    if a == b {
        0
    } else if a > b {
        1
    } else {
        -1
    }
}

fn unrecognized_strategy(strategy: u16) -> Box<types_error::PgError> {
    crate::gist::elog_error(format!("unrecognized strategy: {strategy}"))
}
