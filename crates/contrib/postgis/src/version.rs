//! Versiones y `noop` (lwgeom_functions_basic.c).
//!
//! Los valores son los del PostGIS de referencia (3.6.4). Las bibliotecas que
//! este build no trae (protobuf) responden NULL.

use datum::Datum;
use types_error::PgResult;
use types_fmgr::{FunctionCallInfoBaseData as Fcinfo, PGFunction};

use crate::fcutil::gfn;
use crate::{arg_geom, ret_geom, ret_null, ret_varlena};

macro_rules! constant {
    ($fc:ident, $imp:ident, $value:expr) => {
        fn $imp(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
            ret_varlena(fcinfo, $value.as_bytes())
        }
        gfn!($fc, $imp);
    };
}
constant!(fc_version, version, "3.6 USE_GEOS=1 USE_PROJ=1 USE_STATS=1");
constant!(fc_liblwgeom_version, liblwgeom_version, "3.6.4 94d984b");
constant!(fc_lib_version, lib_version, "3.6.4");
constant!(fc_scripts_released, scripts_released, "3.6.4 94d984b");
constant!(fc_lib_revision, lib_revision, "94d984b");
/// La versión de libxml2 con la que se compiló el PostGIS de referencia.
constant!(fc_libxml_version, libxml_version, "2.9.14");
constant!(fc_wagyu_version, wagyu_version, "0.5.0 (Internal)");
constant!(fc_lib_build_date, lib_build_date, "2026-06-14 08:37:58");

fn not_built(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(ret_null(fcinfo))
}
gfn!(fc_not_built, not_built);

/// `LWGEOM_noop`: deserializa y vuelve a serializar.
fn noop(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    ret_geom(fcinfo, &g)
}
gfn!(fc_noop, noop);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "postgis_version" => fc_version,
        "postgis_liblwgeom_version" => fc_liblwgeom_version,
        "postgis_lib_version" => fc_lib_version,
        "postgis_scripts_released" => fc_scripts_released,
        "postgis_lib_revision" => fc_lib_revision,
        "postgis_lib_build_date" => fc_lib_build_date,
        "postgis_libxml_version" => fc_libxml_version,
        // MVT y Geobuf no usan libprotobuf-c.
        "postgis_libprotobuf_version" => fc_not_built,
        "postgis_wagyu_version" => fc_wagyu_version,
        "LWGEOM_noop" => fc_noop,
        _ => return None,
    })
}
