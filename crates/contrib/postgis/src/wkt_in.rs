//! Analizador WKT/EWKT: equivalente al par lwin_wkt_lex.l + lwin_wkt_parse.y +
//! lwin_wkt.c de liblwgeom (lexer insensible a mayúsculas, gramática LALR
//! transcrita a descenso recursivo con las mismas acciones semánticas).

use crate::lw::*;
use crate::wkb::{is_closed_2d_pub, is_closed_z, CHECK_CLOSURE, CHECK_MINPOINTS, CHECK_ODD};

const E_MORE: &str = "geometry requires more points";
const E_ODD: &str = "geometry must have an odd number of points";
const E_UNCLOSED: &str = "geometry contains non-closed rings";
const E_MIXDIMS: &str = "can not mix dimensionality in a geometry";
const E_OTHER: &str = "parse error - invalid geometry";
const E_INCONT: &str = "incontinuous compound curve";
const E_TRI: &str = "triangle must have exactly 4 points";

/// Error del analizador: mensaje de `parser_error_messages` y `errlocation`.
#[derive(Debug, Clone)]
pub struct WktErr {
    pub msg: &'static str,
    pub loc: usize,
}

type R<T> = Result<T, WktErr>;

#[derive(Clone, Copy, Debug, PartialEq)]
enum Tok {
    Double(f64),
    Srid(i32),
    Collection,
    MSurface,
    MPolygon,
    MCurve,
    MLine,
    MPoint,
    CurvePoly,
    Polygon,
    Compound,
    Circ,
    Line,
    Polyh,
    Triangle,
    Tin,
    Point,
    Empty,
    Dim(bool, bool),
    Lp,
    Rp,
    Comma,
    Semi,
    Eof,
}

const KEYWORDS: &[(&str, Tok)] = &[
    ("GEOMETRYCOLLECTION", Tok::Collection),
    ("MULTISURFACE", Tok::MSurface),
    ("MULTIPOLYGON", Tok::MPolygon),
    ("MULTICURVE", Tok::MCurve),
    ("MULTILINESTRING", Tok::MLine),
    ("MULTIPOINT", Tok::MPoint),
    ("CURVEPOLYGON", Tok::CurvePoly),
    ("POLYGON", Tok::Polygon),
    ("COMPOUNDCURVE", Tok::Compound),
    ("CIRCULARSTRING", Tok::Circ),
    ("LINESTRING", Tok::Line),
    ("POLYHEDRALSURFACE", Tok::Polyh),
    ("TRIANGLE", Tok::Triangle),
    ("TIN", Tok::Tin),
    ("POINT", Tok::Point),
    ("EMPTY", Tok::Empty),
    ("ZM", Tok::Dim(true, true)),
    ("Z", Tok::Dim(true, false)),
    ("M", Tok::Dim(false, true)),
];

fn is_digits(b: &[u8]) -> bool {
    !b.is_empty() && b.iter().all(|c| c.is_ascii_digit())
}

/// `D* '.'? D+`
fn mantissa_b(m: &[u8]) -> bool {
    match m.iter().position(|&c| c == b'.') {
        None => is_digits(m),
        Some(p) => {
            (p == 0 || is_digits(&m[..p])) && is_digits(&m[p + 1..])
        }
    }
}

/// El regex numérico de lwin_wkt_lex.l (sin el signo).
fn matches_number(r: &[u8]) -> bool {
    if r.is_empty() {
        return false;
    }
    // Alternativa A: D+ '.'?
    let t = if r[r.len() - 1] == b'.' { &r[..r.len() - 1] } else { r };
    if is_digits(t) {
        return true;
    }
    // Alternativa B: (D* '.'? D+) ([eE][-+]?D+)?
    match r.iter().position(|&c| c == b'e' || c == b'E') {
        None => mantissa_b(r),
        Some(p) => {
            let mut e = &r[p + 1..];
            if !e.is_empty() && (e[0] == b'-' || e[0] == b'+') {
                e = &e[1..];
            }
            mantissa_b(&r[..p]) && is_digits(e)
        }
    }
}

fn is_ctx(c: Option<&u8>) -> bool {
    matches!(c, Some(b' ') | Some(b',') | Some(b')') | Some(b'\t') | Some(b'\n') | Some(b'\r'))
}

struct P<'a> {
    s: &'a [u8],
    pos: usize,
    /// `wkt_yylloc.last_column` (empieza en 1).
    col: usize,
    tok: Option<Tok>,
    check: u8,
    lex_err: Option<usize>,
    depth: u32,
}

const MAX_DEPTH: u32 = 1500;

impl<'a> P<'a> {
    fn lex(&mut self) -> Tok {
        loop {
            if self.pos >= self.s.len() {
                return Tok::Eof;
            }
            let s = self.s;
            let i = self.pos;
            let c = s[i];
            if matches!(c, b' ' | b'\t' | b'\n' | b'\r') {
                let mut j = i;
                while j < s.len() && matches!(s[j], b' ' | b'\t' | b'\n' | b'\r') {
                    j += 1;
                }
                self.col += j - i;
                self.pos = j;
                continue;
            }
            // Números (con contexto posterior obligatorio)
            if c == b'-' || c == b'.' || c.is_ascii_digit() {
                let j0 = if c == b'-' { i + 1 } else { i };
                let mut k = j0;
                while k < s.len() && matches!(s[k], b'0'..=b'9' | b'.' | b'e' | b'E' | b'+' | b'-') {
                    k += 1;
                }
                let mut len = k - j0;
                while len >= 1 {
                    if matches_number(&s[j0..j0 + len]) && is_ctx(s.get(j0 + len)) {
                        let txt = std::str::from_utf8(&s[i..j0 + len]).unwrap();
                        let v: f64 = txt.parse().unwrap_or(0.0);
                        self.col += j0 + len - i;
                        self.pos = j0 + len;
                        return Tok::Double(v);
                    }
                    len -= 1;
                }
            }
            // nan
            if s.len() >= i + 3 && s[i..i + 3].eq_ignore_ascii_case(b"nan") && is_ctx(s.get(i + 3)) {
                self.col += 3;
                self.pos = i + 3;
                return Tok::Double(f64::NAN);
            }
            // SRID=n
            if s.len() >= i + 5 && s[i..i + 5].eq_ignore_ascii_case(b"srid=") {
                let mut j = i + 5;
                let neg = j < s.len() && s[j] == b'-';
                if neg {
                    j += 1;
                }
                let ds = j;
                while j < s.len() && s[j].is_ascii_digit() {
                    j += 1;
                }
                if j > ds {
                    let mut v: i64 = 0;
                    for &d in &s[ds..j] {
                        v = v.saturating_mul(10).saturating_add((d - b'0') as i64);
                    }
                    if neg {
                        v = -v;
                    }
                    self.col += j - i;
                    self.pos = j;
                    return Tok::Srid(clamp_srid(v as i32));
                }
            }
            // palabras clave: la coincidencia más larga
            let mut best: Option<(usize, Tok)> = None;
            for (kw, t) in KEYWORDS {
                let n = kw.len();
                if s.len() >= i + n && s[i..i + n].eq_ignore_ascii_case(kw.as_bytes()) {
                    if best.map_or(true, |(bl, _)| n > bl) {
                        best = Some((n, *t));
                    }
                }
            }
            if let Some((n, t)) = best {
                self.col += n;
                self.pos = i + n;
                return t;
            }
            let t = match c {
                b'(' => Some(Tok::Lp),
                b')' => Some(Tok::Rp),
                b',' => Some(Tok::Comma),
                b';' => Some(Tok::Semi),
                _ => None,
            };
            if let Some(t) = t {
                self.col += 1;
                self.pos = i + 1;
                return t;
            }
            // carácter desconocido: se detiene el lexer
            self.col += 1;
            self.pos = s.len();
            if self.lex_err.is_none() {
                self.lex_err = Some(self.col);
            }
            return Tok::Eof;
        }
    }

    fn peek(&mut self) -> Tok {
        if self.tok.is_none() {
            let t = self.lex();
            self.tok = Some(t);
        }
        self.tok.unwrap()
    }

    fn next(&mut self) -> Tok {
        let t = self.peek();
        self.tok = None;
        t
    }

    fn syntax<T>(&mut self) -> R<T> {
        self.peek();
        let loc = self.lex_err.unwrap_or(self.col);
        Err(WktErr { msg: E_OTHER, loc })
    }

    fn sem<T>(&self, msg: &'static str) -> R<T> {
        Err(WktErr { msg, loc: self.col })
    }

    fn expect(&mut self, t: Tok) -> R<()> {
        if self.peek() == t {
            self.next();
            Ok(())
        } else {
            self.syntax()
        }
    }

    // ---- coordenadas ----

    fn coordinate(&mut self) -> R<Vec<f64>> {
        let mut v = Vec::with_capacity(4);
        for i in 0..4 {
            match self.peek() {
                Tok::Double(d) => {
                    self.next();
                    v.push(d);
                }
                _ => {
                    if i < 2 {
                        return self.syntax();
                    }
                    break;
                }
            }
        }
        // El analizador de C ya ha leído el token siguiente (lookahead) cuando
        // reduce la coordenada: un error léxico ahí gana a los errores
        // semánticos de dimensionalidad.
        if !matches!(self.peek(), Tok::Comma | Tok::Rp | Tok::Double(_)) {
            return self.syntax();
        }
        Ok(v)
    }

    fn ptarray_new(&self, c: Vec<f64>) -> PtArray {
        let n = c.len();
        PtArray { z: n > 2, m: n > 3, pts: c }
    }

    fn ptarray_add(&self, pa: &mut PtArray, c: Vec<f64>) -> R<()> {
        if c.len() != pa.ndims() {
            return self.sem(E_MIXDIMS);
        }
        pa.pts.extend_from_slice(&c);
        Ok(())
    }

    fn ptarray(&mut self) -> R<PtArray> {
        let c = self.coordinate()?;
        let mut pa = self.ptarray_new(c);
        while self.peek() == Tok::Comma {
            self.next();
            let c = self.coordinate()?;
            self.ptarray_add(&mut pa, c)?;
        }
        Ok(pa)
    }

    // ---- acciones semánticas (lwin_wkt.c) ----

    fn pa_dims(&self, pa: &mut PtArray, dim: (bool, bool)) -> R<()> {
        if dim == (false, false) {
            return Ok(());
        }
        let ndims = 2 + dim.0 as usize + dim.1 as usize;
        if pa.ndims() != ndims {
            return self.sem(E_MIXDIMS);
        }
        pa.z = dim.0;
        pa.m = dim.1;
        Ok(())
    }

    fn pts_geom(typ: u8, pa: PtArray) -> Geom {
        Geom { typ, srid: SRID_UNKNOWN, z: pa.z, m: pa.m, body: Body::Pts(pa) }
    }

    fn point_new(&self, pa: Option<PtArray>, dim: (bool, bool)) -> R<Geom> {
        let mut pa = match pa {
            None => return Ok(Geom::empty(POINTTYPE, SRID_UNKNOWN, dim.0, dim.1)),
            Some(p) => p,
        };
        self.pa_dims(&mut pa, dim)?;
        if pa.npoints() != 1 {
            return self.sem(E_MORE);
        }
        Ok(Self::pts_geom(POINTTYPE, pa))
    }

    fn line_new(&self, pa: Option<PtArray>, dim: (bool, bool)) -> R<Geom> {
        let mut pa = match pa {
            None => return Ok(Geom::empty(LINETYPE, SRID_UNKNOWN, dim.0, dim.1)),
            Some(p) => p,
        };
        self.pa_dims(&mut pa, dim)?;
        if self.check & CHECK_MINPOINTS != 0 && pa.npoints() < 2 {
            return self.sem(E_MORE);
        }
        Ok(Self::pts_geom(LINETYPE, pa))
    }

    fn circ_new(&self, pa: Option<PtArray>, dim: (bool, bool)) -> R<Geom> {
        let mut pa = match pa {
            None => return Ok(Geom::empty(CIRCSTRINGTYPE, SRID_UNKNOWN, dim.0, dim.1)),
            Some(p) => p,
        };
        self.pa_dims(&mut pa, dim)?;
        if self.check & CHECK_MINPOINTS != 0 && pa.npoints() < 3 {
            return self.sem(E_MORE);
        }
        if self.check & CHECK_ODD != 0 && pa.npoints() % 2 == 0 {
            return self.sem(E_ODD);
        }
        Ok(Self::pts_geom(CIRCSTRINGTYPE, pa))
    }

    fn triangle_new(&self, pa: Option<PtArray>, dim: (bool, bool)) -> R<Geom> {
        let mut pa = match pa {
            None => return Ok(Geom::empty(TRIANGLETYPE, SRID_UNKNOWN, dim.0, dim.1)),
            Some(p) => p,
        };
        self.pa_dims(&mut pa, dim)?;
        if pa.npoints() != 4 {
            return self.sem(E_TRI);
        }
        if !is_closed_z(&pa) {
            return self.sem(E_UNCLOSED);
        }
        Ok(Self::pts_geom(TRIANGLETYPE, pa))
    }

    fn polygon_add_ring(&self, poly: &mut Geom, pa: PtArray, dimcheck: char) -> R<()> {
        if poly.ndims() != pa.ndims() {
            return self.sem(E_MIXDIMS);
        }
        if self.check & CHECK_MINPOINTS != 0 && pa.npoints() < 4 {
            return self.sem(E_MORE);
        }
        if self.check & CHECK_CLOSURE != 0 {
            let closed = if dimcheck == 'Z' { is_closed_z(&pa) } else { is_closed_2d_pub(&pa) };
            if !closed {
                return self.sem(E_UNCLOSED);
            }
        }
        if let Body::Rings(r) = &mut poly.body {
            r.push(pa);
        }
        Ok(())
    }

    fn polygon_new(&self, pa: PtArray, dimcheck: char) -> R<Geom> {
        let mut poly = Geom::empty(POLYGONTYPE, SRID_UNKNOWN, pa.z, pa.m);
        self.polygon_add_ring(&mut poly, pa, dimcheck)?;
        Ok(poly)
    }

    fn finalize_generic(&self, g: &mut Geom, dim: (bool, bool)) -> R<()> {
        let flagdims = 2 + dim.0 as usize + dim.1 as usize;
        if flagdims > 2 {
            if flagdims != g.ndims() {
                return self.sem(E_MIXDIMS);
            }
            set_dims(g, dim.0, dim.1);
        }
        Ok(())
    }

    fn polygon_finalize(&self, poly: Option<Geom>, dim: (bool, bool)) -> R<Geom> {
        match poly {
            None => Ok(Geom::empty(POLYGONTYPE, SRID_UNKNOWN, dim.0, dim.1)),
            Some(mut p) => {
                self.finalize_generic(&mut p, dim)?;
                Ok(p)
            }
        }
    }

    fn curvepoly_add_ring(&self, poly: &mut Geom, ring: Geom) -> R<()> {
        if poly.ndims() != ring.ndims() {
            return self.sem(E_MIXDIMS);
        }
        if self.check & CHECK_MINPOINTS != 0 {
            let needed = if ring.typ == LINETYPE { 4 } else { 3 };
            if ring.count_vertices() < needed {
                return self.sem(E_MORE);
            }
        }
        if self.check & CHECK_CLOSURE != 0 {
            let closed = match (&ring.typ, &ring.body) {
                (&LINETYPE, Body::Pts(pa)) | (&CIRCSTRINGTYPE, Body::Pts(pa)) => {
                    if ring.z {
                        crate::wkb::is_closed_3d(pa)
                    } else {
                        is_closed_2d_pub(pa)
                    }
                }
                (&COMPOUNDTYPE, _) => compound_is_closed(&ring),
                _ => true,
            };
            if !closed {
                return self.sem(E_UNCLOSED);
            }
        }
        if !(ring.typ == LINETYPE || ring.typ == CIRCSTRINGTYPE || ring.typ == COMPOUNDTYPE) {
            return self.sem(E_OTHER);
        }
        if let Body::Coll(c) = &mut poly.body {
            c.push(ring);
        }
        Ok(())
    }

    fn curvepoly_new(&self, ring: Geom) -> R<Geom> {
        let mut poly = Geom::empty(CURVEPOLYTYPE, SRID_UNKNOWN, ring.z, ring.m);
        self.curvepoly_add_ring(&mut poly, ring)?;
        Ok(poly)
    }

    fn curvepoly_finalize(&self, poly: Option<Geom>, dim: (bool, bool)) -> R<Geom> {
        match poly {
            None => Ok(Geom::empty(CURVEPOLYTYPE, SRID_UNKNOWN, dim.0, dim.1)),
            Some(mut p) => {
                self.finalize_generic(&mut p, dim)?;
                Ok(p)
            }
        }
    }

    fn collection_new(g: Geom) -> Geom {
        Geom { typ: COLLECTIONTYPE, srid: SRID_UNKNOWN, z: g.z, m: g.m, body: Body::Coll(vec![g]) }
    }

    fn collection_add(col: &mut Geom, g: Geom) {
        if let Body::Coll(c) = &mut col.body {
            c.push(g);
        }
    }

    fn collection_finalize(&self, typ: u8, geom: Option<Geom>, dim: (bool, bool)) -> R<Geom> {
        let mut g = match geom {
            None => return Ok(Geom::empty(typ, SRID_UNKNOWN, dim.0, dim.1)),
            Some(g) => g,
        };
        let flagdims = 2 + dim.0 as usize + dim.1 as usize;
        if flagdims > 2 {
            if let Body::Coll(subs) = &g.body {
                for s in subs {
                    if flagdims != s.ndims() && !s.is_empty() {
                        return self.sem(E_MIXDIMS);
                    }
                    if typ == COLLECTIONTYPE && (dim.0 != s.z || dim.1 != s.m) && !s.is_empty() {
                        return self.sem(E_MIXDIMS);
                    }
                }
            }
            set_dims(&mut g, dim.0, dim.1);
        }
        g.typ = typ;
        Ok(g)
    }

    fn compound_add(&self, col: &mut Geom, g: Geom) -> R<()> {
        if col.ndims() != g.ndims() {
            return self.sem(E_MIXDIMS);
        }
        if g.is_empty() {
            return self.sem(E_INCONT);
        }
        if let Body::Coll(c) = &mut col.body {
            if let Some(prev) = c.last() {
                let (pp, gp) = match (&prev.body, &g.body) {
                    (Body::Pts(a), Body::Pts(b)) => (a, b),
                    _ => return self.sem(E_INCONT),
                };
                if pp.npoints() == 0 {
                    return self.sem(E_INCONT);
                }
                let last = pp.point(pp.npoints() - 1);
                let first = gp.point(0);
                if !((first[0] - last[0]).abs() <= 1e-12 && (first[1] - last[1]).abs() <= 1e-12) {
                    return self.sem(E_INCONT);
                }
            }
            c.push(g);
        }
        Ok(())
    }

    fn compound_new(&self, g: Geom) -> R<Geom> {
        if g.is_empty() {
            return self.sem(E_INCONT);
        }
        Ok(Self::collection_new(g))
    }

    // ---- gramática ----

    fn dim_opt(&mut self) -> (bool, bool) {
        if let Tok::Dim(z, m) = self.peek() {
            self.next();
            (z, m)
        } else {
            (false, false)
        }
    }

    fn point(&mut self) -> R<Geom> {
        self.next();
        let dim = self.dim_opt();
        match self.peek() {
            Tok::Empty => {
                self.next();
                self.point_new(None, dim)
            }
            Tok::Lp => {
                self.next();
                let pa = self.ptarray()?;
                self.expect(Tok::Rp)?;
                self.point_new(Some(pa), dim)
            }
            _ => self.syntax(),
        }
    }

    fn simple_line_like(&mut self, circ: bool) -> R<Geom> {
        self.next();
        let dim = self.dim_opt();
        let pa = match self.peek() {
            Tok::Empty => {
                self.next();
                None
            }
            Tok::Lp => {
                self.next();
                let pa = self.ptarray()?;
                self.expect(Tok::Rp)?;
                Some(pa)
            }
            _ => return self.syntax(),
        };
        if circ {
            self.circ_new(pa, dim)
        } else {
            self.line_new(pa, dim)
        }
    }

    /// linestring_untagged: '(' ptarray ')' | EMPTY
    fn line_untagged(&mut self) -> R<Geom> {
        match self.peek() {
            Tok::Empty => {
                self.next();
                self.line_new(None, (false, false))
            }
            Tok::Lp => {
                self.next();
                let pa = self.ptarray()?;
                self.expect(Tok::Rp)?;
                self.line_new(Some(pa), (false, false))
            }
            _ => self.syntax(),
        }
    }

    fn ring(&mut self) -> R<PtArray> {
        self.expect(Tok::Lp)?;
        let pa = self.ptarray()?;
        self.expect(Tok::Rp)?;
        Ok(pa)
    }

    fn ring_list(&mut self, dimcheck: char) -> R<Geom> {
        let pa = self.ring()?;
        let mut poly = self.polygon_new(pa, dimcheck)?;
        while self.peek() == Tok::Comma {
            self.next();
            let pa = self.ring()?;
            self.polygon_add_ring(&mut poly, pa, dimcheck)?;
        }
        Ok(poly)
    }

    fn polygon(&mut self) -> R<Geom> {
        self.next();
        let dim = self.dim_opt();
        match self.peek() {
            Tok::Empty => {
                self.next();
                self.polygon_finalize(None, dim)
            }
            Tok::Lp => {
                self.next();
                let poly = self.ring_list('2')?;
                self.expect(Tok::Rp)?;
                self.polygon_finalize(Some(poly), dim)
            }
            _ => self.syntax(),
        }
    }

    /// polygon_untagged: '(' ring_list ')' | EMPTY
    fn polygon_untagged(&mut self) -> R<Geom> {
        match self.peek() {
            Tok::Empty => {
                self.next();
                self.polygon_finalize(None, (false, false))
            }
            Tok::Lp => {
                self.next();
                let poly = self.ring_list('2')?;
                self.expect(Tok::Rp)?;
                Ok(poly)
            }
            _ => self.syntax(),
        }
    }

    fn patch(&mut self) -> R<Geom> {
        self.expect(Tok::Lp)?;
        let poly = self.ring_list('Z')?;
        self.expect(Tok::Rp)?;
        Ok(poly)
    }

    fn triangle_untagged(&mut self) -> R<Geom> {
        self.expect(Tok::Lp)?;
        self.expect(Tok::Lp)?;
        let pa = self.ptarray()?;
        self.expect(Tok::Rp)?;
        self.expect(Tok::Rp)?;
        self.triangle_new(Some(pa), (false, false))
    }

    fn triangle(&mut self) -> R<Geom> {
        self.next();
        let dim = self.dim_opt();
        match self.peek() {
            Tok::Empty => {
                self.next();
                self.triangle_new(None, dim)
            }
            Tok::Lp => {
                self.next();
                self.expect(Tok::Lp)?;
                let pa = self.ptarray()?;
                self.expect(Tok::Rp)?;
                self.expect(Tok::Rp)?;
                self.triangle_new(Some(pa), dim)
            }
            _ => self.syntax(),
        }
    }

    fn curvepolygon(&mut self) -> R<Geom> {
        self.next();
        let dim = self.dim_opt();
        match self.peek() {
            Tok::Empty => {
                self.next();
                self.curvepoly_finalize(None, dim)
            }
            Tok::Lp => {
                self.next();
                let ring = self.curvering()?;
                let mut poly = self.curvepoly_new(ring)?;
                while self.peek() == Tok::Comma {
                    self.next();
                    let ring = self.curvering()?;
                    self.curvepoly_add_ring(&mut poly, ring)?;
                }
                self.expect(Tok::Rp)?;
                self.curvepoly_finalize(Some(poly), dim)
            }
            _ => self.syntax(),
        }
    }

    fn curvering(&mut self) -> R<Geom> {
        match self.peek() {
            Tok::Lp | Tok::Empty => self.line_untagged(),
            Tok::Line => self.simple_line_like(false),
            Tok::Compound => self.compound(),
            Tok::Circ => self.simple_line_like(true),
            _ => self.syntax(),
        }
    }

    fn compound(&mut self) -> R<Geom> {
        self.next();
        let dim = self.dim_opt();
        match self.peek() {
            Tok::Empty => {
                self.next();
                Ok(Geom::empty(COMPOUNDTYPE, SRID_UNKNOWN, dim.0, dim.1))
            }
            Tok::Lp => {
                self.next();
                let first = self.compound_item()?;
                let mut col = self.compound_new(first)?;
                while self.peek() == Tok::Comma {
                    self.next();
                    let g = self.compound_item()?;
                    self.compound_add(&mut col, g)?;
                }
                self.expect(Tok::Rp)?;
                self.finalize_generic(&mut col, dim)?;
                col.typ = COMPOUNDTYPE;
                Ok(col)
            }
            _ => self.syntax(),
        }
    }

    fn compound_item(&mut self) -> R<Geom> {
        match self.peek() {
            Tok::Circ => self.simple_line_like(true),
            Tok::Line => self.simple_line_like(false),
            Tok::Lp | Tok::Empty => self.line_untagged(),
            _ => self.syntax(),
        }
    }

    /// Estructura común de las colecciones: TIPO [dim] ( EMPTY | '(' lista ')' ).
    fn collection_like(&mut self, typ: u8, item: fn(&mut P<'a>) -> R<Geom>) -> R<Geom> {
        self.next();
        let dim = self.dim_opt();
        match self.peek() {
            Tok::Empty => {
                self.next();
                self.collection_finalize(typ, None, dim)
            }
            Tok::Lp => {
                self.next();
                let first = item(self)?;
                let mut col = Self::collection_new(first);
                while self.peek() == Tok::Comma {
                    self.next();
                    let g = item(self)?;
                    Self::collection_add(&mut col, g);
                }
                self.expect(Tok::Rp)?;
                self.collection_finalize(typ, Some(col), dim)
            }
            _ => self.syntax(),
        }
    }

    fn point_untagged(&mut self) -> R<Geom> {
        match self.peek() {
            Tok::Double(_) => {
                let c = self.coordinate()?;
                let pa = self.ptarray_new(c);
                self.point_new(Some(pa), (false, false))
            }
            Tok::Lp => {
                self.next();
                let c = self.coordinate()?;
                self.expect(Tok::Rp)?;
                let pa = self.ptarray_new(c);
                self.point_new(Some(pa), (false, false))
            }
            Tok::Empty => {
                self.next();
                self.point_new(None, (false, false))
            }
            _ => self.syntax(),
        }
    }

    fn surface_item(&mut self) -> R<Geom> {
        match self.peek() {
            Tok::Polygon => self.polygon(),
            Tok::CurvePoly => self.curvepolygon(),
            Tok::Lp | Tok::Empty => self.polygon_untagged(),
            _ => self.syntax(),
        }
    }

    fn curve_item(&mut self) -> R<Geom> {
        match self.peek() {
            Tok::Circ => self.simple_line_like(true),
            Tok::Compound => self.compound(),
            Tok::Line => self.simple_line_like(false),
            Tok::Lp | Tok::Empty => self.line_untagged(),
            _ => self.syntax(),
        }
    }

    fn geometry_item(&mut self) -> R<Geom> {
        self.geometry_no_srid()
    }

    fn collection(&mut self) -> R<Geom> {
        self.depth += 1;
        if self.depth > MAX_DEPTH {
            // bison: "memory exhausted"
            return Err(WktErr { msg: E_OTHER, loc: self.col });
        }
        let r = self.collection_like(COLLECTIONTYPE, P::geometry_item);
        self.depth -= 1;
        r
    }

    fn geometry_no_srid(&mut self) -> R<Geom> {
        match self.peek() {
            Tok::Point => self.point(),
            Tok::Line => self.simple_line_like(false),
            Tok::Circ => self.simple_line_like(true),
            Tok::Compound => self.compound(),
            Tok::Polygon => self.polygon(),
            Tok::CurvePoly => self.curvepolygon(),
            Tok::MPoint => self.collection_like(MULTIPOINTTYPE, P::point_untagged),
            Tok::MLine => self.collection_like(MULTILINETYPE, P::line_untagged),
            Tok::MPolygon => self.collection_like(MULTIPOLYGONTYPE, P::polygon_untagged),
            Tok::MSurface => self.collection_like(MULTISURFACETYPE, P::surface_item),
            Tok::MCurve => self.collection_like(MULTICURVETYPE, P::curve_item),
            Tok::Tin => self.collection_like(TINTYPE, P::triangle_untagged),
            Tok::Polyh => self.collection_like(POLYHEDRALSURFACETYPE, P::patch),
            Tok::Triangle => self.triangle(),
            Tok::Collection => self.collection(),
            _ => self.syntax(),
        }
    }

    fn geometry(&mut self) -> R<Geom> {
        let mut srid = SRID_UNKNOWN;
        if let Tok::Srid(s) = self.peek() {
            self.next();
            srid = s;
            self.expect(Tok::Semi)?;
        }
        let mut g = self.geometry_no_srid()?;
        // La gramática acepta aquí la reducción de `geometry` antes de EOF.
        if self.peek() != Tok::Eof {
            return self.syntax();
        }
        if let Some(loc) = self.lex_err {
            return Err(WktErr { msg: E_OTHER, loc });
        }
        let s = if srid != SRID_UNKNOWN && srid <= SRID_MAXIMUM { srid } else { SRID_UNKNOWN };
        set_srid_rec(&mut g, s);
        Ok(g)
    }
}

fn set_srid_rec(g: &mut Geom, srid: i32) {
    g.srid = srid;
    if let Body::Coll(c) = &mut g.body {
        for s in c {
            set_srid_rec(s, srid);
        }
    }
}

fn set_dims(g: &mut Geom, z: bool, m: bool) {
    g.z = z;
    g.m = m;
    match &mut g.body {
        Body::Pts(p) => {
            p.z = z;
            p.m = m;
        }
        Body::Rings(r) => {
            for p in r {
                p.z = z;
                p.m = m;
            }
        }
        Body::Coll(c) => {
            for s in c {
                set_dims(s, z, m);
            }
        }
    }
}

fn compound_is_closed(g: &Geom) -> bool {
    let subs = match &g.body {
        Body::Coll(c) => c,
        _ => return false,
    };
    if g.is_empty() {
        return false;
    }
    let (first, last) = match (subs.first(), subs.last()) {
        (Some(a), Some(b)) => (a, b),
        _ => return false,
    };
    let (fa, la) = match (&first.body, &last.body) {
        (Body::Pts(a), Body::Pts(b)) => (a, b),
        _ => return false,
    };
    if fa.npoints() == 0 || la.npoints() == 0 {
        return false;
    }
    let p0 = fa.point(0);
    let p1 = la.point(la.npoints() - 1);
    if g.z {
        p0[0] == p1[0] && p0[1] == p1[1] && p0[2] == p1[2]
    } else {
        p0[0] == p1[0] && p0[1] == p1[1]
    }
}

/// `lwgeom_parse_wkt`. Los bytes llegan sin NUL.
pub fn parse(input: &[u8], check: u8) -> Result<Geom, WktErr> {
    let mut p = P { s: input, pos: 0, col: 1, tok: None, check, lex_err: None, depth: 0 };
    p.geometry()
}

/// Mensaje de sugerencia de `pg_parser_errhint` (None si no hay posición útil).
pub fn errhint(input: &[u8], loc: usize) -> String {
    if loc > 0 {
        let endpos = (loc - 1).min(input.len());
        let maxlength = 40usize;
        let out: Vec<u8> = if endpos < maxlength {
            let n = (endpos + 1).min(input.len());
            input[..n].to_vec()
        } else {
            let start = endpos + 1 - maxlength + 3;
            let mut v = b"...".to_vec();
            let end = (start + maxlength - 3).min(input.len());
            if start < end {
                v.extend_from_slice(&input[start..end]);
            }
            v
        };
        format!(
            "\"{}\" <-- parse error at position {} within geometry",
            String::from_utf8_lossy(&out),
            loc
        )
    } else {
        "You must specify a valid OGC WKT geometry type such as POINT, LINESTRING or POLYGON".to_string()
    }
}
