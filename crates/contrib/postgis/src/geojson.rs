//! GeoJSON de entrada y salida (`lwout_geojson.c`, `lwin_geojson.c`,
//! `lwgeom_export.c`, `lwgeom_in_geojson.c`). El núcleo (`geojson_out`,
//! `geojson_in`) no depende de PostgreSQL para poder reutilizarlo con geography.
//!
//! La entrada imita a json-c (modo no estricto): comentarios, comillas simples,
//! comas finales, `NaN`/`Infinity`, y las mismas descripciones de error.

use crate::lw::*;
use crate::wkt_out::print_double;

// ---------------------------------------------------------------------------
// Salida
// ---------------------------------------------------------------------------

struct Opts<'a> {
    srs: Option<&'a str>,
    bbox: Option<GBox>,
    precision: i32,
    hasz: bool,
    is_collection_element: bool,
}

fn coordinate(sb: &mut String, pa: &PtArray, i: usize, o: &Opts) {
    let p = pa.point(i);
    sb.push('[');
    print_double(p[0], o.precision, sb);
    sb.push(',');
    print_double(p[1], o.precision, sb);
    if pa.z {
        sb.push(',');
        print_double(p[2], o.precision, sb);
    }
    sb.push(']');
}

fn point_array(sb: &mut String, pa: &PtArray, o: &Opts) {
    if pa.npoints() == 0 {
        sb.push_str("[]");
        return;
    }
    sb.push('[');
    for i in 0..pa.npoints() {
        if i > 0 {
            sb.push(',');
        }
        coordinate(sb, pa, i, o);
    }
    sb.push(']');
}

fn srs_member(sb: &mut String, o: &Opts) {
    if let Some(s) = o.srs {
        sb.push_str("\"crs\":{\"type\":\"name\",");
        sb.push_str(&format!("\"properties\":{{\"name\":\"{}\"}}}},", s));
    }
}

/// `%.*f` de C: una precisión negativa equivale a la omitida (6).
fn fixed(v: f64, prec: i32) -> String {
    let p = if prec < 0 { 6 } else { prec as usize };
    format!("{:.*}", p, v)
}

fn bbox_member(sb: &mut String, o: &Opts) {
    let Some(b) = &o.bbox else { return };
    let p = o.precision;
    if !o.hasz {
        sb.push_str(&format!(
            "\"bbox\":[{},{},{},{}],",
            fixed(b.xmin, p),
            fixed(b.ymin, p),
            fixed(b.xmax, p),
            fixed(b.ymax, p)
        ));
    } else {
        sb.push_str(&format!(
            "\"bbox\":[{},{},{},{},{},{}],",
            fixed(b.xmin, p),
            fixed(b.ymin, p),
            fixed(b.zmin, p),
            fixed(b.xmax, p),
            fixed(b.ymax, p),
            fixed(b.zmax, p)
        ));
    }
}

fn pts(g: &Geom) -> &PtArray {
    match &g.body {
        Body::Pts(p) => p,
        _ => unreachable!("geometría de puntos"),
    }
}

fn point_coords(sb: &mut String, g: &Geom, o: &Opts, tagged: bool) {
    if tagged {
        sb.push_str("\"coordinates\":");
    }
    if g.is_empty() {
        sb.push_str("[]");
    } else {
        coordinate(sb, pts(g), 0, o);
    }
}

fn line_coords(sb: &mut String, g: &Geom, o: &Opts, tagged: bool) {
    if tagged {
        sb.push_str("\"coordinates\":");
    }
    if g.is_empty() {
        sb.push_str("[]");
    } else {
        point_array(sb, pts(g), o);
    }
}

fn poly_coords(sb: &mut String, g: &Geom, o: &Opts, tagged: bool) {
    if tagged {
        sb.push_str("\"coordinates\":");
    }
    if g.is_empty() {
        sb.push_str("[]");
        return;
    }
    sb.push('[');
    if let Body::Rings(r) = &g.body {
        for (i, ring) in r.iter().enumerate() {
            if i > 0 {
                sb.push(',');
            }
            point_array(sb, ring, o);
        }
    }
    sb.push(']');
}

fn head(sb: &mut String, ty: &str, o: &Opts, bbox: bool) {
    sb.push_str(&format!("{{\"type\":\"{}\",", ty));
    srs_member(sb, o);
    if bbox {
        bbox_member(sb, o);
    }
}

fn multi(sb: &mut String, g: &Geom, o: &Opts, ty: &str, f: fn(&mut String, &Geom, &Opts, bool)) {
    head(sb, ty, o, true);
    sb.push_str("\"coordinates\":[");
    if let Body::Coll(c) = &g.body {
        if !g.is_empty() {
            for (i, s) in c.iter().enumerate() {
                if i > 0 {
                    sb.push(',');
                }
                f(sb, s, o, false);
            }
        }
    }
    sb.push_str("]}");
}

fn geometry(sb: &mut String, g: &Geom, o: &Opts) -> LwResult<()> {
    match g.typ {
        POINTTYPE => {
            head(sb, "Point", o, true);
            point_coords(sb, g, o, true);
            sb.push('}');
        }
        LINETYPE => {
            head(sb, "LineString", o, true);
            line_coords(sb, g, o, true);
            sb.push('}');
        }
        POLYGONTYPE => {
            head(sb, "Polygon", o, true);
            poly_coords(sb, g, o, true);
            sb.push('}');
        }
        MULTIPOINTTYPE => multi(sb, g, o, "MultiPoint", point_coords),
        MULTILINETYPE => multi(sb, g, o, "MultiLineString", line_coords),
        MULTIPOLYGONTYPE => multi(sb, g, o, "MultiPolygon", poly_coords),
        TRIANGLETYPE => {
            head(sb, "Polygon", o, true);
            sb.push_str("\"coordinates\":[");
            if g.is_empty() {
                sb.push_str("[]");
            } else {
                point_array(sb, pts(g), o);
            }
            sb.push_str("]}");
        }
        TINTYPE | COLLECTIONTYPE => {
            if o.is_collection_element {
                return lwerr("GeoJson: geometry not supported.");
            }
            let Body::Coll(c) = &g.body else { unreachable!() };
            let sub = Opts { srs: None, bbox: None, precision: o.precision, hasz: o.hasz, is_collection_element: true };
            head(sb, "GeometryCollection", o, !c.is_empty());
            sb.push_str("\"geometries\":[");
            if !g.is_empty() {
                for (i, s) in c.iter().enumerate() {
                    if i > 0 {
                        sb.push(',');
                    }
                    geometry(sb, s, &sub)?;
                }
            }
            sb.push_str("]}");
        }
        t => return lwerr(format!("lwgeom_to_geojson: '{}' geometry type not supported", lwtype_name(t))),
    }
    Ok(())
}

/// `lwgeom_to_geojson`.
pub fn geojson_out(g: &Geom, srs: Option<&str>, precision: i32, has_bbox: bool) -> LwResult<String> {
    let bbox = if has_bbox {
        // Si el cálculo falla (vacía) C deja la caja en ceros.
        Some(calc_gbox(g).unwrap_or(GBox {
            z: false,
            m: false,
            xmin: 0.0,
            xmax: 0.0,
            ymin: 0.0,
            ymax: 0.0,
            zmin: 0.0,
            zmax: 0.0,
            mmin: 0.0,
            mmax: 0.0,
        }))
    } else {
        None
    };
    let o = Opts { srs, bbox, precision, hasz: g.z, is_collection_element: false };
    let mut sb = String::new();
    geometry(&mut sb, g, &o)?;
    Ok(sb)
}

// ---------------------------------------------------------------------------
// JSON (json-c, modo no estricto)
// ---------------------------------------------------------------------------

#[derive(Clone, Debug)]
pub enum J {
    Null,
    Bool(bool),
    Int(i64),
    Double(f64),
    Str(String),
    Arr(Vec<J>),
    /// Claves en orden de primera aparición; una clave repetida reemplaza el valor.
    Obj(Vec<(String, J)>),
}

struct Tok<'a> {
    s: &'a [u8],
    i: usize,
}

type JErr = (&'static str, usize);

const E_EOD: &str = "unexpected end of data";
const E_CHAR: &str = "unexpected character";
const E_NULL: &str = "null expected";
const E_BOOL: &str = "boolean expected";
const E_NUM: &str = "number expected";
const E_ARR: &str = "array value separator ',' expected";
const E_KEY: &str = "quoted object property name expected";
const E_COLON: &str = "object property name separator ':' expected";
const E_COMMA: &str = "object value separator ',' expected";
const E_STR: &str = "invalid string sequence";
const E_COMMENT: &str = "expected comment";
const E_DEEP: &str = "nesting too deep";

impl<'a> Tok<'a> {
    fn peek(&self) -> Option<u8> {
        self.s.get(self.i).copied()
    }

    /// Espacios y comentarios. Devuelve error si un comentario queda a medias.
    fn ws(&mut self) -> Result<(), JErr> {
        loop {
            match self.peek() {
                Some(b' ' | b'\t' | b'\r' | b'\n') => self.i += 1,
                Some(b'/') => {
                    match self.s.get(self.i + 1) {
                        Some(b'*') => {
                            self.i += 2;
                            loop {
                                match self.peek() {
                                    None => return Err((E_EOD, self.i + 1)),
                                    Some(b'*') if self.s.get(self.i + 1) == Some(&b'/') => {
                                        self.i += 2;
                                        break;
                                    }
                                    _ => self.i += 1,
                                }
                            }
                        }
                        Some(b'/') => {
                            self.i += 2;
                            loop {
                                match self.peek() {
                                    None => return Err((E_EOD, self.i + 1)),
                                    Some(c) => {
                                        self.i += 1;
                                        if c == b'\n' {
                                            break;
                                        }
                                    }
                                }
                            }
                        }
                        None => return Err((E_EOD, self.i + 1)),
                        _ => return Err((E_COMMENT, self.i + 1)),
                    }
                }
                _ => return Ok(()),
            }
        }
    }

    fn keyword(&mut self, word: &str, err: &'static str) -> Result<(), JErr> {
        for &w in word.as_bytes() {
            match self.peek() {
                None => return Err((E_EOD, self.i)),
                Some(c) if c.to_ascii_lowercase() == w.to_ascii_lowercase() => self.i += 1,
                Some(_) => return Err((err, self.i)),
            }
        }
        Ok(())
    }

    fn value(&mut self, depth: usize) -> Result<J, JErr> {
        self.ws()?;
        let c = match self.peek() {
            None => return Err((E_EOD, self.i)),
            Some(c) => c,
        };
        match c {
            b'{' => self.object(depth),
            b'[' => self.array(depth),
            b'"' | b'\'' => Ok(J::Str(self.string(c)?)),
            b'n' | b'N' => {
                // "null" o "NaN"
                let is_nan = self.s.get(self.i + 1).map(|c| c.to_ascii_lowercase()) == Some(b'a');
                if is_nan {
                    self.keyword("nan", E_NULL)?;
                    return Ok(J::Double(f64::NAN));
                }
                self.keyword("null", E_NULL)?;
                Ok(J::Null)
            }
            b't' | b'T' => {
                self.keyword("true", E_BOOL)?;
                Ok(J::Bool(true))
            }
            b'f' | b'F' => {
                self.keyword("false", E_BOOL)?;
                Ok(J::Bool(false))
            }
            b'i' | b'I' => {
                self.keyword("infinity", E_CHAR)?;
                Ok(J::Double(f64::INFINITY))
            }
            b'-' | b'0'..=b'9' => self.number(depth),
            _ => Err((E_CHAR, self.i)),
        }
    }

    fn number(&mut self, depth: usize) -> Result<J, JErr> {
        let start = self.i;
        if self.peek() == Some(b'-') && matches!(self.s.get(self.i + 1), Some(b'I' | b'i')) {
            self.i += 1;
            self.keyword("infinity", E_CHAR)?;
            return Ok(J::Double(f64::NEG_INFINITY));
        }
        if self.peek() == Some(b'-') {
            self.i += 1;
        }
        let (mut dot, mut exp) = (false, false);
        while let Some(c) = self.peek() {
            match c {
                b'0'..=b'9' => {}
                b'.' => {
                    if dot || exp {
                        return Err((E_NUM, self.i));
                    }
                    dot = true;
                }
                b'e' | b'E' => {
                    if exp {
                        return Err((E_NUM, self.i));
                    }
                    exp = true;
                }
                b'+' | b'-' => {
                    if !matches!(self.s[self.i - 1], b'e' | b'E') {
                        return Err((E_NUM, self.i));
                    }
                }
                _ => break,
            }
            self.i += 1;
        }
        if self.i == start + 1 && self.s[start] == b'-' {
            return match self.peek() {
                None => Err((E_EOD, self.i)),
                Some(_) => Err((E_NUM, self.i)),
            };
        }
        if depth > 0 {
            if let Some(c) = self.peek() {
                if !matches!(c, b' ' | b'\t' | b'\r' | b'\n' | b',' | b']' | b'}' | b'/') {
                    return Err((E_NUM, self.i));
                }
            }
        }
        let tok = std::str::from_utf8(&self.s[start..self.i]).unwrap_or("");
        if dot || exp {
            match strtod_prefix(tok) {
                Some((v, _)) => Ok(J::Double(v)),
                None => Err((E_NUM, self.i)),
            }
        } else {
            match strtoll_prefix(tok) {
                Some(v) => Ok(v),
                None => Err((E_NUM, self.i)),
            }
        }
    }

    fn string(&mut self, q: u8) -> Result<String, JErr> {
        self.i += 1;
        let mut out: Vec<u8> = Vec::new();
        loop {
            let c = match self.peek() {
                None => return Err((E_EOD, self.i + 1)),
                Some(c) => c,
            };
            if c == q {
                self.i += 1;
                return Ok(String::from_utf8_lossy(&out).into_owned());
            }
            if c == b'\\' {
                self.i += 1;
                let e = match self.peek() {
                    None => return Err((E_EOD, self.i)),
                    Some(e) => e,
                };
                match e {
                    b'b' => out.push(8),
                    b'f' => out.push(12),
                    b'n' => out.push(b'\n'),
                    b'r' => out.push(b'\r'),
                    b't' => out.push(b'\t'),
                    b'"' | b'\\' | b'/' | b'\'' => out.push(e),
                    b'u' => {
                        self.i += 1;
                        let cp = self.hex4()?;
                        let ch = if (0xD800..0xDC00).contains(&cp) {
                            if self.s.get(self.i) == Some(&b'\\') && self.s.get(self.i + 1) == Some(&b'u') {
                                self.i += 2;
                                let lo = self.hex4()?;
                                if (0xDC00..0xE000).contains(&lo) {
                                    0x10000 + ((cp - 0xD800) << 10) + (lo - 0xDC00)
                                } else {
                                    0xFFFD
                                }
                            } else {
                                0xFFFD
                            }
                        } else if (0xDC00..0xE000).contains(&cp) {
                            0xFFFD
                        } else {
                            cp
                        };
                        let ch = char::from_u32(ch).unwrap_or('\u{FFFD}');
                        let mut b = [0u8; 4];
                        out.extend_from_slice(ch.encode_utf8(&mut b).as_bytes());
                        continue;
                    }
                    _ => return Err((E_STR, self.i)),
                }
                self.i += 1;
            } else {
                out.push(c);
                self.i += 1;
            }
        }
    }

    fn hex4(&mut self) -> Result<u32, JErr> {
        let mut v = 0u32;
        for _ in 0..4 {
            match self.peek() {
                None => return Err((E_EOD, self.i)),
                Some(c) => match (c as char).to_digit(16) {
                    Some(d) => v = v * 16 + d,
                    None => return Err((E_STR, self.i)),
                },
            }
            self.i += 1;
        }
        Ok(v)
    }

    fn array(&mut self, depth: usize) -> Result<J, JErr> {
        if depth >= 32 {
            return Err((E_DEEP, self.i));
        }
        self.i += 1;
        let mut v = Vec::new();
        self.ws()?;
        if self.peek() == Some(b']') {
            self.i += 1;
            return Ok(J::Arr(v));
        }
        loop {
            v.push(self.value(depth + 1)?);
            self.ws()?;
            match self.peek() {
                None => return Err((E_EOD, self.i)),
                Some(b']') => {
                    self.i += 1;
                    return Ok(J::Arr(v));
                }
                Some(b',') => {
                    self.i += 1;
                    self.ws()?;
                    if self.peek() == Some(b']') {
                        self.i += 1;
                        return Ok(J::Arr(v));
                    }
                }
                Some(_) => return Err((E_ARR, self.i)),
            }
        }
    }

    fn object(&mut self, depth: usize) -> Result<J, JErr> {
        if depth >= 32 {
            return Err((E_DEEP, self.i));
        }
        self.i += 1;
        let mut m: Vec<(String, J)> = Vec::new();
        self.ws()?;
        if self.peek() == Some(b'}') {
            self.i += 1;
            return Ok(J::Obj(m));
        }
        loop {
            self.ws()?;
            let q = match self.peek() {
                None => return Err((E_EOD, self.i)),
                Some(c @ (b'"' | b'\'')) => c,
                Some(_) => return Err((E_KEY, self.i)),
            };
            let k = self.string(q)?;
            self.ws()?;
            match self.peek() {
                None => return Err((E_EOD, self.i)),
                Some(b':') => self.i += 1,
                Some(_) => return Err((E_COLON, self.i)),
            }
            let v = self.value(depth + 1)?;
            if let Some(e) = m.iter_mut().find(|(kk, _)| *kk == k) {
                e.1 = v;
            } else {
                m.push((k, v));
            }
            self.ws()?;
            match self.peek() {
                None => return Err((E_EOD, self.i)),
                Some(b'}') => {
                    self.i += 1;
                    return Ok(J::Obj(m));
                }
                Some(b',') => {
                    self.i += 1;
                    self.ws()?;
                    if self.peek() == Some(b'}') {
                        self.i += 1;
                        return Ok(J::Obj(m));
                    }
                }
                Some(_) => return Err((E_COMMA, self.i)),
            }
        }
    }
}

/// `strtoll` base 10 sobre un token de dígitos/signos; el desborde pasa a double.
fn strtoll_prefix(tok: &str) -> Option<J> {
    let b = tok.as_bytes();
    let mut i = 0;
    if i < b.len() && (b[i] == b'-' || b[i] == b'+') {
        i += 1;
    }
    let ds = i;
    while i < b.len() && b[i].is_ascii_digit() {
        i += 1;
    }
    if i == ds {
        return None;
    }
    let t = &tok[..i];
    match t.parse::<i64>() {
        Ok(v) => Some(J::Int(v)),
        Err(_) => Some(J::Double(t.parse::<f64>().unwrap_or(0.0))),
    }
}

/// `strtod` de C: prefijo más largo; devuelve (valor, bytes consumidos). `None` si no consume nada.
pub fn strtod_prefix(s: &str) -> Option<(f64, usize)> {
    let b = s.as_bytes();
    let mut i = 0;
    while i < b.len() && matches!(b[i], b' ' | b'\t' | b'\n' | b'\r' | 0x0b | 0x0c) {
        i += 1;
    }
    let start = i;
    let mut neg = false;
    if i < b.len() && (b[i] == b'-' || b[i] == b'+') {
        neg = b[i] == b'-';
        i += 1;
    }
    let rest = &s[i..];
    let low = rest.to_ascii_lowercase();
    if low.starts_with("infinity") {
        return Some((if neg { f64::NEG_INFINITY } else { f64::INFINITY }, i + 8));
    }
    if low.starts_with("inf") {
        return Some((if neg { f64::NEG_INFINITY } else { f64::INFINITY }, i + 3));
    }
    if low.starts_with("nan") {
        let mut n = i + 3;
        if b.get(n) == Some(&b'(') {
            if let Some(p) = s[n..].find(')') {
                n += p + 1;
            }
        }
        return Some((if neg { -f64::NAN } else { f64::NAN }, n));
    }
    if low.starts_with("0x") && low.len() > 2 {
        let hb = low.as_bytes();
        let mut j = 2;
        let mut mant: f64 = 0.0;
        let mut any = false;
        while j < hb.len() && hb[j].is_ascii_hexdigit() {
            mant = mant * 16.0 + (hb[j] as char).to_digit(16).unwrap() as f64;
            j += 1;
            any = true;
        }
        let mut exp = 0i32;
        if j < hb.len() && hb[j] == b'.' {
            let mut k = j + 1;
            let mut frac_any = false;
            while k < hb.len() && hb[k].is_ascii_hexdigit() {
                mant = mant * 16.0 + (hb[k] as char).to_digit(16).unwrap() as f64;
                exp -= 4;
                k += 1;
                frac_any = true;
            }
            if any || frac_any {
                j = k;
                any = true;
            }
        }
        if any {
            if j < hb.len() && hb[j] == b'p' {
                let mut k = j + 1;
                let mut eneg = false;
                if k < hb.len() && (hb[k] == b'-' || hb[k] == b'+') {
                    eneg = hb[k] == b'-';
                    k += 1;
                }
                let es = k;
                let mut e = 0i32;
                while k < hb.len() && hb[k].is_ascii_digit() {
                    e = e.saturating_mul(10).saturating_add((hb[k] - b'0') as i32);
                    k += 1;
                }
                if k > es {
                    exp += if eneg { -e } else { e };
                    j = k;
                }
            }
            let v = mant * 2f64.powi(exp);
            return Some((if neg { -v } else { v }, i + j));
        }
        // "0x" sin dígitos: solo se consume el "0".
        return Some((if neg { -0.0 } else { 0.0 }, i + 1));
    }
    let mut j = i;
    let ds = j;
    while j < b.len() && b[j].is_ascii_digit() {
        j += 1;
    }
    let mut digits = j - ds;
    if j < b.len() && b[j] == b'.' {
        let fs = j + 1;
        let mut k = fs;
        while k < b.len() && b[k].is_ascii_digit() {
            k += 1;
        }
        digits += k - fs;
        if digits > 0 {
            j = k;
        }
    }
    if digits == 0 {
        return None;
    }
    if j < b.len() && (b[j] == b'e' || b[j] == b'E') {
        let mut k = j + 1;
        if k < b.len() && (b[k] == b'-' || b[k] == b'+') {
            k += 1;
        }
        let es = k;
        while k < b.len() && b[k].is_ascii_digit() {
            k += 1;
        }
        if k > es {
            j = k;
        }
    }
    let text = &s[start..j];
    let text = text.strip_prefix('+').unwrap_or(text);
    let text = if text.ends_with('.') { &text[..text.len() - 1] } else { text };
    let text = text.replace(".e", "e").replace(".E", "E");
    let text = if text.starts_with('.') || text.starts_with("-.") {
        text.replacen('.', "0.", 1)
    } else {
        text
    };
    Some((text.parse::<f64>().unwrap_or(0.0), j))
}

/// `json_object_get_double`.
fn get_double(j: Option<&J>) -> f64 {
    match j {
        Some(J::Double(d)) => *d,
        Some(J::Int(i)) => *i as f64,
        Some(J::Bool(b)) => *b as i32 as f64,
        Some(J::Str(s)) => match strtod_prefix(s) {
            Some((v, n)) if n == s.len() => v,
            _ => 0.0,
        },
        _ => 0.0,
    }
}

/// `json_object_to_json_string` con el formato por defecto (con espacios).
fn to_json_string(j: &J) -> String {
    match j {
        J::Null => "null".into(),
        J::Bool(b) => b.to_string(),
        J::Int(i) => i.to_string(),
        J::Double(d) => {
            if d.is_nan() {
                "NaN".into()
            } else if d.is_infinite() {
                if *d > 0.0 { "Infinity".into() } else { "-Infinity".into() }
            } else {
                let s = format!("{}", d);
                if s.contains('.') || s.contains('e') { s } else { format!("{}.0", s) }
            }
        }
        J::Str(s) => {
            let mut o = String::from("\"");
            for c in s.chars() {
                match c {
                    '"' => o.push_str("\\\""),
                    '\\' => o.push_str("\\\\"),
                    '\n' => o.push_str("\\n"),
                    '\r' => o.push_str("\\r"),
                    '\t' => o.push_str("\\t"),
                    '\u{8}' => o.push_str("\\b"),
                    '\u{c}' => o.push_str("\\f"),
                    c if (c as u32) < 0x20 => o.push_str(&format!("\\u{:04x}", c as u32)),
                    c => o.push(c),
                }
            }
            o.push('"');
            o
        }
        J::Arr(a) if a.is_empty() => "[]".into(),
        J::Arr(a) => format!("[ {} ]", a.iter().map(to_json_string).collect::<Vec<_>>().join(", ")),
        J::Obj(m) if m.is_empty() => "{}".into(),
        J::Obj(m) => format!(
            "{{ {} }}",
            m.iter()
                .map(|(k, v)| format!("{}: {}", to_json_string(&J::Str(k.clone())), to_json_string(v)))
                .collect::<Vec<_>>()
                .join(", ")
        ),
    }
}

/// `json_object_get_string` (NULL para `null`).
fn get_string(j: &J) -> Option<String> {
    match j {
        J::Null => None,
        J::Str(s) => Some(s.split('\0').next().unwrap_or("").to_string()),
        o => Some(to_json_string(o)),
    }
}

// ---------------------------------------------------------------------------
// GeoJSON -> geometría
// ---------------------------------------------------------------------------

/// `findMemberByName`: `Ok(None)` si no es un objeto, no existe o su valor es null.
fn find<'a>(o: Option<&'a J>, name: &str) -> LwResult<Option<&'a J>> {
    let Some(J::Obj(m)) = o else { return Ok(None) };
    if m.is_empty() {
        return lwerr("invalid GeoJSON representation");
    }
    for (k, v) in m {
        let k = k.split('\0').next().unwrap_or("");
        if k.eq_ignore_ascii_case(name) {
            return Ok(match v {
                J::Null => None,
                v => Some(v),
            });
        }
    }
    Ok(None)
}

fn coordinates(g: Option<&J>) -> LwResult<&Vec<J>> {
    match find(g, "coordinates")? {
        None => lwerr("Unable to find 'coordinates' in GeoJSON string"),
        Some(J::Arr(a)) => Ok(a),
        Some(_) => lwerr("The 'coordinates' in GeoJSON are not an array"),
    }
}

fn new_pa() -> PtArray {
    PtArray::new(true, false)
}

/// `parse_geojson_coord`.
fn coord(o: Option<&J>, hasz: &mut bool, pa: &mut PtArray) -> LwResult<()> {
    let Some(J::Arr(a)) = o else {
        return lwerr("The 'coordinates' in GeoJSON are not sufficiently nested");
    };
    if a.is_empty() {
        return Ok(());
    }
    if a.len() < 2 {
        return lwerr("Too few ordinates in GeoJSON");
    }
    let x = get_double(a.first());
    let y = get_double(a.get(1));
    let mut z = 0.0;
    if a.len() > 2 {
        z = get_double(a.get(2));
        *hasz = true;
    }
    pa.pts.extend_from_slice(&[x, y, z]);
    Ok(())
}

fn mk(typ: u8, body: Body) -> Geom {
    Geom { typ, srid: SRID_UNKNOWN, z: true, m: false, body }
}

fn line_pa(a: &[J], hasz: &mut bool) -> LwResult<PtArray> {
    let mut pa = new_pa();
    for c in a {
        coord(Some(c), hasz, &mut pa)?;
    }
    Ok(pa)
}

/// `parse_geojson_poly_rings`; `None` cuando no es un arreglo.
fn poly_rings(rings: Option<&J>, hasz: &mut bool) -> LwResult<Option<Geom>> {
    let Some(J::Arr(rs)) = rings else { return Ok(None) };
    if rs.is_empty() {
        return Ok(Some(Geom::empty(POLYGONTYPE, SRID_UNKNOWN, true, false)));
    }
    let mut out: Vec<PtArray> = Vec::new();
    for (i, r) in rs.iter().enumerate() {
        let J::Arr(points) = r else {
            return lwerr("The 'coordinates' in GeoJSON ring are not an array");
        };
        if points.is_empty() {
            if i == 0 {
                break;
            }
            continue;
        }
        out.push(line_pa(points, hasz)?);
    }
    if out.is_empty() {
        return Ok(Some(Geom::empty(POLYGONTYPE, SRID_UNKNOWN, true, false)));
    }
    Ok(Some(mk(POLYGONTYPE, Body::Rings(out))))
}

/// `parse_geojson`; `Ok(None)` equivale a NULL sin error de C.
fn parse_geojson(g: Option<&J>, hasz: &mut bool) -> LwResult<Option<Geom>> {
    let Some(g0) = g else { return lwerr("invalid GeoJSON representation") };
    if matches!(g0, J::Null) {
        return lwerr("invalid GeoJSON representation");
    }
    let Some(t) = find(g, "type")? else { return lwerr("unknown GeoJSON type") };
    let name = get_string(t).unwrap_or_default().to_ascii_lowercase();
    match name.as_str() {
        "point" => {
            let c = coordinates(g)?;
            let _ = c;
            let mut pa = new_pa();
            coord(find(g, "coordinates")?, hasz, &mut pa)?;
            Ok(Some(mk(POINTTYPE, Body::Pts(pa))))
        }
        "linestring" => {
            let pts = coordinates(g)?;
            Ok(Some(mk(LINETYPE, Body::Pts(line_pa(pts, hasz)?))))
        }
        "polygon" => {
            coordinates(g)?;
            poly_rings(find(g, "coordinates")?, hasz)
        }
        "multipoint" => {
            let pts = coordinates(g)?;
            let mut subs = Vec::new();
            for c in pts {
                let mut pa = new_pa();
                coord(Some(c), hasz, &mut pa)?;
                subs.push(mk(POINTTYPE, Body::Pts(pa)));
            }
            Ok(Some(mk(MULTIPOINTTYPE, Body::Coll(subs))))
        }
        "multilinestring" => {
            let mls = coordinates(g)?;
            let mut subs = Vec::new();
            for l in mls {
                let J::Arr(pts) = l else { return Ok(None) };
                subs.push(mk(LINETYPE, Body::Pts(line_pa(pts, hasz)?)));
            }
            Ok(Some(mk(MULTILINETYPE, Body::Coll(subs))))
        }
        "multipolygon" => {
            let polys = coordinates(g)?;
            let mut subs = Vec::new();
            for r in polys {
                if let Some(p) = poly_rings(Some(r), hasz)? {
                    subs.push(p);
                }
            }
            Ok(Some(mk(MULTIPOLYGONTYPE, Body::Coll(subs))))
        }
        "geometrycollection" => {
            let Some(gs) = find(g, "geometries")? else {
                return lwerr("Unable to find 'geometries' in GeoJSON string");
            };
            let mut subs = Vec::new();
            if let J::Arr(a) = gs {
                for e in a {
                    match parse_geojson(Some(e), hasz)? {
                        Some(t) => subs.push(t),
                        None => return Ok(None),
                    }
                }
            }
            Ok(Some(mk(COLLECTIONTYPE, Body::Coll(subs))))
        }
        _ => lwerr("invalid GeoJson representation"),
    }
}

fn set_z_flags(g: &mut Geom) {
    // Con Z, todas las matrices ya son 3D; solo falta la bandera de las geometrías.
    g.z = true;
}

/// `lwgeom_from_geojson`: geometría (srid 0) y el nombre del CRS si lo hay.
pub fn geojson_in(input: &str) -> LwResult<(Geom, Option<String>)> {
    let mut t = Tok { s: input.as_bytes(), i: 0 };
    let parsed = t.value(0);
    let obj = match parsed {
        Ok(v) => v,
        Err((msg, off)) => return lwerr(format!("{} (at offset {})", msg, off)),
    };
    // `null` de primer nivel: json-c devuelve un objeto NULL.
    let root: Option<&J> = if matches!(obj, J::Null) { None } else { Some(&obj) };

    let mut srs: Option<String> = None;
    if let Some(crs) = find(root, "crs")? {
        if find(Some(crs), "type")?.is_some() {
            if let Some(props) = find(Some(crs), "properties")? {
                if let Some(name) = find(Some(props), "name")? {
                    srs = get_string(name);
                }
            }
        }
    }

    let mut hasz = false;
    let Some(mut g) = parse_geojson(root, &mut hasz)? else {
        return lwerr("lwgeom_from_geojson returned NULL");
    };
    if !hasz {
        g = crate::acc::force_dims(&g, false, false, 0.0, 0.0);
    } else {
        set_z_flags(&mut g);
    }
    Ok((g, srs))
}

// ---------------------------------------------------------------------------
// Funciones SQL
// ---------------------------------------------------------------------------

use datum::Datum;
use types_error::{PgError, PgResult};
use types_fmgr::{FunctionCallInfoBaseData as Fcinfo, PGFunction};

use crate::fcutil::gfn;
use crate::{arg_bytes, arg_geom, gser, lwe, ret_varlena};

fn pgerr<T>(msg: impl Into<String>) -> PgResult<T> {
    Err(Box::new(PgError::error(msg.into())))
}

/// Ejecuta una consulta de una columna y devuelve el primer valor como texto.
fn spi_first_text(fcinfo: &Fcinfo, query: &str) -> PgResult<Option<String>> {
    // SAFETY: el contexto de resultado vive durante la llamada.
    let mcx = unsafe { fcinfo.result_mcx_detached() };
    spi::SPI_connect()?;
    let ret = spi::SPI_execute(query, true, 1)?;
    let mut out = None;
    if ret >= 0 && spi::SPI_processed() > 0 {
        if let Some(h) = spi::SPI_tuptable() {
            out = spi::tuptable_with(h, |t| -> PgResult<Option<String>> {
                Ok(spi::SPI_getvalue(mcx, &t.vals[0], &t.tupdesc, 1)?
                    .map(|b| String::from_utf8_lossy(b).into_owned()))
            })?;
        }
    }
    spi::SPI_finish()?;
    Ok(out)
}

/// Nombre calificado de spatial_ref_sys (`postgis_spatial_ref_sys()`).
fn srs_table(fcinfo: &Fcinfo) -> PgResult<String> {
    let schema = spi_first_text(
        fcinfo,
        "SELECT n.nspname FROM pg_catalog.pg_class c JOIN pg_catalog.pg_namespace n ON n.oid = c.relnamespace \
         WHERE c.relname = 'spatial_ref_sys' AND c.relkind = 'r' ORDER BY (n.nspname = 'public') DESC LIMIT 1",
    )?;
    Ok(format!("{}.spatial_ref_sys", schema.unwrap_or_else(|| "public".into())))
}

/// `GetSRSCacheBySRID`.
pub(crate) fn srs_by_srid(fcinfo: &Fcinfo, srid: i32, short: bool) -> PgResult<Option<String>> {
    let t = srs_table(fcinfo)?;
    let q = if short {
        format!("SELECT auth_name||':'||auth_srid         FROM {} WHERE srid='{}'", t, srid)
    } else {
        format!("SELECT 'urn:ogc:def:crs:'||auth_name||'::'||auth_srid         FROM {} WHERE srid='{}'", t, srid)
    };
    spi_first_text(fcinfo, &q)
}

/// Como `spi_first_text` pero con un parámetro cstring `$1` (SPI_execute_with_args).
fn spi_first_text_arg(fcinfo: &Fcinfo, query: &str, arg: &str) -> PgResult<Option<String>> {
    // SAFETY: el contexto de resultado vive durante la llamada.
    let mcx = unsafe { fcinfo.result_mcx_detached() };
    let d = crate::ret_cstring(fcinfo, arg.as_bytes())?;
    spi::SPI_connect()?;
    let ret = spi::SPI_execute_extended(query, &[types_core::CSTRINGOID], &[d], &[false], true, false, None)?;
    let mut out = None;
    if ret >= 0 && spi::SPI_processed() > 0 {
        if let Some(h) = spi::SPI_tuptable() {
            out = spi::tuptable_with(h, |t| -> PgResult<Option<String>> {
                Ok(spi::SPI_getvalue(mcx, &t.vals[0], &t.tupdesc, 1)?
                    .map(|b| String::from_utf8_lossy(b).into_owned()))
            })?;
        }
    }
    spi::SPI_finish()?;
    Ok(out)
}

/// `GetSRIDCacheBySRS`; 0 si no hay coincidencia.
pub(crate) fn srid_by_srs(fcinfo: &Fcinfo, srs: &str) -> PgResult<i32> {
    let t = srs_table(fcinfo)?;
    let q1 = format!(
        "SELECT srid FROM {}, regexp_matches($1::text, E'([a-z]+):([0-9]+)', 'gi') AS re WHERE re[1] ILIKE auth_name AND int4(re[2]) = auth_srid",
        t
    );
    let mut r = spi_first_text_arg(fcinfo, &q1, srs)?;
    if r.is_none() {
        let q2 = format!(
            "SELECT srid FROM {}, regexp_matches($1::text, E'urn:ogc:def:crs:([a-z]+):.*:([0-9]+)', 'gi') AS re WHERE re[1] ILIKE auth_name AND int4(re[2]) = auth_srid",
            t
        );
        r = spi_first_text_arg(fcinfo, &q2, srs)?;
    }
    Ok(r.and_then(|s| s.trim().parse::<i32>().ok()).unwrap_or(0))
}

fn arg_text(fcinfo: &Fcinfo, i: usize) -> PgResult<String> {
    let b = arg_bytes(fcinfo, i)?;
    let end = b.iter().position(|&c| c == 0).unwrap_or(b.len());
    Ok(String::from_utf8_lossy(&b[..end]).into_owned())
}

fn as_geojson(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let precision = if fcinfo.nargs > 1 { fcinfo.arg_i32(1) } else { 15 };
    let (mut bbox, mut long_crs, mut short_crs, mut guess) = (false, false, false, false);
    if fcinfo.nargs > 2 {
        let opt = fcinfo.arg_i32(2);
        guess = opt & 8 != 0;
        short_crs = opt & 2 != 0;
        long_crs = opt & 4 != 0;
        bbox = opt & 1 != 0;
    } else {
        guess = true;
    }
    let s = feature_geometry(fcinfo, &b, precision, bbox, long_crs, short_crs, guess)?;
    ret_varlena(fcinfo, s.as_bytes())
}
gfn!(fc_as_geojson, as_geojson);

/// Cuerpo de `LWGEOM_asGeoJson` sobre la imagen ya leída.
pub(crate) fn feature_geometry(
    fcinfo: &Fcinfo,
    b: &[u8],
    precision: i32,
    bbox: bool,
    long_crs: bool,
    mut short_crs: bool,
    guess: bool,
) -> PgResult<String> {
    let srid = gser::get_srid_from_bytes(b);
    if guess && srid != 4326 && srid != SRID_UNKNOWN {
        short_crs = true;
    }
    let mut srs = None;
    if srid != SRID_UNKNOWN && (short_crs || long_crs) {
        srs = srs_by_srid(fcinfo, srid, !long_crs)?;
        if srs.is_none() {
            return pgerr(format!("SRID {} unknown in spatial_ref_sys table", srid));
        }
    }
    let g = gser::deserialize(b).map_err(lwe)?;
    geojson_out(&g, srs.as_deref(), precision, bbox).map_err(lwe)
}

fn geometry_to_json(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    let srs = if g.srid != SRID_UNKNOWN { srs_by_srid(fcinfo, g.srid, true)? } else { None };
    let s = geojson_out(&g, srs.as_deref(), 15, false).map_err(lwe)?;
    ret_varlena(fcinfo, s.as_bytes())
}
gfn!(fc_geometry_to_json, geometry_to_json);

fn geometry_to_jsonb(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    let srs = if g.srid != SRID_UNKNOWN { srs_by_srid(fcinfo, g.srid, true)? } else { None };
    let s = geojson_out(&g, srs.as_deref(), 15, false).map_err(lwe)?;
    let r = {
        let mcx = fcinfo.result_mcx();
        adt_jsonb::io::jsonb_in(mcx, s.as_bytes(), None)?.map(|v| {
            let d = Datum::from_usize(v.as_ptr() as usize);
            core::mem::forget(v);
            d
        })
    };
    match r {
        Some(d) => Ok(d),
        None => Ok(crate::ret_null(fcinfo)),
    }
}
gfn!(fc_geometry_to_jsonb, geometry_to_jsonb);

fn from_geojson(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let text = arg_text(fcinfo, 0)?;
    let (mut g, srs) = geojson_in(&text).map_err(lwe)?;
    let srid = match srs {
        Some(s) => srid_by_srs(fcinfo, &s)?,
        None => 4326,
    };
    g.srid = srid;
    crate::acc_fc::ret_ex(fcinfo, &g, true)
}
gfn!(fc_from_geojson, from_geojson);

fn libjson_version(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    ret_varlena(fcinfo, b"0.18")
}
gfn!(fc_libjson_version, libjson_version);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "LWGEOM_asGeoJson" => fc_as_geojson,
        "geom_from_geojson" => fc_from_geojson,
        "geometry_to_json" => fc_geometry_to_json,
        "geometry_to_jsonb" => fc_geometry_to_jsonb,
        "postgis_libjson_version" => fc_libjson_version,
        _ => return None,
    })
}
