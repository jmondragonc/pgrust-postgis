//! Funciones SQL ST_LineCrossingDirection (`lwgeom_functions_analytic.c`) y
//! ST_OrderingEquals (`LWGEOM_same`).

use datum::Datum;
use types_error::{PgError, PgResult};
use types_fmgr::{FunctionCallInfoBaseData as Fcinfo, PGFunction};

use crate::fcutil::gfn;
use crate::lw::*;
use crate::pgutil::srid_mismatch;
use crate::{arg_bytes, arg_geom, gser, lwe};

fn crossing_direction(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b1 = arg_bytes(fcinfo, 0)?;
    let b2 = arg_bytes(fcinfo, 1)?;
    srid_mismatch(&b1, &b2, "ST_LineCrossingDirection")?;
    let type1 = gser::get_type(&b1).map_err(lwe)? as u8;
    let type2 = gser::get_type(&b2).map_err(lwe)? as u8;
    if type1 != LINETYPE || type2 != LINETYPE {
        return Err(Box::new(PgError::error("This function only accepts LINESTRING as arguments.")));
    }
    let g1 = arg_geom(fcinfo, 0)?;
    let g2 = arg_geom(fcinfo, 1)?;
    let rv = match (&g1.body, &g2.body) {
        (Body::Pts(pa1), Body::Pts(pa2)) => crate::crossing::line_crossing_direction(pa1, pa2, || {
            postgres_seams::check_for_interrupts::call()
        })?,
        _ => 0,
    };
    Ok(Datum::from_i32(rv))
}
gfn!(fc_crossing_direction, crossing_direction);

/// No comprueba SRID: geometrías con SRID distinto simplemente no son iguales.
fn ordering_equals(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b1 = arg_bytes(fcinfo, 0)?;
    let b2 = arg_bytes(fcinfo, 1)?;
    Ok(Datum::from_bool(crate::gist::btree::gserialized_cmp(&b1, &b2) == 0))
}
gfn!(fc_ordering_equals, ordering_equals);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "ST_LineCrossingDirection" => fc_crossing_direction,
        "LWGEOM_same" => fc_ordering_equals,
        _ => return None,
    })
}
