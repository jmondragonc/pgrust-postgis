//! Ayudas compartidas por las funciones SQL de medidas y predicados.

use types_error::{PgError, PgResult};

use crate::lw::*;
use crate::{gser, lwe};

// ---------------------------------------------------------------------------
// Cajas 2D flotantes (gserialized_get_gbox_p)
// ---------------------------------------------------------------------------

/// Caja 2D efectiva `(xmin, xmax, ymin, ymax)`: la almacenada o, si no hay, la
/// calculada y redondeada a float como `gserialized2_get_gbox_p`.
pub fn gbox2d(b: &[u8]) -> PgResult<Option<[f64; 4]>> {
    let h = gser::header(b).map_err(lwe)?;
    if h.has_bbox() {
        if let Some(f) = gser::read_float_box(b).map_err(lwe)? {
            return Ok(Some([f[0] as f64, f[1] as f64, f[2] as f64, f[3] as f64]));
        }
    }
    let g = gser::deserialize(b).map_err(lwe)?;
    Ok(calc_gbox(&g).map(|bx| {
        [
            next_float_down(bx.xmin) as f64,
            next_float_up(bx.xmax) as f64,
            next_float_down(bx.ymin) as f64,
            next_float_up(bx.ymax) as f64,
        ]
    }))
}

pub fn box_overlaps(a: &[f64; 4], b: &[f64; 4]) -> bool {
    !(a[1] < b[0] || a[3] < b[2] || a[0] > b[1] || a[2] > b[3])
}

/// `gbox_contains_2d(g1, g2)`: g2 dentro de g1.
pub fn box_contains(g1: &[f64; 4], g2: &[f64; 4]) -> bool {
    !(g2[0] < g1[0] || g2[1] > g1[1] || g2[2] < g1[2] || g2[3] > g1[3])
}

/// `gbox_same_2d_float` (con el defecto de C en xmin/ymin: compara consigo mismo).
pub fn box_same_float(a: &[f64; 4], b: &[f64; 4]) -> bool {
    let up = |d: f64| next_float_up(d);
    let dn = |d: f64| next_float_down(d);
    (a[1] == b[1] || up(a[1]) == up(b[1]))
        && (a[3] == b[3] || up(a[3]) == up(b[3]))
        && (a[0] == b[0] || dn(a[0]) == dn(a[0]))
        && (a[2] == b[2] || dn(b[2]) == dn(b[2]))
}

pub fn srid_mismatch(b1: &[u8], b2: &[u8], func: &str) -> PgResult<()> {
    let s1 = gser::get_srid_from_bytes(b1);
    let s2 = gser::get_srid_from_bytes(b2);
    if s1 != s2 {
        let t1 = gser::get_type(b1).map_err(lwe)? as u8;
        let t2 = gser::get_type(b2).map_err(lwe)? as u8;
        return Err(Box::new(PgError::error(format!(
            "{}: Operation on mixed SRID geometries ({}, {}) != ({}, {})",
            func,
            lwtype_name(t1),
            s1,
            lwtype_name(t2),
            s2
        ))));
    }
    Ok(())
}

