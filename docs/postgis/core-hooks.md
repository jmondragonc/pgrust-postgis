# Core hooks for extension planner estimators and ANALYZE statistics

Two generic seams, usable by any builtin-library extension (not PostGIS-specific).

## 1. Selectivity estimators (`planner::ext_selfuncs`)

In C, `oprrest` / `oprjoin` procedures are called through fmgr with a
`PlannerInfo *`. pgrust dispatches them natively (`plancat.rs`
`restriction_estimator` / `join_estimator`): built-ins by oid, a few known
extension estimators by `prosrc` name, otherwise the error
`... selectivity estimator function N not supported`.

New: before erroring, `plancat` looks the procedure's `prosrc` up in a registry.

```rust
pub type RestrictionEstimator =
    for<'mcx> fn(&mut PlannerRun<'mcx>, &RestrictionEstimatorArgs<'_>) -> PgResult<f64>;
pub type JoinEstimator =
    for<'mcx> fn(&mut PlannerRun<'mcx>, &JoinEstimatorArgs<'_, 'mcx>) -> PgResult<f64>;

pub struct RestrictionEstimatorArgs<'a> { operator: Oid, args: &'a [NodeId], inputcollid: Oid, varrelid: i32 }
pub struct JoinEstimatorArgs<'a, 'mcx> { operator: Oid, args: &'a [NodeId], inputcollid: Oid,
                                         jointype: JoinType, sjinfo: Option<&'a SpecialJoinInfo<'mcx>> }

pub fn register_restriction_estimator(name: &'static str, f: RestrictionEstimator);
pub fn register_join_estimator(name: &'static str, f: JoinEstimator);
```

* Register from the library's `init_seams()`, next to `dfmgr::register_builtin_library`.
  `name` is the `prosrc` symbol of the estimator function (`AS 'MODULE_PATHNAME'`
  with no link symbol means the SQL function name). The key is the symbol only (no
  library), so keep names unique (PostGIS names are already prefixed).
* Priority: built-in oids, then the in-core extension arms (`_int_*`), then this
  registry, then `LANGUAGE internal` aliases. Existing arms are untouched.
* `PlannerRun` is the PlannerInfo equivalent: `run.root` (rels via
  `run.root.rel(id)`, exprs via `run.root.expr_node(id)`), `run.mcx`.
* Helpers re-exported from `planner::ext_selfuncs`: `get_restriction_variable`
  (returns `(VariableStatData, other: Node, varonleft)`), `get_join_variables`
  (`(vardata1, vardata2, reversed)`), `examine_variable`, `clamp_probability`,
  `DEFAULT_EQ_SEL`.
* Reading stats (C `get_attstatsslot`): `vardata.stats` (`stanullfrac`,
  `stawidth`, `stadistinct`), `vardata.nullfrac()`, `vardata.slot(kind, reqop)`
  returning `PgStatisticSlotData` with `kind/staop/stacoll`, `.numbers() -> &[f32]`,
  `.values() -> &[Datum]`, `.valuetype()`. Any `stakind` (including 100-199)
  is returned; `reqop == 0` means any operator.
* Estimators are never invoked through fmgr, so the SQL-level function bodies can
  be stubs (still needed so `CREATE FUNCTION/OPERATOR` finds the symbol via `lookup`).
* The result is range-checked (`check_selectivity_range`) as in C.

## 2. ANALYZE statistics slots (`commands_analyze::VacAttrStats`)

A `compute_stats` callback installed through `with_typanalyze_stats(..., |s|
s.set_compute_stats(f))` can now fill pg_statistic like C's `compute_*_stats`:

```rust
vacattr.set_stats_valid(true);
vacattr.set_stanullfrac(f32); set_stawidth(i32); set_stadistinct(f32);
vacattr.set_stats_slot(slot: usize /*0..5*/, kind: i16, staop: Oid, stacoll: Oid,
                       numbers: &[f32],
                       values: Option<StatsSlotValues { typid, typlen, typbyval, typalign, datums: &[Datum] }>) -> PgResult<()>;
vacattr.first_free_stats_slot() -> Option<usize>;  vacattr.clear_stats_slot(slot);
// readers: attrtypid(), attrcollid(), typlen(), typbyval(), tupattnum(); STATISTIC_SLOTS = 5
```

`numbers` and `values` are copied (byref datums deep-copied into the ANALYZE
context), so the callback keeps its buffers. Persistence is the unchanged
`update_attstats` path (same as built-in kinds, also used for expression
statistics), so a row is written only if `stats_valid` is true; empty `numbers`
or `values` leave the column NULL.

## Example (PostGIS)

```rust
// init_seams()
planner::ext_selfuncs::register_restriction_estimator("gserialized_gist_sel_2d", gist_sel_2d);
planner::ext_selfuncs::register_join_estimator("gserialized_gist_joinsel_2d", gist_joinsel_2d);

fn gist_sel_2d<'mcx>(run: &mut PlannerRun<'mcx>, r: &RestrictionEstimatorArgs<'_>) -> PgResult<f64> {
    let Some((vardata, other, _varonleft)) = get_restriction_variable(run, r.args, r.varrelid)? else {
        return Ok(DEFAULT_ND_SEL);
    };
    let Some(c) = other.as_const() else { return Ok(DEFAULT_ND_SEL) };
    let Some(slot) = vardata.slot(STATISTIC_KIND_2D /*103*/, 0) else { return Ok(DEFAULT_ND_SEL) };
    let hist: &[f32] = slot.numbers()?;          // the float4 array in stanumbers
    /* decode the serialized GSERIALIZED c.constvalue box, intersect with hist ... */
    Ok(clamp_probability(sel * (1.0 - vardata.nullfrac())))
}

// typanalyze (gserialized_analyze_nd), in the callback installed by set_compute_stats
fn compute_gserialized_stats(s: &mut VacAttrStats<'_>, src: &FetchSource<'_, '_>, n: i32, total: f64) -> PgResult<()> {
    /* build the histogram `hist: Vec<f32>` from src.fetch(i, s.tupattnum()) ... */
    s.set_stats_valid(true);
    s.set_stanullfrac(nullfrac); s.set_stawidth(avgwidth); s.set_stadistinct(0.0);
    let slot = s.first_free_stats_slot().expect("free slot");
    s.set_stats_slot(slot, STATISTIC_KIND_ND /*102*/, 0, 0, &hist, None)?;
    Ok(())
}
```

## 3. Planner support functions (`prosupport`)

pgrust already delivers `prosupport` requests through fmgr (a pointer to a
tag-first `types_nodes::supportnodes` node in `arg 0`), as C does. The
PostGIS port (`postgis_index_supportfn`, `crates/contrib/postgis/src/supportfn.rs`)
needed two generic additions; nothing here is PostGIS specific.

* `SupportRequestIndexCondition` gained `index_relid: u32` (range-table index of
  the relation the index belongs to; C reaches it as `req->index->rel->relid`).
  A support function needs it to implement `is_pseudo_constant_for_index`
  (no volatile functions, no Vars of that relation). The planner fills it in
  `indxpath::get_index_clause_from_support`. New demux helper
  `supportnodes::support_request_index_condition_mut(ptr)` (same contract as the
  existing `support_request_*_mut`).
* `SupportRequestSelectivity::estimate` now takes a `SelectivityTarget`:
  `Operator(oid)` (the previous behaviour: `restriction_selectivity` /
  `join_selectivity` of that operator over the request's arguments) or
  `Registered(name)`, which calls the estimator registered under that `prosrc`
  symbol (`planner::ext_selfuncs`) directly with the request's planner context.
  The second form is how a support function reproduces C code that calls its own
  estimator routine with `req->root`/`req->args` without going through an
  operator (and without the argument-count / join-type guards of the operator
  entry point). The only other caller (`test_regress`) was updated.

Returning the index clause: the support function builds the bare index qual
(`OpExpr`, or `OpExpr` over a `FuncExpr` for `ST_DWithin`) in the call's result
memory context (the planner context) and returns the `List` node pointer; `lossy`
is set on the request. `indxpath` wraps each expression in a `RestrictInfo`.

## Tests

* `planner`: `ext_selfuncs::tests` (registry), compile-time signature checks.
* `commands_analyze`: `set_stats_slot_fills_a_custom_kind`.
* `test_custom_types` (build with `PGRUST_TEST_MODULES=1`):
  `ALTER TYPE int_custom SET (ANALYZE = int_custom_typanalyze_stakind)`, `ANALYZE`,
  read `pg_statistic` stakind 100/101, and `EXPLAIN` row estimates for
  `col <% const` driven by the registered `int_custom_sel`. Script and expected
  output: `crates/contrib/test_custom_types/regress/`.

## 4. Window functions of an extension (`types_fmgr::winobj`)

pgrust's executor ran only `windowfuncs.c` in a `WindowAgg`. A `LANGUAGE c
WINDOW` function is now called through fmgr, once per row, with a window object
in `fcinfo->context` (C's `WindowObject`); its arguments are NULL in `fcinfo`.

```rust
// SAFETY: the core arms `context` for the call
let win: &mut dyn WindowApi = unsafe { fcinfo.window_object() }.ok_or(..)?;   // PG_WINDOW_OBJECT()

trait WindowApi {
    fn current_position(&self) -> i64;                          // WinGetCurrentPosition
    fn partition_row_count(&mut self) -> PgResult<i64>;         // WinGetPartitionRowCount
    fn arg_current(&mut self, argno) -> PgResult<NullableDatum>;        // WinGetFuncArgCurrent
    fn arg_in_partition(&mut self, argno, relpos, WindowSeek) -> PgResult<Option<NullableDatum>>; // None = isout
    fn partition_memory(&mut self) -> &mut Option<Box<dyn Any>>;        // WinGetPartitionLocalMemory
}
```

* `partition_memory` is one slot per window function and partition, `None` at the
  first call. It is dropped when the next partition starts, at a rescan and with
  the execution (errors and cancel included).
* Argument datums are those stored for the partition (possibly toasted) and are
  valid until the function returns. A by-reference result is built in
  `fcinfo.result_mcx()`, the current row's context.
* Arguments have `fn_expr` types and the call's collation; `fn_extra` lives with
  the execution.
* Not offered: frame reads (`WinGetFuncArgInFrame`), mark positions, `isout`
  marks (`set_mark`), and window functions written in a PL.
* The pipeline runs on the leader.
* Tests: `crates/gravity/lowerv4/tests/window_c_function.rs`; PostGIS
  `tests/postgis/cases/window_*.sql`.

