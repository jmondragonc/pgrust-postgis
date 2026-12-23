//! Casts con los tipos geométricos nativos (geometry_inout.c), caja
//! (`postgis_addbbox`/`dropbbox`/`hasbbox`, disparador `cache_bbox`),
//! operadores 3D y btree de geography.

use datum::Datum;
use types_error::{PgError, PgResult};
use types_fmgr::{byref_result, FunctionCallInfoBaseData as Fcinfo, PGFunction};
use types_trigger::*;
use types_trigger_call::trigger_data_from_fcinfo;
use types_tuple::HeapTupleData;

use crate::boxes::Box3d;
use crate::fcutil::gfn;
use crate::gist::btree::gserialized_cmp;
use crate::lw::*;
use crate::{arg_bytes, arg_geom, gser, lwe, ret_geom, ret_null, ret_varlena};

fn err(msg: impl Into<String>) -> Box<PgError> {
    Box::new(PgError::error(msg.into()))
}

fn f64le(b: &[u8], o: usize) -> f64 {
    f64::from_le_bytes(b[o..o + 8].try_into().unwrap())
}

fn type_of(b: &[u8]) -> PgResult<u8> {
    Ok(gser::get_type(b).map_err(lwe)? as u8)
}

// --- point / path / polygon / box -------------------------------------------

fn geometry_to_point(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    if type_of(&b)? != POINTTYPE {
        return Err(err("geometry_to_point only accepts Points"));
    }
    let Some(p) = gser::peek_first_point(&b).map_err(lwe)? else {
        return Ok(ret_null(fcinfo));
    };
    let mut out = [0u8; 16];
    out[..8].copy_from_slice(&p[0].to_le_bytes());
    out[8..].copy_from_slice(&p[1].to_le_bytes());
    byref_result(fcinfo.result_mcx(), &out)
}
gfn!(fc_geometry_to_point, geometry_to_point);

fn geometry_to_path(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    if type_of(&b)? != LINETYPE {
        return Err(err("geometry_to_path only accepts LineStrings"));
    }
    let g = gser::deserialize(&b).map_err(lwe)?;
    let Body::Pts(pa) = &g.body else { return Ok(ret_null(fcinfo)) };
    if g.is_empty() {
        return Ok(ret_null(fcinfo));
    }
    let mut out = Vec::with_capacity(12 + 16 * pa.npoints());
    for v in [pa.npoints() as i32, 0, 0] {
        out.extend_from_slice(&v.to_le_bytes());
    }
    for i in 0..pa.npoints() {
        out.extend_from_slice(&pa.point(i)[0].to_le_bytes());
        out.extend_from_slice(&pa.point(i)[1].to_le_bytes());
    }
    ret_varlena(fcinfo, &out)
}
gfn!(fc_geometry_to_path, geometry_to_path);

fn geometry_to_polygon(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    if type_of(&b)? != POLYGONTYPE {
        return Err(err("geometry_to_polygon only accepts Polygons"));
    }
    let g = gser::deserialize(&b).map_err(lwe)?;
    let Body::Rings(r) = &g.body else { return Ok(ret_null(fcinfo)) };
    if g.is_empty() {
        return Ok(ret_null(fcinfo));
    }
    let pa = &r[0];
    let bx = calc_gbox(&g).unwrap_or_default();
    let mut out = Vec::with_capacity(36 + 16 * pa.npoints());
    out.extend_from_slice(&(pa.npoints() as i32).to_le_bytes());
    for v in [bx.xmax, bx.ymax, bx.xmin, bx.ymin] {
        out.extend_from_slice(&v.to_le_bytes());
    }
    for i in 0..pa.npoints() {
        out.extend_from_slice(&pa.point(i)[0].to_le_bytes());
        out.extend_from_slice(&pa.point(i)[1].to_le_bytes());
    }
    ret_varlena(fcinfo, &out)
}
gfn!(fc_geometry_to_polygon, geometry_to_polygon);

fn point_to_geometry(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: point es de longitud fija 16 y la función es STRICT.
    let p = unsafe { fcinfo.arg_fixed(0, 16) };
    let g = Geom::point2d(SRID_UNKNOWN, f64le(p, 0), f64le(p, 8));
    ret_geom(fcinfo, &g)
}
gfn!(fc_point_to_geometry, point_to_geometry);

/// `ptarray_append_point` sin puntos repetidos.
fn append_distinct(pts: &mut Vec<f64>, x: f64, y: f64) {
    let n = pts.len();
    if n == 0 || pts[n - 2] != x || pts[n - 1] != y {
        pts.extend_from_slice(&[x, y]);
    }
}

fn path_to_geometry(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let n = i32::from_le_bytes(b[0..4].try_into().unwrap()) as usize;
    let mut pts = Vec::new();
    for i in 0..n {
        append_distinct(&mut pts, f64le(&b, 12 + 16 * i), f64le(&b, 20 + 16 * i));
    }
    let pa = PtArray { z: false, m: false, pts };
    let g = Geom { typ: LINETYPE, srid: SRID_UNKNOWN, z: false, m: false, body: Body::Pts(pa) };
    ret_geom(fcinfo, &g)
}
gfn!(fc_path_to_geometry, path_to_geometry);

fn polygon_to_geometry(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let n = i32::from_le_bytes(b[0..4].try_into().unwrap()) as usize;
    let at = |i: usize| &b[36 + 16 * i..52 + 16 * i];
    let unclosed = (at(0) != at(n - 1)) as usize;
    let mut pts = Vec::new();
    for i in 0..n + unclosed {
        let p = at(i % n);
        append_distinct(&mut pts, f64le(p, 0), f64le(p, 8));
    }
    let pa = PtArray { z: false, m: false, pts };
    let g = Geom { typ: POLYGONTYPE, srid: SRID_UNKNOWN, z: false, m: false, body: Body::Rings(vec![pa]) };
    ret_geom(fcinfo, &g)
}
gfn!(fc_polygon_to_geometry, polygon_to_geometry);

fn ret_native_box(fcinfo: &Fcinfo, xmax: f64, ymax: f64, xmin: f64, ymin: f64) -> PgResult<Datum> {
    let mut out = [0u8; 32];
    for (i, v) in [xmax, ymax, xmin, ymin].iter().enumerate() {
        out[8 * i..8 * i + 8].copy_from_slice(&v.to_le_bytes());
    }
    byref_result(fcinfo.result_mcx(), &out)
}

fn geometry_to_box(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    match calc_gbox(&arg_geom(fcinfo, 0)?) {
        Some(b) => ret_native_box(fcinfo, b.xmax, b.ymax, b.xmin, b.ymin),
        None => Ok(ret_null(fcinfo)),
    }
}
gfn!(fc_geometry_to_box, geometry_to_box);

fn box3d_to_box(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: box3d es de longitud fija y la función es STRICT.
    let b = Box3d::from_bytes(unsafe { fcinfo.arg_fixed(0, crate::boxes::BOX3D_LEN) });
    ret_native_box(fcinfo, b.xmax, b.ymax, b.xmin, b.ymin)
}
gfn!(fc_box3d_to_box, box3d_to_box);

// --- caja cacheada ------------------------------------------------------------

/// `LWGEOM_addBBOX` sobre la carga útil; `None` si no cambia.
fn add_bbox(b: &[u8]) -> PgResult<Option<Vec<u8>>> {
    if gser::header(b).map_err(lwe)?.has_bbox() {
        return Ok(None);
    }
    let g = gser::deserialize(b).map_err(lwe)?;
    Ok(Some(gser::serialize_ex(&g, true).map_err(lwe)?))
}

fn add_bbox_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let out = add_bbox(&b)?;
    ret_varlena(fcinfo, out.as_deref().unwrap_or(&b))
}
gfn!(fc_add_bbox, add_bbox_fc);

fn drop_bbox_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let mut b = arg_bytes(fcinfo, 0)?;
    let h = gser::header(&b).map_err(lwe)?;
    if h.has_bbox() {
        let start = 4 + if h.has_extended() { 8 } else { 0 };
        b.drain(start..h.geometry_offset());
        b[3] &= !0x04;
    }
    ret_varlena(fcinfo, &b)
}
gfn!(fc_drop_bbox, drop_bbox_fc);

fn has_bbox_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(Datum::from_bool(gser::header(&arg_bytes(fcinfo, 0)?).map_err(lwe)?.has_bbox()))
}
gfn!(fc_has_bbox, has_bbox_fc);

fn notice(msg: &str) {
    let _ = elog::ereport(types_error::NOTICE).errmsg(msg.to_string()).finish(crate::loc("cache_bbox"));
}

fn is_geometry_type(typid: types_core::Oid) -> PgResult<bool> {
    let Some(nsp) = syscache_seams::pg_type_typnamespace::call(typid)? else { return Ok(false) };
    Ok(syscache_seams::lookup_pg_type_oid_by_name::call("geometry", nsp)? == typid)
}

fn cache_bbox(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: el TriggerData vive durante la llamada.
    let Some(td) = (unsafe { trigger_data_from_fcinfo(fcinfo) }) else {
        return Err(err("cache_bbox: not called by trigger manager"));
    };
    let trigger = td.tg_trigger;
    if trigger.tgnargs != 1 {
        return Err(err("trigger 'cache_bbox' must be called with one argument"));
    }
    let tuple_nn = if TRIGGER_FIRED_BY_UPDATE(td.tg_event) { td.tg_newtuple } else { td.tg_trigtuple };
    // Como C, la tupla se devuelve tal cual; en un disparador por sentencia es
    // NULL sin marcar el resultado como nulo.
    let same = Datum::from_usize(tuple_nn.map_or(0, |t| t.as_ptr() as usize));
    if TRIGGER_FIRED_BY_DELETE(td.tg_event) {
        notice("Useless cache_box trigger fired by DELETE");
        return Ok(same);
    }
    if td.tg_event & TRIGGER_EVENT_TIMINGMASK == TRIGGER_EVENT_AFTER {
        notice("Useless cache_box trigger fired AFTER");
        return Ok(same);
    }
    if !TRIGGER_FIRED_FOR_ROW(td.tg_event) {
        notice("Useless cache_box trigger fired for STATEMENT");
        return Ok(same);
    }
    let Some(tuple_nn) = tuple_nn else {
        return Ok(same);
    };
    let tupdesc = td.tg_relation.descr();
    let column = trigger.tgargs[0].as_str();
    let attnum = spi::SPI_fnumber(tupdesc, column);
    let tgname = trigger.tgname.as_str();
    if attnum == spi::SPI_ERROR_NOATTRIBUTE {
        return Err(err(format!("trigger {tgname} can't find attribute {column}")));
    }
    if attnum <= 0 || !is_geometry_type(spi::SPI_gettypeid(tupdesc, attnum))? {
        return Err(err(format!("trigger {tgname} requested to apply to a non-geometry field ({column})")));
    }
    // SAFETY: tupla viva según el contrato de la llamada del disparador.
    let tuple: &HeapTupleData<'_> = unsafe { tuple_nn.as_ref() };
    let (value, isnull) = spi::SPI_getbinval(tuple, tupdesc, attnum);
    if isnull {
        return Ok(same);
    }
    // SAFETY: el contexto de resultado sobrevive a la llamada.
    let mcx = unsafe { fcinfo.result_mcx_detached() };
    // SAFETY: valor varlena de una tupla viva.
    let raw = unsafe {
        let p = value.as_usize() as *const u8;
        core::slice::from_raw_parts(p, types_tuple::varatt::varsize_any(p))
    };
    let flat = detoast::detoast_attr(mcx, raw)?;
    let Some(out) = add_bbox(&flat[4..])? else {
        return Ok(same);
    };
    let mut img = datum::varlena::set_varsize_4b(4 + out.len()).to_vec();
    img.extend_from_slice(&out);
    let newval = byref_result(mcx, &img)?;
    let newtuple =
        heaptuple::heap_modify_tuple_by_cols(mcx, tuple, tupdesc, &[attnum], &[newval], &[false])?;
    let ht = newtuple.as_tuple();
    // SAFETY: la imagen es del contexto y se entrega sin liberar.
    let htd = unsafe { HeapTupleData::from_raw_parts(ht.header_ptr(), ht.t_len, ht.t_self, ht.t_tableOid) };
    let slot = mcx::leak_in(mcx::alloc_in(mcx, htd)?);
    core::mem::forget(newtuple);
    Ok(Datum::from_usize(core::ptr::from_mut(slot) as usize))
}
gfn!(fc_cache_bbox, cache_bbox);

// --- operadores 3D ------------------------------------------------------------

/// `LWGEOM_to_BOX3D` vía `DirectFunctionCall1`: un vacío es error.
fn box3d_arg(fcinfo: &Fcinfo, i: usize) -> PgResult<Box3d> {
    calc_gbox(&arg_geom(fcinfo, i)?)
        .map(|b| Box3d::from_gbox(&b))
        .ok_or_else(|| err("function 0x0 returned NULL"))
}

fn contains(a: &Box3d, b: &Box3d) -> bool {
    (a.xmax >= b.xmax && a.xmin <= b.xmin)
        && (a.ymax >= b.ymax && a.ymin <= b.ymin)
        && (a.zmax >= b.zmax && a.zmin <= b.zmin)
}

fn overlaps(a: &Box3d, b: &Box3d) -> bool {
    (a.xmin <= b.xmax && b.xmin <= a.xmax)
        && (a.ymin <= b.ymax && b.ymin <= a.ymax)
        && (a.zmin <= b.zmax && b.zmin <= a.zmax)
}

fn same(a: &Box3d, b: &Box3d) -> bool {
    // FPeq de Postgres.
    let eq = |x: f64, y: f64| x == y || (x - y).abs() <= 1.0e-06;
    eq(a.xmax, b.xmax)
        && eq(a.xmin, b.xmin)
        && eq(a.ymax, b.ymax)
        && eq(a.ymin, b.ymin)
        && eq(a.zmax, b.zmax)
        && eq(a.zmin, b.zmin)
}

macro_rules! op3d {
    ($fc:ident, $imp:ident, $test:expr) => {
        fn $imp(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
            let a = box3d_arg(fcinfo, 0)?;
            let b = box3d_arg(fcinfo, 1)?;
            Ok(Datum::from_bool($test(&a, &b)))
        }
        gfn!($fc, $imp);
    };
}
op3d!(fc_overlaps_3d, overlaps_3d, overlaps);
op3d!(fc_contains_3d, contains_3d, contains);
op3d!(fc_contained_3d, contained_3d, |a, b| contains(b, a));
op3d!(fc_same_3d, same_3d, same);

// --- btree de geography -------------------------------------------------------

macro_rules! geog {
    ($fc:ident, $imp:ident, $res:expr) => {
        fn $imp(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
            let c = gserialized_cmp(&arg_bytes(fcinfo, 0)?, &arg_bytes(fcinfo, 1)?);
            Ok($res(c))
        }
        gfn!($fc, $imp);
    };
}
geog!(fc_geog_lt, geog_lt, |c| Datum::from_bool(c < 0));
geog!(fc_geog_le, geog_le, |c| Datum::from_bool(c <= 0));
geog!(fc_geog_eq, geog_eq, |c| Datum::from_bool(c == 0));
geog!(fc_geog_ge, geog_ge, |c| Datum::from_bool(c >= 0));
geog!(fc_geog_gt, geog_gt, |c| Datum::from_bool(c > 0));
geog!(fc_geog_cmp, geog_cmp, Datum::from_i32);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "geometry_to_point" => fc_geometry_to_point,
        "geometry_to_path" => fc_geometry_to_path,
        "geometry_to_polygon" => fc_geometry_to_polygon,
        "point_to_geometry" => fc_point_to_geometry,
        "path_to_geometry" => fc_path_to_geometry,
        "polygon_to_geometry" => fc_polygon_to_geometry,
        "LWGEOM_to_BOX" => fc_geometry_to_box,
        "BOX3D_to_BOX" => fc_box3d_to_box,
        "LWGEOM_addBBOX" => fc_add_bbox,
        "LWGEOM_dropBBOX" => fc_drop_bbox,
        "LWGEOM_hasBBOX" => fc_has_bbox,
        "cache_bbox" => fc_cache_bbox,
        "gserialized_overlaps_3d" => fc_overlaps_3d,
        "gserialized_contains_3d" => fc_contains_3d,
        "gserialized_contained_3d" => fc_contained_3d,
        "gserialized_same_3d" => fc_same_3d,
        "geography_lt" => fc_geog_lt,
        "geography_le" => fc_geog_le,
        "geography_eq" => fc_geog_eq,
        "geography_ge" => fc_geog_ge,
        "geography_gt" => fc_geog_gt,
        "geography_cmp" => fc_geog_cmp,
        _ => return None,
    })
}
