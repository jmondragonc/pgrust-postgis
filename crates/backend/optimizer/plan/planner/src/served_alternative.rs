//! UPDATE / DELETE over a join (docs/design/dml-sobre-joins.md). The executor has no fallback: a plan shape it does not
//! serve fails the statement (0A000), though another plan of the same statement, or the same plan of its SELECT, is
//! served. Here, when the executor refuses the planner's plan, the planner builds the other plans PostgreSQL itself
//! could have chosen and takes the cheapest the executor serves. The executor's refusals are left as they are: a plan is
//! taken only when its admission passes, so what runs is a form the executor already serves, EvalPlanQual included.
//! No plan served: the planner's own plan, whose refusal is the statement's.
//!
//! The other plans are made (a) with some scan, join or materialize methods disabled (the `enable_*` settings, restored
//! on every way out), (b) with the target's relation never on a join's inner side, so that its own scan drives the
//! write (`target_drives`: the executor's best served form, whatever the statistics), and (c) with each FROM subquery
//! PostgreSQL never flattens (DISTINCT, GROUP BY, aggregates, windows, LIMIT, set operations, ORDER BY) written as a
//! `MATERIALIZED` CTE, which runs the same query once and hands EvalPlanQual the same stored whole row (ROW_MARK_COPY).
//!
//! INSERT .. ON CONFLICT over a join or a SubLink: the order its rows come in picks which row of a key is stored, so no
//! plan of another order may stand in. The one other plan asked is the statement as written (`as_written`): without this
//! planner's own query rewrites (decorrelation, unnesting, grouping-sets union), which is the plan PostgreSQL chooses.
//!
//! A statement without a second relation (no join, no SubLink) and one the executor serves pay the admission alone, and
//! the former not even that.

use mcx::Mcx;
use types_error::error::{errcode_to_category, ERRCODE_OUT_OF_MEMORY, ERRCODE_QUERY_CANCELED};
use types_error::{PgError, PgResult};
use types_nodes::parsenodes::{CTEMaterialize, CommonTableExpr, Query, RTEKind, RangeTblEntry};
use types_nodes::list::{IntList, NodeList, OidList};
use types_nodes::plannodes::PlannedStmt;
use types_nodes::{CmdType, Node};
use types_portal::ParamListHandle;

use guc_tables::{vars, GucBoolVar};

use crate::cte::str_in;
use crate::standard_planner;
use nodes_core::node_funcs::{expr_collation, expr_type, expr_typmod};

/// The methods the other plans are made with and without: each plan sets every one of these, so the plans asked do not
/// depend on the session's own `enable_*` (hints, which the statement's own plan has already followed).
static METHODS: &[&GucBoolVar] =
    &[&vars::enable_hashjoin, &vars::enable_mergejoin, &vars::enable_nestloop, &vars::enable_material, &vars::enable_indexscan, &vars::enable_seqscan];

/// The methods each other plan is made without, in this order; the plans are then asked cheapest first.
static SETTINGS: &[&[&GucBoolVar]] = &[
    &[],
    &[&vars::enable_hashjoin, &vars::enable_mergejoin, &vars::enable_material],
    &[&vars::enable_indexscan, &vars::enable_seqscan],
    &[&vars::enable_nestloop],
    &[&vars::enable_hashjoin, &vars::enable_mergejoin],
    &[&vars::enable_mergejoin, &vars::enable_nestloop],
    &[&vars::enable_hashjoin, &vars::enable_nestloop],
    &[&vars::enable_hashjoin],
    &[&vars::enable_mergejoin],
    &[&vars::enable_seqscan],
];

thread_local! {
    /// Set while a plan of form (b) is made.
    static TARGET_DRIVES: core::cell::Cell<bool> = const { core::cell::Cell::new(false) };
}

/// Asked by `add_paths_to_joinrel`: whether no join path may have a result relation on its inner side. The other order
/// of the same pair stays, the target never being on an outer join's nullable side.
pub(crate) fn target_drives() -> bool {
    TARGET_DRIVES.get()
}

thread_local! {
    /// Set while the statement is planned as written.
    static AS_WRITTEN: core::cell::Cell<bool> = const { core::cell::Cell::new(false) };
}

/// Asked by `standard_planner`: whether it plans the statement as written, with none of its own query rewrites.
pub(crate) fn as_written() -> bool {
    AS_WRITTEN.get()
}

struct Written(bool);

impl Written {
    fn set(on: bool) -> Self {
        Written(AS_WRITTEN.replace(on))
    }
}

impl Drop for Written {
    fn drop(&mut self) {
        AS_WRITTEN.set(self.0);
    }
}

struct Driving(bool);

impl Driving {
    fn set(on: bool) -> Self {
        Driving(TARGET_DRIVES.replace(on))
    }
}

impl Drop for Driving {
    fn drop(&mut self) {
        TARGET_DRIVES.set(self.0);
    }
}

/// Every one of `METHODS` set, those in `off` disabled, until dropped: the session's values are given back.
struct Planned(Vec<(&'static GucBoolVar, bool)>);

impl Planned {
    fn without(off: &[&'static GucBoolVar]) -> Self {
        Planned(
            METHODS
                .iter()
                .map(|&v| {
                    let was = v.read();
                    v.write(!off.iter().any(|&o| core::ptr::eq(o, v)));
                    (v, was)
                })
                .collect(), // alloc: Cold
        )
    }
}

impl Drop for Planned {
    fn drop(&mut self) {
        for &(v, was) in &self.0 {
            v.write(was);
        }
    }
}

/// The other plans a statement may take when its own is refused.
enum Others {
    /// UPDATE / DELETE: any plan (a row is written once whatever the order its matches come in).
    Any,
    /// INSERT .. ON CONFLICT: PostgreSQL's own plan only.
    AsWritten,
}

fn eligible(q: &Query<'_>) -> Option<Others> {
    if !(q.rtable.len() > 1 || q.hasSubLinks) || !planner_seams::plan_served::is_installed() {
        return None;
    }
    match q.commandType {
        CmdType::CMD_UPDATE | CmdType::CMD_DELETE => Some(Others::Any),
        CmdType::CMD_INSERT if q.onConflict.is_some() => Some(Others::AsWritten),
        _ => None,
    }
}

pub(crate) fn plan<'mcx>(
    mcx: Mcx<'mcx>,
    parse: &'mcx mut Query<'mcx>,
    query_string: &str,
    cursor_options: i32,
    bound_params: ParamListHandle,
) -> PgResult<PlannedStmt<'mcx>> {
    let Some(allowed) = eligible(parse) else {
        return standard_planner(mcx, parse, query_string, cursor_options, bound_params);
    };
    // the planner scribbles on its input: the other plans start from the statement as it came
    let spare: &'mcx Query<'mcx> = mcx::leak_in(mcx::alloc_in(mcx, copyfuncs::copy_query(mcx, parse)?)?);
    let own = {
        let _outer = (Driving::set(false), Written::set(false));
        standard_planner(mcx, parse, query_string, cursor_options, bound_params)?
    };
    if planner_seams::plan_served::call(&own, bound_params)? {
        return Ok(own);
    }
    if let Others::AsWritten = allowed {
        let q = mcx::leak_in(mcx::alloc_in(mcx, copyfuncs::copy_query(mcx, spare)?)?);
        let _written = Written::set(true);
        let plain = standard_planner(mcx, q, query_string, cursor_options, bound_params)?;
        return Ok(if planner_seams::plan_served::call(&plain, bound_params)? { plain } else { own });
    }
    let mut others: Vec<PlannedStmt<'mcx>> = Vec::new(); // alloc: Cold
    for (drives, materialize) in [(false, false), (true, false), (false, true), (true, true)] {
        for off in SETTINGS {
            if !drives && !materialize && off.is_empty() {
                continue; // the planner's own
            }
            let mut q = copyfuncs::copy_query(mcx, spare)?;
            if materialize && !materialize_subqueries(mcx, &mut q)? {
                break;
            }
            let _planned = Planned::without(off);
            let _driving = Driving::set(drives);
            let q = mcx::leak_in(mcx::alloc_in(mcx, q)?);
            match standard_planner(mcx, q, query_string, cursor_options, bound_params) {
                Ok(plan) => others.push(plan), // alloc: Cold
                Err(e) if statements_own(&e) => return Err(e),
                // a form the planner cannot plan (no join order left) is no candidate
                Err(_) => {}
            }
        }
    }
    others.sort_by(|a, b| total_cost(a).total_cmp(&total_cost(b)));
    for other in others {
        if planner_seams::plan_served::call(&other, bound_params)? {
            return Ok(other);
        }
    }
    Ok(own)
}

/// An error that ends the statement whatever plan was being made: a cancel or shutdown, or no memory left.
fn statements_own(e: &PgError) -> bool {
    [ERRCODE_QUERY_CANCELED, ERRCODE_OUT_OF_MEMORY].iter().any(|&c| errcode_to_category(c) == errcode_to_category(e.sqlstate()))
}

fn total_cost(p: &PlannedStmt<'_>) -> f64 {
    p.planTree.and_then(|n| n.as_plan()).map_or(0.0, |p| p.total_cost)
}

/// A FROM subquery the planner never flattens into its statement, with nothing of it that reads the rest of the FROM
/// list or that only a range table entry carries (a view's permissions and barrier, a row lock).
fn unflattened(rte: &RangeTblEntry<'_>) -> bool {
    let Some(s) = rte.subquery else { return false };
    rte.rtekind == RTEKind::RTE_SUBQUERY
        && !rte.lateral
        && !rte.security_barrier
        && rte.perminfoindex == 0
        && rte.securityQuals.is_nil()
        && s.commandType == CmdType::CMD_SELECT
        && s.rowMarks.is_nil()
        && (!s.distinctClause.is_nil()
            || !s.groupClause.is_nil()
            || !s.groupingSets.is_nil()
            || !s.sortClause.is_nil()
            || !s.windowClause.is_nil()
            || s.hasAggs
            || s.hasWindowFuncs
            || s.havingQual.is_some()
            || s.limitCount.is_some()
            || s.limitOffset.is_some()
            || s.setOperations.is_some())
}

/// Each `unflattened` FROM subquery of `q` moved into its WITH list as a MATERIALIZED CTE: false when it has none. The
/// subquery stays one query level below `q`, so its outer references stand.
fn materialize_subqueries<'mcx>(mcx: Mcx<'mcx>, q: &mut Query<'mcx>) -> PgResult<bool> {
    let mut any = false;
    for (i, n) in q.rtable.iter().enumerate() {
        let rte = n.as_range_tbl_entry().expect("rtable cell");
        if !unflattened(rte) {
            continue;
        }
        let sub: &Query<'mcx> = rte.subquery.expect("unflattened");
        let name: &'mcx str = str_in(mcx, &format!("*dml_from_{i}*"))?; // alloc: Cold
        let mut names = NodeList::nil();
        let (mut types, mut typmods, mut colls) = (OidList::nil(), IntList::nil(), OidList::nil());
        for (tle, colname) in sub.targetList.iter().filter_map(|n| n.as_target_entry()).filter(|t| !t.resjunk).zip(rte.eref.expect("a subquery's eref").colnames.iter()) {
            names.lappend(mcx, colname)?;
            types.lappend(mcx, expr_type(tle.expr))?;
            typmods.lappend(mcx, expr_typmod(tle.expr))?;
            colls.lappend(mcx, expr_collation(tle.expr))?;
        }
        let cte = CommonTableExpr {
            ctename: Some(name),
            ctematerialized: CTEMaterialize::CTEMaterializeAlways,
            ctequery: Some(Node::mk(mcx, copyfuncs::copy_query(mcx, sub)?)?),
            cterefcount: 1,
            ctecolnames: names,
            ctecoltypes: types,
            ctecoltypmods: typmods,
            ctecolcollations: colls,
            ..Default::default()
        };
        let (types, typmods, colls) = (cte.ctecoltypes.clone_in(mcx)?, cte.ctecoltypmods.clone_in(mcx)?, cte.ctecolcollations.clone_in(mcx)?);
        q.cteList.lappend(mcx, Node::mk(mcx, cte)?)?;
        // SAFETY: the range table is this function's own copy of the statement (`copy_query`), shared with no one.
        unsafe {
            n.with_mut::<RangeTblEntry, _>(|r| {
                r.rtekind = RTEKind::RTE_CTE;
                r.subquery = None;
                r.ctename = Some(name);
                r.ctelevelsup = 0;
                r.self_reference = false;
                r.coltypes = types;
                r.coltypmods = typmods;
                r.colcollations = colls;
            })
        };
        any = true;
    }
    Ok(any)
}
