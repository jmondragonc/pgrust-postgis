//! Registry of selectivity estimators supplied by extensions.
//!
//! C calls an operator's `oprrest` / `oprjoin` procedure through fmgr with a
//! `PlannerInfo *` (an `internal` argument). pgrust's planner dispatches
//! estimators natively instead (plancat.rs), so a C-language estimator cannot
//! be reached through fmgr. An extension registers a Rust function under the
//! `prosrc` symbol of its estimator procedure (the `AS 'MODULE_PATHNAME',
//! 'symbol'` name); plancat falls back to this registry, before erroring, when
//! the estimator oid is a non-built-in procedure.
//!
//! Registration happens once per process, next to `dfmgr::register_builtin_library`
//! (the library's `init_seams`). Names are global, as are C symbols resolved by
//! name within one library, so extensions should keep them unique.
//!
//! Reading statistics: `get_restriction_variable` / `get_join_variables`
//! (selfuncs.c) return `VariableStatData`, whose `slot(kind, reqop)` is the
//! equivalent of `get_attstatsslot` (values via `PgStatisticSlotData::values`,
//! numbers via `::numbers`), and `nullfrac()` of `stanullfrac`.

use std::sync::RwLock;

use types_core::Oid;
use types_error::PgResult;
use types_pathnodes::{JoinType, NodeId, SpecialJoinInfo};

use crate::run::PlannerRun;

pub use crate::selfuncs::{
    clamp_probability, examine_variable, get_join_variables, get_restriction_variable,
    VariableStatData, DEFAULT_EQ_SEL,
};

/// Arguments C passes to an `oprrest` function
/// (`root, operator, args, varRelid`, plus the call's input collation).
pub struct RestrictionEstimatorArgs<'a> {
    pub operator: Oid,
    pub args: &'a [NodeId],
    pub inputcollid: Oid,
    pub varrelid: i32,
}

/// Arguments C passes to an `oprjoin` function
/// (`root, operator, args, jointype, sjinfo`, plus the input collation).
pub struct JoinEstimatorArgs<'a, 'mcx> {
    pub operator: Oid,
    pub args: &'a [NodeId],
    pub inputcollid: Oid,
    pub jointype: JoinType,
    pub sjinfo: Option<&'a SpecialJoinInfo<'mcx>>,
}

/// The planner state (`PlannerInfo` and friends) is `run.root`.
pub type RestrictionEstimator =
    for<'mcx> fn(&mut PlannerRun<'mcx>, &RestrictionEstimatorArgs<'_>) -> PgResult<f64>;
pub type JoinEstimator =
    for<'mcx> fn(&mut PlannerRun<'mcx>, &JoinEstimatorArgs<'_, 'mcx>) -> PgResult<f64>;

static RESTRICTION: RwLock<Vec<(&'static str, RestrictionEstimator)>> = RwLock::new(Vec::new());
static JOIN: RwLock<Vec<(&'static str, JoinEstimator)>> = RwLock::new(Vec::new());

fn insert<F: Copy>(table: &RwLock<Vec<(&'static str, F)>>, name: &'static str, f: F) {
    let mut t = table.write().unwrap_or_else(|e| e.into_inner());
    match t.iter_mut().find(|(n, _)| *n == name) {
        Some(slot) => slot.1 = f,
        None => t.push((name, f)),
    }
}

fn find<F: Copy>(table: &RwLock<Vec<(&'static str, F)>>, name: &str) -> Option<F> {
    let t = table.read().unwrap_or_else(|e| e.into_inner());
    t.iter().find(|(n, _)| *n == name).map(|(_, f)| *f)
}

/// Registers the restriction estimator whose procedure has `prosrc = name`.
/// Re-registering a name replaces the earlier function.
pub fn register_restriction_estimator(name: &'static str, f: RestrictionEstimator) {
    insert(&RESTRICTION, name, f);
}

/// Registers the join estimator whose procedure has `prosrc = name`.
pub fn register_join_estimator(name: &'static str, f: JoinEstimator) {
    insert(&JOIN, name, f);
}

pub fn lookup_restriction_estimator(name: &str) -> Option<RestrictionEstimator> {
    find(&RESTRICTION, name)
}

pub fn lookup_join_estimator(name: &str) -> Option<JoinEstimator> {
    find(&JOIN, name)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn half<'mcx>(_: &mut PlannerRun<'mcx>, _: &RestrictionEstimatorArgs<'_>) -> PgResult<f64> {
        Ok(0.5)
    }
    fn quarter<'mcx>(_: &mut PlannerRun<'mcx>, _: &RestrictionEstimatorArgs<'_>) -> PgResult<f64> {
        Ok(0.25)
    }
    fn tenth<'mcx>(_: &mut PlannerRun<'mcx>, _: &JoinEstimatorArgs<'_, 'mcx>) -> PgResult<f64> {
        Ok(0.1)
    }

    #[test]
    fn registry_resolves_by_symbol_and_replaces() {
        assert!(lookup_restriction_estimator("ext_selfuncs_test_sel").is_none());
        register_restriction_estimator("ext_selfuncs_test_sel", half);
        assert!(lookup_restriction_estimator("ext_selfuncs_test_sel").is_some());
        register_restriction_estimator("ext_selfuncs_test_sel", quarter);
        let f = lookup_restriction_estimator("ext_selfuncs_test_sel").unwrap();
        assert!(f as usize == (quarter as RestrictionEstimator) as usize);
        // restriction and join namespaces are independent
        assert!(lookup_join_estimator("ext_selfuncs_test_sel").is_none());
        register_join_estimator("ext_selfuncs_test_joinsel", tenth);
        assert!(lookup_join_estimator("ext_selfuncs_test_joinsel").is_some());
    }
}
