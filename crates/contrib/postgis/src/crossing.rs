//! `lwline_crossing_direction` y `lw_segment_intersects` (lwalgorithm.c).

use crate::lw::PtArray;
use crate::measures::ptarray_length_2d;

type P2 = (f64, f64);

const FP_TOLERANCE: f64 = 1e-12;

// Resultado de `lw_segment_intersects` (solo los que puede devolver).
const SEG_NO_INTERSECTION: i32 = 0;
const SEG_COLINEAR: i32 = 1;
const SEG_CROSS_LEFT: i32 = 2;
const SEG_CROSS_RIGHT: i32 = 3;

const LINE_NO_CROSS: i32 = 0;
const LINE_CROSS_LEFT: i32 = -1;
const LINE_CROSS_RIGHT: i32 = 1;
const LINE_MULTICROSS_END_LEFT: i32 = -2;
const LINE_MULTICROSS_END_RIGHT: i32 = 2;
const LINE_MULTICROSS_END_SAME_FIRST_LEFT: i32 = -3;
const LINE_MULTICROSS_END_SAME_FIRST_RIGHT: i32 = 3;

/// `lw_segment_side`: -1 izquierda, 1 derecha, 0 sobre la recta (NaN da 0).
fn segment_side(p1: P2, p2: P2, q: P2) -> i32 {
    let side = (q.0 - p1.0) * (p2.1 - p1.1) - (p2.0 - p1.0) * (q.1 - p1.1);
    (side > 0.0) as i32 - (side < 0.0) as i32
}

/// `FP_MIN`: con NaN no equivale a `f64::min`.
fn fp_min(a: f64, b: f64) -> f64 {
    if a < b {
        a
    } else {
        b
    }
}

/// `FP_MAX`: con NaN no equivale a `f64::max`.
fn fp_max(a: f64, b: f64) -> f64 {
    if a > b {
        a
    } else {
        b
    }
}

/// `lw_seg_interact`: las cajas de los dos segmentos se tocan.
fn seg_interact(p1: P2, p2: P2, q1: P2, q2: P2) -> bool {
    let gt = |a: f64, b: f64| (a - FP_TOLERANCE) > b;
    let lt = |a: f64, b: f64| (a + FP_TOLERANCE) < b;
    let (minq, maxq) = (fp_min(q1.0, q2.0), fp_max(q1.0, q2.0));
    let (minp, maxp) = (fp_min(p1.0, p2.0), fp_max(p1.0, p2.0));
    if gt(minp, maxq) || lt(maxp, minq) {
        return false;
    }
    let (minq, maxq) = (fp_min(q1.1, q2.1), fp_max(q1.1, q2.1));
    let (minp, maxp) = (fp_min(p1.1, p2.1), fp_max(p1.1, p2.1));
    !(gt(minp, maxq) || lt(maxp, minq))
}

/// `lw_segment_intersects`.
fn segment_intersects(p1: P2, p2: P2, q1: P2, q2: P2) -> i32 {
    // C pasa (q1, p2) y no (q1, q2) como segundo segmento; se conserva.
    if !seg_interact(p1, p2, q1, p2) {
        return SEG_NO_INTERSECTION;
    }
    let pq1 = segment_side(p1, p2, q1);
    let pq2 = segment_side(p1, p2, q2);
    if (pq1 > 0 && pq2 > 0) || (pq1 < 0 && pq2 < 0) {
        return SEG_NO_INTERSECTION;
    }
    let qp1 = segment_side(q1, q2, p1);
    let qp2 = segment_side(q1, q2, p2);
    if (qp1 > 0 && qp2 > 0) || (qp1 < 0 && qp2 < 0) {
        return SEG_NO_INTERSECTION;
    }
    if pq1 == 0 && pq2 == 0 && qp1 == 0 && qp2 == 0 {
        return SEG_COLINEAR;
    }
    // Solo cuentan los toques del primer punto, para no contar dos veces.
    if pq2 == 0 || qp2 == 0 {
        return SEG_NO_INTERSECTION;
    }
    if pq1 == 0 {
        return if pq2 > 0 { SEG_CROSS_RIGHT } else { SEG_CROSS_LEFT };
    }
    if pq1 < pq2 {
        SEG_CROSS_RIGHT
    } else {
        SEG_CROSS_LEFT
    }
}

fn pt(pa: &PtArray, i: usize) -> P2 {
    let p = pa.point(i);
    (p[0], p[1])
}

/// `lwline_crossing_direction`: cómo cruza la línea 2 a la línea 1.
/// Es cuadrático, así que atiende cancelaciones una vez por segmento de la 2.
pub fn line_crossing_direction<E>(
    pa1: &PtArray,
    pa2: &PtArray,
    mut interrupts: impl FnMut() -> Result<(), E>,
) -> Result<i32, E> {
    if pa1.npoints() < 2 || pa2.npoints() < 2 {
        return Ok(LINE_NO_CROSS);
    }
    if ptarray_length_2d(pa1) == 0.0 || ptarray_length_2d(pa2) == 0.0 {
        return Ok(LINE_NO_CROSS);
    }
    let (mut cross_left, mut cross_right, mut first_cross) = (0i64, 0i64, 0i32);
    let mut q1 = pt(pa2, 0);
    for i in 1..pa2.npoints() {
        interrupts()?;
        let q2 = pt(pa2, i);
        let mut p1 = pt(pa1, 0);
        for j in 1..pa1.npoints() {
            let p2 = pt(pa1, j);
            let this_cross = segment_intersects(p1, p2, q1, q2);
            if this_cross == SEG_CROSS_LEFT {
                cross_left += 1;
                if first_cross == 0 {
                    first_cross = SEG_CROSS_LEFT;
                }
            }
            if this_cross == SEG_CROSS_RIGHT {
                cross_right += 1;
                if first_cross == 0 {
                    first_cross = SEG_CROSS_RIGHT;
                }
            }
            p1 = p2;
        }
        q1 = q2;
    }
    let r = if cross_left == 0 && cross_right == 0 {
        LINE_NO_CROSS
    } else if cross_left == 0 && cross_right == 1 {
        LINE_CROSS_RIGHT
    } else if cross_right == 0 && cross_left == 1 {
        LINE_CROSS_LEFT
    } else if cross_left - cross_right == 1 {
        LINE_MULTICROSS_END_LEFT
    } else if cross_left - cross_right == -1 {
        LINE_MULTICROSS_END_RIGHT
    } else if cross_left - cross_right == 0 && first_cross == SEG_CROSS_LEFT {
        LINE_MULTICROSS_END_SAME_FIRST_LEFT
    } else if cross_left - cross_right == 0 && first_cross == SEG_CROSS_RIGHT {
        LINE_MULTICROSS_END_SAME_FIRST_RIGHT
    } else {
        LINE_NO_CROSS
    };
    Ok(r)
}
