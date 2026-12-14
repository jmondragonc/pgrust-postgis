//! src/test/modules/test_custom_types: `int_custom`, a fake int4 whose typanalyze
//! the test switches to one that refuses the column or leaves its stats invalid.
// upstream 017e4e395d0d (18.4): test_custom_types: Test module with fancy custom data types

#![allow(non_snake_case)]

use commands_analyze::{FetchSource, StatsSlotValues, VacAttrStats};
use datum::Datum;
use planner::ext_selfuncs::{
    clamp_probability, get_join_variables, get_restriction_variable, JoinEstimatorArgs,
    RestrictionEstimatorArgs, DEFAULT_EQ_SEL,
};
use planner::run::PlannerRun;
use types_error::PgResult;
use types_fmgr::{cstring_result, FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};

const LIBRARY: &str = "test_custom_types";

fn int_custom_in(flinfo: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    adt_int::builtins::fc_int4in(flinfo, fcinfo)
}

fn int_custom_out(_flinfo: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let arg1 = fcinfo.arg_i32(0);
    let mut tmp = [0u8; 12];
    let len = adt_int::int4out(arg1, &mut tmp);
    let mut out: mcx::PgVec<'_, u8> = mcx::vec_with_capacity_in(fcinfo.result_mcx(), len + 1)?;
    mcx::vec_append_bytes(&mut out, &tmp[..=len])?;
    Ok(cstring_result(out))
}

fn int_custom_typanalyze_false(
    _flinfo: Option<&mut FmgrInfo>,
    _fcinfo: &mut Fcinfo,
) -> PgResult<Datum> {
    Ok(Datum::from_bool(false))
}

fn int_custom_invalid_stats(
    stats: &mut VacAttrStats<'_>,
    _fetch: &FetchSource<'_, '_>,
    _samplerows: i32,
    _totalrows: f64,
) -> PgResult<()> {
    stats.set_stats_valid(false);
    Ok(())
}

fn int_custom_typanalyze_invalid(
    _flinfo: Option<&mut FmgrInfo>,
    fcinfo: &mut Fcinfo,
) -> PgResult<Datum> {
    commands_analyze::with_typanalyze_stats(fcinfo, |stats| {
        if stats.attstattarget() < 0 {
            stats.set_attstattarget(guc_tables::vars::default_statistics_target.read());
        }
        // Buggy number, no need to care as long as it is positive.
        stats.set_minrows(300);
        stats.set_compute_stats(int_custom_invalid_stats);
    });
    Ok(Datum::from_bool(true))
}

// Extension statistics: stakind 100 carries one number (fraction of non-null
// sample rows at or below the midpoint of the observed range), stakind 101 the
// observed [min, max] as int4 stavalues. Mirrors how PostGIS keeps its
// histograms in the 100-199 range.
const STATISTIC_KIND_CUSTOM_FRACTION: i16 = 100;
const STATISTIC_KIND_CUSTOM_RANGE: i16 = 101;
const INT4OID: types_core::Oid = 23;

fn int_custom_stakind_stats(
    stats: &mut VacAttrStats<'_>,
    fetch: &FetchSource<'_, '_>,
    samplerows: i32,
    _totalrows: f64,
) -> PgResult<()> {
    let attnum = stats.tupattnum();
    let mut nonnull: Vec<i32> = Vec::new();
    for i in 0..samplerows as usize {
        let (d, isnull) = fetch.fetch(i, attnum);
        if !isnull {
            nonnull.push(d.as_i32());
        }
    }
    if nonnull.is_empty() {
        return Ok(());
    }
    let min = *nonnull.iter().min().unwrap();
    let max = *nonnull.iter().max().unwrap();
    let mid = (min as i64 + max as i64) / 2;
    let below = nonnull.iter().filter(|&&v| v as i64 <= mid).count();
    stats.set_stats_valid(true);
    stats.set_stanullfrac((samplerows as usize - nonnull.len()) as f32 / samplerows as f32);
    stats.set_stawidth(4);
    stats.set_stadistinct(0.0);
    stats.set_stats_slot(
        0,
        STATISTIC_KIND_CUSTOM_FRACTION,
        0,
        0,
        &[below as f32 / nonnull.len() as f32],
        None,
    )?;
    let range = [Datum::from_i32(min), Datum::from_i32(max)];
    stats.set_stats_slot(
        1,
        STATISTIC_KIND_CUSTOM_RANGE,
        0,
        0,
        &[],
        Some(StatsSlotValues { typid: INT4OID, typlen: 4, typbyval: true, typalign: b'i', datums: &range }),
    )?;
    Ok(())
}

fn int_custom_typanalyze_stakind(
    _flinfo: Option<&mut FmgrInfo>,
    fcinfo: &mut Fcinfo,
) -> PgResult<Datum> {
    commands_analyze::with_typanalyze_stats(fcinfo, |stats| {
        if stats.attstattarget() < 0 {
            stats.set_attstattarget(guc_tables::vars::default_statistics_target.read());
        }
        // std_typanalyze's sample size: the whole table here, so deterministic.
        stats.set_minrows(300 * stats.attstattarget());
        stats.set_compute_stats(int_custom_stakind_stats);
    });
    Ok(Datum::from_bool(true))
}

// (fraction, min, max) read back through the planner's slot reader.
fn custom_stats(
    vardata: &planner::ext_selfuncs::VariableStatData<'_>,
) -> PgResult<Option<(f64, i32, i32)>> {
    let (Some(fr), Some(rg)) = (
        vardata.slot(STATISTIC_KIND_CUSTOM_FRACTION, 0),
        vardata.slot(STATISTIC_KIND_CUSTOM_RANGE, 0),
    ) else {
        return Ok(None);
    };
    let (nums, vals) = (fr.numbers()?, rg.values()?);
    if nums.len() != 1 || vals.len() != 2 {
        return Ok(None);
    }
    Ok(Some((nums[0] as f64, vals[0].as_i32(), vals[1].as_i32())))
}

// Restriction estimator for `col <% const`: 0 at or below the observed
// minimum, 1 above the maximum, else the stored fraction (times non-null).
fn int_custom_sel_impl<'mcx>(
    run: &mut PlannerRun<'mcx>,
    req: &RestrictionEstimatorArgs<'_>,
) -> PgResult<f64> {
    let Some((vardata, other, varonleft)) = get_restriction_variable(run, req.args, req.varrelid)?
    else {
        return Ok(DEFAULT_EQ_SEL);
    };
    let Some(c) = other.as_const() else { return Ok(DEFAULT_EQ_SEL) };
    if c.constisnull || !varonleft {
        return Ok(DEFAULT_EQ_SEL);
    }
    let Some((fraction, min, max)) = custom_stats(&vardata)? else {
        return Ok(DEFAULT_EQ_SEL);
    };
    let k = c.constvalue.as_i32();
    let sel = if k <= min {
        0.0
    } else if k > max {
        1.0
    } else {
        fraction
    };
    Ok(clamp_probability(sel * (1.0 - vardata.nullfrac())))
}

// Join estimator: product of both sides' stored fractions, 0.001 without stats.
fn int_custom_joinsel_impl<'mcx>(
    run: &mut PlannerRun<'mcx>,
    req: &JoinEstimatorArgs<'_, 'mcx>,
) -> PgResult<f64> {
    let Some(sjinfo) = req.sjinfo else { return Ok(0.001) };
    let (v1, v2, _reversed) = get_join_variables(run, req.args, sjinfo)?;
    Ok(match (custom_stats(&v1)?, custom_stats(&v2)?) {
        (Some((f1, ..)), Some((f2, ..))) => clamp_probability(f1 * f2),
        _ => 0.001,
    })
}

// The estimator procedures are never called through fmgr by the planner; the
// SQL-level entries exist so CREATE FUNCTION/OPERATOR accept them.
fn int_custom_sel(_flinfo: Option<&mut FmgrInfo>, _fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(Datum::from_f64(DEFAULT_EQ_SEL))
}

macro_rules! int_custom_cmp_fn {
    ($name:ident, $op:tt) => {
        fn $name(_flinfo: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
            let arg1 = fcinfo.arg_i32(0);
            let arg2 = fcinfo.arg_i32(1);
            Ok(Datum::from_bool(arg1 $op arg2))
        }
    };
}

int_custom_cmp_fn!(int_custom_eq, ==);
int_custom_cmp_fn!(int_custom_ne, !=);
int_custom_cmp_fn!(int_custom_lt, <);
int_custom_cmp_fn!(int_custom_le, <=);
int_custom_cmp_fn!(int_custom_gt, >);
int_custom_cmp_fn!(int_custom_ge, >=);

fn int_custom_cmp(_flinfo: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let arg1 = fcinfo.arg_i32(0);
    let arg2 = fcinfo.arg_i32(1);
    Ok(Datum::from_i32(if arg1 < arg2 {
        -1
    } else if arg1 > arg2 {
        1
    } else {
        0
    }))
}

fn lookup(function: &str) -> Option<PGFunction> {
    Some(match function {
        "int_custom_in" => int_custom_in,
        "int_custom_out" => int_custom_out,
        "int_custom_typanalyze_false" => int_custom_typanalyze_false,
        "int_custom_typanalyze_invalid" => int_custom_typanalyze_invalid,
        "int_custom_typanalyze_stakind" => int_custom_typanalyze_stakind,
        "int_custom_sel" | "int_custom_joinsel" => int_custom_sel,
        "int_custom_eq" => int_custom_eq,
        "int_custom_ne" => int_custom_ne,
        "int_custom_lt" => int_custom_lt,
        "int_custom_le" => int_custom_le,
        "int_custom_gt" => int_custom_gt,
        "int_custom_ge" => int_custom_ge,
        "int_custom_cmp" => int_custom_cmp,
        _ => return None,
    })
}

pub fn init_seams() {
    planner::ext_selfuncs::register_restriction_estimator("int_custom_sel", int_custom_sel_impl);
    planner::ext_selfuncs::register_join_estimator("int_custom_joinsel", int_custom_joinsel_impl);
    dfmgr::register_builtin_library(dfmgr::BuiltinLibraryEntry {
        name: LIBRARY,
        lookup,
        pg_init: None,
    });
}
