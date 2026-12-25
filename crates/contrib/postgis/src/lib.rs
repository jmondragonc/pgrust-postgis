//! contrib/postgis, fundación F1a: núcleo liblwgeom en Rust puro (modelo de
//! geometrías, GSERIALIZED v2, WKB/EWKB, WKT/EWKT) y las funciones SQL del tipo
//! `geometry` con los mismos símbolos C que PostGIS 3.6.4.
//!
//! Las funciones se despachan por el registro de bibliotecas integradas de
//! dfmgr (mismo mecanismo que cube/hstore). Los bytes de `geometry` son los de
//! GSERIALIZED v2 de C, idénticos byte a byte.

pub mod acc;
pub mod acc_fc;
pub mod agg;
pub mod dump;
pub mod editing;
pub mod flatgeobuf;
pub mod marc21;
pub mod fcutil;
pub mod geojson;
pub mod pgutil;
#[cfg(feature = "geos")]
pub mod geos;
pub mod nofeature;
#[cfg(feature = "proj")]
pub mod transform;
pub mod measures;
pub mod measures3d;
pub mod measures3d_fc;
mod medidas3d_fc;
mod lrs;
mod lrs_fc;
mod varios;
mod spheroid;
mod trajectory;
pub mod measures_fc;
pub mod crossing;
mod curves;
pub mod crossing_fc;
pub mod boxes;
pub mod compact;
pub mod geobuf;
pub mod georow;
pub mod xmlin;
pub mod xmlout;
pub mod gist;
mod brin;
mod spgist;
pub mod supportfn;
pub mod geography;
pub mod gser;
pub mod lw;
pub mod typmod;
pub mod vtile;
mod version;
#[cfg(feature = "geos")]
mod version_geos;
pub mod wkb;
pub mod wkt_in;
pub mod wkt_out;

use datum::Datum;
use types_error::{
    PgError, PgResult, ERRCODE_ARRAY_ELEMENT_ERROR, ERRCODE_ARRAY_SUBSCRIPT_ERROR,
    ERRCODE_INVALID_PARAMETER_VALUE, ERRCODE_INVALID_TEXT_REPRESENTATION,
    ERRCODE_NULL_VALUE_NOT_ALLOWED, ERRCODE_NUMERIC_VALUE_OUT_OF_RANGE,
};
use types_fmgr::{
    byref_result, cstring_result, FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction,
};

use lw::{Geom, LwErr, SRID_UNKNOWN};

const LIBRARY: &str = "postgis-3";

// ===========================================================================
// Ayudas de interfaz
// ===========================================================================

pub(crate) fn lwe(e: LwErr) -> Box<PgError> {
    Box::new(PgError::error(e.0))
}

fn tm_err(e: typmod::TmError) -> Box<PgError> {
    let code = match e.kind {
        typmod::TmKind::InvalidParameter => ERRCODE_INVALID_PARAMETER_VALUE,
        typmod::TmKind::InvalidText => ERRCODE_INVALID_TEXT_REPRESENTATION,
        typmod::TmKind::OutOfRange => ERRCODE_NUMERIC_VALUE_OUT_OF_RANGE,
    };
    Box::new(PgError::error(e.msg).with_sqlstate(code))
}

pub(crate) fn loc(func: &'static str) -> types_error::ErrorLocation {
    types_error::ErrorLocation::new(file!(), line!() as i32, func)
}

/// Emite los NOTICE que dejó `clamp_srid` (orden de C: antes de lo que sigue).
pub(crate) fn flush_notices() {
    for n in lw::take_notices() {
        let _ = elog::ereport(types_error::NOTICE)
            .errmsg(n)
            .finish(loc("clamp_srid"));
    }
}

pub(crate) fn warning(msg: &str, func: &'static str) {
    flush_notices();
    let _ = elog::ereport(types_error::WARNING)
        .errmsg(msg.to_string())
        .finish(loc(func));
}

pub(crate) fn ret_null(fcinfo: &mut Fcinfo) -> Datum {
    fcinfo.isnull = true;
    Datum::null()
}

/// Imagen varlena de 4 bytes de cabecera + carga útil.
pub(crate) fn ret_varlena(fcinfo: &Fcinfo, payload: &[u8]) -> PgResult<Datum> {
    let mut img = ::mcx::std_vec_with_capacity("postgis", 4 + payload.len())?;
    img.extend_from_slice(&datum::varlena::set_varsize_4b(4 + payload.len()));
    img.extend_from_slice(payload);
    byref_result(fcinfo.result_mcx(), &img)
}

pub(crate) fn ret_cstring(fcinfo: &Fcinfo, bytes: &[u8]) -> PgResult<Datum> {
    let mcx = fcinfo.result_mcx();
    let mut buf: mcx::PgVec<'_, u8> = mcx::vec_with_capacity_in(mcx, bytes.len() + 1)?;
    mcx::vec_append_bytes(&mut buf, bytes)?;
    mcx::vec_append_bytes(&mut buf, &[0])?;
    Ok(cstring_result(buf))
}

/// Carga útil de un argumento varlena (geometry, text o bytea).
pub(crate) fn arg_bytes(fcinfo: &Fcinfo, i: usize) -> PgResult<Vec<u8>> {
    // SAFETY: funciones STRICT del catálogo, el argumento i es un varlena no nulo.
    let v = unsafe { fcinfo.arg_varlena_packed(i)? };
    Ok(v.data().to_vec())
}

pub(crate) fn arg_geom(fcinfo: &Fcinfo, i: usize) -> PgResult<Geom> {
    let b = arg_bytes(fcinfo, i)?;
    gser::deserialize(&b).map_err(lwe)
}

pub(crate) fn ret_geom(fcinfo: &Fcinfo, g: &Geom) -> PgResult<Datum> {
    let b = gser::serialize(g).map_err(lwe)?;
    ret_varlena(fcinfo, &b)
}

/// `strncmp(VARDATA(t), "xdr", 3)` insensible solo a "xdr"/"XDR" exactos.
fn endian_variant(fcinfo: &Fcinfo, i: usize) -> PgResult<u8> {
    let t = arg_bytes(fcinfo, i)?;
    let is_xdr = t.len() >= 3 && (&t[..3] == b"xdr" || &t[..3] == b"XDR");
    Ok(if is_xdr { wkb::WKB_XDR } else { wkb::WKB_NDR })
}

// ===========================================================================
// Entrada
// ===========================================================================

fn parse_error(input: &[u8], e: wkt_in::WktErr) -> Box<PgError> {
    Box::new(PgError::error(e.msg).with_hint(wkt_in::errhint(input, e.loc)))
}

/// Cuerpo de `LWGEOM_in` sobre bytes del texto ya extraídos (sin NUL).
pub(crate) fn geometry_in_bytes(input: &[u8], typmod_arg: i32, fcinfo: Option<&Fcinfo>) -> PgResult<Vec<u8>> {
    if input.is_empty() {
        return Err(Box::new(PgError::error("parse error - invalid geometry")));
    }
    let mut start = 0usize;
    let mut srid = 0i32;
    if input.len() >= 5 && input[..5].eq_ignore_ascii_case(b"SRID=") {
        let mut t = 0usize;
        while t < input.len() && input[t] != b';' {
            t += 1;
        }
        if t < input.len() && input.get(t + 1) == Some(&b'0') {
            start = t + 1;
            // atoi sobre lo que sigue a "SRID="
            srid = atoi(&input[5..t]);
        }
    }
    let s = &input[start..];
    let bytes: Vec<u8> = if !s.is_empty() && s[0] == b'0' {
        let raw = wkb::bytes_from_hex(s).map_err(lwe)?;
        let mut g = match wkb::from_wkb(&raw, wkb::CHECK_NONE).map_err(lwe)? {
            Some(g) => g,
            None => return Err(Box::new(PgError::error("parse error - invalid geometry"))),
        };
        if srid != 0 {
            g.srid = srid;
        }
        gser::serialize(&g).map_err(lwe)?
    } else if !s.is_empty() && s[0] == b'{' {
        let text = String::from_utf8_lossy(s).into_owned();
        let (mut g, srs) = geojson::geojson_in(&text).map_err(lwe)?;
        if let (Some(srs), Some(f)) = (srs, fcinfo) {
            g.srid = geojson::srid_by_srs(f, &srs)?;
        }
        gser::serialize_ex(&g, true).map_err(lwe)?
    } else {
        let g = wkt_in::parse(s, wkb::CHECK_ALL).map_err(|e| parse_error(s, e))?;
        gser::serialize(&g).map_err(lwe)?
    };
    if typmod_arg >= 0 {
        return typmod::valid_typmod(bytes, typmod_arg).map_err(tm_err);
    }
    Ok(bytes)
}

fn atoi(b: &[u8]) -> i32 {
    let s = String::from_utf8_lossy(b);
    let (v, _, _) = typmod::strtol10(&s);
    v as i32
}

fn fc_lwgeom_in(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: arg 0 es cstring por catálogo.
    let input = unsafe { fcinfo.arg_cstring(0) }.to_bytes().to_vec();
    let tm = if fcinfo.nargs > 2 { fcinfo.arg_i32(2) } else { -1 };
    let out = geometry_in_bytes(&input, tm, Some(&*fcinfo))?;
    ret_varlena(fcinfo, &out)
}

fn fc_lwgeom_out(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    let hex = wkb::to_hexwkb(&g, wkb::WKB_EXTENDED).map_err(lwe)?;
    ret_cstring(fcinfo, &hex)
}

fn fc_lwgeom_recv(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let tm = if fcinfo.nargs > 2 { fcinfo.arg_i32(2) } else { -1 };
    // SAFETY: arg 0 es el StringInfo vivo del protocolo recv.
    let buf = unsafe { fcinfo.arg_stringinfo(0) };
    let data = buf.as_bytes().to_vec();
    let g = match wkb::from_wkb(&data, wkb::CHECK_ALL).map_err(lwe)? {
        Some(g) => g,
        None => return Err(Box::new(PgError::error("recv error - invalid geometry"))),
    };
    buf.cursor = buf.len();
    let mut bytes = gser::serialize(&g).map_err(lwe)?;
    if tm >= 0 {
        bytes = typmod::valid_typmod(bytes, tm).map_err(tm_err)?;
    }
    ret_varlena(fcinfo, &bytes)
}

fn fc_wkb_from_lwgeom(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let mut variant = 0u8;
    if fcinfo.nargs > 1 {
        variant |= endian_variant(fcinfo, 1)?;
    }
    let g = arg_geom(fcinfo, 0)?;
    let b = wkb::to_wkb(&g, variant | wkb::WKB_EXTENDED).map_err(lwe)?;
    ret_varlena(fcinfo, &b)
}

fn fc_lwgeom_send(f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    fc_wkb_from_lwgeom(f, fcinfo)
}

fn fc_lwgeom_to_bytea(f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    fc_wkb_from_lwgeom(f, fcinfo)
}

fn ewkb_to_gser(fcinfo: &Fcinfo) -> PgResult<Vec<u8>> {
    let raw = arg_bytes(fcinfo, 0)?;
    let mut g = match wkb::from_wkb(&raw, wkb::CHECK_ALL).map_err(lwe)? {
        Some(g) => g,
        None => return Err(Box::new(PgError::error("Unable to parse WKB"))),
    };
    if fcinfo.nargs > 1 {
        g.srid = fcinfo.arg_i32(1);
    }
    gser::serialize(&g).map_err(lwe)
}

fn fc_lwgeom_from_ewkb(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = ewkb_to_gser(fcinfo)?;
    ret_varlena(fcinfo, &b)
}

fn fc_lwgeom_from_bytea(f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    fc_lwgeom_from_ewkb(f, fcinfo)
}

fn fc_lwgeom_from_wkb(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let raw = arg_bytes(fcinfo, 0)?;
    let g = match wkb::from_wkb(&raw, wkb::CHECK_ALL).map_err(lwe)? {
        Some(g) => g,
        None => return Err(Box::new(PgError::error("Unable to parse WKB"))),
    };
    let mut b = gser::serialize(&g).map_err(lwe)?;
    let cur = gser::get_srid_from_bytes(&b);
    if cur != SRID_UNKNOWN {
        warning(
            "OGC WKB expected, EWKB provided - use GeometryFromEWKB() for this",
            "LWGEOM_from_WKB",
        );
    }
    if fcinfo.nargs > 1 {
        let srid = fcinfo.arg_i32(1);
        if srid != cur {
            gser::set_srid_in_bytes(&mut b, srid);
        }
    }
    ret_varlena(fcinfo, &b)
}

fn fc_parse_wkt_lwgeom(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let t = arg_bytes(fcinfo, 0)?;
    // text_to_cstring: un NUL interno acorta la cadena en C.
    let end = t.iter().position(|&c| c == 0).unwrap_or(t.len());
    let out = geometry_in_bytes(&t[..end], -1, Some(&*fcinfo))?;
    ret_varlena(fcinfo, &out)
}

fn fc_lwgeom_from_text(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let t = arg_bytes(fcinfo, 0)?;
    let end = t.iter().position(|&c| c == 0).unwrap_or(t.len());
    let wkt = &t[..end];
    let mut g = wkt_in::parse(wkt, wkb::CHECK_ALL).map_err(|e| parse_error(wkt, e))?;
    if g.srid != SRID_UNKNOWN {
        warning(
            "OGC WKT expected, EWKT provided - use GeomFromEWKT() for this",
            "LWGEOM_from_text",
        );
    }
    if fcinfo.nargs > 1 {
        g.srid = fcinfo.arg_i32(1);
    }
    ret_geom(fcinfo, &g)
}

// ===========================================================================
// Salida de texto
// ===========================================================================

fn fc_lwgeom_as_text(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    let prec = if fcinfo.nargs > 1 { fcinfo.arg_i32(1) } else { wkt_out::OUT_DEFAULT_DECIMAL_DIGITS };
    let s = wkt_out::to_wkt(&g, wkt_out::WKT_ISO, prec).map_err(lwe)?;
    ret_varlena(fcinfo, s.as_bytes())
}

fn fc_lwgeom_as_ewkt(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    let prec = if fcinfo.nargs > 1 { fcinfo.arg_i32(1) } else { wkt_out::OUT_DEFAULT_DECIMAL_DIGITS };
    let s = wkt_out::to_wkt(&g, wkt_out::WKT_EXTENDED, prec).map_err(lwe)?;
    ret_varlena(fcinfo, s.as_bytes())
}

fn fc_lwgeom_as_binary(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let mut variant = wkb::WKB_ISO;
    if fcinfo.nargs > 1 {
        variant |= endian_variant(fcinfo, 1)?;
    }
    let g = arg_geom(fcinfo, 0)?;
    let b = wkb::to_wkb(&g, variant).map_err(lwe)?;
    ret_varlena(fcinfo, &b)
}

fn fc_lwgeom_as_hexewkb(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let mut variant = 0u8;
    if fcinfo.nargs > 1 {
        variant |= endian_variant(fcinfo, 1)?;
    }
    let g = arg_geom(fcinfo, 0)?;
    let b = wkb::to_hexwkb(&g, variant | wkb::WKB_EXTENDED).map_err(lwe)?;
    ret_varlena(fcinfo, &b)
}

fn fc_lwgeom_to_text(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    let b = wkb::to_hexwkb(&g, wkb::WKB_EXTENDED).map_err(lwe)?;
    ret_varlena(fcinfo, &b)
}

// ===========================================================================
// Typmod
// ===========================================================================

/// Extrae los cstring de un `cstring[]` unidimensional sin nulos.
fn typmod_array_elems(fcinfo: &Fcinfo) -> PgResult<Vec<String>> {
    let a = arg_bytes(fcinfo, 0)?;
    let bad = || Box::new(PgError::error("typmod array must be type cstring[]").with_sqlstate(ERRCODE_ARRAY_ELEMENT_ERROR));
    if a.len() < 12 {
        return Err(bad());
    }
    let ndim = i32::from_ne_bytes(a[0..4].try_into().unwrap());
    let dataoffset = i32::from_ne_bytes(a[4..8].try_into().unwrap());
    let elemtype = u32::from_ne_bytes(a[8..12].try_into().unwrap());
    if elemtype != types_core::CSTRINGOID {
        return Err(bad());
    }
    if ndim != 1 {
        return Err(Box::new(
            PgError::error("typmod array must be one-dimensional")
                .with_sqlstate(ERRCODE_ARRAY_SUBSCRIPT_ERROR),
        ));
    }
    if dataoffset != 0 {
        return Err(Box::new(
            PgError::error("typmod array must not contain nulls")
                .with_sqlstate(ERRCODE_NULL_VALUE_NOT_ALLOWED),
        ));
    }
    if a.len() < 20 {
        return Err(bad());
    }
    let n = i32::from_ne_bytes(a[12..16].try_into().unwrap()).max(0) as usize;
    let mut pos = 12 + 8; // dims + lbound de una dimensión
    let mut out = Vec::new();
    for _ in 0..n {
        let rest = a.get(pos..).ok_or_else(bad)?;
        let end = rest.iter().position(|&c| c == 0).ok_or_else(bad)?;
        out.push(String::from_utf8_lossy(&rest[..end]).into_owned());
        pos += end + 1;
    }
    Ok(out)
}

fn fc_geometry_typmod_in(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let elems = typmod_array_elems(fcinfo)?;
    let tm = typmod::typmod_in(&elems).map_err(tm_err)?;
    Ok(Datum::from_i32(tm))
}

fn fc_postgis_typmod_out(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let s = typmod::typmod_out(fcinfo.arg_i32(0));
    ret_cstring(fcinfo, s.as_bytes())
}

fn fc_geometry_enforce_typmod(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let tm = fcinfo.arg_i32(1);
    let out = typmod::valid_typmod(b, tm).map_err(tm_err)?;
    ret_varlena(fcinfo, &out)
}

fn fc_postgis_typmod_type(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let s = typmod::typmod_type_name(fcinfo.arg_i32(0));
    ret_varlena(fcinfo, s.as_bytes())
}

fn fc_postgis_typmod_dims(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let tm = fcinfo.arg_i32(0);
    if tm < 0 {
        return Ok(ret_null(fcinfo));
    }
    Ok(Datum::from_i32(2 + typmod::typmod_z(tm) + typmod::typmod_m(tm)))
}

fn fc_postgis_typmod_srid(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let tm = fcinfo.arg_i32(0);
    Ok(Datum::from_i32(if tm < 0 { 0 } else { typmod::typmod_srid(tm) }))
}

// ===========================================================================
// Constructores y accesores
// ===========================================================================

fn point_geom(srid: i32, z: Option<f64>, m: Option<f64>, x: f64, y: f64) -> Geom {
    let mut pts = vec![x, y];
    if let Some(z) = z {
        pts.push(z);
    }
    if let Some(m) = m {
        pts.push(m);
    }
    let (hz, hm) = (z.is_some(), m.is_some());
    Geom {
        typ: lw::POINTTYPE,
        srid,
        z: hz,
        m: hm,
        body: lw::Body::Pts(lw::PtArray { z: hz, m: hm, pts }),
    }
}

fn fc_lwgeom_makepoint(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let x = fcinfo.arg_f64(0);
    let y = fcinfo.arg_f64(1);
    let g = match fcinfo.nargs {
        2 => point_geom(SRID_UNKNOWN, None, None, x, y),
        3 => point_geom(SRID_UNKNOWN, Some(fcinfo.arg_f64(2)), None, x, y),
        4 => point_geom(SRID_UNKNOWN, Some(fcinfo.arg_f64(2)), Some(fcinfo.arg_f64(3)), x, y),
        n => {
            return Err(Box::new(PgError::error(format!(
                "LWGEOM_makepoint: unsupported number of args: {}",
                n
            ))))
        }
    };
    ret_geom(fcinfo, &g)
}

fn fc_st_point(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = point_geom(fcinfo.arg_i32(2), None, None, fcinfo.arg_f64(0), fcinfo.arg_f64(1));
    ret_geom(fcinfo, &g)
}

fn fc_st_pointz(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = point_geom(
        fcinfo.arg_i32(3),
        Some(fcinfo.arg_f64(2)),
        None,
        fcinfo.arg_f64(0),
        fcinfo.arg_f64(1),
    );
    ret_geom(fcinfo, &g)
}

fn fc_st_pointm(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = point_geom(
        fcinfo.arg_i32(3),
        None,
        Some(fcinfo.arg_f64(2)),
        fcinfo.arg_f64(0),
        fcinfo.arg_f64(1),
    );
    ret_geom(fcinfo, &g)
}

fn fc_st_pointzm(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = point_geom(
        fcinfo.arg_i32(4),
        Some(fcinfo.arg_f64(2)),
        Some(fcinfo.arg_f64(3)),
        fcinfo.arg_f64(0),
        fcinfo.arg_f64(1),
    );
    ret_geom(fcinfo, &g)
}

fn fc_lwgeom_set_srid(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let mut b = arg_bytes(fcinfo, 0)?;
    if b.len() < 4 {
        return Err(Box::new(PgError::error("Invalid geometry: too short")));
    }
    gser::set_srid_in_bytes(&mut b, fcinfo.arg_i32(1));
    ret_varlena(fcinfo, &b)
}

fn fc_lwgeom_get_srid(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    if b.len() < 4 {
        return Err(Box::new(PgError::error("Invalid geometry: too short")));
    }
    Ok(Datum::from_i32(gser::get_srid_from_bytes(&b)))
}

fn coord_fn(fcinfo: &mut Fcinfo, name: &str, which: usize) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let ty = gser::get_type(&b).map_err(lwe)?;
    if ty != lw::POINTTYPE as u32 {
        return Err(Box::new(PgError::error(format!(
            "Argument to ST_{}() must have type POINT",
            name
        ))));
    }
    let h = gser::header(&b).map_err(lwe)?;
    if (which == 2 && !h.z()) || (which == 3 && !h.m()) {
        return Ok(ret_null(fcinfo));
    }
    match gser::peek_first_point(&b).map_err(lwe)? {
        None => Ok(ret_null(fcinfo)),
        Some(p) => Ok(Datum::from_f64(p[which])),
    }
}

fn fc_lwgeom_x_point(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    coord_fn(fcinfo, "X", 0)
}
fn fc_lwgeom_y_point(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    coord_fn(fcinfo, "Y", 1)
}
fn fc_lwgeom_z_point(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    coord_fn(fcinfo, "Z", 2)
}
fn fc_lwgeom_m_point(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    coord_fn(fcinfo, "M", 3)
}

const ST_TYPE_NAMES: [&str; 16] = [
    "Unknown",
    "ST_Point",
    "ST_LineString",
    "ST_Polygon",
    "ST_MultiPoint",
    "ST_MultiLineString",
    "ST_MultiPolygon",
    "ST_GeometryCollection",
    "ST_CircularString",
    "ST_CompoundCurve",
    "ST_CurvePolygon",
    "ST_MultiCurve",
    "ST_MultiSurface",
    "ST_PolyhedralSurface",
    "ST_Triangle",
    "ST_Tin",
];

fn fc_geometry_geometrytype(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let ty = gser::get_type(&b).map_err(lwe)? as usize;
    // C indexa sin comprobar el rango; aquí un tipo inválido se acota.
    let name = ST_TYPE_NAMES.get(ty).copied().unwrap_or("Unknown");
    ret_varlena(fcinfo, name.as_bytes())
}

fn fc_lwgeom_get_type(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let ty = gser::get_type(&b).map_err(lwe)?;
    let h = gser::header(&b).map_err(lwe)?;
    let mut s = match ty as u8 {
        lw::POINTTYPE => "POINT",
        lw::MULTIPOINTTYPE => "MULTIPOINT",
        lw::LINETYPE => "LINESTRING",
        lw::CIRCSTRINGTYPE => "CIRCULARSTRING",
        lw::COMPOUNDTYPE => "COMPOUNDCURVE",
        lw::MULTILINETYPE => "MULTILINESTRING",
        lw::MULTICURVETYPE => "MULTICURVE",
        lw::POLYGONTYPE => "POLYGON",
        lw::TRIANGLETYPE => "TRIANGLE",
        lw::CURVEPOLYTYPE => "CURVEPOLYGON",
        lw::MULTIPOLYGONTYPE => "MULTIPOLYGON",
        lw::MULTISURFACETYPE => "MULTISURFACE",
        lw::COLLECTIONTYPE => "GEOMETRYCOLLECTION",
        lw::POLYHEDRALSURFACETYPE => "POLYHEDRALSURFACE",
        lw::TINTYPE => "TIN",
        _ => "UNKNOWN",
    }
    .to_string();
    if ty > 255 {
        s = "UNKNOWN".to_string();
    }
    if h.m() && !h.z() {
        s.push('M');
    }
    ret_varlena(fcinfo, s.as_bytes())
}

fn fc_lwgeom_npoints(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    Ok(Datum::from_i32(g.count_vertices() as i32))
}

fn fc_lwgeom_isempty(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    Ok(Datum::from_bool(gser::is_empty(&b).map_err(lwe)?))
}

fn fc_lwgeom_mem_size(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    Ok(Datum::from_i32((b.len() + 4) as i32))
}

// ===========================================================================
// Registro
// ===========================================================================

/// Símbolos implementados (el generador de SQL lee este bloque).
/// Envuelve una función SQL para vaciar los NOTICE pendientes al terminar
/// (tanto con valor como con error).
macro_rules! w {
    ($f:ident) => {{
        fn wrapped(f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
            lw::take_notices();
            let r = $f(f, fcinfo);
            flush_notices();
            r
        }
        wrapped as PGFunction
    }};
}

fn lookup(name: &str) -> Option<PGFunction> {
    if let Some(f) = curves::lookup(name) {
        return Some(f);
    }
    if let Some(f) = marc21::lookup(name) {
        return Some(f);
    }
    if let Some(f) = flatgeobuf::lookup(name) {
        return Some(f);
    }
    if let Some(f) = geobuf::lookup(name) {
        return Some(f);
    }
    if let Some(f) = xmlin::lookup(name) {
        return Some(f);
    }
    if let Some(f) = xmlout::lookup(name) {
        return Some(f);
    }
    if let Some(f) = compact::lookup(name) {
        return Some(f);
    }
    if let Some(f) = vtile::lookup(name) {
        return Some(f);
    }
    if let Some(f) = supportfn::lookup(name) {
        return Some(f);
    }
    if let Some(f) = geography::lookup(name) {
        return Some(f);
    }
    Some(match name {
        "LWGEOM_in" => w!(fc_lwgeom_in),
        "LWGEOM_out" => w!(fc_lwgeom_out),
        "LWGEOM_recv" => w!(fc_lwgeom_recv),
        "LWGEOM_send" => w!(fc_lwgeom_send),
        "geometry_typmod_in" => w!(fc_geometry_typmod_in),
        "postgis_typmod_out" => w!(fc_postgis_typmod_out),
        "geometry_enforce_typmod" => w!(fc_geometry_enforce_typmod),
        "postgis_typmod_dims" => w!(fc_postgis_typmod_dims),
        "postgis_typmod_srid" => w!(fc_postgis_typmod_srid),
        "postgis_typmod_type" => w!(fc_postgis_typmod_type),
        "LWGEOM_asText" => w!(fc_lwgeom_as_text),
        "LWGEOM_asEWKT" => w!(fc_lwgeom_as_ewkt),
        "LWGEOM_asBinary" => w!(fc_lwgeom_as_binary),
        "WKBFromLWGEOM" => w!(fc_wkb_from_lwgeom),
        "LWGEOM_asHEXEWKB" => w!(fc_lwgeom_as_hexewkb),
        "LWGEOM_to_text" => w!(fc_lwgeom_to_text),
        "LWGEOM_from_text" => w!(fc_lwgeom_from_text),
        "LWGEOM_from_WKB" => w!(fc_lwgeom_from_wkb),
        "LWGEOMFromEWKB" => w!(fc_lwgeom_from_ewkb),
        "parse_WKT_lwgeom" => w!(fc_parse_wkt_lwgeom),
        "LWGEOM_to_bytea" => w!(fc_lwgeom_to_bytea),
        "LWGEOM_from_bytea" => w!(fc_lwgeom_from_bytea),
        "LWGEOM_makepoint" => w!(fc_lwgeom_makepoint),
        "ST_Point" => w!(fc_st_point),
        "ST_PointZ" => w!(fc_st_pointz),
        "ST_PointM" => w!(fc_st_pointm),
        "ST_PointZM" => w!(fc_st_pointzm),
        "LWGEOM_set_srid" => w!(fc_lwgeom_set_srid),
        "LWGEOM_get_srid" => w!(fc_lwgeom_get_srid),
        "LWGEOM_x_point" => w!(fc_lwgeom_x_point),
        "LWGEOM_y_point" => w!(fc_lwgeom_y_point),
        "LWGEOM_z_point" => w!(fc_lwgeom_z_point),
        "LWGEOM_m_point" => w!(fc_lwgeom_m_point),
        "geometry_geometrytype" => w!(fc_geometry_geometrytype),
        "LWGEOM_getTYPE" => w!(fc_lwgeom_get_type),
        "LWGEOM_npoints" => w!(fc_lwgeom_npoints),
        "LWGEOM_isempty" => w!(fc_lwgeom_isempty),
        "LWGEOM_mem_size" => w!(fc_lwgeom_mem_size),
        _ => {
            if let Some(f) = version::lookup(name) {
                return Some(f);
            }
            #[cfg(feature = "geos")]
            if let Some(f) = version_geos::lookup(name) {
                return Some(f);
            }
            if let Some(f) = editing::lookup(name) {
                return Some(f);
            }
            if let Some(f) = gist::lookup(name) {
                return Some(f);
            }
            if let Some(f) = brin::lookup(name).or_else(|| spgist::lookup(name)) {
                return Some(f);
            }
            if let Some(f) = lrs_fc::lookup(name) {
                return Some(f);
            }
            if let Some(f) = geography::lrs::lookup(name) {
                return Some(f);
            }
            if let Some(f) = trajectory::lookup(name) {
                return Some(f);
            }
            if let Some(f) = spheroid::lookup(name) {
                return Some(f);
            }
            if let Some(f) = varios::lookup(name) {
                return Some(f);
            }
            if let Some(f) = medidas3d_fc::lookup(name) {
                return Some(f);
            }
            if let Some(f) = geography::medidas::lookup(name) {
                return Some(f);
            }
            if let Some(f) = measures3d_fc::lookup(name) {
                return Some(f);
            }
            if let Some(f) = crossing_fc::lookup(name) {
                return Some(f);
            }
            if let Some(f) = geography::centroid::lookup(name) {
                return Some(f);
            }
            if let Some(f) = measures_fc::lookup(name) {
                return Some(f);
            }
            if let Some(f) = geojson::lookup(name) {
                return Some(f);
            }
            if let Some(f) = acc_fc::lookup(name) {
                return Some(f);
            }
            #[cfg(feature = "geos")]
            if let Some(f) = geos::lookup(name) {
                return Some(f);
            }
            #[cfg(feature = "proj")]
            if let Some(f) = transform::lookup(name) {
                return Some(f);
            }
            return nofeature::lookup_disabled(name);
        }
    })
}

pub fn init_seams() {
    dfmgr::register_builtin_library(dfmgr::BuiltinLibraryEntry {
        name: LIBRARY,
        lookup,
        pg_init: None,
    });
    gist::register_estimators();
}

#[cfg(test)]
mod tests;
