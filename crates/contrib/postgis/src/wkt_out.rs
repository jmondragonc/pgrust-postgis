//! WKT / EWKT (lwout_wkt.c) y formato de dobles (`lwprint_double`, Ryu printf).

use crate::lw::*;

pub const WKT_ISO: u8 = 0x01;
pub const WKT_EXTENDED: u8 = 0x04;
const WKT_NO_TYPE: u8 = 0x08;
const WKT_NO_PARENS: u8 = 0x10;
const WKT_IS_CHILD: u8 = 0x20;

pub const OUT_DEFAULT_DECIMAL_DIGITS: i32 = 15;
const OUT_MIN_DOUBLE: f64 = 1e-8;
const OUT_MAX_DOUBLE: f64 = 1e15;

// ---------------------------------------------------------------------------
// Dobles: port de deps/ryu (d2sfixed_buffered_n / d2sexp_buffered_n)
// ---------------------------------------------------------------------------

/// Dígitos decimales más cortos que reproducen `ad` (positivo, finito, no cero):
/// valor = mant * 10^exp.
fn shortest(ad: f64) -> (u64, i32) {
    let s = format!("{:e}", ad);
    let (m, e) = s.split_once('e').unwrap();
    let e: i32 = e.parse().unwrap();
    let digits: String = m.chars().filter(|c| *c != '.').collect();
    let n = digits.len() as i32;
    let exp = e - (n - 1);
    (round_even(ad, digits.parse().unwrap(), exp), exp)
}

/// Con dos candidatos más cortos a la misma distancia, ryu (PostGIS) elige el
/// par; Rust puede elegir el impar.
fn round_even(ad: f64, m: u64, exp: i32) -> u64 {
    if m % 2 == 0 {
        return m;
    }
    // Expansión decimal exacta del double: empate si es (m ± 0.5)·10^exp.
    let n = decimal_length(m) as usize;
    let exact = format!("{:.780e}", ad);
    let (digits, e) = exact.split_once('e').unwrap();
    let e: i32 = e.parse().unwrap();
    let digits: String = digits.chars().filter(|c| *c != '.').collect();
    let digits = digits.trim_end_matches('0');
    for other in [m - 1, m + 1] {
        let half = format!("{}5", m.min(other));
        // El candidato de abajo puede tener una cifra menos.
        let lead = exp + half.len() as i32 - 2;
        if digits == half && e == lead && half.len() <= n + 1 && format!("{other}e{exp}").parse() == Ok(ad) {
            return other;
        }
    }
    m
}

fn decimal_length(v: u64) -> u32 {
    let mut n = 1;
    let mut x = v;
    while x >= 10 {
        x /= 10;
        n += 1;
    }
    n
}

fn pow10(e: u32) -> u64 {
    10u64.pow(e)
}

/// `to_chars_fixed`.
fn to_chars_fixed(mant: u64, exp0: i32, sign: bool, precision: u32, out: &mut String) {
    let mut output = mant;
    let mut olength = decimal_length(output);
    let mut exp = exp0;
    let integer_part: u64;
    let mut trailing_integer_zeros: u32 = 0;
    let decimal_part: u64;
    let mut leading_decimal_zeros: u32 = 0;

    if exp >= 0 {
        integer_part = output;
        trailing_integer_zeros = exp as u32;
        decimal_part = 0;
    } else {
        if precision < (-exp) as u32 {
            let digits_to_trim = (-exp) as u32 - precision;
            if digits_to_trim > olength {
                output = 0;
                exp = 0;
            } else {
                let divisor = pow10(digits_to_trim);
                let divisor_half = divisor / 2;
                let output_div = output / divisor;
                let remainder = output - output_div * divisor;
                output = output_div;
                exp += digits_to_trim as i32;
                if remainder > divisor_half || (remainder == divisor_half && (output & 1) == 1) {
                    output += 1;
                    olength = decimal_length(output);
                } else {
                    olength -= digits_to_trim;
                }
                while output != 0 && output % 10 == 0 {
                    output /= 10;
                    exp += 1;
                    olength -= 1;
                }
            }
        }
        let nexp = -exp;
        if exp >= 0 {
            integer_part = output;
            trailing_integer_zeros = exp as u32;
            decimal_part = 0;
        } else if (nexp as u32) < olength {
            let p = pow10(nexp as u32);
            integer_part = output / p;
            decimal_part = output % p;
            let integer_part_length = olength - nexp as u32;
            let mut decimal_part_length = olength - integer_part_length;
            if decimal_part < pow10(decimal_part_length - 1) {
                decimal_part_length = decimal_length(decimal_part);
                leading_decimal_zeros = olength - integer_part_length - decimal_part_length;
            }
        } else {
            integer_part = 0;
            decimal_part = output;
            leading_decimal_zeros = nexp as u32 - olength;
        }
    }
    if sign && (integer_part != 0 || decimal_part != 0) {
        out.push('-');
    }
    out.push_str(&integer_part.to_string());
    for _ in 0..trailing_integer_zeros {
        out.push('0');
    }
    if decimal_part != 0 {
        out.push('.');
        for _ in 0..leading_decimal_zeros {
            out.push('0');
        }
        out.push_str(&decimal_part.to_string());
    }
}

fn special(d: f64, out: &mut String) -> bool {
    if d.is_nan() {
        out.push_str("NaN");
        return true;
    }
    if d.is_infinite() {
        if d < 0.0 {
            out.push('-');
        }
        out.push_str("Infinity");
        return true;
    }
    if d == 0.0 {
        out.push('0');
        return true;
    }
    false
}

fn d2sfixed(d: f64, precision: u32, out: &mut String) {
    if special(d, out) {
        return;
    }
    let (m, e) = shortest(d.abs());
    to_chars_fixed(m, e, d.is_sign_negative(), precision, out);
}

fn d2sexp(d: f64, precision: u32, out: &mut String) {
    if special(d, out) {
        return;
    }
    let (m, e) = shortest(d.abs());
    let olength = decimal_length(m) as i32;
    let original_exp = e + olength - 1;
    to_chars_fixed(m, 1 - olength, d.is_sign_negative(), precision, out);
    out.push('e');
    let mut ex = original_exp;
    if ex < 0 {
        out.push('-');
        ex = -ex;
    } else {
        out.push('+');
    }
    out.push_str(&ex.to_string());
}

/// `lwprint_double`.
pub fn print_double(d: f64, maxdd: i32, out: &mut String) {
    let ad = d.abs();
    let precision = maxdd.max(0) as u32;
    if ad <= OUT_MIN_DOUBLE || ad >= OUT_MAX_DOUBLE {
        d2sexp(d, precision, out);
    } else {
        d2sfixed(d, precision, out);
    }
}

// ---------------------------------------------------------------------------
// WKT
// ---------------------------------------------------------------------------

fn dim_qualifiers(g: &Geom, sb: &mut String, variant: u8) {
    if variant & WKT_EXTENDED != 0 && g.m && !g.z {
        sb.push('M');
        return;
    }
    if variant & WKT_ISO != 0 && g.ndims() > 2 {
        sb.push(' ');
        if g.z {
            sb.push('Z');
        }
        if g.m {
            sb.push('M');
        }
        sb.push(' ');
    }
}

fn empty_token(sb: &mut String) {
    match sb.chars().last() {
        Some(' ') | Some(',') | Some('(') | None => {}
        _ => sb.push(' '),
    }
    sb.push_str("EMPTY");
}

fn ptarray(pa: &PtArray, sb: &mut String, precision: i32, variant: u8) {
    let dims = if variant & (WKT_ISO | WKT_EXTENDED) != 0 { pa.ndims() } else { 2 };
    if variant & WKT_NO_PARENS == 0 {
        sb.push('(');
    }
    for i in 0..pa.npoints() {
        if i > 0 {
            sb.push(',');
        }
        let p = pa.point(i);
        for d in 0..dims {
            if d > 0 {
                sb.push(' ');
            }
            print_double(p[d], precision, sb);
        }
    }
    if variant & WKT_NO_PARENS == 0 {
        sb.push(')');
    }
}

fn pts_of(g: &Geom) -> &PtArray {
    match &g.body {
        Body::Pts(p) => p,
        _ => unreachable!(),
    }
}

fn type_prefix(name: &str, g: &Geom, sb: &mut String, variant: u8) {
    if variant & WKT_NO_TYPE == 0 {
        sb.push_str(name);
        dim_qualifiers(g, sb, variant);
    }
}

fn to_wkt_sb(g: &Geom, sb: &mut String, precision: i32, variant: u8) -> LwResult<()> {
    match g.typ {
        POINTTYPE => {
            type_prefix("POINT", g, sb, variant);
            if g.is_empty() {
                empty_token(sb);
                return Ok(());
            }
            ptarray(pts_of(g), sb, precision, variant);
        }
        LINETYPE => {
            type_prefix("LINESTRING", g, sb, variant);
            if g.is_empty() {
                empty_token(sb);
                return Ok(());
            }
            ptarray(pts_of(g), sb, precision, variant);
        }
        CIRCSTRINGTYPE => {
            type_prefix("CIRCULARSTRING", g, sb, variant);
            if g.is_empty() {
                empty_token(sb);
                return Ok(());
            }
            ptarray(pts_of(g), sb, precision, variant);
        }
        TRIANGLETYPE => {
            type_prefix("TRIANGLE", g, sb, variant);
            if g.is_empty() {
                empty_token(sb);
                return Ok(());
            }
            sb.push('(');
            ptarray(pts_of(g), sb, precision, variant);
            sb.push(')');
        }
        POLYGONTYPE => {
            type_prefix("POLYGON", g, sb, variant);
            if g.is_empty() {
                empty_token(sb);
                return Ok(());
            }
            sb.push('(');
            if let Body::Rings(r) = &g.body {
                for (i, ring) in r.iter().enumerate() {
                    if i > 0 {
                        sb.push(',');
                    }
                    ptarray(ring, sb, precision, variant);
                }
            }
            sb.push(')');
        }
        _ => {
            let subs = match &g.body {
                Body::Coll(c) => c,
                _ => {
                    return lwerr(format!(
                        "lwgeom_to_wkt_sb: Type {} - {} unsupported.",
                        g.typ,
                        lwtype_name(g.typ)
                    ))
                }
            };
            let name = match g.typ {
                MULTIPOINTTYPE => "MULTIPOINT",
                MULTILINETYPE => "MULTILINESTRING",
                MULTIPOLYGONTYPE => "MULTIPOLYGON",
                COLLECTIONTYPE => "GEOMETRYCOLLECTION",
                COMPOUNDTYPE => "COMPOUNDCURVE",
                CURVEPOLYTYPE => "CURVEPOLYGON",
                MULTICURVETYPE => "MULTICURVE",
                MULTISURFACETYPE => "MULTISURFACE",
                TINTYPE => "TIN",
                POLYHEDRALSURFACETYPE => "POLYHEDRALSURFACE",
                _ => {
                    return lwerr(format!(
                        "lwgeom_to_wkt_sb: Type {} - {} unsupported.",
                        g.typ,
                        lwtype_name(g.typ)
                    ))
                }
            };
            type_prefix(name, g, sb, variant);
            if subs.is_empty() {
                empty_token(sb);
                return Ok(());
            }
            sb.push('(');
            let mut v = variant;
            if g.typ == MULTIPOINTTYPE {
                v |= WKT_IS_CHILD | WKT_NO_TYPE;
                if v & WKT_ISO == 0 {
                    v |= WKT_NO_PARENS;
                }
            } else if g.typ != TINTYPE {
                v |= WKT_IS_CHILD;
            }
            for (i, s) in subs.iter().enumerate() {
                if i > 0 {
                    sb.push(',');
                }
                match g.typ {
                    MULTIPOINTTYPE | COLLECTIONTYPE => to_wkt_sb(s, sb, precision, v)?,
                    MULTILINETYPE | MULTIPOLYGONTYPE | TINTYPE | POLYHEDRALSURFACETYPE => {
                        to_wkt_sb(s, sb, precision, v | WKT_NO_TYPE)?
                    }
                    COMPOUNDTYPE | CURVEPOLYTYPE | MULTICURVETYPE => match s.typ {
                        LINETYPE => to_wkt_sb(s, sb, precision, v | WKT_NO_TYPE)?,
                        CIRCSTRINGTYPE | COMPOUNDTYPE => to_wkt_sb(s, sb, precision, v)?,
                        t => {
                            return lwerr(format!(
                                "{}_to_wkt_sb: Unknown type received {} - {}",
                                match g.typ {
                                    COMPOUNDTYPE => "lwcompound",
                                    CURVEPOLYTYPE => "lwcurvepoly",
                                    _ => "lwmcurve",
                                },
                                t,
                                lwtype_name(t)
                            ))
                        }
                    },
                    MULTISURFACETYPE => match s.typ {
                        POLYGONTYPE => to_wkt_sb(s, sb, precision, v | WKT_NO_TYPE)?,
                        CURVEPOLYTYPE => to_wkt_sb(s, sb, precision, v)?,
                        t => {
                            return lwerr(format!(
                                "lwmsurface_to_wkt_sb: Unknown type received {} - {}",
                                t,
                                lwtype_name(t)
                            ))
                        }
                    },
                    _ => unreachable!(),
                }
            }
            sb.push(')');
        }
    }
    Ok(())
}

/// `lwgeom_to_wkt`.
pub fn to_wkt(g: &Geom, variant: u8, precision: i32) -> LwResult<String> {
    let mut sb = String::new();
    if variant & WKT_EXTENDED != 0 && g.srid != SRID_UNKNOWN {
        sb.push_str(&format!("SRID={};", g.srid));
    }
    to_wkt_sb(g, &mut sb, precision, variant)?;
    Ok(sb)
}
