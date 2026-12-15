//! Clase de operadores `gist_geometry_ops_nd` y soporte GiST de geography
//! (`gserialized_gist_nd.c`). La clave es `gidx` (varlena de pares f32).

use datum::Datum;
use types_error::PgResult;
use types_fmgr::{FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};
use types_gist::{GistEntryVector, GistSplitVec, GISTENTRY};

use super::bbox::*;
use super::*;

const LIMIT_RATIO: f32 = 0.1;
const FLT_EPSILON: f32 = f32::EPSILON;
const WGS84_RADIUS: f64 = 6371008.7714150598325213;

fn key_gidx(fcinfo: &Fcinfo, d: Datum) -> PgResult<Option<Gidx>> {
    if d.as_usize() == 0 {
        return Ok(None);
    }
    Ok(Some(gidx_from_bytes(&datum_payload(fcinfo, d)?)))
}

fn gidx_datum(fcinfo: &Fcinfo, g: &Gidx) -> PgResult<Datum> {
    varlena_datum(fcinfo, &gidx_to_bytes(g))
}

fn query_gidx(fcinfo: &Fcinfo, i: usize) -> PgResult<Option<Gidx>> {
    // SAFETY: argumento de consulta: geometry/geography no nulo.
    let v = unsafe { fcinfo.arg_varlena_packed(i)? };
    Ok(get_gidx(v.data()))
}

fn fc_compress(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: protocolo GiST.
    let e = unsafe { entry_arg(fcinfo, 0) };
    if !e.leafkey {
        return Ok(fcinfo.arg(0));
    }
    if e.key.as_usize() == 0 {
        return entry_result(fcinfo, &GISTENTRY::init(Datum::null(), e.offset, false, e.page_is_leaf));
    }
    let payload = datum_payload(fcinfo, e.key)?;
    let unknown = |fcinfo: &Fcinfo| -> PgResult<Datum> {
        let d = gidx_datum(fcinfo, &Vec::new())?;
        entry_result(fcinfo, &GISTENTRY::init(d, e.offset, false, e.page_is_leaf))
    };
    let Some(mut g) = get_gidx(&payload) else {
        return unknown(fcinfo);
    };
    if g.iter().any(|f| !f.is_finite()) {
        return unknown(fcinfo);
    }
    gidx_validate(&mut g);
    let d = gidx_datum(fcinfo, &g)?;
    entry_result(fcinfo, &GISTENTRY::init(d, e.offset, false, e.page_is_leaf))
}

fn fc_decompress(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(fcinfo.arg(0))
}

fn consistent_leaf(key: &Gidx, q: &Gidx, strategy: u16) -> bool {
    match strategy {
        RT_OVERLAP => gidx_overlaps(key, q),
        RT_SAME => gidx_equals(key, q),
        RT_CONTAINS | RT_OLD_CONTAINS => gidx_contains(key, q),
        RT_CONTAINED_BY | RT_OLD_CONTAINED_BY => gidx_contains(q, key),
        _ => false,
    }
}

fn consistent_internal(key: &Gidx, q: &Gidx, strategy: u16) -> bool {
    match strategy {
        RT_OVERLAP | RT_CONTAINED_BY | RT_OLD_CONTAINED_BY => gidx_overlaps(key, q),
        RT_SAME | RT_CONTAINS | RT_OLD_CONTAINS => gidx_contains(key, q),
        _ => false,
    }
}

fn fc_consistent(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: protocolo GiST.
    let e = unsafe { entry_arg(fcinfo, 0) };
    let strategy = fcinfo.arg(2).as_u32() as u16;
    let recheck = fcinfo.arg(4).as_usize() as *mut bool;
    // SAFETY: puntero de salida vivo.
    unsafe { *recheck = false };
    if fcinfo.arg(1).as_usize() == 0 {
        return Ok(Datum::from_bool(false));
    }
    let Some(key) = key_gidx(fcinfo, e.key)? else { return Ok(Datum::from_bool(false)) };
    let Some(q) = query_gidx(fcinfo, 1)? else { return Ok(Datum::from_bool(false)) };
    let r = if e.page_is_leaf {
        consistent_leaf(&key, &q, strategy)
    } else {
        consistent_internal(&key, &q, strategy)
    };
    Ok(Datum::from_bool(r))
}

fn penalty_gidx(orig: &Gidx, new: &Gidx) -> f32 {
    let size_union = gidx_union_volume(orig, new);
    let size_orig = gidx_volume(orig);
    let volume_ext = size_union - size_orig;
    if volume_ext > FLT_EPSILON {
        return pack_float(volume_ext, 1);
    }
    let edge_union = gidx_union_edge(orig, new);
    let edge_orig = gidx_edge(orig);
    let edge_ext = edge_union - edge_orig;
    if edge_ext > FLT_EPSILON {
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
    if let (Some(a), Some(b)) = (key_gidx(fcinfo, o.key)?, key_gidx(fcinfo, n.key)?) {
        r = penalty_gidx(&a, &b);
    }
    // SAFETY: puntero de salida vivo.
    unsafe { *result = r };
    Ok(fcinfo.arg(2))
}

fn fc_union(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: protocolo GiST.
    let ev = unsafe { &*(fcinfo.arg(0).as_usize() as *const GistEntryVector) };
    let sizep = fcinfo.arg(1).as_usize() as *mut i32;
    let mut u = key_gidx(fcinfo, ev.vector[0].key)?.unwrap_or_default();
    for i in 1..ev.n as usize {
        if let Some(c) = key_gidx(fcinfo, ev.vector[i].key)? {
            gidx_merge(&mut u, &c);
        }
    }
    // SAFETY: puntero de salida vivo.
    unsafe { *sizep = (4 + 4 * u.len()) as i32 };
    gidx_datum(fcinfo, &u)
}

fn fc_same(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = key_gidx(fcinfo, fcinfo.arg(0))?;
    let b = key_gidx(fcinfo, fcinfo.arg(1))?;
    let r = fcinfo.arg(2).as_usize() as *mut bool;
    let v = match (a, b) {
        (None, None) => true,
        (Some(a), Some(b)) => gidx_equals(&a, &b),
        _ => false,
    };
    // SAFETY: puntero de salida vivo.
    unsafe { *r = v };
    Ok(fcinfo.arg(2))
}

fn fc_distance(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: protocolo GiST.
    let e = unsafe { entry_arg(fcinfo, 0) };
    let strategy = fcinfo.arg(2).as_u32() as u16;
    let recheck = fcinfo.arg(4).as_usize() as *mut bool;
    if strategy != 13 && strategy != 20 {
        return Err(elog_error(format!("unrecognized strategy number: {strategy}")));
    }
    let Some(q) = query_gidx(fcinfo, 1)? else {
        return Ok(Datum::from_f64(f32::MAX as f64));
    };
    let key = key_gidx(fcinfo, e.key)?.unwrap_or_default();
    let d = gidx_distance(&key, &q, strategy == 20);
    if e.page_is_leaf {
        // SAFETY: puntero de salida vivo.
        unsafe { *recheck = true };
    }
    Ok(Datum::from_f64(d))
}

fn fc_geog_distance(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: protocolo GiST.
    let e = unsafe { entry_arg(fcinfo, 0) };
    let strategy = fcinfo.arg(2).as_u32() as u16;
    let recheck = fcinfo.arg(4).as_usize() as *mut bool;
    if strategy != 13 {
        return Err(elog_error(format!("unrecognized strategy number: {strategy}")));
    }
    let Some(q) = query_gidx(fcinfo, 1)? else {
        return Ok(Datum::from_f64(f32::MAX as f64));
    };
    if e.page_is_leaf {
        // SAFETY: puntero de salida vivo.
        unsafe { *recheck = true };
    }
    let key = key_gidx(fcinfo, e.key)?.unwrap_or_default();
    Ok(Datum::from_f64(WGS84_RADIUS * gidx_distance(&key, &q, false)))
}

// ---------------------------------------------------------------------------
// picksplit
// ---------------------------------------------------------------------------

fn gmin(g: &Gidx, d: usize) -> f32 {
    g.get(2 * d).copied().unwrap_or(0.0)
}
fn gmax(g: &Gidx, d: usize) -> f32 {
    g.get(2 * d + 1).copied().unwrap_or(0.0)
}

fn addlist(list: &mut Vec<u16>, union: &mut Gidx, cur: &Gidx, num: usize) {
    if !list.is_empty() {
        gidx_merge(union, cur);
    } else {
        *union = cur.clone();
    }
    list.push(num as u16);
}

fn bad_ratio(x: usize, y: usize) -> bool {
    y == 0 || ((x as f32) / (y as f32)) < LIMIT_RATIO || x == 0 || ((y as f32) / (x as f32)) < LIMIT_RATIO
}

fn bad_ratios(lists: &[Vec<u16>], dims: usize) -> bool {
    for d in 0..dims {
        if !bad_ratio(lists[2 * d].len(), lists[2 * d + 1].len()) {
            return false;
        }
    }
    true
}

fn fallback(fcinfo: &Fcinfo, ev: &GistEntryVector, v: &mut GistSplitVec, keys: &[Gidx]) -> PgResult<()> {
    let maxoff = ev.n as usize - 1;
    let mut left = Vec::new();
    let mut right = Vec::new();
    let mut ul: Option<Gidx> = None;
    let mut ur: Option<Gidx> = None;
    for i in 1..=maxoff {
        let cur = &keys[i - 1];
        if i <= maxoff / 2 {
            left.push(i as u16);
            match &mut ul {
                None => ul = Some(cur.clone()),
                Some(u) => gidx_merge(u, cur),
            }
        } else {
            right.push(i as u16);
            match &mut ur {
                None => ur = Some(cur.clone()),
                Some(u) => gidx_merge(u, cur),
            }
        }
    }
    let mut ul = ul.unwrap_or_default();
    let mut ur = ur.unwrap_or_default();
    if v.spl_ldatum_exists {
        if let Some(g) = key_gidx(fcinfo, v.spl_ldatum)? {
            gidx_merge(&mut ul, &g);
        }
    }
    if v.spl_rdatum_exists {
        if let Some(g) = key_gidx(fcinfo, v.spl_rdatum)? {
            gidx_merge(&mut ur, &g);
        }
    }
    v.spl_left = left;
    v.spl_right = right;
    v.spl_ldatum = gidx_datum(fcinfo, &ul)?;
    v.spl_rdatum = gidx_datum(fcinfo, &ur)?;
    v.spl_ldatum_exists = false;
    v.spl_rdatum_exists = false;
    Ok(())
}

fn fp_eq(a: f64, b: f64) -> bool {
    (a - b).abs() <= 1e-12
}

#[allow(clippy::too_many_arguments)]
fn construct_split(
    fcinfo: &Fcinfo,
    v: &mut GistSplitVec,
    list1: Vec<u16>,
    mut union1: Gidx,
    list2: Vec<u16>,
    mut union2: Gidx,
) -> PgResult<()> {
    let mut first_to_left = true;
    if v.spl_ldatum_exists || v.spl_rdatum_exists {
        if v.spl_ldatum_exists && v.spl_rdatum_exists {
            let l = key_gidx(fcinfo, v.spl_ldatum)?.unwrap_or_default();
            let r = key_gidx(fcinfo, v.spl_rdatum)?.unwrap_or_default();
            let mut lrl = union1.clone();
            let mut lrr = union2.clone();
            let mut rll = union2.clone();
            let mut rlr = union1.clone();
            gidx_merge(&mut lrl, &l);
            gidx_merge(&mut lrr, &r);
            gidx_merge(&mut rll, &l);
            gidx_merge(&mut rlr, &r);
            let size_lr = gidx_inter_volume(&lrl, &lrr) as f64;
            let size_rl = gidx_inter_volume(&rll, &rlr) as f64;
            if size_lr > size_rl {
                first_to_left = false;
            }
        } else {
            let old = if v.spl_ldatum_exists { v.spl_ldatum } else { v.spl_rdatum };
            let old = key_gidx(fcinfo, old)?.unwrap_or_default();
            let p1 = penalty_gidx(&old, &union1);
            let p2 = penalty_gidx(&old, &union2);
            if (v.spl_ldatum_exists && p1 > p2) || (v.spl_rdatum_exists && p1 < p2) {
                first_to_left = false;
            }
        }
    }
    if first_to_left {
        v.spl_left = list1;
        v.spl_right = list2;
        if v.spl_ldatum_exists {
            if let Some(g) = key_gidx(fcinfo, v.spl_ldatum)? {
                gidx_merge(&mut union1, &g);
            }
        }
        v.spl_ldatum = gidx_datum(fcinfo, &union1)?;
        if v.spl_rdatum_exists {
            if let Some(g) = key_gidx(fcinfo, v.spl_rdatum)? {
                gidx_merge(&mut union2, &g);
            }
        }
        v.spl_rdatum = gidx_datum(fcinfo, &union2)?;
    } else {
        v.spl_left = list2;
        v.spl_right = list1;
        if v.spl_ldatum_exists {
            if let Some(g) = key_gidx(fcinfo, v.spl_ldatum)? {
                gidx_merge(&mut union2, &g);
            }
        }
        v.spl_ldatum = gidx_datum(fcinfo, &union2)?;
        if v.spl_rdatum_exists {
            if let Some(g) = key_gidx(fcinfo, v.spl_rdatum)? {
                gidx_merge(&mut union1, &g);
            }
        }
        v.spl_rdatum = gidx_datum(fcinfo, &union1)?;
    }
    v.spl_ldatum_exists = false;
    v.spl_rdatum_exists = false;
    Ok(())
}

fn fc_picksplit(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: protocolo GiST.
    let ev = unsafe { &*(fcinfo.arg(0).as_usize() as *const GistEntryVector) };
    let v = unsafe { &mut *(fcinfo.arg(1).as_usize() as *mut GistSplitVec) };
    let max_offset = ev.n as usize - 1;
    let mut keys: Vec<Gidx> = Vec::with_capacity(max_offset);
    for i in 1..=max_offset {
        keys.push(key_gidx(fcinfo, ev.vector[i].key)?.unwrap_or_default());
    }

    let mut pageunion = keys[0].clone();
    let mut all_equal = true;
    for cur in keys.iter().skip(1) {
        if all_equal && !gidx_equals(&pageunion, cur) {
            all_equal = false;
        }
        gidx_merge(&mut pageunion, cur);
    }
    if all_equal {
        fallback(fcinfo, ev, v, &keys)?;
        return Ok(fcinfo.arg(1));
    }

    let ndims = gidx_ndims(&pageunion);
    let mut lists: Vec<Vec<u16>> = vec![Vec::new(); 2 * ndims];
    let mut unions: Vec<Gidx> = vec![Vec::new(); 2 * ndims];

    for i in 1..=max_offset {
        let cur = &keys[i - 1];
        for d in 0..ndims {
            if gmin(cur, d) - gmin(&pageunion, d) < gmax(&pageunion, d) - gmax(cur, d) {
                let (l, u) = (&mut lists[2 * d], &mut unions[2 * d]);
                addlist(l, u, cur, i);
            } else {
                let (l, u) = (&mut lists[2 * d + 1], &mut unions[2 * d + 1]);
                addlist(l, u, cur, i);
            }
        }
    }

    if bad_ratios(&lists, ndims) {
        let mut avg = vec![0f64; ndims];
        for cur in keys.iter() {
            for d in 0..ndims {
                avg[d] += ((gmax(cur, d) + gmin(cur, d)) as f64) / 2.0;
            }
        }
        for d in 0..ndims {
            avg[d] /= max_offset as f64;
            lists[2 * d].clear();
            lists[2 * d + 1].clear();
        }
        for i in 1..=max_offset {
            let cur = &keys[i - 1];
            for d in 0..ndims {
                let center = ((gmin(cur, d) + gmax(cur, d)) as f64) / 2.0;
                let side = if center < avg[d] {
                    0
                } else if fp_eq(center, avg[d]) {
                    if lists[2 * d].len() > lists[2 * d + 1].len() {
                        1
                    } else {
                        0
                    }
                } else {
                    1
                };
                let (l, u) = (&mut lists[2 * d + side], &mut unions[2 * d + side]);
                addlist(l, u, cur, i);
            }
        }
        if bad_ratios(&lists, ndims) {
            fallback(fcinfo, ev, v, &keys)?;
            return Ok(fcinfo.arg(1));
        }
    }

    let mut direction: i64 = -1;
    let mut posmin = ev.n as i64;
    for d in 0..ndims {
        let posd = lists[2 * d].len().max(lists[2 * d + 1].len()) as i64;
        if posd < posmin {
            direction = d as i64;
            posmin = posd;
        }
    }
    if direction == -1 || posmin == ev.n as i64 {
        return Err(elog_error("Error in building split, unable to determine split direction."));
    }
    let d = direction as usize;
    let l1 = std::mem::take(&mut lists[2 * d]);
    let u1 = std::mem::take(&mut unions[2 * d]);
    let l2 = std::mem::take(&mut lists[2 * d + 1]);
    let u2 = std::mem::take(&mut unions[2 * d + 1]);
    construct_split(fcinfo, v, l1, u1, l2, u2)?;
    Ok(fcinfo.arg(1))
}

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "gserialized_gist_compress" => fc_compress,
        "gserialized_gist_decompress" => fc_decompress,
        "gserialized_gist_consistent" => fc_consistent,
        "gserialized_gist_distance" => fc_distance,
        "gserialized_gist_geog_distance" => fc_geog_distance,
        "gserialized_gist_penalty" => fc_penalty,
        "gserialized_gist_union" => fc_union,
        "gserialized_gist_same" => fc_same,
        "gserialized_gist_picksplit" => fc_picksplit,
        _ => return None,
    })
}
