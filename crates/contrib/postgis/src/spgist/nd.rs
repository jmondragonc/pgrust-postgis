//! `gserialized_spgist_nd.c`: cajas `gidx` de 2 a 4 dimensiones (geometry y
//! geography) como puntos de 2N dimensiones.
//!
//! En C los límites heredados empiezan en `FLT_MAX`, que es también la marca de
//! "dimensión ausente", así que nunca se estrechan y el recorrido visita todos
//! los nodos. Aquí igual.

use datum::Datum;
use pg_qsort::pg_qsort;
use types_error::PgResult;
use types_fmgr::{FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};

use super::*;
use crate::gist::bbox::*;
use crate::gist::{datum_payload, varlena_datum};
use crate::ret_null;

const MAX_DIM: usize = 4;

// Estrategias (`gserialized_spgist_3d.h`).
const OVERLAP: u16 = 3;
const SAME: u16 = 6;
const CONTAINS: u16 = 7;
const CONTAINED_BY: u16 = 8;

fn gidx_at(fcinfo: &Fcinfo, d: Datum) -> PgResult<Gidx> {
    Ok(gidx_from_bytes(&datum_payload(fcinfo, d)?))
}

fn query_gidx(fcinfo: &Fcinfo, d: Datum) -> PgResult<Option<Gidx>> {
    Ok(get_gidx(&datum_payload(fcinfo, d)?))
}

/// `getOctant`: dos bits por dimensión presente en ambas cajas.
fn octant(c: &Gidx, b: &Gidx) -> u16 {
    let (mut o, mut dim) = (0u16, 1u16);
    for i in 0..gidx_ndims(c).min(gidx_ndims(b)) {
        if c[2 * i + 1] != FLT_MAX && b[2 * i + 1] != FLT_MAX {
            if b[2 * i + 1] > c[2 * i + 1] {
                o |= dim;
            }
            dim <<= 1;
            if b[2 * i] > c[2 * i] {
                o |= dim;
            }
            dim <<= 1;
        }
    }
    o
}

#[derive(Clone, Copy)]
struct CubeGidx {
    ndims: usize,
    left: [f32; 2 * MAX_DIM],
    right: [f32; 2 * MAX_DIM],
}

fn init_cube_box(ndims: usize) -> CubeGidx {
    let mut all = [0.0f32; 2 * MAX_DIM];
    for i in 0..MAX_DIM {
        all[2 * i] = -FLT_MAX;
        all[2 * i + 1] = FLT_MAX;
    }
    CubeGidx { ndims, left: all, right: all }
}

/// `nextCubeBox`. Si el centroide tiene más dimensiones que la caja heredada, C
/// lee fuera de ella; aquí solo las comunes.
fn next_cube_box(cube: &CubeGidx, c: &Gidx, o: u16) -> CubeGidx {
    let mut n = *cube;
    n.ndims = gidx_ndims(c);
    let mut dim = 1u16;
    for i in 0..gidx_ndims(c).min(cube.ndims) {
        if cube.left[2 * i + 1] != FLT_MAX && c[2 * i + 1] != FLT_MAX {
            n.right[2 * i + usize::from(o & dim == 0)] = c[2 * i + 1];
            dim <<= 1;
            n.left[2 * i + usize::from(o & dim == 0)] = c[2 * i];
            dim <<= 1;
        }
    }
    n
}

fn overlap_nd(c: &CubeGidx, q: &Gidx) -> bool {
    (0..c.ndims.min(gidx_ndims(q))).all(|i| {
        c.left[2 * i + 1] == FLT_MAX
            || q[2 * i + 1] == FLT_MAX
            || (c.left[2 * i] <= q[2 * i + 1] && c.right[2 * i + 1] >= q[2 * i])
    })
}

fn contain_nd(c: &CubeGidx, q: &Gidx) -> bool {
    (0..c.ndims.min(gidx_ndims(q))).all(|i| {
        c.left[2 * i + 1] == FLT_MAX
            || q[2 * i + 1] == FLT_MAX
            || (c.right[2 * i + 1] >= q[2 * i + 1] && c.left[2 * i] <= q[2 * i])
    })
}

fn fc_config(f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    config(f, fcinfo, "gidx")
}

fn fc_choose(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: protocolo SP-GiST.
    let (input, out) = unsafe { choose_args(fcinfo) };
    let node = if input.allTheSame {
        0
    } else {
        let c = gidx_at(fcinfo, input.prefixDatum)?;
        i32::from(octant(&c, &gidx_at(fcinfo, input.leafDatum)?))
    };
    set_match_node(out, node, input.leafDatum);
    Ok(Datum::null())
}

fn fc_picksplit(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: protocolo SP-GiST.
    let (input, out) = unsafe { split_args(fcinfo) };
    let leaves = datums(input);
    let mut boxes = Vec::with_capacity(leaves.len());
    for &d in leaves {
        boxes.push(gidx_at(fcinfo, d)?);
    }
    let maxdims = boxes.iter().map(gidx_ndims).max().unwrap_or(0);
    let mut centroid: Gidx = vec![0.0; 2 * maxdims];
    for dim in 0..maxdims {
        let present = boxes.iter().filter(|b| gidx_ndims(b) > dim && b[2 * dim + 1] != FLT_MAX);
        let mut low: Vec<f32> = present.clone().map(|b| b[2 * dim]).collect();
        let mut high: Vec<f32> = present.map(|b| b[2 * dim + 1]).collect();
        // Sin ningún valor, C lee memoria sin inicializar; solo cambia la forma
        // del árbol, porque el recorrido visita todos los nodos.
        if low.is_empty() {
            continue;
        }
        pg_qsort(&mut low, compare);
        pg_qsort(&mut high, compare);
        centroid[2 * dim] = low[low.len() / 2];
        centroid[2 * dim + 1] = high[high.len() / 2];
    }
    let map: Vec<i32> = boxes.iter().map(|b| i32::from(octant(&centroid, b))).collect();
    let prefix = varlena_datum(fcinfo, &gidx_to_bytes(&centroid))?;
    let mcx = fcinfo.result_mcx();
    set_split(out, mcx, prefix, 1 << (2 * maxdims), &map, leaves)?;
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
    let centroid = gidx_at(fcinfo, input.prefixDatum)?;
    let cube = if input.traversalValue != 0 {
        // SAFETY: lo dejó el padre en el contexto de recorrido.
        unsafe { *(input.traversalValue as *const CubeGidx) }
    } else {
        init_cube_box(gidx_ndims(&centroid))
    };
    let mut queries = Vec::new();
    for key in scankeys(input.scankeys, input.nkeys) {
        // Una consulta sin caja (vacía) descarta todos los nodos.
        queries.push((key.sk_strategy, query_gidx(fcinfo, key.sk_argument)?));
    }
    let (mut nodes, mut traversal) = (Vec::new(), Vec::new());
    for i in 0..input.nNodes {
        let next = next_cube_box(&cube, &centroid, i as u16);
        let mut flag = true;
        for (strategy, q) in &queries {
            let Some(q) = q else {
                flag = false;
                break;
            };
            flag = match *strategy {
                OVERLAP | CONTAINED_BY => overlap_nd(&next, q),
                CONTAINS | SAME => contain_nd(&next, q),
                s => return Err(unrecognized_strategy(s)),
            };
            if !flag {
                break;
            }
        }
        if flag {
            traversal.push(leak(input.traversalMemoryContext, &[next])? as usize);
            nodes.push(i);
        }
    }
    set_visited(mcx, out, &nodes, &traversal)?;
    Ok(Datum::null())
}

fn fc_leaf_consistent(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: protocolo SP-GiST.
    let (input, out) = unsafe { leaf_args(fcinfo) };
    let leaf = gidx_at(fcinfo, input.leafDatum)?;
    let mut flag = true;
    for key in scankeys(input.scankeys, input.nkeys) {
        // Con una consulta sin caja, C compara memoria de pila sin inicializar;
        // aquí no cumple, como en el escaneo secuencial.
        let Some(q) = query_gidx(fcinfo, key.sk_argument)? else {
            flag = false;
            break;
        };
        flag = match key.sk_strategy {
            OVERLAP => gidx_overlaps(&leaf, &q),
            CONTAINS => gidx_contains(&leaf, &q),
            CONTAINED_BY => gidx_contains(&q, &leaf),
            SAME => gidx_equals(&leaf, &q),
            s => return Err(unrecognized_strategy(s)),
        };
        if !flag {
            break;
        }
    }
    Ok(set_leaf(input, out, flag))
}

/// `gserialized_spgist_compress_nd`: sin caja devuelve NULL (el núcleo da el
/// error, como en C); con coordenadas no finitas, la caja desconocida.
fn fc_compress(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let Some(mut g) = query_gidx(fcinfo, fcinfo.arg(0))? else {
        return Ok(ret_null(fcinfo));
    };
    if g.iter().any(|f| !f.is_finite()) {
        g.clear();
    } else {
        gidx_validate(&mut g);
    }
    varlena_datum(fcinfo, &gidx_to_bytes(&g))
}

pub(super) fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "gserialized_spgist_config_nd" => fc_config,
        "gserialized_spgist_choose_nd" => fc_choose,
        "gserialized_spgist_picksplit_nd" => fc_picksplit,
        "gserialized_spgist_inner_consistent_nd" => fc_inner_consistent,
        "gserialized_spgist_leaf_consistent_nd" => fc_leaf_consistent,
        "gserialized_spgist_compress_nd" => fc_compress,
        _ => return None,
    })
}
