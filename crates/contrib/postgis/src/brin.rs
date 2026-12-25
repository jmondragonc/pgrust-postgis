//! Soporte BRIN de PostGIS (`brin_2d.c`, `brin_nd.c`): `add_value` y `merge` de
//! las clases de inclusión, con resumen `box2df` (2D) o `gidx` (3D, 4D,
//! geography). `opcinfo`, `consistent` y `union` son los de inclusión del núcleo.

use datum::Datum;
use types_brin::BrinValues;
use types_error::{PgError, PgResult};
use types_fmgr::{byref_result, FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};

use crate::gist::bbox::*;
use crate::gist::{datum_fixed, datum_payload, varlena_datum};
use crate::gser;

// Posiciones de `bv_values` de la inclusión (brin_internal / brin_inclusion.c).
const UNION: usize = 0;
const UNMERGEABLE: usize = 1;
const CONTAINS_EMPTY: usize = 2;

/// SAFETY: protocolo BRIN: el argumento 1 es el `BrinValues *` vivo.
unsafe fn column_arg<'a>(fcinfo: &Fcinfo) -> &'a mut BrinValues {
    unsafe { &mut *(fcinfo.arg(1).as_usize() as *mut BrinValues) }
}

/// Valor nuevo (geometry/geography) sin la cabecera varlena.
fn newval(fcinfo: &Fcinfo) -> PgResult<Vec<u8>> {
    datum_payload(fcinfo, fcinfo.arg(2))
}

/// Rama `isnull` de C (el núcleo ya trata los NULL antes de llamar).
fn add_null(column: &mut BrinValues) -> PgResult<Datum> {
    if column.bv_hasnulls {
        return Ok(Datum::from_bool(false));
    }
    column.bv_hasnulls = true;
    Ok(Datum::from_bool(true))
}

fn is_empty(p: &[u8]) -> bool {
    gser::is_empty(p).unwrap_or(false)
}

fn set_contains_empty(column: &mut BrinValues) -> Datum {
    if !column.bv_values[CONTAINS_EMPTY].as_bool() {
        column.bv_values[CONTAINS_EMPTY] = Datum::from_bool(true);
        return Datum::from_bool(true);
    }
    Datum::from_bool(false)
}

/// `Min` / `Max` de C: con NaN gana el segundo operando.
fn cmin(a: f32, b: f32) -> f32 {
    if a < b {
        a
    } else {
        b
    }
}
fn cmax(a: f32, b: f32) -> f32 {
    if a > b {
        a
    } else {
        b
    }
}

fn box_merge(key: &Box2df, g: &Box2df) -> Box2df {
    Box2df {
        xmin: cmin(key.xmin, g.xmin),
        xmax: cmax(key.xmax, g.xmax),
        ymin: cmin(key.ymin, g.ymin),
        ymax: cmax(key.ymax, g.ymax),
    }
}

fn box_datum(fcinfo: &Fcinfo, b: &Box2df) -> PgResult<Datum> {
    byref_result(fcinfo.result_mcx(), &b.to_bytes())
}

/// `geom2d_brin_inclusion_add_value`.
fn fc_add_value_2d(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: protocolo BRIN.
    let column = unsafe { column_arg(fcinfo) };
    if fcinfo.arg_bool(3) {
        return add_null(column);
    }
    let value = newval(fcinfo)?;
    let Some(g) = get_box2df(&value) else {
        if is_empty(&value) {
            return Ok(set_contains_empty(column));
        }
        return Err(Box::new(PgError::error("Error while extracting the box2df from the geom")));
    };
    if column.bv_allnulls {
        column.bv_values[UNION] = box_datum(fcinfo, &g)?;
        column.bv_values[UNMERGEABLE] = Datum::from_bool(false);
        column.bv_values[CONTAINS_EMPTY] = Datum::from_bool(false);
        column.bv_allnulls = false;
        return Ok(Datum::from_bool(true));
    }
    let key = Box2df::from_bytes(&datum_fixed(column.bv_values[UNION], Box2df::LEN));
    if contains(Some(&key), Some(&g)) {
        return Ok(Datum::from_bool(false));
    }
    column.bv_values[UNION] = box_datum(fcinfo, &box_merge(&key, &g))?;
    Ok(Datum::from_bool(true))
}

/// `geom2d_brin_inclusion_merge`.
fn fc_merge_2d(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let key = Box2df::from_bytes(&datum_fixed(fcinfo.arg(0), Box2df::LEN));
    let g = Box2df::from_bytes(&datum_fixed(fcinfo.arg(1), Box2df::LEN));
    if contains(Some(&key), Some(&g)) {
        return Ok(fcinfo.arg(0));
    }
    box_datum(fcinfo, &box_merge(&key, &g))
}

/// Amplía `key` para que contenga `g`. C recorre las dimensiones de la clave y
/// lee fuera de `g` si este tiene menos; aquí solo las comunes.
fn gidx_grow(key: &mut Gidx, g: &Gidx) {
    for i in 0..gidx_ndims(key).min(gidx_ndims(g)) {
        key[2 * i] = cmin(key[2 * i], g[2 * i]);
        key[2 * i + 1] = cmax(key[2 * i + 1], g[2 * i + 1]);
    }
}

fn gidx_datum(fcinfo: &Fcinfo, g: &Gidx) -> PgResult<Datum> {
    varlena_datum(fcinfo, &gidx_to_bytes(g))
}

/// `gidx_brin_inclusion_add_value`.
fn add_value_gidx(fcinfo: &Fcinfo, max_dims: usize) -> PgResult<Datum> {
    // SAFETY: protocolo BRIN.
    let column = unsafe { column_arg(fcinfo) };
    if fcinfo.arg_bool(3) {
        return add_null(column);
    }
    if !column.bv_allnulls && column.bv_values[UNMERGEABLE].as_bool() {
        return Ok(Datum::from_bool(false));
    }
    let value = newval(fcinfo)?;
    let Some(mut g) = get_gidx(&value) else {
        if is_empty(&value) {
            return Ok(set_contains_empty(column));
        }
        return Err(Box::new(PgError::error("Error while extracting the gidx from the geom")));
    };
    if column.bv_allnulls {
        // Solo el primer valor del rango se recorta a las dimensiones de la clase.
        g.truncate(2 * max_dims);
        column.bv_values[UNION] = gidx_datum(fcinfo, &g)?;
        column.bv_values[UNMERGEABLE] = Datum::from_bool(false);
        column.bv_values[CONTAINS_EMPTY] = Datum::from_bool(false);
        column.bv_allnulls = false;
        return Ok(Datum::from_bool(true));
    }
    let mut key = gidx_from_bytes(&datum_payload(fcinfo, column.bv_values[UNION])?);
    if gidx_ndims(&key) != gidx_ndims(&g) {
        column.bv_values[UNMERGEABLE] = Datum::from_bool(true);
        return Ok(Datum::from_bool(true));
    }
    if gidx_contains(&key, &g) {
        return Ok(Datum::from_bool(false));
    }
    gidx_grow(&mut key, &g);
    column.bv_values[UNION] = gidx_datum(fcinfo, &key)?;
    Ok(Datum::from_bool(true))
}

// C: geography declara 2 dimensiones como máximo.
fn fc_add_value_geog(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    add_value_gidx(fcinfo, 2)
}
fn fc_add_value_3d(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    add_value_gidx(fcinfo, 3)
}
fn fc_add_value_4d(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    add_value_gidx(fcinfo, 4)
}

/// `gidx_brin_inclusion_merge` (geography, 3D y 4D).
fn fc_merge_gidx(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let mut key = gidx_from_bytes(&datum_payload(fcinfo, fcinfo.arg(0))?);
    let g = gidx_from_bytes(&datum_payload(fcinfo, fcinfo.arg(1))?);
    if gidx_contains(&key, &g) {
        return Ok(fcinfo.arg(0));
    }
    gidx_grow(&mut key, &g);
    gidx_datum(fcinfo, &key)
}

/// `gserialized_gidx_geog_overlaps` (`&&(gidx, geography)`, lo exige la clase
/// BRIN de geography).
fn fc_gidx_geog_overlaps(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = gidx_from_bytes(&datum_payload(fcinfo, fcinfo.arg(0))?);
    let b = get_gidx(&datum_payload(fcinfo, fcinfo.arg(1))?);
    Ok(Datum::from_bool(b.map(|b| gidx_overlaps(&a, &b)).unwrap_or(false)))
}

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "geom2d_brin_inclusion_add_value" => fc_add_value_2d,
        "geom2d_brin_inclusion_merge" => fc_merge_2d,
        "geog_brin_inclusion_add_value" => fc_add_value_geog,
        "geom3d_brin_inclusion_add_value" => fc_add_value_3d,
        "geom4d_brin_inclusion_add_value" => fc_add_value_4d,
        "geog_brin_inclusion_merge" => fc_merge_gidx,
        "geom3d_brin_inclusion_merge" => fc_merge_gidx,
        "geom4d_brin_inclusion_merge" => fc_merge_gidx,
        "gserialized_gidx_geog_overlaps" => fc_gidx_geog_overlaps,
        _ => return None,
    })
}
