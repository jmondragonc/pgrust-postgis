//! Clase de operadores `gist_geometry_ops_2d` (`gserialized_gist_2d.c`).

use datum::Datum;
use pg_qsort::pg_qsort;
use types_error::PgResult;
use types_fmgr::{byref_result, FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};
use types_gist::{GistEntryVector, GistSplitVec, GISTENTRY};

use super::bbox::*;
use super::*;

const LIMIT_RATIO: f64 = 0.3333333333333333;
const INDEX_TUPLES_PER_PAGE: usize = 291;

fn key_box(d: Datum) -> Option<Box2df> {
    if d.as_usize() == 0 {
        None
    } else {
        Some(Box2df::from_bytes(&datum_fixed(d, Box2df::LEN)))
    }
}

fn box_datum(fcinfo: &Fcinfo, b: &Box2df) -> PgResult<Datum> {
    byref_result(fcinfo.result_mcx(), &b.to_bytes())
}

fn query_box(fcinfo: &Fcinfo, i: usize) -> PgResult<Option<Box2df>> {
    // SAFETY: argumento de consulta: geometry no nulo.
    let v = unsafe { fcinfo.arg_varlena_packed(i)? };
    Ok(get_box2df(v.data()))
}

fn fc_compress(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: protocolo GiST.
    let e = unsafe { entry_arg(fcinfo, 0) };
    if !e.leafkey {
        return Ok(fcinfo.arg(0));
    }
    let null_entry = |fcinfo: &Fcinfo| {
        entry_result(fcinfo, &GISTENTRY::init(Datum::null(), e.offset, false, e.page_is_leaf))
    };
    if e.key.as_usize() == 0 {
        return null_entry(fcinfo);
    }
    let payload = datum_payload(fcinfo, e.key)?;
    let Some(mut b) = get_box2df(&payload) else {
        return null_entry(fcinfo);
    };
    if b.is_empty() {
        let d = box_datum(fcinfo, &b)?;
        return entry_result(fcinfo, &GISTENTRY::init(d, e.offset, false, e.page_is_leaf));
    }
    if !b.xmax.is_finite() || !b.xmin.is_finite() || !b.ymax.is_finite() || !b.ymin.is_finite() {
        b.set_finite();
        let d = box_datum(fcinfo, &b)?;
        return entry_result(fcinfo, &GISTENTRY::init(d, e.offset, false, e.page_is_leaf));
    }
    b.validate();
    let d = box_datum(fcinfo, &b)?;
    entry_result(fcinfo, &GISTENTRY::init(d, e.offset, false, e.page_is_leaf))
}

fn fc_decompress(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(fcinfo.arg(0))
}

fn consistent_leaf(key: &Box2df, q: &Box2df, strategy: u16) -> bool {
    let (k, q) = (Some(key), Some(q));
    match strategy {
        RT_OVERLAP => overlaps(k, q),
        RT_SAME => equals(k, q),
        RT_CONTAINS | RT_OLD_CONTAINS => contains(k, q),
        RT_CONTAINED_BY | RT_OLD_CONTAINED_BY => within(k, q),
        RT_ABOVE => above(k, q),
        RT_BELOW => below(k, q),
        RT_RIGHT => right(k, q),
        RT_LEFT => left(k, q),
        RT_OVER_ABOVE => overabove(k, q),
        RT_OVER_BELOW => overbelow(k, q),
        RT_OVER_RIGHT => overright(k, q),
        RT_OVER_LEFT => overleft(k, q),
        _ => false,
    }
}

fn consistent_internal(key: &Box2df, q: &Box2df, strategy: u16) -> bool {
    let (k, q) = (Some(key), Some(q));
    match strategy {
        RT_OVERLAP => overlaps(k, q),
        RT_SAME | RT_CONTAINS | RT_OLD_CONTAINS => contains(k, q),
        RT_CONTAINED_BY | RT_OLD_CONTAINED_BY => overlaps(k, q),
        RT_ABOVE => !overbelow(k, q),
        RT_BELOW => !overabove(k, q),
        RT_RIGHT => !overleft(k, q),
        RT_LEFT => !overright(k, q),
        RT_OVER_ABOVE => !below(k, q),
        RT_OVER_BELOW => !above(k, q),
        RT_OVER_RIGHT => !left(k, q),
        RT_OVER_LEFT => !right(k, q),
        _ => false,
    }
}

fn fc_consistent(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: protocolo GiST.
    let e = unsafe { entry_arg(fcinfo, 0) };
    let strategy = fcinfo.arg(2).as_u32() as u16;
    let recheck = fcinfo.arg(4).as_usize() as *mut bool;
    // SAFETY: puntero de salida vivo en el marco del llamador.
    unsafe { *recheck = false };
    if fcinfo.arg(1).as_usize() == 0 {
        return Ok(Datum::from_bool(false));
    }
    let Some(key) = key_box(e.key) else { return Ok(Datum::from_bool(false)) };
    let Some(q) = query_box(fcinfo, 1)? else { return Ok(Datum::from_bool(false)) };
    let r = if e.page_is_leaf {
        consistent_leaf(&key, &q, strategy)
    } else {
        consistent_internal(&key, &q, strategy)
    };
    Ok(Datum::from_bool(r))
}

fn fc_distance(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: protocolo GiST.
    let e = unsafe { entry_arg(fcinfo, 0) };
    let strategy = fcinfo.arg(2).as_u32() as u16;
    let recheck = fcinfo.arg(4).as_usize() as *mut bool;
    if strategy != 13 && strategy != 14 {
        return Err(elog_error(format!("unrecognized strategy number: {strategy}")));
    }
    let Some(q) = query_box(fcinfo, 1)? else {
        return Ok(Datum::from_f64(f32::MAX as f64));
    };
    let Some(key) = key_box(e.key) else {
        return Ok(Datum::from_f64(f32::MAX as f64));
    };
    let d = distance(&key, &q);
    if strategy == 13 && e.page_is_leaf {
        // SAFETY: puntero de salida vivo.
        unsafe { *recheck = true };
    }
    Ok(Datum::from_f64(d))
}

const FLT_EPSILON: f32 = f32::EPSILON;

fn penalty_box(b1: &Box2df, b2: &Box2df) -> f32 {
    let (b1xmin, b1xmax, b1ymin, b1ymax) = (b1.xmin, b1.xmax, b1.ymin, b1.ymax);
    let (b2xmin, b2xmax, b2ymin, b2ymax) = (b2.xmin, b2.xmax, b2.ymin, b2.ymax);
    let pmin = |a: f32, b: f32| if a < b { a } else { b };
    let pmax = |a: f32, b: f32| if a > b { a } else { b };
    let uxmin = pmin(b1xmin, b2xmin);
    let uxmax = pmax(b1xmax, b2xmax);
    let uymin = pmin(b1ymin, b2ymin);
    let uymax = pmax(b1ymax, b2ymax);
    let b1dx = b1xmax - b1xmin;
    let b1dy = b1ymax - b1ymin;
    let udx = uxmax - uxmin;
    let udy = uymax - uymin;
    let uarea = udx * udy;
    let b1area = b1dx * b1dy;
    let uedge = udx + udy;
    let b1edge = b1dx + b1dy;
    let area_ext = uarea - b1area;
    let edge_ext = uedge - b1edge;
    if area_ext > FLT_EPSILON {
        return pack_float(area_ext, 1);
    } else if edge_ext > FLT_EPSILON {
        return pack_float(edge_ext, 0);
    }
    0.0
}

fn fc_penalty(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: protocolo GiST.
    let o = unsafe { entry_arg(fcinfo, 0) };
    let n = unsafe { entry_arg(fcinfo, 1) };
    let result = fcinfo.arg(2).as_usize() as *mut f32;
    let mut r = 0.0f32;
    if let (Some(b1), Some(b2)) = (key_box(o.key), key_box(n.key)) {
        if !b1.is_empty() && !b2.is_empty() {
            r = penalty_box(&b1, &b2);
        }
    }
    // SAFETY: puntero de salida vivo.
    unsafe { *result = r };
    Ok(fcinfo.arg(2))
}

fn fc_union(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: protocolo GiST.
    let ev = unsafe { &*(fcinfo.arg(0).as_usize() as *const GistEntryVector) };
    let sizep = fcinfo.arg(1).as_usize() as *mut i32;
    let mut u = key_box(ev.vector[0].key).unwrap_or_else(Box2df::empty);
    for i in 1..ev.n as usize {
        if let Some(c) = key_box(ev.vector[i].key) {
            u.merge(&c);
        }
    }
    // SAFETY: puntero de salida vivo.
    unsafe { *sizep = Box2df::LEN as i32 };
    box_datum(fcinfo, &u)
}

fn fc_same(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = key_box(fcinfo.arg(0));
    let b = key_box(fcinfo.arg(1));
    let r = fcinfo.arg(2).as_usize() as *mut bool;
    // SAFETY: puntero de salida vivo.
    unsafe { *r = equals(a.as_ref(), b.as_ref()) };
    Ok(fcinfo.arg(2))
}

// ---------------------------------------------------------------------------
// picksplit
// ---------------------------------------------------------------------------

fn fallback_split(fcinfo: &Fcinfo, ev: &GistEntryVector, v: &mut GistSplitVec) -> PgResult<()> {
    let maxoff = ev.n as usize - 1;
    let mut left: Vec<u16> = Vec::new();
    let mut right: Vec<u16> = Vec::new();
    let mut ul: Option<Box2df> = None;
    let mut ur: Option<Box2df> = None;
    for i in 1..=maxoff {
        let cur = key_box(ev.vector[i].key).unwrap_or_else(Box2df::empty);
        if i <= maxoff / 2 {
            left.push(i as u16);
            match &mut ul {
                None => ul = Some(cur),
                Some(u) => u.adjust(&cur),
            }
        } else {
            right.push(i as u16);
            match &mut ur {
                None => ur = Some(cur),
                Some(u) => u.adjust(&cur),
            }
        }
    }
    let mut ul = ul.unwrap_or_else(Box2df::empty);
    let mut ur = ur.unwrap_or_else(Box2df::empty);
    if v.spl_ldatum_exists {
        if let Some(b) = key_box(v.spl_ldatum) {
            ul.adjust(&b);
        }
    }
    if v.spl_rdatum_exists {
        if let Some(b) = key_box(v.spl_rdatum) {
            ur.adjust(&b);
        }
    }
    v.spl_left = left;
    v.spl_right = right;
    v.spl_ldatum = box_datum(fcinfo, &ul)?;
    v.spl_rdatum = box_datum(fcinfo, &ur)?;
    v.spl_ldatum_exists = false;
    v.spl_rdatum_exists = false;
    Ok(())
}

#[derive(Clone, Copy)]
struct CommonEntry {
    index: usize,
    delta: f32,
}

#[derive(Clone, Copy)]
struct SplitInterval {
    lower: f32,
    upper: f32,
}

struct Ctx {
    entries_count: usize,
    bounding: Box2df,
    first: bool,
    left_upper: f32,
    right_lower: f32,
    ratio: f32,
    overlap: f32,
    dim: usize,
    range: f32,
}

fn cmp_lower(a: &SplitInterval, b: &SplitInterval) -> i32 {
    let (l1, l2) = (a.lower, b.lower);
    if l1.is_nan() {
        if l2.is_nan() {
            0
        } else {
            1
        }
    } else if l2.is_nan() {
        -1
    } else if l1 < l2 {
        -1
    } else if l1 > l2 {
        1
    } else {
        0
    }
}

fn cmp_upper(a: &SplitInterval, b: &SplitInterval) -> i32 {
    let (u1, u2) = (a.upper, b.upper);
    if u1.is_nan() {
        if u2.is_nan() {
            0
        } else {
            -1
        }
    } else if u2.is_nan() {
        1
    } else if u1 < u2 {
        -1
    } else if u1 > u2 {
        1
    } else {
        0
    }
}

fn non_negative(v: f32) -> f32 {
    if v >= 0.0 {
        v
    } else {
        0.0
    }
}

fn consider_split(
    c: &mut Ctx,
    dim: usize,
    right_lower: f32,
    min_left: i64,
    left_upper: f32,
    max_left: i64,
) {
    let ec = c.entries_count as i64;
    let left_count = if min_left >= (ec + 1) / 2 {
        min_left
    } else if max_left <= ec / 2 {
        max_left
    } else {
        ec / 2
    };
    let right_count = ec - left_count;
    let mn = left_count.min(right_count);
    let ratio = (mn as f32) / (ec as f32);
    if (ratio as f64) > LIMIT_RATIO {
        let mut select = false;
        let range = if dim == 0 {
            c.bounding.xmax - c.bounding.xmin
        } else {
            c.bounding.ymax - c.bounding.ymin
        };
        let overlap = (left_upper - right_lower) / range;
        if c.first {
            select = true;
        } else if c.dim == dim {
            if overlap < c.overlap || (overlap == c.overlap && ratio > c.ratio) {
                select = true;
            }
        } else if non_negative(overlap) < non_negative(c.overlap)
            || (range > c.range && non_negative(overlap) <= non_negative(c.overlap))
        {
            select = true;
        }
        if select {
            c.first = false;
            c.ratio = ratio;
            c.range = range;
            c.overlap = overlap;
            c.right_lower = right_lower;
            c.left_upper = left_upper;
            c.dim = dim;
        }
    }
}

fn pmax(a: f32, b: f32) -> f32 {
    if a > b {
        a
    } else {
        b
    }
}
fn pmin(a: f32, b: f32) -> f32 {
    if a < b {
        a
    } else {
        b
    }
}

fn fc_picksplit(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: protocolo GiST.
    let ev = unsafe { &*(fcinfo.arg(0).as_usize() as *const GistEntryVector) };
    let v = unsafe { &mut *(fcinfo.arg(1).as_usize() as *mut GistSplitVec) };
    let maxoff = ev.n as usize - 1;
    let nentries = maxoff;
    let boxes: Vec<Box2df> = (1..=maxoff)
        .map(|i| key_box(ev.vector[i].key).unwrap_or_else(Box2df::empty))
        .collect();

    let mut c = Ctx {
        entries_count: nentries,
        bounding: boxes[0],
        first: true,
        left_upper: 0.0,
        right_lower: 0.0,
        ratio: 0.0,
        overlap: 0.0,
        dim: 0,
        range: 0.0,
    };
    for b in boxes.iter().skip(1) {
        c.bounding.adjust(b);
    }

    for dim in 0..2usize {
        let mut lower_iv: Vec<SplitInterval> = boxes
            .iter()
            .map(|b| {
                if dim == 0 {
                    SplitInterval { lower: b.xmin, upper: b.xmax }
                } else {
                    SplitInterval { lower: b.ymin, upper: b.ymax }
                }
            })
            .collect();
        let mut upper_iv = lower_iv.clone();
        pg_qsort(&mut lower_iv, cmp_lower);
        pg_qsort(&mut upper_iv, cmp_upper);

        let n = nentries as i64;
        let mut i1: i64 = 0;
        let mut i2: i64 = 0;
        let mut right_lower = lower_iv[0].lower;
        let mut left_upper = upper_iv[0].lower;
        loop {
            while i1 < n
                && (right_lower == lower_iv[i1 as usize].lower || lower_iv[i1 as usize].lower.is_nan())
            {
                left_upper = pmax(left_upper, lower_iv[i1 as usize].upper);
                i1 += 1;
            }
            if i1 >= n {
                break;
            }
            right_lower = lower_iv[i1 as usize].lower;
            while i2 < n && upper_iv[i2 as usize].upper <= left_upper {
                i2 += 1;
            }
            consider_split(&mut c, dim, right_lower, i1, left_upper, i2);
        }

        i1 = n - 1;
        i2 = n - 1;
        right_lower = lower_iv[i1 as usize].upper;
        left_upper = upper_iv[i2 as usize].upper;
        loop {
            while i2 >= 0
                && (left_upper == upper_iv[i2 as usize].upper || upper_iv[i2 as usize].upper.is_nan())
            {
                right_lower = pmin(right_lower, upper_iv[i2 as usize].lower);
                i2 -= 1;
            }
            if i2 < 0 {
                break;
            }
            left_upper = upper_iv[i2 as usize].upper;
            while i1 >= 0 && lower_iv[i1 as usize].lower >= right_lower {
                i1 -= 1;
            }
            consider_split(&mut c, dim, right_lower, i1 + 1, left_upper, i2 + 1);
        }
    }

    if c.first {
        fallback_split(fcinfo, ev, v)?;
        return Ok(fcinfo.arg(1));
    }

    let mut left: Vec<u16> = Vec::new();
    let mut right: Vec<u16> = Vec::new();
    let mut left_box = Box2df { xmin: 0.0, xmax: 0.0, ymin: 0.0, ymax: 0.0 };
    let mut right_box = left_box;
    let mut common: Vec<CommonEntry> = Vec::new();

    macro_rules! place_left {
        ($b:expr, $off:expr) => {{
            if !left.is_empty() {
                left_box.adjust($b);
            } else {
                left_box = *$b;
            }
            left.push($off as u16);
        }};
    }
    macro_rules! place_right {
        ($b:expr, $off:expr) => {{
            if !right.is_empty() {
                right_box.adjust($b);
            } else {
                right_box = *$b;
            }
            right.push($off as u16);
        }};
    }

    for i in 1..=maxoff {
        let b = &boxes[i - 1];
        let (lower, upper) = if c.dim == 0 { (b.xmin, b.xmax) } else { (b.ymin, b.ymax) };
        if upper <= c.left_upper || upper.is_nan() {
            if lower >= c.right_lower || lower.is_nan() {
                common.push(CommonEntry { index: i, delta: 0.0 });
            } else {
                place_left!(b, i);
            }
        } else {
            place_right!(b, i);
        }
    }

    if !common.is_empty() {
        let mut m = (LIMIT_RATIO * nentries as f64).ceil() as i64;
        if nentries > INDEX_TUPLES_PER_PAGE && nentries <= 2 * INDEX_TUPLES_PER_PAGE {
            m = m.max(nentries as i64 - INDEX_TUPLES_PER_PAGE as i64);
        }
        for ce in common.iter_mut() {
            let b = &boxes[ce.index - 1];
            ce.delta = (penalty_box(&left_box, b) - penalty_box(&right_box, b)).abs();
        }
        pg_qsort(&mut common, |a, b| {
            if a.delta < b.delta {
                -1
            } else if a.delta > b.delta {
                1
            } else {
                0
            }
        });
        let cnt = common.len() as i64;
        for (i, ce) in common.iter().enumerate() {
            let b = &boxes[ce.index - 1];
            let left_penalty = penalty_box(&left_box, b);
            let right_penalty = penalty_box(&right_box, b);
            let remaining = cnt - i as i64;
            let place_right = if right_penalty > 0.0 && left_penalty == 0.0 {
                false
            } else if right_penalty == 0.0 && left_penalty > 0.0 {
                true
            } else if left.len() as i64 + remaining <= m {
                false
            } else if right.len() as i64 + remaining <= m {
                true
            } else if left_penalty < right_penalty {
                false
            } else if right_penalty < left_penalty {
                true
            } else {
                left.len() >= right.len()
            };
            if place_right {
                place_right!(b, ce.index);
            } else {
                place_left!(b, ce.index);
            }
        }
    }
    v.spl_left = left;
    v.spl_right = right;
    v.spl_ldatum = box_datum(fcinfo, &left_box)?;
    v.spl_rdatum = box_datum(fcinfo, &right_box)?;
    Ok(fcinfo.arg(1))
}

/// `box2df_get_sortable_hash`: Hilbert del centro en float.
fn box2df_sortable_hash(b: &Box2df) -> u64 {
    let x = (b.xmax + b.xmin) / 2.0;
    let y = (b.ymax + b.ymin) / 2.0;
    super::btree::uint32_hilbert(y.to_bits(), x.to_bits())
}

/// `gserialized_gist_cmp_full_2d`: comparador de claves para la construcción
/// ordenada del índice (memcmp de la estructura, luego Hilbert).
fn ssup_cmp_full(a: Datum, b: Datum, _coll: types_core::Oid, _mcx: mcx::Mcx<'_>) -> PgResult<i32> {
    let ba = Box2df::from_bytes(&datum_fixed(a, Box2df::LEN));
    let bb = Box2df::from_bytes(&datum_fixed(b, Box2df::LEN));
    let cmp = ba.to_bytes().cmp(&bb.to_bytes());
    if cmp == core::cmp::Ordering::Equal {
        return Ok(0);
    }
    let (h1, h2) = (box2df_sortable_hash(&ba), box2df_sortable_hash(&bb));
    if h1 > h2 {
        return Ok(1);
    }
    if h1 < h2 {
        return Ok(-1);
    }
    Ok(if cmp == core::cmp::Ordering::Greater { 1 } else { -1 })
}

fn fc_sortsupport(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: protocolo de sortsupport GiST (GistSortSupportShim).
    let shim = unsafe { &mut *(fcinfo.arg(0).as_usize() as *mut types_gist::GistSortSupportShim) };
    shim.comparator = Some(ssup_cmp_full);
    Ok(Datum::from_usize(0))
}

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "gserialized_gist_compress_2d" => fc_compress,
        "gserialized_gist_decompress_2d" => fc_decompress,
        "gserialized_gist_consistent_2d" => fc_consistent,
        "gserialized_gist_distance_2d" => fc_distance,
        "gserialized_gist_penalty_2d" => fc_penalty,
        "gserialized_gist_union_2d" => fc_union,
        "gserialized_gist_same_2d" => fc_same,
        "gserialized_gist_picksplit_2d" => fc_picksplit,
        "gserialized_gist_sortsupport_2d" => fc_sortsupport,
        _ => return None,
    })
}
