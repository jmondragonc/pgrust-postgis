//! `postgis_srs*`: lectura de la base de datos de PROJ (lwgeom_transform.c).

use std::ffi::{CStr, CString};
use std::os::raw::{c_char, c_double, c_int};

use datum::Datum;
use types_error::{PgError, PgResult};
use types_fmgr::{byref_result, FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};
use types_tuple::TupleDescData;

use super::{context, cstr, ffi, lwproj_lookup, ptarray_transform};
use crate::lw::*;
use crate::{arg_bytes, arg_geom, gser, lwe, ret_varlena};

/// `struct srs_entry`.
struct Entry {
    auth_name: String,
    auth_code: String,
    sort: f64,
}

fn err(msg: impl Into<String>) -> Box<PgError> {
    Box::new(PgError::error(msg.into()))
}

/// SAFETY (llamador): `p` es NULL o una cadena C válida.
unsafe fn opt_string(p: *const c_char) -> Option<String> {
    (!p.is_null()).then(|| CStr::from_ptr(p).to_string_lossy().into_owned())
}

fn varlena(fcinfo: &Fcinfo, payload: &[u8]) -> PgResult<Datum> {
    let mut img = datum::varlena::set_varsize_4b(4 + payload.len()).to_vec();
    img.extend_from_slice(payload);
    byref_result(fcinfo.result_mcx(), &img)
}

/// `srs_tuple_from_entry`: `None` si PROJ no conoce el código.
fn tuple_from_entry(flinfo: &FmgrInfo, fcinfo: &mut Fcinfo, e: &Entry) -> PgResult<Option<Datum>> {
    let ctx = context();
    let (name, code) = (cstr(&e.auth_name), cstr(&e.auth_code));
    let no_options: [*const c_char; 1] = [std::ptr::null()];
    let multiline = CString::new("MULTILINE=NO").unwrap();
    let wkt_options: [*const c_char; 2] = [multiline.as_ptr(), std::ptr::null()];
    let mut area: [c_double; 4] = [0.0; 4];
    // SAFETY: cadenas y arreglos de opciones válidos durante las llamadas; las
    // cadenas devueltas se copian antes de destruir el objeto.
    let (srtext, proj4text, srname, ok) = unsafe {
        let obj = ffi::proj_create_from_database(
            ctx,
            name.as_ptr(),
            code.as_ptr(),
            ffi::PJ_CATEGORY_CRS,
            0,
            no_options.as_ptr(),
        );
        if obj.is_null() {
            return Ok(None);
        }
        let srtext = opt_string(ffi::proj_as_wkt(ctx, obj, ffi::PJ_WKT1_GDAL, wkt_options.as_ptr()));
        let proj4text = opt_string(ffi::proj_as_proj_string(ctx, obj, ffi::PJ_PROJ_4, no_options.as_ptr()));
        let srname = opt_string(ffi::proj_get_name(obj));
        let [w, s, ee, n] = &mut area;
        let ok = ffi::proj_get_area_of_use(ctx, obj, w, s, ee, n, std::ptr::null_mut());
        ffi::proj_destroy(obj);
        (srtext, proj4text, srname, ok != 0)
    };

    let expected_desc = fcinfo.rsinfo_mut().and_then(|rsi| rsi.expectedDesc);
    // SAFETY: expectedDesc lo arma el ejecutor y vive durante la llamada.
    let expected = expected_desc.map(|p| unsafe { p.cast::<TupleDescData<'_>>().as_ref() });
    let mcx = fcinfo.result_mcx();
    let resolved = ::funcapi::get_call_result_type(mcx, flinfo, expected)?;
    if resolved.class != ::funcapi::TypeFuncClass::Composite {
        return Err(err("postgis_srs called with incompatible return type"));
    }
    let mut desc = resolved.result_tuple_desc.expect("composite result carries tupdesc");
    if desc.tdtypeid == types_core::RECORDOID && desc.tdtypmod < 0 {
        ::typcache_seams::assign_record_type_typmod::call(&mut desc)?;
    }
    let mut values = [Datum::from_usize(0); 7];
    let mut nulls = [true; 7];
    let texts = [Some(&e.auth_name), Some(&e.auth_code), srname.as_ref(), srtext.as_ref(), proj4text.as_ref()];
    for (i, t) in texts.iter().enumerate() {
        if let Some(t) = t {
            values[i] = varlena(fcinfo, t.as_bytes())?;
            nulls[i] = false;
        }
    }
    if ok {
        for (i, (x, y)) in [(area[0], area[1]), (area[2], area[3])].into_iter().enumerate() {
            let payload = gser::serialize(&Geom::point2d(4326, x, y)).map_err(lwe)?;
            values[5 + i] = varlena(fcinfo, &payload)?;
            nulls[5 + i] = false;
        }
    }
    let tuple = heaptuple::heap_form_tuple(mcx, &desc, &values, &nulls)?;
    Ok(Some(byref_result(mcx, &tuple.image())?))
}

/// `srs_state_codes`.
fn codes(auth_name: &str, out: &mut Vec<Entry>) {
    let ctx = context();
    let name = cstr(auth_name);
    for t in [ffi::PJ_TYPE_PROJECTED_CRS, ffi::PJ_TYPE_GEOGRAPHIC_CRS, ffi::PJ_TYPE_COMPOUND_CRS] {
        // SAFETY: lista terminada en NULL, propiedad nuestra hasta destruirla.
        unsafe {
            let list = ffi::proj_get_codes_from_database(ctx, name.as_ptr(), t, 0);
            let mut p = list;
            while !p.is_null() && !(*p).is_null() {
                out.push(Entry {
                    auth_name: auth_name.to_string(),
                    auth_code: CStr::from_ptr(*p).to_string_lossy().into_owned(),
                    sort: 0.0,
                });
                p = p.add(1);
            }
            ffi::proj_string_list_destroy(list);
        }
    }
}

/// `srs_find_planar`: CRS proyectados cuya área de uso contiene la caja.
fn find_planar(fcinfo: &Fcinfo, auth_name: &str, bounds: &Geom) -> PgResult<Vec<Entry>> {
    // C desreferencia NULL con un vacío; aquí es un error.
    let mut b = calc_gbox(bounds).ok_or_else(|| err("postgis_srs_search: empty search bounds"))?;
    if bounds.srid != 4326 {
        let pj = lwproj_lookup(fcinfo.result_mcx(), bounds.srid, 4326)?;
        // `box3d_transform`: las cuatro esquinas.
        let mut pa = PtArray {
            z: false,
            m: false,
            pts: vec![b.xmin, b.ymin, b.xmax, b.ymin, b.xmax, b.ymax, b.xmin, b.ymax],
        };
        ptarray_transform(&mut pa, &pj)?;
        b = crate::lw::ptarray_gbox(&pa).ok_or_else(|| err("postgis_srs_search: empty search bounds"))?;
    }
    let ctx = context();
    let name = cstr(auth_name);
    let types = [ffi::PJ_TYPE_PROJECTED_CRS];
    let earth = CString::new("Earth").unwrap();
    let mut out = Vec::new();
    // SAFETY: parámetros creados por PROJ; `types` y `earth` viven hasta el final;
    // la lista devuelta se copia antes de destruirla.
    unsafe {
        let params = ffi::proj_get_crs_list_parameters_create();
        (*params).types = types.as_ptr();
        (*params).types_count = 1;
        (*params).crs_area_of_use_contains_bbox = 1;
        (*params).bbox_valid = 1;
        (*params).allow_deprecated = 0;
        (*params).celestial_body_name = earth.as_ptr();
        (*params).west_lon_degree = b.xmin;
        (*params).south_lat_degree = b.ymin;
        (*params).east_lon_degree = b.xmax;
        (*params).north_lat_degree = b.ymax;
        let mut count: c_int = 0;
        let list = ffi::proj_get_crs_info_list_from_database(ctx, name.as_ptr(), params, &mut count);
        let mut p = list;
        while !p.is_null() && !(*p).is_null() {
            let crs = &**p;
            let height = crs.north_lat_degree - crs.south_lat_degree;
            let mut width = crs.east_lon_degree - crs.west_lon_degree;
            if width < 0.0 {
                width = 360.0 - (crs.west_lon_degree - crs.east_lon_degree);
            }
            out.push(Entry {
                auth_name: opt_string(crs.auth_name).unwrap_or_default(),
                auth_code: opt_string(crs.code).unwrap_or_default(),
                sort: width * height,
            });
            p = p.add(1);
        }
        ffi::proj_crs_info_list_destroy(list);
        ffi::proj_get_crs_list_parameters_destroy(params);
    }
    Ok(sort_by_area(out))
}

/// El `qsort` de un backend es `pg_qsort`, que no es estable: se usa el mismo
/// para devolver los empates en el orden de C.
fn sort_by_area(mut entries: Vec<Entry>) -> Vec<Entry> {
    let mut keys: Vec<(f64, usize)> = entries.iter().enumerate().map(|(i, e)| (e.sort, i)).collect();
    pg_qsort::pg_qsort(&mut keys, |a, b| (a.0 > b.0) as i32 - (a.0 < b.0) as i32);
    keys.iter()
        .map(|&(sort, i)| {
            let e = &mut entries[i];
            Entry { auth_name: std::mem::take(&mut e.auth_name), auth_code: std::mem::take(&mut e.auth_code), sort }
        })
        .collect()
}

fn text(fcinfo: &Fcinfo, i: usize) -> PgResult<String> {
    Ok(String::from_utf8_lossy(&arg_bytes(fcinfo, i)?).into_owned())
}

/// Protocolo de conjunto común: las entradas se calculan una vez y cada llamada
/// devuelve una.
fn set_returning(
    flinfo: Option<&mut FmgrInfo>,
    fcinfo: &mut Fcinfo,
    build: impl FnOnce(&mut Fcinfo) -> PgResult<Vec<Entry>>,
    row: impl FnOnce(&FmgrInfo, &mut Fcinfo, &Entry) -> PgResult<Option<Datum>>,
) -> PgResult<Datum> {
    let flinfo = flinfo.ok_or_else(|| err("postgis_srs: called without flinfo"))?;
    if !flinfo.has_fn_extra() {
        let entries = build(fcinfo)?;
        ::funcapi::init_MultiFuncCall(flinfo, fcinfo)?;
        ::funcapi::per_MultiFuncCall(flinfo).user_fctx = Some(Box::new(entries));
    }
    // La entrada se saca de `fn_extra` para poder prestar `flinfo` al formar la fila.
    let item = {
        let fctx = ::funcapi::per_MultiFuncCall(flinfo);
        let idx = fctx.call_cntr as usize;
        let entries = fctx
            .user_fctx
            .as_ref()
            .expect("rows set at first call")
            .downcast_ref::<Vec<Entry>>()
            .expect("user_fctx is the entry list");
        entries.get(idx).map(|e| Entry {
            auth_name: e.auth_name.clone(),
            auth_code: e.auth_code.clone(),
            sort: e.sort,
        })
    };
    let datum = match item {
        Some(e) => row(flinfo, fcinfo, &e)?,
        None => None,
    };
    Ok(match datum {
        Some(d) => ::funcapi::srf_return_next(flinfo, fcinfo, d),
        None => ::funcapi::srf_return_done(flinfo, fcinfo),
    })
}

fn srs_entry(flinfo: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let flinfo = flinfo.ok_or_else(|| err("postgis_srs: called without flinfo"))?;
    let e = Entry { auth_name: text(fcinfo, 0)?, auth_code: text(fcinfo, 1)?, sort: 0.0 };
    match tuple_from_entry(flinfo, fcinfo, &e)? {
        Some(d) => Ok(d),
        None => Ok(crate::ret_null(fcinfo)),
    }
}

fn srs_entry_all(flinfo: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    set_returning(
        flinfo,
        fcinfo,
        |_| {
            let mut out = Vec::new();
            for auth in ["EPSG", "ESRI", "IAU_2015"] {
                codes(auth, &mut out);
            }
            Ok(out)
        },
        tuple_from_entry,
    )
}

fn srs_codes(flinfo: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    set_returning(
        flinfo,
        fcinfo,
        |fcinfo| {
            let mut out = Vec::new();
            codes(&text(fcinfo, 0)?, &mut out);
            Ok(out)
        },
        |_, fcinfo, e| Ok(Some(ret_varlena(fcinfo, e.auth_code.as_bytes())?)),
    )
}

fn srs_search(flinfo: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    set_returning(
        flinfo,
        fcinfo,
        |fcinfo| {
            let bounds = arg_geom(fcinfo, 0)?;
            let auth = text(fcinfo, 1)?;
            find_planar(fcinfo, &auth, &bounds)
        },
        tuple_from_entry,
    )
}

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "postgis_srs_entry" => srs_entry,
        "postgis_srs_entry_all" => srs_entry_all,
        "postgis_srs_codes" => srs_codes,
        "postgis_srs_search" => srs_search,
        _ => return None,
    })
}
