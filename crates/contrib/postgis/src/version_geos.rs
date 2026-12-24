//! `GEOSnoop` y las versiones de GEOS (lwgeom_geos.c).

use datum::Datum;
use types_error::PgResult;
use types_fmgr::{FunctionCallInfoBaseData as Fcinfo, PGFunction};

use crate::fcutil::gfn;
use crate::geos::{geos_to_lwgeom, lwerr_pg, lwgeom_to_geos};
use crate::{arg_bytes, gser, lwe, ret_geom, ret_null, ret_varlena};

/// `GEOSnoop`: ida y vuelta por GEOS.
fn geos_noop(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let has_z = gser::header(&b).map_err(lwe)?.z();
    let g = gser::deserialize(&b).map_err(lwe)?;
    let Some(geos) = lwgeom_to_geos(&g, false).map_err(lwerr_pg)? else {
        return Ok(ret_null(fcinfo));
    };
    let out = geos_to_lwgeom(geos.ptr(), has_z).map_err(lwerr_pg)?;
    ret_geom(fcinfo, &out)
}
gfn!(fc_geos_noop, geos_noop);

fn geos_version(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    ret_varlena(fcinfo, crate::geos::version().as_bytes())
}
gfn!(fc_geos_version, geos_version);

/// La versión de GEOS con la que se compiló el PostGIS de referencia.
fn geos_compiled_version(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    ret_varlena(fcinfo, b"3.13.1")
}
gfn!(fc_geos_compiled_version, geos_compiled_version);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "GEOSnoop" => fc_geos_noop,
        "postgis_geos_version" => fc_geos_version,
        "postgis_geos_compiled_version" => fc_geos_compiled_version,
        _ => return None,
    })
}
