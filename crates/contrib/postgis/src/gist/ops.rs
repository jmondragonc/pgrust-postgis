//! Operadores de caja sobre `geometry` (`&&`, `~`, `@`, `~=`, `<<`, ... y los
//! ND `&&&`, `~~`, `@@`, `~~=`), los tipos internos `box2df` y `gidx`, y
//! `<#>` (distancia entre cajas).

use datum::Datum;
use types_error::PgResult;
use types_fmgr::{FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};

use super::bbox::*;
use crate::{gser, ret_cstring};

fn garg<'a>(fcinfo: &'a Fcinfo, i: usize) -> PgResult<&'a [u8]> {
    // SAFETY: funciones STRICT: el argumento es un varlena no nulo.
    let v = unsafe { fcinfo.arg_varlena_packed(i)? };
    Ok(v.data())
}

type Pred = fn(Option<&Box2df>, Option<&Box2df>) -> bool;

fn pred2d(fcinfo: &Fcinfo, p: Pred) -> PgResult<Datum> {
    let a = get_box2df(garg(fcinfo, 0)?);
    let b = get_box2df(garg(fcinfo, 1)?);
    Ok(Datum::from_bool(p(a.as_ref(), b.as_ref())))
}

macro_rules! op2d {
    ($fname:ident, $pred:expr) => {
        fn $fname(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
            pred2d(fcinfo, $pred)
        }
    };
}

op2d!(fc_overlaps_2d, overlaps);
op2d!(fc_contains_2d, contains);
op2d!(fc_within_2d, within);
op2d!(fc_same_2d, equals);
op2d!(fc_left_2d, left);
op2d!(fc_right_2d, right);
op2d!(fc_above_2d, above);
op2d!(fc_below_2d, below);
op2d!(fc_overleft_2d, overleft);
op2d!(fc_overright_2d, overright);
op2d!(fc_overabove_2d, overabove);
op2d!(fc_overbelow_2d, overbelow);

/// `gserialized_distance_box_2d` (`<#>`).
fn fc_distance_box_2d(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = get_box2df(garg(fcinfo, 0)?);
    let b = get_box2df(garg(fcinfo, 1)?);
    if let (Some(a), Some(b)) = (a, b) {
        return Ok(Datum::from_f64(distance(&a, &b)));
    }
    Ok(Datum::from_f64(FLT_MAX as f64))
}

/// `gserialized_distance_centroid_2d` (`<->`).
fn fc_distance_centroid_2d(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = get_box2df(garg(fcinfo, 0)?);
    let b = get_box2df(garg(fcinfo, 1)?);
    if let (Some(a), Some(b)) = (a, b) {
        return Ok(Datum::from_f64(distance_leaf_centroid(&a, &b)));
    }
    Ok(Datum::from_f64(FLT_MAX as f64))
}

// --- BRIN / cajas internas (box2df) ---

fn box_arg(fcinfo: &Fcinfo, i: usize) -> Box2df {
    // SAFETY: tipo box2df de 16 bytes, no nulo por catálogo.
    Box2df::from_bytes(unsafe { fcinfo.arg_fixed(i, Box2df::LEN) })
}

fn fc_overlaps_box2df_geom(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = box_arg(fcinfo, 0);
    let b = get_box2df(garg(fcinfo, 1)?);
    Ok(Datum::from_bool(overlaps(Some(&a), b.as_ref())))
}
fn fc_contains_box2df_geom(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = box_arg(fcinfo, 0);
    let b = get_box2df(garg(fcinfo, 1)?);
    Ok(Datum::from_bool(contains(Some(&a), b.as_ref())))
}
fn fc_within_box2df_geom(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = box_arg(fcinfo, 0);
    let b = get_box2df(garg(fcinfo, 1)?);
    Ok(Datum::from_bool(within(Some(&a), b.as_ref())))
}
fn fc_overlaps_box2df_box2df(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(Datum::from_bool(overlaps(Some(&box_arg(fcinfo, 0)), Some(&box_arg(fcinfo, 1)))))
}
fn fc_contains_box2df_box2df(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(Datum::from_bool(contains(Some(&box_arg(fcinfo, 0)), Some(&box_arg(fcinfo, 1)))))
}
fn fc_within_box2df_box2df(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(Datum::from_bool(within(Some(&box_arg(fcinfo, 0)), Some(&box_arg(fcinfo, 1)))))
}

fn fc_box2df_in(_f: Option<&mut FmgrInfo>, _fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Err(Box::new(
        types_error::PgError::error("function box2df_in not implemented")
            .with_sqlstate(types_error::ERRCODE_FEATURE_NOT_SUPPORTED),
    ))
}

fn fc_box2df_out(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = box_arg(fcinfo, 0);
    let mut s = String::from("BOX2DF(");
    crate::wkt_out::print_double(b.xmin as f64, 12, &mut s);
    s.push(' ');
    crate::wkt_out::print_double(b.ymin as f64, 12, &mut s);
    s.push(',');
    s.push(' ');
    crate::wkt_out::print_double(b.xmax as f64, 12, &mut s);
    s.push(' ');
    crate::wkt_out::print_double(b.ymax as f64, 12, &mut s);
    s.push(')');
    ret_cstring(fcinfo, s.as_bytes())
}

// --- ND ---

fn predicate_nd(fcinfo: &Fcinfo, p: fn(&Gidx, &Gidx) -> bool, swap: bool) -> PgResult<Datum> {
    let a = get_gidx(garg(fcinfo, 0)?);
    let b = get_gidx(garg(fcinfo, 1)?);
    if let (Some(a), Some(b)) = (a, b) {
        let r = if swap { p(&b, &a) } else { p(&a, &b) };
        return Ok(Datum::from_bool(r));
    }
    Ok(Datum::from_bool(false))
}

fn fc_overlaps_nd(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    predicate_nd(fcinfo, gidx_overlaps, false)
}
fn fc_contains_nd(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    predicate_nd(fcinfo, gidx_contains, false)
}
fn fc_within_nd(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    predicate_nd(fcinfo, gidx_contains, true)
}
fn fc_same_nd(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    predicate_nd(fcinfo, gidx_equals, false)
}

fn gidx_arg(fcinfo: &Fcinfo, i: usize) -> PgResult<Gidx> {
    Ok(gidx_from_bytes(garg(fcinfo, i)?))
}

fn fc_gidx_geom_overlaps(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = gidx_arg(fcinfo, 0)?;
    let ok = get_gidx(garg(fcinfo, 1)?).map(|b| gidx_overlaps(&a, &b)).unwrap_or(false);
    Ok(Datum::from_bool(ok))
}
fn fc_gidx_gidx_overlaps(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(Datum::from_bool(gidx_overlaps(&gidx_arg(fcinfo, 0)?, &gidx_arg(fcinfo, 1)?)))
}

fn fc_gidx_in(_f: Option<&mut FmgrInfo>, _fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Err(Box::new(
        types_error::PgError::error("function gidx_in not implemented")
            .with_sqlstate(types_error::ERRCODE_FEATURE_NOT_SUPPORTED),
    ))
}

pub fn gidx_to_string(g: &Gidx) -> String {
    let mut s = String::from("GIDX(");
    let n = gidx_ndims(g);
    for i in 0..n {
        s.push(' ');
        crate::wkt_out::print_double(g[2 * i] as f64, 12, &mut s);
    }
    s.push(',');
    for i in 0..n {
        s.push(' ');
        crate::wkt_out::print_double(g[2 * i + 1] as f64, 12, &mut s);
    }
    s.push(')');
    s
}

fn fc_gidx_out(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = gidx_arg(fcinfo, 0)?;
    ret_cstring(fcinfo, gidx_to_string(&g).as_bytes())
}

#[allow(dead_code)]
fn unused(_: &[u8]) {
    let _ = gser::header;
}

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "gserialized_overlaps_2d" => fc_overlaps_2d,
        "gserialized_contains_2d" => fc_contains_2d,
        "gserialized_within_2d" => fc_within_2d,
        "gserialized_same_2d" => fc_same_2d,
        "gserialized_left_2d" => fc_left_2d,
        "gserialized_right_2d" => fc_right_2d,
        "gserialized_above_2d" => fc_above_2d,
        "gserialized_below_2d" => fc_below_2d,
        "gserialized_overleft_2d" => fc_overleft_2d,
        "gserialized_overright_2d" => fc_overright_2d,
        "gserialized_overabove_2d" => fc_overabove_2d,
        "gserialized_overbelow_2d" => fc_overbelow_2d,
        "gserialized_distance_box_2d" => fc_distance_box_2d,
        "gserialized_distance_centroid_2d" => fc_distance_centroid_2d,
        "gserialized_overlaps_box2df_geom_2d" => fc_overlaps_box2df_geom,
        "gserialized_contains_box2df_geom_2d" => fc_contains_box2df_geom,
        "gserialized_within_box2df_geom_2d" => fc_within_box2df_geom,
        "gserialized_overlaps_box2df_box2df_2d" => fc_overlaps_box2df_box2df,
        "gserialized_contains_box2df_box2df_2d" => fc_contains_box2df_box2df,
        "gserialized_within_box2df_box2df_2d" => fc_within_box2df_box2df,
        "box2df_in" => fc_box2df_in,
        "box2df_out" => fc_box2df_out,
        "gserialized_overlaps" => fc_overlaps_nd,
        "gserialized_contains" => fc_contains_nd,
        "gserialized_within" => fc_within_nd,
        "gserialized_same" => fc_same_nd,
        "gserialized_gidx_geom_overlaps" | "gserialized_gidx_geog_overlaps" => fc_gidx_geom_overlaps,
        "gserialized_gidx_gidx_overlaps" => fc_gidx_gidx_overlaps,
        "gidx_in" => fc_gidx_in,
        "gidx_out" => fc_gidx_out,
        _ => return None,
    })
}
