//! `ST_AsMARC21` y `ST_GeomFromMARC21`: port de `lwgeom_out_marc21.c` y
//! `lwgeom_in_marc21.c` de PostGIS 3.6.4 (GPLv2+, (C) 2021 Universidad de
//! Münster, Jim Jones).
//!
//! El XML es entrada no confiable: se analiza igual que el GML (sin red ni
//! entidades externas).

use datum::Datum;
use types_error::{PgError, PgResult};
use types_fmgr::{FunctionCallInfoBaseData as Fcinfo, PGFunction};

use crate::fcutil::gfn;
use crate::lw::*;
use crate::xmlin::{parse_document, Node};
use crate::{arg_bytes, arg_geom, lwe, ret_geom, ret_null, ret_varlena};

const MARC21_NS: &str = "http://www.loc.gov/MARC21/slim";

fn pgerr<T>(msg: impl Into<String>) -> PgResult<T> {
    Err(Box::new(PgError::error(msg.into())))
}

fn lossy(s: &[u8]) -> std::borrow::Cow<'_, str> {
    String::from_utf8_lossy(s)
}

// ---------------------------------------------------------------------------
// Salida
// ---------------------------------------------------------------------------

/// `is_format_valid`.
fn format_valid(f: &[u8]) -> bool {
    let dec = f.iter().position(|&c| c == b'.').or_else(|| f.iter().position(|&c| c == b','));
    let Some(dec) = dec else {
        return f == b"hdddmmss" || f == b"dddmmss";
    };
    let (int, frac) = f.split_at(dec);
    let known: [&[u8]; 6] = [b"hddd", b"ddd", b"hdddmm", b"dddmm", b"hdddmmss", b"dddmmss"];
    frac.len() >= 2 && known.contains(&int) && frac[1..].iter().all(|c| int.last() == Some(c))
}

/// `(int) v` de x86.
fn to_int(v: f64) -> i32 {
    if v > -2147483649.0 && v < 2147483648.0 {
        v as i32
    } else {
        i32::MIN
    }
}

/// `printf("%0*.*f", width, prec, v)`.
fn fixed(v: f64, width: usize, prec: usize) -> String {
    let neg = v.is_sign_negative();
    let sign = if neg { "-" } else { "" };
    if !v.is_finite() {
        let s = format!("{sign}{}", if v.is_nan() { "nan" } else { "inf" });
        return format!("{s:>width$}");
    }
    let digits = format!("{:.*}", prec, v.abs());
    let pad = width.saturating_sub(digits.len() + sign.len());
    format!("{sign}{}{digits}", "0".repeat(pad))
}

/// `printf("%.*d", prec, v)`.
fn int(v: i32, prec: usize) -> String {
    let sign = if v < 0 { "-" } else { "" };
    format!("{sign}{:0prec$}", v.unsigned_abs())
}

/// `corner_to_subfield_sb`.
fn corner(out: &mut String, mut dd: f64, format: &[u8], subfield: char) {
    let mut degrees = to_int(dd);
    let mut minutes = ((dd - degrees as f64) * 60.0).abs();
    let mut seconds = ((minutes - to_int(minutes) as f64) * 60.0).abs();
    // Tamaño del búfer de `snprintf`: decidido antes de quitar el signo.
    let limit = format.len() + (degrees < 0) as usize;
    if to_int(seconds + 0.5) >= 60 {
        seconds -= 60.0;
        minutes += 1.0;
    }
    let decimals = |sep: u8| format.iter().position(|&c| c == sep).map(|p| (format.len() - p - 1, sep));
    let dec = decimals(b',').or_else(|| decimals(b'.'));
    let num_decimals = dec.map_or(0, |d| d.0);
    let h = format.first() == Some(&b'h');
    let mut direction = ' ';
    if h {
        let (positive, negative) = if matches!(subfield, 'd' | 'e') { ('E', 'W') } else { ('N', 'S') };
        if dd > 0.0 {
            direction = positive;
        } else {
            direction = negative;
            degrees = degrees.wrapping_abs();
            dd = dd.abs();
        }
    }
    let sep_at = |i: usize| matches!(format.get(i + h as usize), Some(b'.' | b','));
    let mut res = if sep_at(3) {
        let mut width = format.len();
        if dd < 0.0 && dd > -100.0 {
            width = format.len() + 1;
        }
        if h {
            width -= 1;
        }
        fixed(dd, width, num_decimals)
    } else if sep_at(5) {
        let width = if minutes < 10.0 { format.len() - h as usize - 3 } else { 0 };
        format!("{}{}", int(degrees, 3), fixed(minutes.abs(), width, num_decimals))
    } else if sep_at(7) {
        let width = if seconds < 10.0 { format.len() - h as usize - 5 } else { 0 };
        format!("{}{}{}", int(degrees, 3), int(to_int(minutes), 2), fixed(seconds.abs(), width, num_decimals))
    } else {
        format!("{}{}{}", int(degrees, 3), int(to_int(minutes), 2), int(to_int(seconds + 0.5), 2))
    }
    .into_bytes();
    res.truncate(limit);
    if let Some((n, b',')) = dec {
        if let Some(p) = res.len().checked_sub(n + 1) {
            res[p] = b',';
        }
    }
    out.push_str("<subfield code=\"");
    out.push(subfield);
    out.push_str("\">");
    if h {
        out.push(direction);
    }
    out.push_str(&lossy(&res));
    out.push_str("</subfield>");
}

/// `gbox_to_marc21_sb`.
fn datafield(out: &mut String, b: &GBox, format: &[u8]) {
    out.push_str("<datafield tag=\"034\" ind1=\"1\" ind2=\" \"><subfield code=\"a\">a</subfield>");
    corner(out, b.xmin, format, 'd');
    corner(out, b.xmax, format, 'e');
    corner(out, b.ymax, format, 'f');
    corner(out, b.ymin, format, 'g');
    out.push_str("</datafield>");
}

fn as_marc21(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    if fcinfo.argisnull(0) || fcinfo.argisnull(1) {
        return Ok(ret_null(fcinfo));
    }
    let g = arg_geom(fcinfo, 0)?;
    let format = arg_bytes(fcinfo, 1)?;
    if g.srid == 0 {
        return pgerr("ST_AsMARC21: Input geometry has unknown (0) SRID");
    }
    if !crate::compact::srid_is_latlong(fcinfo, g.srid)? {
        return pgerr(format!(
            "ST_AsMARC21: Unsupported SRID ({}). Only lon/lat coordinate systems are supported in MARC21/XML \
             Documents.",
            g.srid
        ));
    }
    if g.is_empty() {
        return Ok(ret_null(fcinfo));
    }
    if !format_valid(&format) {
        return pgerr(format!("invalid output format: \"{}\"", lossy(&format)));
    }
    let mut out = format!("<record xmlns=\"{MARC21_NS}\">");
    match &g.body {
        Body::Coll(subs) if lwtype_is_collection(g.typ) => {
            for s in subs {
                postgres_seams::check_for_interrupts::call()?;
                let Some(b) = calc_gbox(s).filter(|_| !s.is_empty()) else {
                    return pgerr(format!(
                        "failed to calculate bbox for a geometry in the collection: {}",
                        lwtype_name(s.typ)
                    ));
                };
                datafield(&mut out, &b, &format);
                if out.len() > 0x3f00_0000 {
                    return pgerr("invalid memory alloc request size");
                }
            }
        }
        _ => {
            let Some(b) = calc_gbox(&g) else {
                return pgerr(format!("failed to calculate bbox for {}", lwtype_name(g.typ)));
            };
            datafield(&mut out, &b, &format);
        }
    }
    out.push_str("</record>");
    ret_varlena(fcinfo, out.as_bytes())
}
gfn!(fc_as_marc21, as_marc21);

// ---------------------------------------------------------------------------
// Entrada
// ---------------------------------------------------------------------------

/// `is_xml_element`: el nombre sin el prefijo.
fn is_xml_element(n: Node, name: &str) -> bool {
    if !n.is_element() {
        return false;
    }
    let full = n.name();
    let local = full.iter().position(|&c| c == b':').map_or(full, |p| &full[p + 1..]);
    local == name.as_bytes()
}

/// `is_literal_valid`.
fn literal_valid(l: &[u8]) -> bool {
    if l.len() < 3 {
        return false;
    }
    let mut start = 0;
    if matches!(l[0], b'N' | b'E' | b'S' | b'W' | b'+' | b'-') {
        if l.len() < 4 {
            return false;
        }
        start = 1;
    }
    let mut separators = 0;
    for (j, &c) in l.iter().enumerate().skip(start) {
        if !c.is_ascii_digit() {
            if j < 3 || !matches!(c, b'.' | b',') {
                return false;
            }
            separators += 1;
            if separators > 1 {
                return false;
            }
        }
    }
    true
}

/// `atof` sobre dígitos con a lo sumo un punto.
fn atof(s: &[u8]) -> f64 {
    std::str::from_utf8(s).ok().and_then(|s| s.parse().ok()).unwrap_or(0.0)
}

/// `parse_geo_literal` (sobre un literal ya validado).
fn parse_literal(literal: &[u8]) -> f64 {
    let mut l = literal.to_vec();
    let start_char = l[0];
    let s = usize::from(!start_char.is_ascii_digit());
    // `snprintf(buf, n + 1, "%s", &literal[from])`; C lee memoria sin
    // inicializar si `from` pasa del final, aquí es la cadena vacía.
    let field = |l: &[u8], from: usize, n: usize| -> Vec<u8> {
        l.get(from..).map_or_else(Vec::new, |t| t[..t.len().min(n)].to_vec())
    };
    let degrees = field(&l, s, 3);
    let mut result = 0.0;
    if !l.contains(&b'.') && !l.contains(&b',') {
        result = atof(&degrees);
        if l.len() > s + 3 {
            result += atof(&field(&l, s + 3, 2)) / 60.0;
            if l.len() >= s + 5 {
                result += atof(&field(&l, s + 5, 2)) / 3600.0;
            }
        }
    } else {
        if let Some(p) = l.iter().position(|&c| c == b',') {
            l[p] = b'.';
        }
        let dot = |i: usize| l.get(i) == Some(&b'.');
        if dot(s + 3) {
            result = atof(&field(&l, s, l.len()));
        } else if dot(s + 5) {
            result = atof(&degrees) + atof(&field(&l, s + 3, l.len())) / 60.0;
        } else if dot(s + 7) {
            result = atof(&degrees) + atof(&field(&l, s + 3, 2)) / 60.0 + atof(&field(&l, s + 5, l.len())) / 3600.0;
        }
    }
    if matches!(start_char, b'S' | b'W' | b'-') {
        result = -result;
    }
    result
}

/// `ptarray_isccw` (área con signo no positiva).
fn is_ccw(p: &PtArray) -> bool {
    let n = p.npoints();
    let mut sum = 0.0;
    if n >= 3 {
        let x0 = p.point(0)[0];
        for i in 2..n {
            sum += (p.point(i - 1)[0] - x0) * (p.point(i - 2)[1] - p.point(i)[1]);
        }
    }
    !(sum / 2.0 > 0.0)
}

/// `lwpoly_construct_envelope` + `lwgeom_force_clockwise`.
fn envelope(x1: f64, y1: f64, x2: f64, y2: f64) -> Geom {
    let mut pa = PtArray { z: false, m: false, pts: vec![x1, y1, x1, y2, x2, y2, x2, y1, x1, y1] };
    if is_ccw(&pa) {
        pa.pts = pa.pts.chunks_exact(2).rev().flatten().copied().collect();
    }
    Geom { typ: POLYGONTYPE, srid: 0, z: false, m: false, body: Body::Rings(vec![pa]) }
}

/// `parse_marc21`.
fn parse_record(root: Node) -> PgResult<Option<Geom>> {
    if !is_xml_element(root, "record") {
        return pgerr(format!(
            "invalid MARC21/XML document. Root element <record> expected but <{}> found.",
            lossy(root.name())
        ));
    }
    let mut geoms = Vec::new();
    let mut result_type = 0;
    for field in Node::siblings(root.children()) {
        postgres_seams::check_for_interrupts::call()?;
        if !is_xml_element(field, "datafield") || field.prop("tag").as_deref() != Some(b"034") {
            continue;
        }
        let mut found: [Option<Vec<u8>>; 4] = [None, None, None, None];
        for sub in Node::siblings(field.children()) {
            if !is_xml_element(sub, "subfield") {
                continue;
            }
            // C cae con un `subfield` sin `code`; aquí se ignora.
            let Some(code) = sub.prop("code") else { continue };
            let slot = match code.as_slice() {
                b"d" => 0,
                b"e" => 1,
                b"f" => 2,
                b"g" => 3,
                _ => continue,
            };
            let literal = sub.content();
            if !literal_valid(&literal) {
                return pgerr(format!(
                    "parse error - invalid literal at 034${}: \"{}\"",
                    lossy(&code),
                    lossy(&literal)
                ));
            }
            found[slot] = Some(literal);
        }
        match &found {
            [Some(w), Some(e), Some(n), Some(s)] => {
                let (w, e, n, s) = (parse_literal(w), parse_literal(e), parse_literal(n), parse_literal(s));
                let tolerance = 0.0000001f32 as f64;
                let (geom, typ) = if (w - e).abs() < tolerance && (n - s).abs() < tolerance {
                    let pa = PtArray { z: false, m: false, pts: vec![w, s] };
                    (Geom { typ: POINTTYPE, srid: 0, z: false, m: false, body: Body::Pts(pa) }, MULTIPOINTTYPE)
                } else {
                    (envelope(w, n, e, s), MULTIPOLYGONTYPE)
                };
                result_type = if !geoms.is_empty() && result_type != typ { COLLECTIONTYPE } else { typ };
                geoms.push(geom);
            }
            [None, None, None, None] => {}
            _ => {
                return pgerr(
                    "parse error - the Coded Cartographic Mathematical Data (datafield:034) in the given \
                     MARC21/XML is incomplete. Coordinates for subfields \"$d\",\"$e\",\"$f\" and \"$g\" are \
                     expected.",
                )
            }
        }
    }
    if geoms.len() <= 1 {
        return Ok(geoms.pop());
    }
    let mut out = Geom { typ: result_type, srid: 0, z: false, m: false, body: Body::Coll(Vec::new()) };
    for g in geoms {
        out.add_geom(g).map_err(lwe)?;
    }
    Ok(Some(out))
}

fn geom_from_marc21(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    if fcinfo.argisnull(0) {
        return Ok(ret_null(fcinfo));
    }
    let xml = arg_bytes(fcinfo, 0)?;
    let Some((_doc, root)) = parse_document(&xml) else {
        return pgerr("invalid MARC21/XML document.");
    };
    match parse_record(root)? {
        Some(g) => ret_geom(fcinfo, &g),
        None => Ok(ret_null(fcinfo)),
    }
}
gfn!(fc_geom_from_marc21, geom_from_marc21);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "ST_AsMARC21" => fc_as_marc21,
        "ST_GeomFromMARC21" => fc_geom_from_marc21,
        _ => return None,
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn formatos() {
        for f in ["hdddmmss", "dddmmss", "ddd.d", "hdddmm,mmm", "dddmmss.sss"] {
            assert!(format_valid(f.as_bytes()), "{f}");
        }
        for f in ["", "hddd", "ddd.", ".d", "ddd.m", "ddd.d,d"] {
            assert!(!format_valid(f.as_bytes()), "{f}");
        }
    }

    #[test]
    fn literales() {
        assert_eq!(parse_literal(b"W0793000"), -79.5);
        assert_eq!(parse_literal(b"+079,5"), 79.5);
        assert_eq!(parse_literal(b"07930.0"), 79.5);
        // Literales cortos: sin lecturas fuera del búfer.
        assert_eq!(parse_literal(b"E07.5"), 0.0);
        assert!(literal_valid(b"004") && !literal_valid(b"E12") && !literal_valid(b"1.345"));
    }
}
