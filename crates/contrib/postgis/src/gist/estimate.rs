//! Estimación de selectividad y estadísticas ND (`gserialized_estimate.c`):
//! histograma 2D/ND que guarda `ANALYZE` (kinds 103/102), estimadores
//! `gserialized_gist_sel_*` / `joinsel_*`, y las funciones de depuración
//! `_postgis_stats`, `_postgis_selectivity`, `_postgis_join_selectivity`.

use commands_analyze::{FetchSource, VacAttrStats};
use datum::Datum;
use planner::ext_selfuncs::{
    get_join_variables, get_restriction_variable, JoinEstimatorArgs, RestrictionEstimatorArgs,
};
use planner::run::PlannerRun;
use types_error::PgResult;
use types_fmgr::{FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};

use super::bbox::get_gbox;
use super::{elog_error, varlena_datum};
use crate::lw::GBox;

pub const STATISTIC_KIND_ND: i16 = 102;
pub const STATISTIC_KIND_2D: i16 = 103;
const STATISTIC_SLOT_ND: usize = 3;
const STATISTIC_SLOT_2D: usize = 4;

const ND_DIMS: usize = 4;
const SDFACTOR: f64 = 3.25;
const MIN_DIMENSION_WIDTH: f64 = 0.000000001;
const MAX_DIMENSION_WIDTH: f64 = 1.0E+20;
const DEFAULT_ND_SEL: f64 = 0.0001;
const DEFAULT_ND_JOINSEL: f64 = 0.001;
const FALLBACK_ND_SEL: f64 = 0.2;
const MAX_NUM_BINS: i32 = 50;
const BIN_MIN_SIZE: i32 = 10;

// Disposición de ND_STATS como arreglo de float4.
const HDR: usize = 19;
const O_NDIMS: usize = 0;
const O_SIZE: usize = 1;
const O_EMIN: usize = 5;
const O_EMAX: usize = 9;
const O_TABLE: usize = 13;
const O_SAMPLE: usize = 14;
const O_NOTNULL: usize = 15;
const O_HFEAT: usize = 16;
const O_HCELLS: usize = 17;
const O_COVERED: usize = 18;

#[derive(Clone, Copy, Default, Debug)]
pub(super) struct NdBox {
    pub(super) min: [f32; ND_DIMS],
    pub(super) max: [f32; ND_DIMS],
}

#[derive(Clone, Copy, Default)]
struct NdIBox {
    min: [i32; ND_DIMS],
    max: [i32; ND_DIMS],
}

pub(super) struct NdStats(Vec<f32>);

impl NdStats {
    fn ndims_f(&self) -> f32 {
        self.0[O_NDIMS]
    }
    fn ndims(&self) -> usize {
        self.0[O_NDIMS] as i32 as usize
    }
    fn size(&self, d: usize) -> f32 {
        self.0[O_SIZE + d]
    }
    pub(super) fn extent_pub(&self) -> NdBox {
        self.extent()
    }
    fn extent(&self) -> NdBox {
        let mut b = NdBox::default();
        for d in 0..ND_DIMS {
            b.min[d] = self.0[O_EMIN + d];
            b.max[d] = self.0[O_EMAX + d];
        }
        b
    }
    fn f(&self, o: usize) -> f32 {
        self.0[o]
    }
    fn value_index(&self, at: &[i32; ND_DIMS]) -> i32 {
        let mut accum: i32 = 1;
        let mut vdx: i32 = 0;
        for d in 0..self.ndims() {
            let size = self.size(d) as i32;
            if at[d] < 0 || at[d] >= size {
                return -1;
            }
            vdx += at[d] * accum;
            accum *= size;
        }
        vdx
    }
    fn value(&self, at: &[i32; ND_DIMS]) -> f32 {
        let i = self.value_index(at);
        self.0.get((HDR as i64 + i as i64) as usize).copied().unwrap_or(0.0)
    }
}

fn roundf_i(x: f32) -> i32 {
    x.round() as i32
}

// ---------------------------------------------------------------------------
// printf %g
// ---------------------------------------------------------------------------

fn fmt_g(v: f64, prec: usize) -> String {
    if v.is_nan() {
        return if v.is_sign_negative() { "-nan".into() } else { "nan".into() };
    }
    if v.is_infinite() {
        return if v < 0.0 { "-inf".into() } else { "inf".into() };
    }
    if v == 0.0 {
        return if v.is_sign_negative() { "-0".into() } else { "0".into() };
    }
    let p = if prec == 0 { 1 } else { prec };
    let sci = format!("{:.*e}", p - 1, v);
    let (mant, exp) = sci.split_once('e').unwrap();
    let x: i32 = exp.parse().unwrap();
    let strip = |s: &str| -> String {
        if s.contains('.') {
            s.trim_end_matches('0').trim_end_matches('.').to_string()
        } else {
            s.to_string()
        }
    };
    if x < -4 || x >= p as i32 {
        let m = strip(mant);
        format!("{}e{}{:02}", m, if x < 0 { '-' } else { '+' }, x.abs())
    } else {
        let decimals = (p as i32 - 1 - x).max(0) as usize;
        strip(&format!("{:.*}", decimals, v))
    }
}

fn nd_box_to_json(b: &NdBox, ndims: usize) -> String {
    let mut s = String::from("{\"min\":[");
    for d in 0..ndims {
        if d > 0 {
            s.push(',');
        }
        s.push_str(&fmt_g(b.min[d] as f64, 6));
    }
    s.push_str("],\"max\":[");
    for d in 0..ndims {
        if d > 0 {
            s.push(',');
        }
        s.push_str(&fmt_g(b.max[d] as f64, 6));
    }
    s.push_str("]}");
    s
}

fn nd_stats_to_json(st: &NdStats) -> String {
    let ndims = roundf_i(st.ndims_f()) as usize;
    let mut s = String::from("{");
    s.push_str(&format!("\"ndims\":{},", ndims));
    s.push_str("\"size\":[");
    for d in 0..ndims {
        if d > 0 {
            s.push(',');
        }
        s.push_str(&format!("{}", roundf_i(st.size(d))));
    }
    s.push_str("],");
    s.push_str(&format!("\"extent\":{},", nd_box_to_json(&st.extent(), ndims)));
    s.push_str(&format!("\"table_features\":{},", roundf_i(st.f(O_TABLE))));
    s.push_str(&format!("\"sample_features\":{},", roundf_i(st.f(O_SAMPLE))));
    s.push_str(&format!("\"not_null_features\":{},", roundf_i(st.f(O_NOTNULL))));
    s.push_str(&format!("\"histogram_features\":{},", roundf_i(st.f(O_HFEAT))));
    s.push_str(&format!("\"histogram_cells\":{},", roundf_i(st.f(O_HCELLS))));
    s.push_str(&format!("\"cells_covered\":{}", roundf_i(st.f(O_COVERED))));
    s.push('}');
    s
}

// ---------------------------------------------------------------------------
// ND_BOX
// ---------------------------------------------------------------------------

fn gbox_ndims(g: &GBox) -> usize {
    let mut d = 2;
    if g.z {
        d += 1;
    }
    if g.m {
        d += 1;
    }
    d
}

/// geography: la caja es siempre geocéntrica X/Y/Z (`FLAGS_GET_GEODETIC` en C).
fn geodetic_dims(payload: &[u8], gbox: &mut GBox) {
    if crate::gser::header(payload).map(|h| h.is_geodetic()).unwrap_or(false) {
        gbox.z = true;
        gbox.m = false;
    }
}

fn nd_box_from_gbox(g: &GBox) -> NdBox {
    let mut b = NdBox::default();
    let mut d = 0;
    b.min[d] = g.xmin as f32;
    b.max[d] = g.xmax as f32;
    d += 1;
    b.min[d] = g.ymin as f32;
    b.max[d] = g.ymax as f32;
    d += 1;
    if g.z {
        b.min[d] = g.zmin as f32;
        b.max[d] = g.zmax as f32;
        d += 1;
    }
    if g.m {
        b.min[d] = g.mmin as f32;
        b.max[d] = g.mmax as f32;
    }
    b
}

fn nd_box_init_bounds() -> NdBox {
    NdBox { min: [f32::MAX; ND_DIMS], max: [-f32::MAX; ND_DIMS] }
}

fn nd_box_merge(source: &NdBox, target: &mut NdBox) {
    for d in 0..ND_DIMS {
        target.min[d] = if target.min[d] < source.min[d] { target.min[d] } else { source.min[d] };
        target.max[d] = if target.max[d] > source.max[d] { target.max[d] } else { source.max[d] };
    }
}

fn nd_box_intersects(a: &NdBox, b: &NdBox, ndims: usize) -> bool {
    for d in 0..ndims {
        if a.min[d] > b.max[d] || a.max[d] < b.min[d] {
            return false;
        }
    }
    true
}

fn nd_box_contains(a: &NdBox, b: &NdBox, ndims: usize) -> bool {
    for d in 0..ndims {
        if !(a.min[d] < b.min[d] && a.max[d] > b.max[d]) {
            return false;
        }
    }
    true
}

fn nd_box_expand(b: &mut NdBox, factor: f64) {
    for d in 0..ND_DIMS {
        let size = (b.max[d] - b.min[d]) as f64;
        if size < MIN_DIMENSION_WIDTH || size > MAX_DIMENSION_WIDTH {
            continue;
        }
        b.min[d] = (b.min[d] as f64 - size * factor / 2.0) as f32;
        b.max[d] = (b.max[d] as f64 + size * factor / 2.0) as f32;
    }
}

fn nd_box_overlap(st: &NdStats, b: &NdBox) -> NdIBox {
    let mut ib = NdIBox::default();
    for d in 0..st.ndims() {
        let smin = st.0[O_EMIN + d] as f64;
        let smax = st.0[O_EMAX + d] as f64;
        let width = smax - smin;
        if width < MIN_DIMENSION_WIDTH {
            let v = st.0[O_EMIN + d] as i32;
            ib.min[d] = v;
            ib.max[d] = v;
        } else {
            let size = roundf_i(st.size(d));
            ib.min[d] = (size as f64 * (b.min[d] as f64 - smin) / width).floor() as i32;
            ib.max[d] = (size as f64 * (b.max[d] as f64 - smin) / width).floor() as i32;
            ib.min[d] = ib.min[d].max(0);
            ib.max[d] = ib.max[d].min(size - 1);
        }
    }
    ib
}

fn nd_box_ratio(cover: &NdBox, target: &NdBox, ndims: usize) -> f64 {
    let mut fully = true;
    for d in 0..ndims {
        if cover.max[d] <= target.min[d] || cover.min[d] >= target.max[d] {
            return 0.0;
        }
        if cover.min[d] > target.min[d] || cover.max[d] < target.max[d] {
            fully = false;
        }
    }
    if fully {
        return 1.0;
    }
    let mut ivol = 1.0f64;
    let mut refvol = 1.0f64;
    for d in 0..ndims {
        let width = (target.max[d] - target.min[d]) as f64;
        let cmin = cover.min[d];
        let tmin = target.min[d];
        let cmax = cover.max[d];
        let tmax = target.max[d];
        let imin = (if cmin > tmin { cmin } else { tmin }) as f64;
        let imax = (if cmax < tmax { cmax } else { tmax }) as f64;
        let iwidth = if imax - imin > 0.0 { imax - imin } else { 0.0 };
        refvol *= width;
        ivol *= iwidth;
    }
    if refvol == 0.0 {
        return refvol;
    }
    ivol / refvol
}

fn nd_increment(ib: &NdIBox, ndims: usize, counter: &mut [i32; ND_DIMS]) -> bool {
    let mut d = 0;
    while d < ndims {
        if counter[d] < ib.max[d] {
            counter[d] += 1;
            break;
        }
        counter[d] = ib.min[d];
        d += 1;
    }
    d != ndims
}

fn nd_box_array_distribution(
    boxes: &[Option<NdBox>],
    extent: &NdBox,
    ndims: usize,
    distribution: &mut [f64; ND_DIMS],
) {
    let num_boxes = boxes.len() as i32;
    let num_bins = (num_boxes / BIN_MIN_SIZE).max(2).min(MAX_NUM_BINS);
    let mut counts = vec![0i32; num_bins as usize];
    for d in 0..ndims {
        counts.iter_mut().for_each(|c| *c = 0);
        let smin = extent.min[d] as f64;
        let smax = extent.max[d] as f64;
        let swidth = smax - smin;
        if swidth < MIN_DIMENSION_WIDTH || swidth > MAX_DIMENSION_WIDTH {
            distribution[d] = 0.0;
            continue;
        }
        for b in boxes.iter() {
            let Some(b) = b else { continue };
            let minoffset = b.min[d] as f64 - smin;
            let maxoffset = b.max[d] as f64 - smin;
            if minoffset < 0.0 || minoffset > swidth || maxoffset < 0.0 || maxoffset > swidth {
                continue;
            }
            let bmin = (num_bins as f64 * minoffset / swidth).floor() as i32;
            let mut bmax = (num_bins as f64 * maxoffset / swidth).floor() as i32;
            if bmax >= num_bins {
                bmax = num_bins - 1;
            }
            for k in bmin..=bmax {
                counts[k as usize] += 1;
            }
        }
        counts.sort();
        distribution[d] = (counts[counts.len() - 1] - counts[0]) as f64;
    }
}

fn total_double(vals: &[f64]) -> f64 {
    let mut total: f32 = 0.0;
    for v in vals {
        total = (total as f64 + *v) as f32;
    }
    total as f64
}

fn histogram_cell_budget(total_rows: f64, ndims: i32, attstattarget: i32) -> i32 {
    if ndims <= 0 {
        return 0;
    }
    let attstattarget = if attstattarget <= 0 { 1 } else { attstattarget };
    let mut budget = (attstattarget as f64).powf(ndims as f64);
    let dims_cap = ndims as f64 * 100000.0;
    if budget > dims_cap {
        budget = dims_cap;
    }
    if total_rows <= 0.0 {
        return 0;
    }
    let mut rows_cap = 10.0 * ndims as f64 * total_rows;
    if rows_cap < 0.0 {
        rows_cap = 0.0;
    }
    if rows_cap > i32::MAX as f64 {
        rows_cap = i32::MAX as f64;
    }
    if budget > rows_cap {
        budget = rows_cap;
    }
    if budget >= i32::MAX as f64 {
        return i32::MAX;
    }
    if budget <= 0.0 {
        return 0;
    }
    budget as i32
}

fn histogram_axis_cells(target: i32, histo_ndims: i32, edge_ratio: f64) -> i32 {
    if target <= 0 || histo_ndims <= 0 {
        return 1;
    }
    if !(edge_ratio > 0.0) || !edge_ratio.is_finite() {
        return 1;
    }
    let scaled = target as f64 * histo_ndims as f64 * edge_ratio;
    if !(scaled > 0.0) || !scaled.is_finite() {
        return 1;
    }
    let axis = scaled.powf(1.0 / histo_ndims as f64);
    if !(axis > 0.0) || !axis.is_finite() {
        return 1;
    }
    if axis >= i32::MAX as f64 {
        return i32::MAX;
    }
    if axis <= 1.0 {
        return 1;
    }
    axis as i32
}

fn gbox_is_valid(g: &GBox) -> bool {
    let ok = |v: f64| v.is_finite();
    if !(ok(g.xmin) && ok(g.xmax) && ok(g.ymin) && ok(g.ymax)) {
        return false;
    }
    if g.z && !(ok(g.zmin) && ok(g.zmax)) {
        return false;
    }
    if g.m && !(ok(g.mmin) && ok(g.mmax)) {
        return false;
    }
    true
}

// ---------------------------------------------------------------------------
// ANALYZE
// ---------------------------------------------------------------------------

fn compute_stats_mode(
    stats: &mut VacAttrStats<'_>,
    fetch: &FetchSource<'_, '_>,
    sample_rows: i32,
    total_rows: f64,
    mode: i32,
) -> PgResult<()> {
    let mut notnull_cnt: i32 = 0;
    let mut null_cnt: i32 = 0;
    let mut histogram_features: i32 = 0;
    let mut total_width = 0.0f64;
    let mut total_cell_count = 0.0f64;
    let mut sum = NdBox::default();
    let mut avg = NdBox::default();
    let mut stddev = NdBox::default();
    let mut histo_extent = NdBox::default();
    let mut ndims: usize = 2;
    let mut sample_boxes: Vec<Option<NdBox>> = Vec::with_capacity(sample_rows.max(0) as usize);
    let mut sample_extent = NdBox::default();
    let attnum = stats.tupattnum();
    let mcx = stats.anl_mcx();

    for i in 0..sample_rows.max(0) as usize {
        let (d, isnull) = fetch.fetch(i, attnum);
        if isnull {
            null_cnt += 1;
            continue;
        }
        // SAFETY: datum varlena no nulo de la muestra.
        let pv = unsafe { types_fmgr::datum_varlena_packed(d, mcx)? };
        let payload = pv.data();
        let Some(mut gbox) = get_gbox(payload) else { continue };
        geodetic_dims(payload, &mut gbox);
        if mode == 2 {
            gbox.z = false;
            gbox.m = false;
            gbox.zmin = 0.0;
            gbox.zmax = 0.0;
            gbox.mmin = 0.0;
            gbox.mmax = 0.0;
        }
        if !gbox_is_valid(&gbox) {
            continue;
        }
        if mode != 2 {
            ndims = ndims.max(gbox_ndims(&gbox));
        }
        let nb = nd_box_from_gbox(&gbox);
        sample_boxes.push(Some(nb));
        if notnull_cnt == 0 {
            sample_extent = nd_box_init_bounds();
        }
        nd_box_merge(&nb, &mut sample_extent);
        total_width += (payload.len() + 4) as f64;
        for dd in 0..ndims {
            sum.min[dd] += nb.min[dd];
            sum.max[dd] += nb.max[dd];
        }
        notnull_cnt += 1;
    }

    let histo_cells_target =
        histogram_cell_budget(total_rows, ndims as i32, stats.attstattarget());

    if notnull_cnt == 0 {
        stats.set_stats_valid(false);
        return Ok(());
    }

    for d in 0..ndims {
        avg.min[d] = sum.min[d] / notnull_cnt as f32;
        avg.max[d] = sum.max[d] / notnull_cnt as f32;
        for b in sample_boxes.iter().flatten() {
            stddev.min[d] += (b.min[d] - avg.min[d]) * (b.min[d] - avg.min[d]);
            stddev.max[d] += (b.max[d] - avg.max[d]) * (b.max[d] - avg.max[d]);
        }
        stddev.min[d] = ((stddev.min[d] / notnull_cnt as f32) as f64).sqrt() as f32;
        stddev.max[d] = ((stddev.max[d] / notnull_cnt as f32) as f64).sqrt() as f32;

        let lo = avg.min[d] as f64 - SDFACTOR * stddev.min[d] as f64;
        let se_min = sample_extent.min[d] as f64;
        histo_extent.min[d] = (if lo > se_min { lo } else { se_min }) as f32;
        let hi = avg.max[d] as f64 + SDFACTOR * stddev.max[d] as f64;
        let se_max = sample_extent.max[d] as f64;
        histo_extent.max[d] = (if hi < se_max { hi } else { se_max }) as f32;
    }

    let mut histo_extent_new = nd_box_init_bounds();
    for slot in sample_boxes.iter_mut() {
        let b = slot.unwrap();
        if !nd_box_intersects(&histo_extent, &b, ndims) {
            *slot = None;
            continue;
        }
        nd_box_merge(&b, &mut histo_extent_new);
    }
    nd_box_expand(&mut histo_extent_new, 0.01);
    histo_extent = histo_extent_new;

    let mut sample_distribution = [0f64; ND_DIMS];
    nd_box_array_distribution(&sample_boxes, &histo_extent, ndims, &mut sample_distribution);

    let mut histo_ndims = 0;
    for d in 0..ndims {
        if sample_distribution[d] > 0.0 {
            histo_ndims += 1;
        }
    }
    let mut histo_size = [0i32; ND_DIMS];
    let mut histo_cells_new: i32 = 1;
    if histo_ndims == 0 {
        for d in 0..ndims {
            histo_size[d] = (histo_cells_target as f64).powf(1.0 / ndims as f64) as i32;
            if histo_size[d] == 0 {
                histo_size[d] = 1;
            }
            histo_cells_new = histo_cells_new.wrapping_mul(histo_size[d]);
        }
    } else {
        let total_distribution = total_double(&sample_distribution[..ndims]);
        for d in 0..ndims {
            if sample_distribution[d] == 0.0 {
                histo_size[d] = 1;
            } else {
                let edge_ratio = (sample_distribution[d] as f32) / (total_distribution as f32);
                histo_size[d] =
                    histogram_axis_cells(histo_cells_target, histo_ndims, edge_ratio as f64);
            }
            histo_cells_new = histo_cells_new.wrapping_mul(histo_size[d]);
        }
    }
    let histo_cells = histo_cells_new;

    let mut v = vec![0f32; HDR + histo_cells.max(0) as usize];
    v[O_NDIMS] = ndims as f32;
    for d in 0..ND_DIMS {
        v[O_EMIN + d] = histo_extent.min[d];
        v[O_EMAX + d] = histo_extent.max[d];
    }
    v[O_SAMPLE] = sample_rows as f32;
    v[O_TABLE] = total_rows as f32;
    v[O_NOTNULL] = notnull_cnt as f32;
    for d in 0..ndims {
        v[O_SIZE + d] = histo_size[d] as f32;
    }
    let mut nd_stats = NdStats(v);

    for b in sample_boxes.iter() {
        let Some(nd_box) = b else { continue };
        let ib = nd_box_overlap(&nd_stats, nd_box);
        let mut at = [0i32; ND_DIMS];
        let mut num_cells = 0.0f64;
        let mut min = [0f64; ND_DIMS];
        let mut cellsize = [0f64; ND_DIMS];
        let nd = nd_stats.ndims();
        for d in 0..nd {
            at[d] = ib.min[d];
            min[d] = nd_stats.0[O_EMIN + d] as f64;
            let max = nd_stats.0[O_EMAX + d] as f64;
            cellsize[d] = (max - min[d]) / nd_stats.size(d) as f64;
        }
        loop {
            let mut cell = NdBox::default();
            for d in 0..nd {
                cell.min[d] = (min[d] + (at[d] + 0) as f64 * cellsize[d]) as f32;
                cell.max[d] = (min[d] + (at[d] + 1) as f64 * cellsize[d]) as f32;
            }
            let ratio = nd_box_ratio(&cell, nd_box, nd);
            let idx = nd_stats.value_index(&at);
            let slot = (HDR as i64 + idx as i64) as usize;
            nd_stats.0[slot] = (nd_stats.0[slot] as f64 + ratio) as f32;
            num_cells += ratio;
            if !nd_increment(&ib, nd, &mut at) {
                break;
            }
        }
        total_cell_count += num_cells;
        histogram_features += 1;
    }

    if histogram_features == 0 {
        let _ = elog::ereport(types_error::NOTICE)
            .errmsg(" no features lie in the stats histogram, invalid stats".to_string())
            .finish(types_error::ErrorLocation::new(file!(), line!() as i32, "compute_stats"));
        stats.set_stats_valid(false);
        return Ok(());
    }

    nd_stats.0[O_HFEAT] = histogram_features as f32;
    nd_stats.0[O_HCELLS] = histo_cells as f32;
    nd_stats.0[O_COVERED] = total_cell_count as f32;

    let (slot, kind) = if mode == 2 {
        (STATISTIC_SLOT_2D, STATISTIC_KIND_2D)
    } else {
        (STATISTIC_SLOT_ND, STATISTIC_KIND_ND)
    };
    stats.set_stats_slot(slot, kind, 0, 0, &nd_stats.0, None)?;
    stats.set_stanullfrac(null_cnt as f32 / sample_rows as f32);
    stats.set_stawidth((total_width / notnull_cnt as f64) as i32);
    stats.set_stadistinct(-1.0);
    stats.set_stats_valid(true);
    Ok(())
}

fn compute_gserialized_stats(
    stats: &mut VacAttrStats<'_>,
    fetch: &FetchSource<'_, '_>,
    sample_rows: i32,
    total_rows: f64,
) -> PgResult<()> {
    compute_stats_mode(stats, fetch, sample_rows, total_rows, 2)?;
    if stats_valid_flag(stats) {
        compute_stats_mode(stats, fetch, sample_rows, total_rows, 0)?;
    }
    Ok(())
}

fn stats_valid_flag(stats: &VacAttrStats<'_>) -> bool {
    stats.is_stats_valid()
}

fn fc_analyze_nd(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let ok = commands_analyze::with_typanalyze_stats(fcinfo, |stats| {
        stats.std_typanalyze_then(compute_gserialized_stats)
    })?;
    Ok(Datum::from_bool(ok))
}

// ---------------------------------------------------------------------------
// Selectividad
// ---------------------------------------------------------------------------

fn notice(msg: &str, func: &'static str) {
    let _ = elog::ereport(types_error::NOTICE)
        .errmsg(msg.to_string())
        .finish(types_error::ErrorLocation::new(file!(), line!() as i32, func));
}

fn estimate_selectivity(g: &GBox, st: Option<&NdStats>, mode: i32) -> f64 {
    let Some(st) = st else {
        notice(" estimate_selectivity called with null input", "estimate_selectivity");
        return FALLBACK_ND_SEL;
    };
    let mut ndims_max = {
        let a = st.ndims_f();
        let b = gbox_ndims(g) as f32;
        (if a > b { a } else { b }) as i32 as usize
    };
    let nd_box = nd_box_from_gbox(g);
    if mode == 2 {
        ndims_max = 2;
    }
    let extent = st.extent();
    if !nd_box_intersects(&nd_box, &extent, ndims_max) {
        return 0.0;
    }
    if nd_box_contains(&nd_box, &extent, ndims_max) {
        return 1.0;
    }
    let ib = nd_box_overlap(st, &nd_box);
    let nd = st.ndims();
    let mut at = [0i32; ND_DIMS];
    let mut cell_size = [0f64; ND_DIMS];
    let mut min = [0f64; ND_DIMS];
    for d in 0..nd {
        min[d] = st.0[O_EMIN + d] as f64;
        let max = st.0[O_EMAX + d] as f64;
        cell_size[d] = (max - min[d]) / st.size(d) as f64;
        at[d] = ib.min[d];
    }
    let mut total_count = 0.0f64;
    let mut ib = ib;
    loop {
        let mut cell = NdBox::default();
        for d in 0..nd {
            cell.min[d] = (min[d] + (at[d] + 0) as f64 * cell_size[d]) as f32;
            cell.max[d] = (min[d] + (at[d] + 1) as f64 * cell_size[d]) as f32;
        }
        let ratio = nd_box_ratio(&nd_box, &cell, nd) as f32;
        let cell_count = st.value(&at);
        total_count += cell_count as f64 * ratio as f64;
        if !nd_increment(&ib, nd, &mut at) {
            break;
        }
        let _ = &mut ib;
    }
    let mut selectivity = total_count / st.f(O_HFEAT) as f64;
    if selectivity > 1.0 {
        selectivity = 1.0;
    } else if selectivity < 0.0 {
        selectivity = 0.0;
    }
    selectivity
}

fn estimate_join_selectivity(s1: &NdStats, s2: &NdStats) -> f64 {
    let (s1, s2) = if roundf_i(s1.f(O_HCELLS)) > roundf_i(s2.f(O_HCELLS)) { (s2, s1) } else { (s1, s2) };
    let ntuples_not_null1 = s1.f(O_TABLE) as f64 * (s1.f(O_NOTNULL) as f64 / s1.f(O_SAMPLE) as f64);
    let ntuples_not_null2 = s2.f(O_TABLE) as f64 * (s2.f(O_NOTNULL) as f64 / s2.f(O_SAMPLE) as f64);
    let ntuples_max = ntuples_not_null1 * ntuples_not_null2;
    let ndims1 = roundf_i(s1.ndims_f()) as usize;
    let ndims2 = roundf_i(s2.ndims_f()) as usize;
    let ndims = ndims1.max(ndims2);
    let extent1 = s1.extent();
    let extent2 = s2.extent();
    if !nd_box_intersects(&extent1, &extent2, ndims) {
        return 0.0;
    }
    let mut ibox1 = nd_box_overlap(s1, &extent2);
    let mut at1 = [0i32; ND_DIMS];
    let mut min1 = [0f64; ND_DIMS];
    let mut cellsize1 = [0f64; ND_DIMS];
    let mut min2 = [0f64; ND_DIMS];
    let mut cellsize2 = [0f64; ND_DIMS];
    for d in 0..ndims1 {
        at1[d] = ibox1.min[d];
        min1[d] = s1.0[O_EMIN + d] as f64;
        let width = (s1.0[O_EMAX + d] - s1.0[O_EMIN + d]) as f64;
        cellsize1[d] = width / roundf_i(s1.size(d)) as f64;
    }
    for d in 0..ndims2 {
        min2[d] = s2.0[O_EMIN + d] as f64;
        let width = (s2.0[O_EMAX + d] - s2.0[O_EMIN + d]) as f64;
        cellsize2[d] = width / roundf_i(s2.size(d)) as f64;
    }
    let mut val = 0.0f64;
    loop {
        let mut cell1 = NdBox::default();
        for d in 0..ndims1 {
            cell1.min[d] = (min1[d] + (at1[d] + 0) as f64 * cellsize1[d]) as f32;
            cell1.max[d] = (min1[d] + (at1[d] + 1) as f64 * cellsize1[d]) as f32;
        }
        let mut ibox2 = nd_box_overlap(s2, &cell1);
        let mut at2 = [0i32; ND_DIMS];
        for d in 0..ndims2 {
            at2[d] = ibox2.min[d];
        }
        let val1 = s1.value(&at1) as f64;
        loop {
            let mut cell2 = NdBox::default();
            for d in 0..ndims2 {
                cell2.min[d] = (min2[d] + (at2[d] + 0) as f64 * cellsize2[d]) as f32;
                cell2.max[d] = (min2[d] + (at2[d] + 1) as f64 * cellsize2[d]) as f32;
            }
            let ratio2 = nd_box_ratio(&cell1, &cell2, ndims1.max(ndims2));
            let val2 = s2.value(&at2) as f64;
            val += val1 * (val2 * ratio2);
            if !nd_increment(&ibox2, ndims2, &mut at2) {
                break;
            }
            let _ = &mut ibox2;
        }
        if !nd_increment(&ibox1, ndims1, &mut at1) {
            break;
        }
        let _ = &mut ibox1;
    }
    val *= (s1.f(O_TABLE) / s1.f(O_SAMPLE)) as f64;
    val *= (s2.f(O_TABLE) / s2.f(O_SAMPLE)) as f64;
    let selectivity = val / ntuples_max;
    let sel = selectivity as f32 as f64;
    let _ = sel;
    if selectivity.is_nan() || !selectivity.is_finite() || selectivity < 0.0 {
        DEFAULT_ND_JOINSEL
    } else if selectivity > 1.0 {
        1.0
    } else {
        selectivity
    }
}

fn slot_stats(
    v: &planner::ext_selfuncs::VariableStatData<'_>,
    mode: i32,
) -> PgResult<Option<NdStats>> {
    let kind = if mode == 2 { STATISTIC_KIND_2D } else { STATISTIC_KIND_ND };
    match v.slot(kind, 0) {
        None => Ok(None),
        Some(s) => Ok(Some(NdStats(s.numbers()?.to_vec()))),
    }
}

fn sel_internal<'mcx>(
    run: &mut PlannerRun<'mcx>,
    req: &RestrictionEstimatorArgs<'_>,
    mode: i32,
) -> PgResult<f64> {
    let Some((vardata, other, _varonleft)) = get_restriction_variable(run, req.args, req.varrelid)?
    else {
        return Ok(DEFAULT_ND_SEL);
    };
    let Some(c) = other.as_const() else { return Ok(DEFAULT_ND_SEL) };
    if c.constisnull {
        return Ok(DEFAULT_ND_SEL);
    }
    // SAFETY: constante geometry no nula.
    let pv = unsafe { types_fmgr::datum_varlena_packed(c.constvalue, run.mcx)? };
    let Some(mut search_box) = get_gbox(pv.data()) else {
        return Ok(0.0);
    };
    geodetic_dims(pv.data(), &mut search_box);
    if vardata.stats.is_none() {
        return Ok(DEFAULT_ND_SEL);
    }
    let st = slot_stats(&vardata, mode)?;
    Ok(estimate_selectivity(&search_box, st.as_ref(), mode))
}

fn sel_2d<'mcx>(run: &mut PlannerRun<'mcx>, r: &RestrictionEstimatorArgs<'_>) -> PgResult<f64> {
    sel_internal(run, r, 2)
}
fn sel_nd<'mcx>(run: &mut PlannerRun<'mcx>, r: &RestrictionEstimatorArgs<'_>) -> PgResult<f64> {
    sel_internal(run, r, 0)
}

/// `gserialized_joinsel_internal` de C: sin las comprobaciones de nº de
/// argumentos ni de tipo de join que hace `gserialized_gist_joinsel`. Es el
/// camino de `postgis_index_supportfn` (la función tiene 2 o 3 argumentos y el
/// join puede ser de cualquier tipo).
fn joinsel_internal_raw<'mcx>(
    run: &mut PlannerRun<'mcx>,
    req: &JoinEstimatorArgs<'_, 'mcx>,
    mode: i32,
) -> PgResult<f64> {
    let Some(sjinfo) = req.sjinfo else { return Ok(DEFAULT_ND_JOINSEL) };
    // C usa linitial/lsecond sobre los argumentos de la función (pueden ser 3,
    // p. ej. ST_DWithin): solo los dos primeros.
    if req.args.len() < 2 {
        return Ok(DEFAULT_ND_JOINSEL);
    }
    let (v1, v2, _rev) = get_join_variables(run, &req.args[..2], sjinfo)?;
    if v1.var.is_none() || v2.var.is_none() {
        return Ok(DEFAULT_ND_JOINSEL);
    }
    let (Some(s1), Some(s2)) = (slot_stats(&v1, mode)?, slot_stats(&v2, mode)?) else {
        return Ok(DEFAULT_ND_JOINSEL);
    };
    Ok(estimate_join_selectivity(&s1, &s2))
}

/// `gserialized_gist_joinsel`: valida y delega.
fn joinsel_internal<'mcx>(
    run: &mut PlannerRun<'mcx>,
    req: &JoinEstimatorArgs<'_, 'mcx>,
    mode: i32,
) -> PgResult<f64> {
    if req.args.len() != 2 {
        return Ok(DEFAULT_ND_JOINSEL);
    }
    if req.jointype != types_pathnodes::JOIN_INNER {
        return Ok(DEFAULT_ND_JOINSEL);
    }
    joinsel_internal_raw(run, req, mode)
}

fn joinsel_internal_2d<'mcx>(run: &mut PlannerRun<'mcx>, r: &JoinEstimatorArgs<'_, 'mcx>) -> PgResult<f64> {
    joinsel_internal_raw(run, r, 2)
}

fn joinsel_2d<'mcx>(run: &mut PlannerRun<'mcx>, r: &JoinEstimatorArgs<'_, 'mcx>) -> PgResult<f64> {
    joinsel_internal(run, r, 2)
}
fn joinsel_nd<'mcx>(run: &mut PlannerRun<'mcx>, r: &JoinEstimatorArgs<'_, 'mcx>) -> PgResult<f64> {
    joinsel_internal(run, r, 0)
}

// Los estimadores no se llaman por fmgr; estos símbolos solo permiten
// CREATE FUNCTION / CREATE OPERATOR.
fn fc_sel_stub(_f: Option<&mut FmgrInfo>, _fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(Datum::from_f64(DEFAULT_ND_SEL))
}
fn fc_joinsel_stub(_f: Option<&mut FmgrInfo>, _fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(Datum::from_f64(DEFAULT_ND_JOINSEL))
}

// ---------------------------------------------------------------------------
// Funciones de depuración
// ---------------------------------------------------------------------------

fn text_mode(fcinfo: &Fcinfo, i: usize) -> PgResult<i32> {
    if fcinfo.argisnull(i) {
        return Ok(2);
    }
    let t = crate::arg_bytes(fcinfo, i)?;
    if t.is_empty() {
        return Ok(2);
    }
    Ok(if t[0] == b'N' { 0 } else { 2 })
}

fn rel_name(fcinfo: &Fcinfo, relid: types_core::Oid) -> PgResult<String> {
    Ok(lsyscache::get_rel_name(fcinfo.result_mcx(), relid)?
        .map(|s| s.to_string())
        .unwrap_or_default())
}

fn get_nd_stats(
    fcinfo: &Fcinfo,
    relid: types_core::Oid,
    attnum: i16,
    mode: i32,
    only_parent: bool,
) -> PgResult<Option<NdStats>> {
    let kind = if mode == 2 { STATISTIC_KIND_2D } else { STATISTIC_KIND_ND };
    let mcx = fcinfo.result_mcx();
    let mut bundle = None;
    if !only_parent {
        bundle = syscache_seams::lookup_pg_statistic_bundle::call(mcx, relid, attnum, true)?;
    }
    if only_parent || bundle.is_none() {
        bundle = syscache_seams::lookup_pg_statistic_bundle::call(mcx, relid, attnum, false)?;
    }
    let Some(b) = bundle else { return Ok(None) };
    for s in b.slots.iter() {
        if s.kind == kind {
            return Ok(Some(NdStats(s.numbers()?.to_vec())));
        }
    }
    Ok(None)
}

pub(super) fn get_nd_stats_by_name(
    fcinfo: &Fcinfo,
    relid: types_core::Oid,
    att: &str,
    mode: i32,
    only_parent: bool,
) -> PgResult<Option<NdStats>> {
    let attnum = lsyscache::get_attnum(relid, att)?;
    if attnum == 0 {
        return Err(elog_error(format!("attribute \"{att}\" does not exist")));
    }
    get_nd_stats(fcinfo, relid, attnum, mode, only_parent)
}

fn text_arg(fcinfo: &Fcinfo, i: usize) -> PgResult<String> {
    Ok(String::from_utf8_lossy(&crate::arg_bytes(fcinfo, i)?).into_owned())
}

fn fc_postgis_stats(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let relid = fcinfo.arg_oid(0);
    let att = text_arg(fcinfo, 1)?;
    let mode = text_mode(fcinfo, 2)?;
    let st = get_nd_stats_by_name(fcinfo, relid, &att, mode, false)?;
    let Some(st) = st else {
        return Err(elog_error(format!(
            "stats for \"{}.{}\" do not exist",
            rel_name(fcinfo, relid)?,
            att
        )));
    };
    crate::ret_varlena(fcinfo, nd_stats_to_json(&st).as_bytes())
}

fn fc_postgis_sel(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let relid = fcinfo.arg_oid(0);
    let att = text_arg(fcinfo, 1)?;
    let mode = text_mode(fcinfo, 3)?;
    let st = get_nd_stats_by_name(fcinfo, relid, &att, mode, false)?;
    let Some(st) = st else {
        return Err(elog_error(format!(
            "stats for \"{}.{}\" do not exist",
            rel_name(fcinfo, relid)?,
            att
        )));
    };
    let g = crate::arg_bytes(fcinfo, 2)?;
    let Some(gbox) = get_gbox(&g) else {
        return Err(elog_error("unable to calculate bounding box from geometry"));
    };
    Ok(Datum::from_f64(estimate_selectivity(&gbox, Some(&st), mode)))
}

fn fc_postgis_joinsel(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let relid1 = fcinfo.arg_oid(0);
    let att1 = text_arg(fcinfo, 1)?;
    let relid2 = fcinfo.arg_oid(2);
    let att2 = text_arg(fcinfo, 3)?;
    let mode = 2;
    let s1 = get_nd_stats_by_name(fcinfo, relid1, &att1, mode, false)?;
    let s2 = get_nd_stats_by_name(fcinfo, relid2, &att2, mode, false)?;
    let Some(s1) = s1 else {
        return Err(elog_error(format!(
            "stats for \"{}.{}\" do not exist",
            rel_name(fcinfo, relid1)?,
            att1
        )));
    };
    let Some(s2) = s2 else {
        return Err(elog_error(format!(
            "stats for \"{}.{}\" do not exist",
            rel_name(fcinfo, relid2)?,
            att2
        )));
    };
    Ok(Datum::from_f64(estimate_join_selectivity(&s1, &s2)))
}

#[allow(dead_code)]
fn unused(fcinfo: &Fcinfo) -> PgResult<Datum> {
    varlena_datum(fcinfo, &[])
}

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "gserialized_analyze_nd" => fc_analyze_nd,
        "gserialized_estimated_extent" => super::extent::fc_estimated_extent,
        "gserialized_gist_sel_2d" | "gserialized_gist_sel_nd" => fc_sel_stub,
        "gserialized_gist_joinsel_2d" | "gserialized_gist_joinsel_nd" => fc_joinsel_stub,
        "_postgis_gserialized_stats" => fc_postgis_stats,
        "_postgis_gserialized_sel" => fc_postgis_sel,
        "_postgis_gserialized_joinsel" => fc_postgis_joinsel,
        _ => return None,
    })
}

pub fn register() {
    planner::ext_selfuncs::register_restriction_estimator("gserialized_gist_sel_2d", sel_2d);
    planner::ext_selfuncs::register_restriction_estimator("gserialized_gist_sel_nd", sel_nd);
    // Para `postgis_index_supportfn` (C llama a gserialized_joinsel_internal).
    planner::ext_selfuncs::register_join_estimator("gserialized_joinsel_internal_2d", joinsel_internal_2d);
    planner::ext_selfuncs::register_join_estimator("gserialized_gist_joinsel_2d", joinsel_2d);
    planner::ext_selfuncs::register_join_estimator("gserialized_gist_joinsel_nd", joinsel_nd);
}
