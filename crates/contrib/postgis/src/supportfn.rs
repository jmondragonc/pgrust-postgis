//! `postgis_index_supportfn` (gserialized_supportfn.c): función de soporte del
//! planificador (`prosupport`) de `ST_Intersects`, `ST_DWithin`, `ST_Contains`...
//!
//! * `SupportRequestIndexCondition`: reescribe `ST_Intersects(g, k)` como la
//!   condición de índice `g && k` (y `ST_DWithin(g, k, r)` como
//!   `g && ST_Expand(k, r)`), marcada como con pérdida: la función se sigue
//!   evaluando como filtro.
//! * `SupportRequestSelectivity`: la selectividad de la función es la del
//!   operador `&&` de geometry (estimador 2D), como en C.
//!
//! El núcleo entrega la petición por fmgr como un puntero a un nodo con la
//! etiqueta primero (ver `types_nodes::supportnodes`).

use datum::Datum;
use mcx::Mcx;
use types_core::Oid;
use types_error::PgResult;
use types_fmgr::{FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};
use types_nodes::primnodes::{CoercionForm, FuncExpr, OpExpr};
use types_nodes::supportnodes::{
    support_request_index_condition_mut, support_request_selectivity_mut, SelectivityTarget,
};
use types_nodes::{Node, NodeList};

use crate::gist::{elog_error, RT_CONTAINED_BY, RT_CONTAINS, RT_OVERLAP, RT_SAME};

const BOOLOID: Oid = 16;
const FLOAT8OID: Oid = 701;
const GIST_AM_OID: Oid = 783;
const SPGIST_AM_OID: Oid = 4000;
const BRIN_AM_OID: Oid = 3580;

/// Posiciones del arreglo `IndexableFunctions` de C.
const INVALID: i16 = 0;

struct IndexableFunction {
    name: &'static str,
    /// Estrategia para geometry.
    geom: i16,
    /// Estrategia para geography (0 = la función no existe para geography).
    geog: i16,
    nargs: usize,
    /// Argumento (1-based) con el radio de "within distance"; 0 si no hay.
    expand_arg: usize,
    dims: u8,
}

const T: i16 = RT_OVERLAP as i16;
const C: i16 = RT_CONTAINS as i16;
const W: i16 = RT_CONTAINED_BY as i16;
const S: i16 = RT_SAME as i16;

#[rustfmt::skip]
const INDEXABLE: &[IndexableFunction] = &[
    IndexableFunction { name: "st_intersects",             geom: T, geog: T,       nargs: 2, expand_arg: 0, dims: 2 },
    IndexableFunction { name: "st_dwithin",                geom: T, geog: T,       nargs: 3, expand_arg: 3, dims: 2 },
    IndexableFunction { name: "st_contains",               geom: C, geog: INVALID, nargs: 2, expand_arg: 0, dims: 2 },
    IndexableFunction { name: "st_within",                 geom: W, geog: INVALID, nargs: 2, expand_arg: 0, dims: 2 },
    IndexableFunction { name: "st_touches",                geom: T, geog: INVALID, nargs: 2, expand_arg: 0, dims: 2 },
    IndexableFunction { name: "st_3dintersects",           geom: T, geog: INVALID, nargs: 2, expand_arg: 0, dims: 3 },
    IndexableFunction { name: "st_containsproperly",       geom: C, geog: INVALID, nargs: 2, expand_arg: 0, dims: 2 },
    IndexableFunction { name: "st_coveredby",              geom: W, geog: T,       nargs: 2, expand_arg: 0, dims: 2 },
    IndexableFunction { name: "st_overlaps",               geom: T, geog: INVALID, nargs: 2, expand_arg: 0, dims: 2 },
    IndexableFunction { name: "st_covers",                 geom: C, geog: T,       nargs: 2, expand_arg: 0, dims: 2 },
    IndexableFunction { name: "st_crosses",                geom: T, geog: INVALID, nargs: 2, expand_arg: 0, dims: 2 },
    IndexableFunction { name: "st_dfullywithin",           geom: W, geog: INVALID, nargs: 3, expand_arg: 3, dims: 2 },
    IndexableFunction { name: "st_3ddwithin",              geom: T, geog: INVALID, nargs: 3, expand_arg: 3, dims: 3 },
    IndexableFunction { name: "st_3ddfullywithin",         geom: T, geog: INVALID, nargs: 3, expand_arg: 3, dims: 3 },
    IndexableFunction { name: "st_linecrossingdirection",  geom: T, geog: INVALID, nargs: 2, expand_arg: 0, dims: 2 },
    IndexableFunction { name: "st_orderingequals",         geom: S, geog: INVALID, nargs: 2, expand_arg: 0, dims: 2 },
    IndexableFunction { name: "st_equals",                 geom: S, geog: INVALID, nargs: 2, expand_arg: 0, dims: 2 },
];

/// `OpFamilyDims`: dimensionalidad de cada familia de operadores espacial.
fn opfamily_dims(name: &str) -> u8 {
    match name {
        "gist_geometry_ops_2d" | "brin_geometry_inclusion_ops_2d" | "spgist_geometry_ops_2d" => 2,
        "gist_geometry_ops_nd"
        | "brin_geometry_inclusion_ops_3d"
        | "brin_geometry_inclusion_ops_4d"
        | "spgist_geometry_ops_3d"
        | "spgist_geometry_ops_nd" => 3,
        _ => 0,
    }
}

/// `is_pseudo_constant_for_index`: sin funciones volátiles y sin referencias a
/// la relación del índice.
fn is_pseudo_constant_for_index<'mcx>(mcx: Mcx<'mcx>, expr: Node<'mcx>, index_relid: u32) -> PgResult<bool> {
    if clauses::contain_volatile_functions(expr)? {
        return Ok(false);
    }
    let varnos = vars::pull_varnos(mcx, expr)?;
    Ok(!varnos.is_member(index_relid as i32))
}

/// `expandFunctionOid`: `st_expand(tipo, float8)` del mismo esquema que la función
/// llamadora; si no, la variante `_st_expand` (geography).
fn expand_function_oid<'mcx>(mcx: Mcx<'mcx>, geotype: Oid, callingfunc: Oid) -> PgResult<Oid> {
    let nsp = lsyscache::get_namespace_name(mcx, lsyscache::get_func_namespace(callingfunc)?)?
        .map(|s| s.to_string())
        .unwrap_or_default();
    for name in ["st_expand", "_st_expand"] {
        let parts = [nsp.as_str(), name];
        let oid = parse_func_seams::LookupFuncName::call(&parts, 2, &[geotype, FLOAT8OID], true)?;
        if oid != 0 {
            return Ok(oid);
        }
    }
    Err(elog_error(format!(
        "postgis_index_supportfn: unable to lookup 'st_expand(Oid[{geotype}], Oid[{FLOAT8OID}])'"
    )))
}

fn make_opclause<'mcx>(mcx: Mcx<'mcx>, opno: Oid, left: Node<'mcx>, right: Node<'mcx>) -> PgResult<Node<'mcx>> {
    Node::mk(
        mcx,
        OpExpr {
            opno,
            opfuncid: lsyscache::get_opcode(opno)?,
            opresulttype: BOOLOID,
            opretset: false,
            opcollid: 0,
            inputcollid: 0,
            args: NodeList::make2(mcx, left, right)?,
            location: -1,
        },
    )
}

fn index_condition<'mcx>(
    fcinfo: &Fcinfo,
    req: &mut types_nodes::supportnodes::SupportRequestIndexCondition<'mcx>,
) -> PgResult<Option<Node<'mcx>>> {
    // La petición vive en el contexto de memoria del planificador.
    // SAFETY: el contexto de resultado de la llamada es el del planificador y
    // sobrevive a la petición.
    let mcx: Mcx<'mcx> = unsafe { core::mem::transmute::<Mcx<'_>, Mcx<'mcx>>(fcinfo.result_mcx()) };
    let Some(node) = req.node else { return Ok(None) };
    let Some(clause) = node.as_func_expr() else { return Ok(None) };
    let funcid = clause.funcid;
    let fname = lsyscache::get_func_name(mcx, funcid)?
        .map(|s| s.to_string())
        .unwrap_or_default();
    let Some(idxfn) = INDEXABLE.iter().find(|f| f.name == fname) else {
        return Ok(None);
    };
    let opfamilyoid = req.opfamily;

    // Solo índices GiST, SP-GiST y BRIN.
    let opfamilyam = lsyscache::get_opfamily_method(opfamilyoid)?;
    if opfamilyam != GIST_AM_OID && opfamilyam != SPGIST_AM_OID && opfamilyam != BRIN_AM_OID {
        return Ok(None);
    }
    let opfname = lsyscache::get_opfamily_name(mcx, opfamilyoid, false)?
        .map(|s| s.to_string())
        .unwrap_or_default();
    let opfamilydims = opfamily_dims(&opfname);

    // Solo coincidencias con el primer o el segundo argumento.
    if req.indexarg > 1 {
        return Ok(None);
    }
    // No usar un operador 3D con una función que no es 3D (ticket 5025).
    if opfamilydims == 3 && idxfn.dims != 3 {
        return Ok(None);
    }
    let nargs = clause.args.len();
    if nargs < 2 || nargs < idxfn.expand_arg {
        return Err(elog_error(format!(
            "postgis_index_supportfn: associated with function with {nargs} arguments"
        )));
    }
    let _ = idxfn.nargs;

    let (leftarg, rightarg, swapped) = if req.indexarg == 0 {
        (clause.args.nth(0), clause.args.nth(1), false)
    } else {
        (clause.args.nth(1), clause.args.nth(0), true)
    };
    let leftdatatype = nodes_core::node_funcs::expr_type(leftarg);
    let rightdatatype = nodes_core::node_funcs::expr_type(rightarg);

    let nsp = lsyscache::get_func_namespace(funcid)?;
    let geometry_oid = syscache_seams::lookup_pg_type_oid_by_name::call("geometry", nsp)?;
    let geography_oid = syscache_seams::lookup_pg_type_oid_by_name::call("geography", nsp)?;
    let strategy = if leftdatatype == geometry_oid {
        idxfn.geom
    } else if leftdatatype == geography_oid {
        idxfn.geog
    } else {
        INVALID
    };
    let mut oproid = lsyscache::get_opfamily_member(opfamilyoid, leftdatatype, rightdatatype, strategy)?;
    if oproid == 0 {
        return Err(elog_error(format!(
            "no spatial operator found for '{}': opfamily {} type {}",
            idxfn.name, opfamilyoid, leftdatatype
        )));
    }

    let expr = if idxfn.expand_arg != 0 {
        // st_dwithin(g1, g2, r), con g1 indexado: g1 && st_expand(g2, r).
        let radiusarg = clause.args.nth(idxfn.expand_arg - 1);
        let expandfn_oid = expand_function_oid(mcx, rightdatatype, funcid)?;
        let expandexpr = Node::mk(
            mcx,
            FuncExpr {
                funcid: expandfn_oid,
                funcresulttype: rightdatatype,
                funcretset: false,
                funcvariadic: false,
                funcformat: CoercionForm::COERCE_EXPLICIT_CALL,
                funccollid: 0,
                inputcollid: 0,
                args: NodeList::make2(mcx, rightarg, radiusarg)?,
                location: -1,
            },
        )?;
        if !is_pseudo_constant_for_index(mcx, expandexpr, req.index_relid)? {
            return Ok(None);
        }
        make_opclause(mcx, oproid, leftarg, expandexpr)?
    } else {
        if !is_pseudo_constant_for_index(mcx, rightarg, req.index_relid)? {
            return Ok(None);
        }
        // Con los argumentos intercambiados hace falta el operador conmutado.
        if swapped {
            oproid = lsyscache::get_commutator(oproid)?;
            if oproid == 0 {
                return Ok(None);
            }
        }
        make_opclause(mcx, oproid, leftarg, rightarg)?
    };
    req.lossy = true;
    Ok(Some(Node::mk(mcx, NodeList::make1(mcx, expr)?)?))
}

fn fc_index_supportfn(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let p = fcinfo.arg(0).as_usize() as *mut ();
    // SAFETY: contrato de prosupport: el argumento apunta a un nodo de petición
    // vivo y exclusivo, con la etiqueta primero.
    if let Some(req) = unsafe { support_request_selectivity_mut(p) } {
        // C: gserialized_joinsel_internal / gserialized_sel_internal con modo 2D
        // sobre los argumentos de la función.
        let name = if req.is_join { "gserialized_joinsel_internal_2d" } else { "gserialized_gist_sel_2d" };
        req.selectivity = (req.estimate)(SelectivityTarget::Registered(name))?;
        return Ok(Datum::from_usize(p as usize));
    }
    // SAFETY: igual que arriba.
    if let Some(req) = unsafe { support_request_index_condition_mut(p) } {
        return Ok(match index_condition(fcinfo, req)? {
            Some(list) => Datum::from_usize(list.as_raw().as_ptr() as usize),
            None => Datum::from_usize(0),
        });
    }
    Ok(Datum::from_usize(0))
}

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "postgis_index_supportfn" => fc_index_supportfn,
        _ => return None,
    })
}
