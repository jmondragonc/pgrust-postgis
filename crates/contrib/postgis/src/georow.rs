//! ST_AsGeoJson(record): `composite_to_geojson` de `lwgeom_out_geojson.c`.

use adt_json::tojson::{datum_to_json_internal, json_categorize_type, TypeCat};
use datum::Datum;
use stringinfo::StringInfo;
use types_error::{PgError, PgResult, ERRCODE_INVALID_PARAMETER_VALUE};
use types_fmgr::FunctionCallInfoBaseData as Fcinfo;

use crate::fcutil::gfn;
use crate::{arg_bytes, ret_varlena};

fn invalid<T>(msg: String) -> PgResult<T> {
    Err(Box::new(PgError::error(msg).with_sqlstate(ERRCODE_INVALID_PARAMETER_VALUE)))
}

/// Nombre del tipo, si es `geometry` o `geography`.
fn is_spatial(typid: types_core::Oid) -> PgResult<bool> {
    let name = format_type::format_type_be(typid)?;
    let base = name.rsplit('.').next().unwrap_or(&name);
    Ok(base == "geometry" || base == "geography")
}

fn as_geojson_row(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let geom_column = arg_bytes(fcinfo, 1)?;
    let precision = fcinfo.arg_i32(2);
    let pretty = fcinfo.arg_i32(3) & 0xff != 0;
    let id_column = arg_bytes(fcinfo, 4)?;
    let sep: &[u8] = if pretty { b",\n " } else { b", " };

    // SAFETY: el contexto de resultado vive durante la llamada.
    let mcx = unsafe { fcinfo.result_mcx_detached() };
    let image = crate::vtile::detoast(mcx, fcinfo.arg(0))?;
    // SAFETY: un compuesto sin TOAST es una imagen HeapTupleHeader alineada.
    let header = unsafe { &*(image.as_ptr() as *const types_tuple::htup::HeapTupleHeaderData) };
    let tupdesc = typcache_seams::lookup_rowtype_tupdesc_copy::call(mcx, header.type_id(), header.typmod())?;
    // SAFETY: imagen viva del largo que declara su cabecera.
    let tuple = unsafe {
        types_tuple::htup::HeapTupleData::from_raw_parts(
            image.as_ptr(),
            header.datum_length(),
            Default::default(),
            types_core::InvalidOid,
        )
    };
    let natts = tupdesc.natts as usize;
    let mut values = mcx::vec_with_capacity_in(mcx, natts)?;
    values.resize(natts, Datum::null());
    let mut isnull = mcx::vec_with_capacity_in(mcx, natts)?;
    isnull.resize(natts, true);
    types_tuple::getattr::heap_deform_tuple(&tuple, &tupdesc, &mut values, &mut isnull);

    let mut result = StringInfo::new_in(mcx)?;
    let mut props = StringInfo::new_in(mcx)?;
    let mut id = StringInfo::new_in(mcx)?;
    let (mut geom_found, mut id_found, mut needsep) = (false, false, false);
    result.append_bytes(b"{\"type\": \"Feature\", \"geometry\": ")?;

    for i in 0..natts {
        let att = tupdesc.attr(i);
        if att.attisdropped {
            continue;
        }
        let name = att.attname.name_str();
        let is_geom = if geom_column.is_empty() { is_spatial(att.atttypid)? } else { name == &geom_column[..] };
        let is_id = !id_column.is_empty() && name == &id_column[..];

        if !geom_found && is_geom {
            geom_found = true;
            if isnull[i] {
                result.append_bytes(b"null")?;
            } else {
                // C trataría cualquier columna nombrada como geometría y leería
                // basura; aquí es un error.
                if !is_spatial(att.atttypid)? {
                    return invalid("parse error - invalid geometry".to_string());
                }
                let g = crate::vtile::detoast(mcx, values[i])?;
                let body = &g[4..];
                let s = crate::geojson::feature_geometry(fcinfo, body, precision, false, false, false, true)?;
                result.append_bytes(s.as_bytes())?;
            }
        } else if is_id {
            id_found = true;
            let mut cat = if isnull[i] { TypeCat::null() } else { json_categorize_type(att.atttypid)? };
            datum_to_json_internal(mcx, &mut id, values[i], isnull[i], &mut cat, false)?;
        } else {
            if needsep {
                props.append_bytes(sep)?;
            }
            needsep = true;
            adt_json::escape_json(&mut props, name)?;
            props.append_bytes(b": ")?;
            let mut cat = if isnull[i] { TypeCat::null() } else { json_categorize_type(att.atttypid)? };
            datum_to_json_internal(mcx, &mut props, values[i], isnull[i], &mut cat, false)?;
        }
    }

    if !geom_found {
        return invalid("geometry column is missing".to_string());
    }
    if !id_column.is_empty() {
        if !id_found {
            return invalid(format!(
                "Specified id column \"{}\" is missing",
                String::from_utf8_lossy(&id_column)
            ));
        }
        result.append_bytes(b", \"id\": ")?;
        result.append_bytes(id.as_bytes())?;
    }
    result.append_bytes(b", \"properties\": {")?;
    result.append_bytes(props.as_bytes())?;
    result.append_bytes(b"}}")?;
    ret_varlena(fcinfo, result.as_bytes())
}
gfn!(inner_as_geojson_row, as_geojson_row);

pub(crate) fn fc_as_geojson_row(
    f: Option<&mut types_fmgr::FmgrInfo>,
    fcinfo: &mut Fcinfo,
) -> PgResult<Datum> {
    inner_as_geojson_row(f, fcinfo)
}
