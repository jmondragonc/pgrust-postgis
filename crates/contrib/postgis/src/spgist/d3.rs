//! `gserialized_spgist_3d.c`: cada `box3d` es un punto 6D y el árbol parte el
//! espacio en 64 octantes.

use datum::Datum;
use mcx::Mcx;
use pg_qsort::pg_qsort;
use types_error::{PgError, PgResult};
use types_fmgr::{byref_result, FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};

use super::*;
use crate::boxes::{Box3d, BOX3D_LEN};
use crate::gist::{datum_fixed, datum_payload};
use crate::lw::{self, SRID_UNKNOWN};
use crate::{gser, lwe};

fn box_at(d: Datum) -> Box3d {
    Box3d::from_bytes(&datum_fixed(d, BOX3D_LEN))
}

fn box_datum(mcx: Mcx<'_>, b: &Box3d) -> PgResult<Datum> {
    byref_result(mcx, &b.to_bytes())
}

/// `DirectFunctionCall1(LWGEOM_to_BOX3D, ...)`: con una vacía C falla porque la
/// función devuelve NULL.
fn geom_box3d(fcinfo: &Fcinfo, d: Datum) -> PgResult<Box3d> {
    let g = gser::deserialize(&datum_payload(fcinfo, d)?).map_err(lwe)?;
    let gbox = if g.is_empty() { None } else { lw::calc_gbox(&g) };
    let Some(mut gbox) = gbox else {
        return Err(Box::new(PgError::error("function 0x0 returned NULL")));
    };
    gbox.z = g.z;
    gbox.m = g.m;
    let mut b = Box3d::from_gbox(&gbox);
    b.srid = g.srid;
    Ok(b)
}

#[derive(Clone, Copy)]
struct CubeBox {
    left: Box3d,
    right: Box3d,
}

fn octant(c: &Box3d, b: &Box3d) -> u8 {
    let mut o = 0;
    if b.xmin > c.xmin {
        o |= 0x20;
    }
    if b.xmax > c.xmax {
        o |= 0x10;
    }
    if b.ymin > c.ymin {
        o |= 0x08;
    }
    if b.ymax > c.ymax {
        o |= 0x04;
    }
    if b.zmin > c.zmin {
        o |= 0x02;
    }
    if b.zmax > c.zmax {
        o |= 0x01;
    }
    o
}

fn init_cube_box() -> CubeBox {
    let inf = f64::MAX;
    let all = Box3d { xmin: -inf, ymin: -inf, zmin: -inf, xmax: inf, ymax: inf, zmax: inf, srid: 0 };
    CubeBox { left: all, right: all }
}

fn next_cube_box(cube: &CubeBox, c: &Box3d, o: u8) -> CubeBox {
    let mut n = *cube;
    if o & 0x20 != 0 {
        n.left.xmin = c.xmin;
    } else {
        n.left.xmax = c.xmin;
    }
    if o & 0x10 != 0 {
        n.right.xmin = c.xmax;
    } else {
        n.right.xmax = c.xmax;
    }
    if o & 0x08 != 0 {
        n.left.ymin = c.ymin;
    } else {
        n.left.ymax = c.ymin;
    }
    if o & 0x04 != 0 {
        n.right.ymin = c.ymax;
    } else {
        n.right.ymax = c.ymax;
    }
    if o & 0x02 != 0 {
        n.left.zmin = c.zmin;
    } else {
        n.left.zmax = c.zmin;
    }
    if o & 0x01 != 0 {
        n.right.zmin = c.zmax;
    } else {
        n.right.zmax = c.zmax;
    }
    n
}

// Estrategias de `gserialized_spgist_3d.h`.
const LEFT: u16 = 1;
const OVER_LEFT: u16 = 2;
const OVERLAP: u16 = 3;
const OVER_RIGHT: u16 = 4;
const RIGHT: u16 = 5;
const SAME: u16 = 6;
const CONTAINS: u16 = 7;
const CONTAINED_BY: u16 = 8;
const OVER_BELOW: u16 = 9;
const BELOW: u16 = 10;
const ABOVE: u16 = 11;
const OVER_ABOVE: u16 = 12;
const OVER_FRONT: u16 = 28;
const FRONT: u16 = 29;
const BACK: u16 = 30;
const OVER_BACK: u16 = 31;

fn inner_test(c: &CubeBox, q: &Box3d, strategy: u16) -> PgResult<bool> {
    let (l, r) = (&c.left, &c.right);
    let overlap = || {
        l.xmin <= q.xmax && r.xmax >= q.xmin && l.ymin <= q.ymax && r.ymax >= q.ymin
            && l.zmin <= q.zmax && r.zmax >= q.zmin
    };
    let contain = || {
        r.xmax >= q.xmax && l.xmin <= q.xmin && r.ymax >= q.ymax && l.ymin <= q.ymin
            && r.zmax >= q.zmax && l.zmin <= q.zmin
    };
    Ok(match strategy {
        OVERLAP | CONTAINED_BY => overlap(),
        CONTAINS | SAME => contain(),
        LEFT => !(l.xmin >= q.xmin),
        OVER_LEFT => !(l.xmin > q.xmax),
        RIGHT => !(r.xmax <= q.xmax),
        OVER_RIGHT => !(r.xmax < q.xmin),
        ABOVE => !(r.ymax <= q.ymax),
        OVER_ABOVE => !(r.ymax < q.ymin),
        BELOW => !(l.ymin >= q.ymin),
        OVER_BELOW => !(l.ymin > q.ymax),
        BACK => !(r.zmax <= q.zmax),
        OVER_BACK => !(r.zmax < q.zmin),
        FRONT => !(l.zmin >= q.zmin),
        OVER_FRONT => !(l.zmin > q.zmax),
        s => return Err(unrecognized_strategy(s)),
    })
}

/// `BOX3D_*_internal` (`lwgeom_box3d.c`).
fn leaf_test(a: &Box3d, b: &Box3d, strategy: u16) -> PgResult<bool> {
    let contains = |a: &Box3d, b: &Box3d| {
        a.xmax >= b.xmax && a.xmin <= b.xmin && a.ymax >= b.ymax && a.ymin <= b.ymin
            && a.zmax >= b.zmax && a.zmin <= b.zmin
    };
    let eq = |x: f64, y: f64| x == y || (x - y).abs() <= 1.0e-06;
    Ok(match strategy {
        OVERLAP => {
            a.xmin <= b.xmax && b.xmin <= a.xmax && a.ymin <= b.ymax && b.ymin <= a.ymax
                && a.zmin <= b.zmax && b.zmin <= a.zmax
        }
        CONTAINS => contains(a, b),
        CONTAINED_BY => contains(b, a),
        SAME => {
            eq(a.xmax, b.xmax) && eq(a.xmin, b.xmin) && eq(a.ymax, b.ymax) && eq(a.ymin, b.ymin)
                && eq(a.zmax, b.zmax) && eq(a.zmin, b.zmin)
        }
        LEFT => a.xmax < b.xmin,
        OVER_LEFT => a.xmax <= b.xmax,
        RIGHT => a.xmin > b.xmax,
        OVER_RIGHT => a.xmin >= b.xmin,
        ABOVE => a.ymin > b.ymax,
        OVER_ABOVE => a.ymin >= b.ymin,
        BELOW => a.ymax < b.ymin,
        OVER_BELOW => a.ymax <= b.ymax,
        BACK => a.zmin > b.zmax,
        OVER_BACK => a.zmin >= b.zmin,
        FRONT => a.zmax < b.zmin,
        OVER_FRONT => a.zmax <= b.zmax,
        s => return Err(unrecognized_strategy(s)),
    })
}

fn fc_config(f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    config(f, fcinfo, "box3d")
}

fn fc_choose(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: protocolo SP-GiST.
    let (input, out) = unsafe { choose_args(fcinfo) };
    let node = if input.allTheSame {
        0
    } else {
        i32::from(octant(&box_at(input.prefixDatum), &box_at(input.leafDatum)))
    };
    set_match_node(out, node, input.leafDatum);
    Ok(Datum::null())
}

fn median_of(boxes: &[Box3d], f: impl Fn(&Box3d) -> f64) -> f64 {
    let mut v: Vec<f64> = boxes.iter().map(f).collect();
    pg_qsort(&mut v, compare);
    v[v.len() / 2]
}

fn fc_picksplit(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: protocolo SP-GiST.
    let (input, out) = unsafe { split_args(fcinfo) };
    let mcx = fcinfo.result_mcx();
    let leaves = datums(input);
    let boxes: Vec<Box3d> = leaves.iter().map(|&d| box_at(d)).collect();
    let centroid = Box3d {
        xmin: median_of(&boxes, |b| b.xmin),
        xmax: median_of(&boxes, |b| b.xmax),
        ymin: median_of(&boxes, |b| b.ymin),
        ymax: median_of(&boxes, |b| b.ymax),
        zmin: median_of(&boxes, |b| b.zmin),
        zmax: median_of(&boxes, |b| b.zmax),
        srid: boxes.first().map_or(SRID_UNKNOWN, |b| b.srid),
    };
    let map: Vec<i32> = boxes.iter().map(|b| i32::from(octant(&centroid, b))).collect();
    let prefix = box_datum(mcx, &centroid)?;
    set_split(out, mcx, prefix, 64, &map, leaves)?;
    Ok(Datum::null())
}

fn fc_inner_consistent(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: protocolo SP-GiST.
    let (input, out) = unsafe { inner_args(fcinfo) };
    let mcx = fcinfo.result_mcx();
    if input.allTheSame {
        visit_all(mcx, input.nNodes, out)?;
        return Ok(Datum::null());
    }
    let cube = if input.traversalValue != 0 {
        // SAFETY: lo dejó el padre en el contexto de recorrido.
        unsafe { *(input.traversalValue as *const CubeBox) }
    } else {
        init_cube_box()
    };
    let centroid = box_at(input.prefixDatum);
    let keys = scankeys(input.scankeys, input.nkeys);
    let mut queries: Vec<Option<Box3d>> = vec![None; keys.len()];
    let (mut nodes, mut traversal) = (Vec::new(), Vec::new());
    for o in 0..input.nNodes as u8 {
        let next = next_cube_box(&cube, &centroid, o);
        let mut flag = true;
        for (i, key) in keys.iter().enumerate() {
            // C convierte la consulta en cada vuelta: el error de una vacía solo
            // salta si se llega a esa clave.
            let q = match queries[i] {
                Some(q) => q,
                None => {
                    let q = geom_box3d(fcinfo, key.sk_argument)?;
                    queries[i] = Some(q);
                    q
                }
            };
            flag = inner_test(&next, &q, key.sk_strategy)?;
            if !flag {
                break;
            }
        }
        if flag {
            traversal.push(leak(input.traversalMemoryContext, &[next])? as usize);
            nodes.push(i32::from(o));
        }
    }
    set_visited(mcx, out, &nodes, &traversal)?;
    Ok(Datum::null())
}

fn fc_leaf_consistent(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: protocolo SP-GiST.
    let (input, out) = unsafe { leaf_args(fcinfo) };
    let leaf = box_at(input.leafDatum);
    let mut flag = true;
    for key in scankeys(input.scankeys, input.nkeys) {
        let q = geom_box3d(fcinfo, key.sk_argument)?;
        flag = leaf_test(&leaf, &q, key.sk_strategy)?;
        if !flag {
            break;
        }
    }
    Ok(set_leaf(input, out, flag))
}

fn fc_compress(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = geom_box3d(fcinfo, fcinfo.arg(0))?;
    box_datum(fcinfo.result_mcx(), &b)
}

pub(super) fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "gserialized_spgist_config_3d" => fc_config,
        "gserialized_spgist_choose_3d" => fc_choose,
        "gserialized_spgist_picksplit_3d" => fc_picksplit,
        "gserialized_spgist_inner_consistent_3d" => fc_inner_consistent,
        "gserialized_spgist_leaf_consistent_3d" => fc_leaf_consistent,
        "gserialized_spgist_compress_3d" => fc_compress,
        _ => return None,
    })
}
