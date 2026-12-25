//! `gserialized_spgist_2d.c`: cada caja es un punto 4D y el árbol parte el
//! espacio en 16 cuadrantes.

use datum::Datum;
use mcx::Mcx;
use pg_qsort::pg_qsort;
use types_error::PgResult;
use types_fmgr::{byref_result, FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};

use super::*;
use crate::gist::bbox::*;
use crate::gist::{datum_fixed, datum_payload};

fn box_at(d: Datum) -> Box2df {
    Box2df::from_bytes(&datum_fixed(d, Box2df::LEN))
}

/// Límites del cuadrante: caja de las esquinas inferiores y de las superiores.
#[derive(Clone, Copy)]
struct RectBox {
    left: Box2df,
    right: Box2df,
}

fn quadrant_4d(c: &Box2df, b: &Box2df) -> u8 {
    let mut q = 0;
    if b.xmin > c.xmin {
        q |= 0x8;
    }
    if b.xmax > c.xmax {
        q |= 0x4;
    }
    if b.ymin > c.ymin {
        q |= 0x2;
    }
    if b.ymax > c.ymax {
        q |= 0x1;
    }
    q
}

fn init_rect_box() -> RectBox {
    let inf = f32::MAX;
    let all = Box2df { xmin: -inf, xmax: inf, ymin: -inf, ymax: inf };
    RectBox { left: all, right: all }
}

fn next_rect_box(r: &RectBox, c: &Box2df, q: u8) -> RectBox {
    let mut n = *r;
    if q & 0x8 != 0 {
        n.left.xmin = c.xmin;
    } else {
        n.left.xmax = c.xmin;
    }
    if q & 0x4 != 0 {
        n.right.xmin = c.xmax;
    } else {
        n.right.xmax = c.xmax;
    }
    if q & 0x2 != 0 {
        n.left.ymin = c.ymin;
    } else {
        n.left.ymax = c.ymin;
    }
    if q & 0x1 != 0 {
        n.right.ymin = c.ymax;
    } else {
        n.right.ymax = c.ymax;
    }
    n
}

/// ¿Puede alguna caja del cuadrante cumplir la estrategia frente a `q`?
fn inner_test(r: &RectBox, q: &Box2df, strategy: u16) -> PgResult<bool> {
    let overlap = || {
        r.left.xmin <= q.xmax && r.right.xmax >= q.xmin && r.left.ymin <= q.ymax && r.right.ymax >= q.ymin
    };
    let contain = || {
        r.right.xmax >= q.xmax && r.left.xmin <= q.xmin && r.right.ymax >= q.ymax && r.left.ymin <= q.ymin
    };
    let left = r.right.xmax <= q.xmin;
    let over_left = r.right.xmax <= q.xmax;
    let right = r.left.xmin >= q.xmax;
    let over_right = r.left.xmin >= q.xmin;
    let below = r.right.ymax <= q.ymin;
    let over_below = r.right.ymax <= q.ymax;
    let above = r.left.ymin >= q.ymax;
    let over_above = r.left.ymin >= q.ymin;
    Ok(match strategy {
        crate::gist::RT_OVERLAP | crate::gist::RT_CONTAINED_BY | crate::gist::RT_OLD_CONTAINED_BY => {
            overlap()
        }
        crate::gist::RT_CONTAINS | crate::gist::RT_SAME => contain(),
        crate::gist::RT_LEFT => !over_right,
        crate::gist::RT_OVER_LEFT => !right,
        crate::gist::RT_RIGHT => !over_left,
        crate::gist::RT_OVER_RIGHT => !left,
        crate::gist::RT_ABOVE => !over_below,
        crate::gist::RT_OVER_ABOVE => !below,
        crate::gist::RT_BELOW => !over_above,
        crate::gist::RT_OVER_BELOW => !above,
        s => return Err(unrecognized_strategy(s)),
    })
}

fn leaf_test(k: &Box2df, q: &Box2df, strategy: u16) -> PgResult<bool> {
    let (k, q) = (Some(k), Some(q));
    Ok(match strategy {
        crate::gist::RT_OVERLAP => overlaps(k, q),
        crate::gist::RT_CONTAINS | crate::gist::RT_OLD_CONTAINS => contains(k, q),
        crate::gist::RT_CONTAINED_BY | crate::gist::RT_OLD_CONTAINED_BY => contains(q, k),
        crate::gist::RT_SAME => equals(k, q),
        crate::gist::RT_LEFT => left(k, q),
        crate::gist::RT_OVER_LEFT => overleft(k, q),
        crate::gist::RT_RIGHT => right(k, q),
        crate::gist::RT_OVER_RIGHT => overright(k, q),
        crate::gist::RT_ABOVE => above(k, q),
        crate::gist::RT_OVER_ABOVE => overabove(k, q),
        crate::gist::RT_BELOW => below(k, q),
        crate::gist::RT_OVER_BELOW => overbelow(k, q),
        s => return Err(unrecognized_strategy(s)),
    })
}

fn fc_config(f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    config(f, fcinfo, "box2df")
}

fn fc_choose(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: protocolo SP-GiST.
    let (input, out) = unsafe { choose_args(fcinfo) };
    let node = if input.allTheSame {
        0
    } else {
        i32::from(quadrant_4d(&box_at(input.prefixDatum), &box_at(input.leafDatum)))
    };
    set_match_node(out, node, input.leafDatum);
    Ok(Datum::null())
}

fn median_of(boxes: &[Box2df], f: impl Fn(&Box2df) -> f32) -> f32 {
    let mut v: Vec<f64> = boxes.iter().map(|b| f64::from(f(b))).collect();
    pg_qsort(&mut v, compare);
    v[v.len() / 2] as f32
}

fn box_datum(mcx: Mcx<'_>, b: &Box2df) -> PgResult<Datum> {
    byref_result(mcx, &b.to_bytes())
}

fn fc_picksplit(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: protocolo SP-GiST.
    let (input, out) = unsafe { split_args(fcinfo) };
    let mcx = fcinfo.result_mcx();
    let leaves = datums(input);
    let boxes: Vec<Box2df> = leaves.iter().map(|&d| box_at(d)).collect();
    let centroid = Box2df {
        xmin: median_of(&boxes, |b| b.xmin),
        xmax: median_of(&boxes, |b| b.xmax),
        ymin: median_of(&boxes, |b| b.ymin),
        ymax: median_of(&boxes, |b| b.ymax),
    };
    let map: Vec<i32> = boxes.iter().map(|b| i32::from(quadrant_4d(&centroid, b))).collect();
    let prefix = box_datum(mcx, &centroid)?;
    set_split(out, mcx, prefix, 16, &map, leaves)?;
    Ok(Datum::null())
}

fn query_box(fcinfo: &Fcinfo, d: Datum) -> PgResult<Option<Box2df>> {
    Ok(get_box2df(&datum_payload(fcinfo, d)?))
}

fn fc_inner_consistent(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: protocolo SP-GiST.
    let (input, out) = unsafe { inner_args(fcinfo) };
    let mcx = fcinfo.result_mcx();
    if input.allTheSame {
        visit_all(mcx, input.nNodes, out)?;
        return Ok(Datum::null());
    }
    let rect = if input.traversalValue != 0 {
        // SAFETY: lo dejó el padre en el contexto de recorrido.
        unsafe { *(input.traversalValue as *const RectBox) }
    } else {
        init_rect_box()
    };
    let centroid = box_at(input.prefixDatum);
    let mut queries = Vec::new();
    for key in scankeys(input.scankeys, input.nkeys) {
        let Some(q) = query_box(fcinfo, key.sk_argument)? else {
            return Ok(Datum::from_bool(false));
        };
        queries.push((key.sk_strategy, q));
    }
    let (mut nodes, mut traversal) = (Vec::new(), Vec::new());
    for quadrant in 0..input.nNodes as u8 {
        let next = next_rect_box(&rect, &centroid, quadrant);
        let mut flag = true;
        for &(strategy, q) in &queries {
            flag = inner_test(&next, &q, strategy)?;
            if !flag {
                break;
            }
        }
        if flag {
            traversal.push(leak(input.traversalMemoryContext, &[next])? as usize);
            nodes.push(i32::from(quadrant));
        }
    }
    set_visited(mcx, out, &nodes, &traversal)?;
    Ok(Datum::null())
}

fn fc_leaf_consistent(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: protocolo SP-GiST.
    let (input, out) = unsafe { leaf_args(fcinfo) };
    let key = box_at(input.leafDatum);
    let mut flag = true;
    for sk in scankeys(input.scankeys, input.nkeys) {
        let Some(q) = query_box(fcinfo, sk.sk_argument)? else {
            return Ok(Datum::from_bool(false));
        };
        flag = leaf_test(&key, &q, sk.sk_strategy)?;
        if !flag {
            break;
        }
    }
    Ok(set_leaf(input, out, flag))
}

/// `gserialized_spgist_compress_2d`. Una vacía da una caja de NaN que la
/// comprobación de finitud convierte, como en C, en la caja de todo el plano.
fn fc_compress(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let Some(mut b) = query_box(fcinfo, fcinfo.arg(0))? else {
        return box_datum(fcinfo.result_mcx(), &Box2df::empty());
    };
    if !(b.xmax.is_finite() && b.xmin.is_finite() && b.ymax.is_finite() && b.ymin.is_finite()) {
        b.set_finite();
    } else {
        b.validate();
    }
    box_datum(fcinfo.result_mcx(), &b)
}

pub(super) fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "gserialized_spgist_config_2d" => fc_config,
        "gserialized_spgist_choose_2d" => fc_choose,
        "gserialized_spgist_picksplit_2d" => fc_picksplit,
        "gserialized_spgist_inner_consistent_2d" => fc_inner_consistent,
        "gserialized_spgist_leaf_consistent_2d" => fc_leaf_consistent,
        "gserialized_spgist_compress_2d" => fc_compress,
        _ => return None,
    })
}
