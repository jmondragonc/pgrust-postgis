//! Tipo `spheroid` y medidas elipsoidales de `lwgeom_spheroid.c`:
//! ST_DistanceSpheroid, ST_DistanceSphere(radio), ST_LengthSpheroid y
//! ST_Length2DSpheroid.

use datum::Datum;
use types_error::PgResult;
use types_fmgr::{byref_result, FunctionCallInfoBaseData as Fcinfo, PGFunction};

use crate::fcutil::gfn;
use crate::geography::ops::{
    lwgeom_distance_spheroid, lwgeom_length_spheroid, lwgeom_perimeter_spheroid, Spheroid,
};
use crate::lrs_fc::pgerr;
use crate::lw::*;
use crate::pgutil::srid_mismatch;
use crate::{arg_bytes, arg_geom, gser, lwe, ret_cstring};

/// `internallength` del tipo: a, b, f, e, e_sq, radius (f64) y el nombre.
const SPHEROID_LEN: usize = 65;
const NAME_AT: usize = 48;

/// `%.15g` de C.
pub(crate) fn g15(v: f64) -> String {
    const P: i32 = 15;
    // `snprintf` de PostgreSQL.
    if v.is_nan() {
        return "NaN".to_string();
    }
    if v.is_infinite() {
        return if v < 0.0 { "-Infinity" } else { "Infinity" }.to_string();
    }
    if v == 0.0 {
        return if v.is_sign_negative() { "-0" } else { "0" }.to_string();
    }
    let sci = format!("{:.*e}", (P - 1) as usize, v);
    let (mant, exp) = sci.split_once('e').expect("formato científico");
    let exp: i32 = exp.parse().expect("exponente");
    let trim = |s: &str| {
        if s.contains('.') {
            s.trim_end_matches('0').trim_end_matches('.').to_string()
        } else {
            s.to_string()
        }
    };
    if exp < -4 || exp >= P {
        format!("{}e{}{:02}", trim(mant), if exp < 0 { '-' } else { '+' }, exp.abs())
    } else {
        trim(&format!("{:.*}", (P - 1 - exp) as usize, v))
    }
}

/// `sscanf("SPHEROID[\"%19[^\"]\",%lf,%lf]")` (y la variante con paréntesis).
fn parse(s: &[u8], open: u8) -> Option<(&[u8], f64, f64)> {
    let rest = s.strip_prefix(b"SPHEROID")?.strip_prefix(&[open, b'"'])?;
    let n = rest.iter().take(19).take_while(|&&c| c != b'"').count();
    if n == 0 {
        return None;
    }
    let (name, rest) = rest.split_at(n);
    let rest = rest.strip_prefix(b"\",")?;
    let (a, used) = crate::boxes::strtod(rest)?;
    let rest = rest[used..].strip_prefix(b",")?;
    let (rf, _) = crate::boxes::strtod(rest)?;
    Some((name, a, rf))
}

fn spheroid_in(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: arg 0 es cstring por catálogo.
    let s = unsafe { fcinfo.arg_cstring(0) }.to_bytes().to_vec();
    if !s.starts_with(b"SPHEROID") {
        return Err(pgerr("SPHEROID parser - doesn't start with SPHEROID"));
    }
    let Some((name, a, rf)) = parse(&s, b'[').or_else(|| parse(&s, b'(')) else {
        return Err(pgerr("SPHEROID parser - couldn't parse the spheroid"));
    };
    let f = 1.0 / rf;
    let b = a - (1.0 / rf) * a;
    let e_sq = ((a * a) - (b * b)) / (a * a);
    let mut img = [0u8; SPHEROID_LEN];
    for (i, v) in [a, b, f, e_sq.sqrt(), e_sq, 0.0].iter().enumerate() {
        img[8 * i..8 * i + 8].copy_from_slice(&v.to_le_bytes());
    }
    // C solo conserva 65 bytes: un nombre de más de 17 queda truncado.
    let n = name.len().min(SPHEROID_LEN - NAME_AT);
    img[NAME_AT..NAME_AT + n].copy_from_slice(&name[..n]);
    byref_result(fcinfo.result_mcx(), &img)
}
gfn!(fc_spheroid_in, spheroid_in);

struct Arg {
    a: f64,
    b: f64,
    f: f64,
    name: Vec<u8>,
}

fn arg_spheroid(fcinfo: &Fcinfo, i: usize) -> Arg {
    // SAFETY: el catálogo declara el argumento como spheroid (65 bytes fijos).
    let img = unsafe { fcinfo.arg_fixed(i, SPHEROID_LEN) };
    let num = |k: usize| f64::from_le_bytes(img[8 * k..8 * k + 8].try_into().unwrap());
    let name = img[NAME_AT..].iter().take_while(|&&c| c != 0).copied().collect();
    Arg { a: num(0), b: num(1), f: num(2), name }
}

fn spheroid_out(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let s = arg_spheroid(fcinfo, 0);
    let mut out = b"SPHEROID(\"".to_vec();
    out.extend_from_slice(&s.name);
    out.extend_from_slice(format!("\",{},{})", g15(s.a), g15(1.0 / s.f)).as_bytes());
    ret_cstring(fcinfo, &out)
}
gfn!(fc_spheroid_out, spheroid_out);

/// `geometry_distance_spheroid`.
fn distance(fcinfo: &mut Fcinfo, s: &Spheroid) -> PgResult<Datum> {
    let a = arg_bytes(fcinfo, 0)?;
    let b = arg_bytes(fcinfo, 1)?;
    srid_mismatch(&a, &b, "geometry_distance_spheroid")?;
    for g in [&a, &b] {
        let t = gser::get_type(g).map_err(lwe)? as u8;
        if !matches!(
            t,
            POINTTYPE | LINETYPE | POLYGONTYPE | MULTIPOINTTYPE | MULTILINETYPE | MULTIPOLYGONTYPE
        ) {
            return Err(pgerr("geometry_distance_spheroid: Only point/line/polygon supported.\n"));
        }
    }
    let g1 = gser::deserialize(&a).map_err(lwe)?;
    let g2 = gser::deserialize(&b).map_err(lwe)?;
    let d = lwgeom_distance_spheroid(&g1, &g2, s, 0.0, None, None).map_err(pgerr)?;
    Ok(Datum::from_f64(d))
}

fn distance_ellipsoid(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let s = if fcinfo.nargs() == 2 {
        Spheroid::new(6378137.0, 6356752.314245179498)
    } else {
        let a = arg_spheroid(fcinfo, 2);
        Spheroid::new(a.a, a.b)
    };
    distance(fcinfo, &s)
}
gfn!(fc_distance_ellipsoid, distance_ellipsoid);

fn distance_sphere(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let mut radius = Spheroid::new(6378137.0, 6356752.314245179498).radius;
    if fcinfo.nargs() == 3 {
        radius = fcinfo.arg_f64(2);
    }
    // `spheroid_init` vuelve a calcular el radio como (2a+b)/3 con a = b.
    let s = Spheroid::new(radius, radius);
    let s = Spheroid { a: s.radius, b: s.radius, ..s };
    distance(fcinfo, &s)
}
gfn!(fc_distance_sphere, distance_sphere);

fn length2d(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    let s = arg_spheroid(fcinfo, 1);
    let mut sp = Spheroid::new(s.a, s.b);
    sp.f = s.f;
    Ok(Datum::from_f64(lwgeom_length_spheroid(&g, &sp).map_err(lwe)?))
}
gfn!(fc_length2d, length2d);

fn length_linestring(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    let s = arg_spheroid(fcinfo, 1);
    if g.is_empty() {
        return Ok(Datum::from_f64(0.0));
    }
    let mut sp = Spheroid::new(s.a, s.b);
    sp.f = s.f;
    let length = lwgeom_length_spheroid(&g, &sp).map_err(lwe)? + lwgeom_perimeter_spheroid(&g, &sp);
    if length < 0.0 {
        return Err(pgerr("lwgeom_length_spheroid returned length < 0.0"));
    }
    Ok(Datum::from_f64(length))
}
gfn!(fc_length_linestring, length_linestring);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "ellipsoid_in" => fc_spheroid_in,
        "ellipsoid_out" => fc_spheroid_out,
        "LWGEOM_distance_ellipsoid" => fc_distance_ellipsoid,
        "LWGEOM_distance_sphere" => fc_distance_sphere,
        "LWGEOM_length2d_ellipsoid" => fc_length2d,
        "LWGEOM_length_ellipsoid_linestring" => fc_length_linestring,
        _ => return None,
    })
}
