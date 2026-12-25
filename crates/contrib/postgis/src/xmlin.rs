//! Entrada GML y KML: port de `postgis/lwgeom_in_gml.c` y `lwgeom_in_kml.c`
//! sobre el mismo libxml2 que carga pgrust para el tipo `xml`
//! (`adt_xml::libxml`, `libxml2.so.2` del sistema).
//!
//! XML es entrada no confiable. Se analiza como en C (`xmlReadMemory` sin
//! `NOENT`, `DTDLOAD` ni `HUGE`: no se sustituyen entidades externas ni se
//! carga la DTD externa) y, además, con `XML_PARSE_NONET` y un cargador de
//! entidades externas que no carga nada (el mismo efecto que el de pgrust).
//! C recorre los `xlink:href` sin límite de profundidad ni de expansión; aquí
//! hay un tope de ambos y se atienden las cancelaciones.

use std::ffi::{c_char, c_int, c_void};
use std::sync::Once;

use adt_xml::libxml::{
    xml2, xmlDoc, xmlNode, xmlNodeHdr, XML_ELEMENT_NODE, XML_PARSE_NONET,
};
use datum::Datum;
use types_error::{PgError, PgResult};
use types_fmgr::{FunctionCallInfoBaseData as Fcinfo, PGFunction};

use crate::fcutil::gfn;
use crate::lw::*;
use crate::{acc, arg_bytes, lwe, ret_geom, wkb};

const XLINK_NS: &[u8] = b"http://www.w3.org/1999/xlink\0";
const GML_NS: &[u8] = b"http://www.opengis.net/gml\0";
const GML32_NS: &[u8] = b"http://www.opengis.net/gml/3.2\0";
const KML_NS: &[u8] = b"http://www.opengis.net/kml/2.2\0";

/// Anidamiento máximo (libxml2 ya limita el del documento a 256; solo un
/// ciclo de `xlink:href` puede superarlo, y C desborda la pila).
const MAX_DEPTH: u32 = 1024;
/// Puntos + geometrías que puede producir un documento expandiendo `xlink:href`.
const MAX_WORK: u64 = 8 << 20;

fn pgerr<T>(msg: impl Into<String>) -> PgResult<T> {
    Err(Box::new(PgError::error(msg.into())))
}

fn gml_err<T>() -> PgResult<T> {
    pgerr("invalid GML representation")
}

fn srs_err<T>() -> PgResult<T> {
    pgerr("unknown spatial reference system")
}

fn kml_err<T>() -> PgResult<T> {
    pgerr("invalid KML representation")
}

// ---------------------------------------------------------------------------
// libxml2: documento, nodos y atributos
// ---------------------------------------------------------------------------

/// Prefijo de `xmlNode` hasta `ns` (los campos que lee el C).
#[repr(C)]
struct XNode {
    h: xmlNodeHdr,
    ns: *const XNs,
}

#[repr(C)]
struct XNs {
    next: *const XNs,
    type_: c_int,
    href: *const u8,
    prefix: *const u8,
}

#[repr(C)]
struct XNodeSet {
    node_nr: c_int,
    node_max: c_int,
    node_tab: *const *mut xmlNode,
}

#[repr(C)]
struct XPathObject {
    type_: c_int,
    nodesetval: *const XNodeSet,
}

/// Nodo (no nulo) de un documento vivo. La vida la garantiza `Doc`: ningún
/// `Node` sale de la función que posee el documento.
#[derive(Clone, Copy)]
pub(crate) struct Node(*mut xmlNode);

impl Node {
    fn new(p: *mut xmlNode) -> Option<Node> {
        (!p.is_null()).then_some(Node(p))
    }

    fn raw(&self) -> &XNode {
        // SAFETY: nodo vivo de libxml2; solo se leen campos comunes a
        // elementos, texto, comentarios, PI, CDATA y referencias a entidad
        // (`ns` únicamente en elementos).
        unsafe { &*(self.0 as *const XNode) }
    }

    pub(crate) fn is_element(&self) -> bool {
        self.raw().h.type_ == XML_ELEMENT_NODE
    }

    pub(crate) fn name(&self) -> &[u8] {
        cbytes(self.raw().h.name).unwrap_or(b"")
    }

    fn doc(&self) -> *mut xmlDoc {
        self.raw().h.doc
    }

    pub(crate) fn children(&self) -> Option<Node> {
        Node::new(self.raw().h.children)
    }

    fn next(&self) -> Option<Node> {
        Node::new(self.raw().h.next)
    }

    fn parent(&self) -> Option<Node> {
        Node::new(self.raw().h.parent)
    }

    /// El nodo y sus hermanos siguientes.
    pub(crate) fn siblings(first: Option<Node>) -> impl Iterator<Item = Node> {
        std::iter::successors(first, |n| n.next())
    }

    /// Nombre local coincidente (`is_gml_element` / `is_kml_element`).
    fn is(&self, name: &str) -> bool {
        if !self.is_element() {
            return false;
        }
        let n = self.name();
        let n = match n.iter().position(|&c| c == b':') {
            Some(i) => &n[i + 1..],
            None => n,
        };
        n == name.as_bytes()
    }

    /// `is_gml_namespace` / `is_kml_namespace`.
    fn in_ns(&self, uris: &[&[u8]], strict: bool) -> bool {
        // SAFETY: documento y nodo vivos.
        let list = unsafe { (xml2().xmlGetNsList)(self.doc(), self.0) };
        if list.is_null() {
            return !strict;
        }
        let mut res = !strict;
        let mut i = 0;
        loop {
            // SAFETY: lista terminada en NULL.
            let p = unsafe { *list.add(i) } as *const XNs;
            if p.is_null() {
                break;
            }
            i += 1;
            // SAFETY: xmlNs vivo del documento.
            let p = unsafe { &*p };
            if p.href.is_null() || p.prefix.is_null() {
                continue;
            }
            let ns = self.raw().ns;
            if ns.is_null() {
                continue;
            }
            // SAFETY: ns del propio nodo.
            let prefix = unsafe { (*ns).prefix };
            if prefix.is_null() {
                continue;
            }
            if cbytes(prefix) == cbytes(p.prefix) {
                let href = cbytes(p.href).unwrap_or(b"");
                res = uris.iter().any(|u| &u[..u.len() - 1] == href);
                break;
            }
        }
        // SAFETY: la lista la asignó libxml2.
        unsafe { xml2().xmlFree(list as *mut c_void) };
        res
    }

    fn is_gml_ns(&self) -> bool {
        self.in_ns(&[GML_NS, GML32_NS], false)
    }

    /// Hijo elemento del namespace GML.
    fn is_gml_child(&self) -> bool {
        self.is_element() && self.is_gml_ns()
    }

    /// `xmlGetProp`: el atributo por nombre, en cualquier namespace.
    pub(crate) fn prop(&self, name: &str) -> Option<Vec<u8>> {
        let name = cstr(name.as_bytes());
        // SAFETY: nodo vivo y nombre terminado en NUL.
        take_string(unsafe { (xml2().xmlGetProp)(self.0, name.as_ptr()) })
    }

    pub(crate) fn content(&self) -> Vec<u8> {
        // SAFETY: nodo vivo; la cadena devuelta es nuestra.
        take_string(unsafe { (xml2().xmlNodeGetContent)(self.0) }).unwrap_or_default()
    }

    fn ns_prop(&self, name: &str, ns: &[u8]) -> Option<Vec<u8>> {
        let name = cstr(name.as_bytes());
        // SAFETY: cadenas terminadas en NUL.
        take_string(unsafe { (xml2().xmlGetNsProp)(self.0, name.as_ptr(), ns.as_ptr()) })
    }

    /// `gmlGetProp`.
    fn gml_prop(&self, name: &str) -> Option<Vec<u8>> {
        let cname = cstr(name.as_bytes());
        if !self.in_ns(&[GML_NS, GML32_NS], true) {
            // SAFETY: cadena terminada en NUL.
            return take_string(unsafe { (xml2().xmlGetProp)(self.0, cname.as_ptr()) });
        }
        self.ns_prop(name, GML_NS).or_else(|| self.ns_prop(name, GML32_NS)).or_else(|| {
            // SAFETY: cadena terminada en NUL.
            take_string(unsafe { (xml2().xmlGetNoNsProp)(self.0, cname.as_ptr()) })
        })
    }
}

fn cstr(b: &[u8]) -> Vec<u8> {
    let mut v = b.to_vec();
    v.push(0);
    v
}

fn cbytes<'a>(p: *const u8) -> Option<&'a [u8]> {
    if p.is_null() {
        return None;
    }
    // SAFETY: cadena de libxml2 terminada en NUL.
    Some(unsafe { std::ffi::CStr::from_ptr(p as *const c_char).to_bytes() })
}

/// Copia y libera un `xmlChar *` devuelto por libxml2.
fn take_string(p: *mut u8) -> Option<Vec<u8>> {
    let v = cbytes(p)?.to_vec();
    // SAFETY: asignado por libxml2.
    unsafe { xml2().xmlFree(p as *mut c_void) };
    Some(v)
}

pub(crate) struct Doc(*mut xmlDoc);

impl Drop for Doc {
    fn drop(&mut self) {
        // SAFETY: documento propio.
        unsafe { (xml2().xmlFreeDoc)(self.0) };
    }
}

unsafe extern "C" fn no_entity_loader(_url: *const c_char, _id: *const c_char, _ctxt: *mut c_void) -> *mut c_void {
    std::ptr::null_mut()
}

pub(crate) fn parse_document(xml: &[u8]) -> Option<(Doc, Node)> {
    static INIT: Once = Once::new();
    let x = xml2();
    // `xmlCleanupParser` de C no se llama: el estado es de todo el proceso y
    // aquí los backends son hilos.
    // SAFETY: inicialización global idempotente.
    INIT.call_once(|| unsafe { (x.xmlInitParser)() });
    // SAFETY: ajuste global; el cargador no usa estado.
    unsafe { (x.xmlSetExternalEntityLoader)(Some(no_entity_loader)) };
    let len = c_int::try_from(xml.len()).ok()?;
    let buf = cstr(xml);
    // SAFETY: búfer de `len` bytes válido durante la llamada.
    let doc = unsafe {
        (x.xmlReadMemory)(buf.as_ptr() as *const c_char, len, std::ptr::null(), std::ptr::null(), XML_PARSE_NONET)
    };
    if doc.is_null() {
        return None;
    }
    let doc = Doc(doc);
    // SAFETY: documento vivo.
    let root = Node::new(unsafe { (x.xmlDocGetRootElement)(doc.0) })?;
    Some((doc, root))
}

/// `ptarray_construct_empty(1, 0, 1)` + puntos: siempre X, Y, Z.
type Pts = Vec<f64>;

fn npoints(pa: &Pts) -> usize {
    pa.len() / 3
}

fn pt_array(pa: Pts) -> PtArray {
    PtArray { z: true, m: false, pts: pa }
}

/// `isspace` del locale C.
fn isspace(c: u8) -> bool {
    matches!(c, b' ' | b'\t' | b'\n' | 0x0b | 0x0c | b'\r')
}

// ---------------------------------------------------------------------------
// GML
// ---------------------------------------------------------------------------

struct Srs {
    srid: i32,
    reverse_axis: bool,
}

struct Gml<'a> {
    fcinfo: &'a Fcinfo,
    hasz: bool,
    root_srid: i32,
    depth: u32,
    work: u64,
}

/// `parse_gml_double`.
fn gml_double(d: &[u8], space_before: bool, space_after: bool) -> PgResult<f64> {
    #[derive(PartialEq, Clone, Copy)]
    enum S {
        Init,
        NeedDig,
        Dig,
        NeedDigDec,
        DigDec,
        Exp,
        NeedDigExp,
        DigExp,
        End,
    }
    let mut d = d;
    if space_before {
        while d.first().is_some_and(|&c| isspace(c)) {
            d = &d[1..];
        }
    }
    let mut st = S::Init;
    let mut end = d.len();
    for (i, &c) in d.iter().enumerate() {
        if c.is_ascii_digit() {
            st = match st {
                S::Init | S::NeedDig => S::Dig,
                S::NeedDigDec => S::DigDec,
                S::NeedDigExp | S::Exp => S::DigExp,
                S::Dig | S::DigDec | S::DigExp => st,
                _ => return gml_err(),
            };
        } else if c == b'.' {
            if st != S::Dig {
                return gml_err();
            }
            st = S::NeedDigDec;
        } else if c == b'-' || c == b'+' {
            st = match st {
                S::Init => S::NeedDig,
                S::Exp => S::NeedDigExp,
                _ => return gml_err(),
            };
        } else if c == b'e' || c == b'E' {
            if st != S::Dig && st != S::DigDec {
                return gml_err();
            }
            st = S::Exp;
        } else if isspace(c) {
            if !space_after {
                return gml_err();
            }
            st = match st {
                S::Dig | S::DigDec | S::DigExp | S::NeedDigDec => {
                    end = i;
                    S::End
                }
                S::End => S::End,
                _ => return gml_err(),
            };
        } else {
            return gml_err();
        }
    }
    if !matches!(st, S::Dig | S::NeedDigDec | S::DigDec | S::DigExp | S::End) {
        return gml_err();
    }
    // La máquina de estados garantiza un número decimal que Rust acepta.
    let mut t = &d[..end];
    while t.first().is_some_and(|&c| isspace(c)) {
        t = &t[1..];
    }
    match std::str::from_utf8(t).ok().and_then(|s| s.parse::<f64>().ok()) {
        Some(v) => Ok(v),
        None => gml_err(),
    }
}

/// Atributo de un solo byte no numérico (`ts`, `cs`, `decimal`).
fn separator(x: Node, name: &str, default: u8) -> PgResult<u8> {
    match x.gml_prop(name) {
        None => Ok(default),
        Some(v) => {
            if v.len() > 1 || v.first().is_some_and(u8::is_ascii_digit) {
                return gml_err();
            }
            Ok(v.first().copied().unwrap_or(0))
        }
    }
}

impl Gml<'_> {
    /// Cuenta trabajo y atiende cancelaciones.
    fn charge(&mut self, n: usize) -> PgResult<()> {
        postgres_seams::check_for_interrupts::call()?;
        self.work += n as u64 + 1;
        if self.work > MAX_WORK {
            return gml_err();
        }
        Ok(())
    }

    fn enter(&mut self) -> PgResult<()> {
        self.depth += 1;
        if self.depth > MAX_DEPTH {
            return gml_err();
        }
        self.charge(0)
    }

    fn is_xlink(node: Node) -> bool {
        node.ns_prop("type", XLINK_NS).is_some_and(|v| v == b"simple")
            && node.ns_prop("href", XLINK_NS).is_some_and(|v| v.first() == Some(&b'#'))
    }

    /// `get_xlink_node`.
    fn xlink_target(&mut self, x: Node) -> PgResult<Option<Node>> {
        let x2 = xml2();
        let href = x.ns_prop("href", XLINK_NS).unwrap_or_default();
        let p: &[u8] = href.get(1..).unwrap_or(b"");
        let mut id: Vec<u8> = Vec::new();
        let ns = x.raw().ns;
        if !ns.is_null() {
            // SAFETY: ns del nodo; con prefijo NULL, el `%s` de glibc escribe "(null)".
            let prefix = cbytes(unsafe { (*ns).prefix }).unwrap_or(b"(null)");
            for part in [b"//" as &[u8], prefix, b":", x.name(), b"[@", prefix, b":id='", p, b"']"] {
                id.extend_from_slice(part);
            }
        } else {
            for part in [b"//" as &[u8], x.name(), b"[@id='", p, b"']"] {
                id.extend_from_slice(part);
            }
        }
        id.push(0);
        self.charge(id.len())?;

        // SAFETY: documento vivo.
        let ctx = unsafe { (x2.xmlXPathNewContext)(x.doc()) };
        if ctx.is_null() {
            return Ok(None);
        }
        // SAFETY: lista (posiblemente nula) terminada en NULL.
        let list = unsafe { (x2.xmlGetNsList)(x.doc(), x.0) };
        if !list.is_null() {
            let mut i = 0;
            loop {
                // SAFETY: dentro de la lista.
                let n = unsafe { *list.add(i) } as *const XNs;
                if n.is_null() {
                    break;
                }
                // SAFETY: xmlNs vivo.
                unsafe { (x2.xmlXPathRegisterNs)(ctx, (*n).prefix, (*n).href) };
                i += 1;
            }
            // SAFETY: asignada por libxml2.
            unsafe { x2.xmlFree(list as *mut c_void) };
        }
        // SAFETY: expresión terminada en NUL y contexto propio.
        let obj = unsafe { (x2.xmlXPathEvalExpression)(id.as_ptr(), ctx) };
        let mut found = None;
        if !obj.is_null() {
            // SAFETY: resultado vivo hasta xmlXPathFreeObject.
            unsafe {
                let set = (*(obj as *const XPathObject)).nodesetval;
                if !set.is_null() && (*set).node_nr == 1 {
                    found = Node::new(*(*set).node_tab);
                }
                (x2.xmlXPathFreeObject)(obj);
            }
        }
        // SAFETY: contexto propio.
        unsafe { (x2.xmlXPathFreeContext)(ctx) };
        let Some(target) = found else { return Ok(None) };

        // Protección contra referencias circulares a un ancestro.
        for node in std::iter::successors(Some(x), |n| n.parent()) {
            if !node.is_element() {
                continue;
            }
            if node.gml_prop("id").is_some_and(|v| v == p) {
                return gml_err();
            }
        }
        Ok(Some(target))
    }

    fn follow(&mut self, x: Node) -> PgResult<Node> {
        if !Self::is_xlink(x) {
            return Ok(x);
        }
        match self.xlink_target(x)? {
            Some(n) => Ok(n),
            None => gml_err(),
        }
    }

    /// `gml_is_srs_axis_order_gis_friendly`: `None` si no está en la tabla.
    fn axis_friendly(&self, srid: i32) -> PgResult<Option<bool>> {
        // SAFETY: el contexto de resultado vive durante la llamada.
        let mcx = unsafe { self.fcinfo.result_mcx_detached() };
        let query = format!("SELECT srtext                         FROM spatial_ref_sys WHERE srid='{srid}'");
        spi::SPI_connect()?;
        spi::SPI_execute(&query, false, 1)?;
        let mut row: Option<Vec<u8>> = None;
        if spi::SPI_processed() > 0 {
            if let Some(h) = spi::SPI_tuptable() {
                row = spi::tuptable_with(h, |t| -> PgResult<Option<Vec<u8>>> {
                    Ok(Some(
                        spi::SPI_getvalue(mcx, &t.vals[0], &t.tupdesc, 1)?.map(|b| b.to_vec()).unwrap_or_default(),
                    ))
                })?;
            }
        }
        spi::SPI_finish()?;
        let Some(srtext) = row else { return Ok(None) };
        if srtext.is_empty() {
            return Ok(Some(true));
        }
        let mut s = String::from_utf8_lossy(&srtext).into_owned();
        if let Some(i) = s.find(",VERT_CS[") {
            s.truncate(i);
        }
        let unfriendly = (!s.contains("AXIS[") && !s.contains("GEOCCS["))
            || s.contains("AXIS[\"Latitude\",NORTH],AXIS[\"Longitude\",EAST]")
            || s.contains("AXIS[\"Northing\",NORTH],AXIS[\"Easting\",EAST]")
            || s.contains("AXIS[\"geodetic latitude (Lat)\",north,ORDER[1]");
        Ok(Some(!unfriendly))
    }

    /// `parse_gml_srs`: el `srsName` del nodo o del ancestro más cercano.
    fn srs(&mut self, xnode: Node) -> PgResult<Srs> {
        let mut node = xnode;
        let name = loop {
            if let Some(v) = node.gml_prop("srsName") {
                break v;
            }
            match node.parent() {
                Some(p) => node = p,
                None => return Ok(Srs { srid: SRID_UNKNOWN, reverse_axis: false }),
            }
        };
        let (sep, honours) = if name.starts_with(b"EPSG:") {
            (b':', false)
        } else if name.starts_with(b"urn:ogc:def:crs:EPSG:")
            || name.starts_with(b"urn:x-ogc:def:crs:EPSG:")
            || name.starts_with(b"urn:EPSG:geographicCRS:")
        {
            (b':', true)
        } else if name.starts_with(b"http://www.opengis.net/gml/srs/epsg.xml#") {
            (b'#', false)
        } else {
            return srs_err();
        };
        let mut i = name.len() - 1;
        while name[i] != sep {
            if !name[i].is_ascii_digit() {
                return srs_err();
            }
            i -= 1;
        }
        let digits = cstr(&name[i + 1..]);
        // SAFETY: cadena terminada en NUL.
        let srid = unsafe { libc::atoi(digits.as_ptr() as *const c_char) };
        let friendly = self.axis_friendly(srid)?;
        match friendly {
            Some(f) if srid != SRID_UNKNOWN => Ok(Srs { srid, reverse_axis: !f && honours }),
            _ => srs_err(),
        }
    }

    /// `gml_reproject_pa`.
    fn reproject(&self, pa: &mut Pts, from: i32, to: i32) -> PgResult<()> {
        if from == SRID_UNKNOWN {
            return Ok(());
        }
        if to == SRID_UNKNOWN {
            return gml_err();
        }
        reproject_points(pa, from, to)
    }

    fn flip(pa: &mut Pts) {
        for p in pa.chunks_exact_mut(3) {
            p.swap(0, 1);
        }
    }

    fn closed(&self, pa: &Pts) -> bool {
        let a = pt_array(pa.clone());
        if self.hasz {
            wkb::is_closed_3d(&a)
        } else {
            wkb::is_closed_2d_pub(&a)
        }
    }

    /// `parse_gml_coordinates`.
    fn coordinates(&mut self, x: Node) -> PgResult<Pts> {
        let mut buf = x.content();
        let ts = separator(x, "ts", b' ')?;
        let cs = separator(x, "cs", b',')?;
        let dec = separator(x, "decimal", b'.')?;
        if cs == ts || cs == dec || ts == dec {
            return gml_err();
        }
        let mut pa = Pts::new();
        let mut pt = [0.0f64; 3];
        let len = buf.len();
        let mut i = 0;
        while i < len && isspace(buf[i]) {
            i += 1;
        }
        let mut q = i;
        let mut dims = 0u64;
        let mut digit = false;
        // Fin de la cadena C que empieza en `q` (los separadores ya son NUL).
        let token = |buf: &[u8], q: usize| -> usize {
            buf[q..].iter().position(|&c| c == 0).map_or(buf.len(), |n| q + n)
        };
        while i < len {
            let c = buf[i];
            if c.is_ascii_digit() {
                digit = true;
            }
            if c == cs {
                buf[i] = 0;
                dims += 1;
                if i + 1 == len {
                    return gml_err();
                }
                if dims == 1 {
                    pt[0] = gml_double(&buf[q..token(&buf, q)], false, true)?;
                } else if dims == 2 {
                    pt[1] = gml_double(&buf[q..token(&buf, q)], false, true)?;
                }
                q = i + 1;
            } else if digit && (c == ts || i + 1 == len) {
                if c == ts {
                    buf[i] = 0;
                }
                dims += 1;
                if !(2..=3).contains(&dims) {
                    return gml_err();
                }
                if dims == 3 {
                    pt[2] = gml_double(&buf[q..token(&buf, q)], false, true)?;
                } else {
                    pt[1] = gml_double(&buf[q..token(&buf, q)], false, true)?;
                    self.hasz = false;
                }
                pa.extend_from_slice(&pt);
                self.charge(0)?;
                digit = false;
                q = i + 1;
                dims = 0;
            } else if c == dec && dec != b'.' {
                buf[i] = b'.';
            }
            i += 1;
        }
        Ok(pa)
    }

    /// `parse_gml_coord`.
    fn coord(&mut self, x: Node) -> PgResult<Pts> {
        let mut p = [0.0f64; 3];
        let mut seen = [false; 3];
        for xyz in Node::siblings(x.children()) {
            if !xyz.is_element() || !xyz.is_gml_ns() {
                continue;
            }
            for (i, name) in ["X", "Y", "Z"].iter().enumerate() {
                if xyz.is(name) {
                    if seen[i] {
                        return gml_err();
                    }
                    p[i] = gml_double(&xyz.content(), true, true)?;
                    seen[i] = true;
                    break;
                }
            }
        }
        if !seen[0] || !seen[1] {
            return gml_err();
        }
        if !seen[2] {
            self.hasz = false;
        }
        Ok(p.to_vec())
    }

    /// `srsDimension` (o `dimension`); 2 por defecto.
    fn dimension(&mut self, x: Node) -> PgResult<u64> {
        let dim = match x.gml_prop("srsDimension").or_else(|| x.gml_prop("dimension")) {
            None => 2,
            Some(v) => {
                let v = cstr(&v);
                // SAFETY: cadena terminada en NUL.
                let d = unsafe { libc::atoi(v.as_ptr() as *const c_char) };
                if !(2..=3).contains(&d) {
                    return gml_err();
                }
                d as u64
            }
        };
        if dim == 2 {
            self.hasz = false;
        }
        Ok(dim)
    }

    /// Números separados por un espacio de `gml:pos` / `gml:posList`.
    /// `emit(n, valor)` recibe el ordinal (desde 1) y dice si se reinicia.
    fn numbers(buf: &[u8], mut emit: impl FnMut(&mut u64, f64, bool) -> PgResult<()>) -> PgResult<u64> {
        let len = buf.len();
        let mut i = 0;
        while i < len && isspace(buf[i]) {
            i += 1;
        }
        let mut p = i;
        let mut dim = 0u64;
        let mut digit = false;
        while i < len {
            let c = buf[i];
            if c.is_ascii_digit() {
                digit = true;
            }
            if digit && (c == b' ' || i + 1 == len) {
                let end = if c == b' ' { i } else { i + 1 };
                dim += 1;
                let v = if dim <= 3 { gml_double(&buf[p..end], true, true)? } else { 0.0 };
                emit(&mut dim, v, i + 1 == len)?;
                p = i + 1;
                digit = false;
            }
            i += 1;
        }
        Ok(dim)
    }

    /// `parse_gml_pos`.
    fn pos(&mut self, x: Node) -> PgResult<Pts> {
        let dim = self.dimension(x)?;
        let text = x.content();
        let mut pt = [0.0f64; 3];
        let n = Self::numbers(&text, |d, v, _| {
            if *d <= 3 {
                pt[*d as usize - 1] = v;
            }
            Ok(())
        })?;
        if n == 2 {
            self.hasz = false;
        }
        if !(2..=3).contains(&n) || n != dim {
            return gml_err();
        }
        Ok(pt.to_vec())
    }

    /// `parse_gml_poslist`.
    fn pos_list(&mut self, x: Node) -> PgResult<Pts> {
        let dim = self.dimension(x)?;
        let text = x.content();
        let mut pa = Pts::new();
        let mut pt = [0.0f64; 3];
        Self::numbers(&text, |d, v, last| {
            pt[*d as usize - 1] = v;
            if *d == dim {
                pa.extend_from_slice(&pt);
                pt = [0.0; 3];
                *d = 0;
            } else if last {
                return gml_err();
            }
            Ok(())
        })?;
        self.charge(npoints(&pa))?;
        Ok(pa)
    }

    /// `parse_gml_data`: los puntos de `first` y sus hermanos.
    fn data(&mut self, first: Option<Node>) -> PgResult<Pts> {
        self.enter()?;
        let mut pa: Option<Pts> = None;
        let merge = |pa: &mut Option<Pts>, t: Pts| match pa {
            Some(p) => p.extend_from_slice(&t),
            None => *pa = Some(t),
        };
        for xa in Node::siblings(first) {
            if !xa.is_element() || !xa.is_gml_ns() {
                continue;
            }
            if xa.is("pos") {
                let t = self.pos(xa)?;
                merge(&mut pa, t);
            } else if xa.is("posList") {
                let t = self.pos_list(xa)?;
                merge(&mut pa, t);
            } else if xa.is("coordinates") {
                let t = self.coordinates(xa)?;
                merge(&mut pa, t);
            } else if xa.is("coord") {
                let t = self.coord(xa)?;
                merge(&mut pa, t);
            } else if xa.is("pointRep") || xa.is("pointProperty") {
                let Some(xb) = Node::siblings(xa.children()).find(|b| b.is_gml_child() && b.is("Point")) else {
                    return gml_err();
                };
                let xb = self.follow(xb)?;
                if xb.children().is_none() {
                    return gml_err();
                }
                let mut t = self.data(xb.children())?;
                if npoints(&t) != 1 {
                    return gml_err();
                }
                let srs = self.srs(xb)?;
                if srs.reverse_axis {
                    Self::flip(&mut t);
                }
                if self.root_srid == SRID_UNKNOWN {
                    self.root_srid = srs.srid;
                } else if srs.srid != self.root_srid {
                    self.reproject(&mut t, srs.srid, self.root_srid)?;
                }
                merge(&mut pa, t);
            }
        }
        self.depth -= 1;
        match pa {
            Some(p) => {
                self.charge(npoints(&p))?;
                Ok(p)
            }
            None => gml_err(),
        }
    }

    fn line_geom(&self, srid: i32, pa: Pts) -> Geom {
        Geom { typ: LINETYPE, srid, z: true, m: false, body: Body::Pts(pt_array(pa)) }
    }

    fn poly_geom(&self, srid: i32, rings: Vec<Pts>) -> Geom {
        Geom { typ: POLYGONTYPE, srid, z: true, m: false, body: Body::Rings(rings.into_iter().map(pt_array).collect()) }
    }

    /// `parse_gml_point` y `parse_gml_line`.
    fn point_or_line(&mut self, x: Node, typ: u8) -> PgResult<Geom> {
        let x = self.follow(x)?;
        if x.children().is_none() {
            return Ok(Geom::empty(typ, self.root_srid, false, false));
        }
        let mut pa = self.data(x.children())?;
        let n = npoints(&pa);
        if (typ == POINTTYPE && n != 1) || (typ == LINETYPE && n < 2) {
            return gml_err();
        }
        let srs = self.srs(x)?;
        if srs.reverse_axis {
            Self::flip(&mut pa);
        }
        let srid = if self.root_srid == 0 {
            self.root_srid = srs.srid;
            self.root_srid
        } else {
            if srs.srid != self.root_srid {
                self.reproject(&mut pa, srs.srid, self.root_srid)?;
            }
            SRID_UNKNOWN
        };
        Ok(Geom { typ, srid, z: true, m: false, body: Body::Pts(pt_array(pa)) })
    }

    /// `parse_gml_curve`.
    fn curve(&mut self, x: Node) -> PgResult<Geom> {
        let x = self.follow(x)?;
        let Some(segments) = Node::siblings(x.children()).find(|a| a.is_gml_child() && a.is("segments")) else {
            return gml_err();
        };
        let mut parts: Vec<Pts> = Vec::new();
        for xa in Node::siblings(segments.children()) {
            if !xa.is_gml_child() || !xa.is("LineStringSegment") {
                continue;
            }
            if xa.gml_prop("interpolation").is_some_and(|v| v != b"linear") {
                return gml_err();
            }
            let pa = self.data(xa.children())?;
            if npoints(&pa) < 2 {
                return gml_err();
            }
            parts.push(pa);
        }
        let mut it = parts.into_iter();
        let Some(mut pa) = it.next() else { return gml_err() };
        let cmp = if self.hasz { 3 } else { 2 };
        for next in it {
            let last = &pa[pa.len() - 3..][..cmp];
            if last.iter().zip(&next[..cmp]).any(|(a, b)| a.to_bits() != b.to_bits()) {
                return gml_err();
            }
            pa.extend_from_slice(&next[3..]);
        }
        let srs = self.srs(x)?;
        if srs.reverse_axis {
            Self::flip(&mut pa);
        }
        if srs.srid != self.root_srid && self.root_srid != SRID_UNKNOWN {
            self.reproject(&mut pa, srs.srid, self.root_srid)?;
        }
        Ok(self.line_geom(self.root_srid, pa))
    }

    /// Anillo de al menos 4 puntos y cerrado.
    fn ring(&mut self, x: Node) -> PgResult<Pts> {
        let pa = self.data(x.children())?;
        if npoints(&pa) < 4 || !self.closed(&pa) {
            return gml_err();
        }
        Ok(pa)
    }

    /// `parse_gml_linearring`.
    fn linear_ring(&mut self, x: Node) -> PgResult<Geom> {
        let x = self.follow(x)?;
        let srs = self.srs(x)?;
        let mut pa = self.ring(x)?;
        if srs.reverse_axis {
            Self::flip(&mut pa);
        }
        if srs.srid != self.root_srid && self.root_srid != SRID_UNKNOWN {
            self.reproject(&mut pa, srs.srid, self.root_srid)?;
        }
        Ok(self.poly_geom(self.root_srid, vec![pa]))
    }

    /// Exterior e interiores de `Polygon` o `PolygonPatch`.
    fn rings(&mut self, x: Node, srs: &Srs, patch: bool) -> PgResult<Geom> {
        let (outer, inner): (&[&str], &[&str]) = if patch {
            (&["exterior"], &["interior"])
        } else {
            (&["outerBoundaryIs", "exterior"], &["innerBoundaryIs", "interior"])
        };
        let mut rings: Vec<Pts> = Vec::new();
        for (pass, names) in [outer, inner].into_iter().enumerate() {
            for xa in Node::siblings(x.children()) {
                // En `PolygonPatch` C no descarta aquí los nodos que no son elementos.
                if ((!patch || pass == 1) && !xa.is_element()) || !xa.is_gml_ns() {
                    continue;
                }
                if !names.iter().any(|n| xa.is(n)) {
                    continue;
                }
                for xb in Node::siblings(xa.children()) {
                    // Los interiores de `PolygonPatch` no miran el namespace.
                    if !xb.is_element() || (!(patch && pass == 1) && !xb.is_gml_ns()) || !xb.is("LinearRing") {
                        continue;
                    }
                    let mut pa = self.ring(xb)?;
                    if srs.reverse_axis {
                        Self::flip(&mut pa);
                    }
                    if pass == 0 {
                        rings.clear();
                    }
                    rings.push(pa);
                }
            }
            if pass == 0 && rings.is_empty() {
                return gml_err();
            }
        }
        if srs.srid != self.root_srid && self.root_srid != SRID_UNKNOWN {
            for i in 0..rings.len() {
                self.reproject(&mut rings[i], srs.srid, self.root_srid)?;
            }
        }
        Ok(self.poly_geom(self.root_srid, rings))
    }

    fn polygon(&mut self, x: Node) -> PgResult<Geom> {
        let x = self.follow(x)?;
        if x.children().is_none() {
            return Ok(Geom::empty(POLYGONTYPE, self.root_srid, false, false));
        }
        let srs = self.srs(x)?;
        self.rings(x, &srs, false)
    }

    /// `parse_gml_patch`.
    fn patch(&mut self, x: Node) -> PgResult<Geom> {
        if x.gml_prop("interpolation").is_some_and(|v| v != b"planar") {
            return gml_err();
        }
        let srs = self.srs(x)?;
        self.rings(x, &srs, true)
    }

    /// `parse_gml_triangle`.
    fn triangle(&mut self, x: Node) -> PgResult<Geom> {
        let x = self.follow(x)?;
        if x.children().is_none() {
            return Ok(Geom::empty(TRIANGLETYPE, self.root_srid, false, false));
        }
        if x.gml_prop("interpolation").is_some_and(|v| v != b"planar") {
            return gml_err();
        }
        let srs = self.srs(x)?;
        let mut ring: Option<Pts> = None;
        for xa in Node::siblings(x.children()) {
            if !xa.is_gml_child() || !xa.is("exterior") {
                continue;
            }
            for xb in Node::siblings(xa.children()) {
                if !xb.is_gml_child() || !xb.is("LinearRing") {
                    continue;
                }
                let mut pa = self.data(xb.children())?;
                if npoints(&pa) != 4 || !self.closed(&pa) {
                    return gml_err();
                }
                if srs.reverse_axis {
                    Self::flip(&mut pa);
                }
                ring = Some(pa);
            }
        }
        let Some(mut pa) = ring else { return gml_err() };
        if srs.srid != self.root_srid && self.root_srid != SRID_UNKNOWN {
            self.reproject(&mut pa, srs.srid, self.root_srid)?;
        }
        Ok(Geom { typ: TRIANGLETYPE, srid: self.root_srid, z: true, m: false, body: Body::Pts(pt_array(pa)) })
    }

    /// `parse_gml_surface`.
    fn surface(&mut self, x: Node) -> PgResult<Geom> {
        let x = self.follow(x)?;
        let Some(patches) = Node::siblings(x.children()).find(|a| a.is_gml_child() && a.is("patches")) else {
            return gml_err();
        };
        let mut geom = None;
        for xa in Node::siblings(patches.children()) {
            if !xa.is_gml_child() || !xa.is("PolygonPatch") {
                continue;
            }
            if geom.is_some() {
                return gml_err();
            }
            geom = Some(self.patch(xa)?);
        }
        match geom {
            Some(g) => Ok(g),
            None => gml_err(),
        }
    }

    /// Cabecera común de las colecciones: sigue el xlink, fija el SRID y crea
    /// la colección vacía (con Z, como `lwcollection_construct_empty(.., 1, 0)`).
    fn collection(&mut self, x: Node, typ: u8) -> PgResult<(Node, Geom)> {
        let x = self.follow(x)?;
        let srs = self.srs(x)?;
        if self.root_srid == SRID_UNKNOWN && srs.srid != SRID_UNKNOWN {
            self.root_srid = srs.srid;
        }
        Ok((x, Geom::empty(typ, self.root_srid, true, false)))
    }

    fn add(&mut self, geom: &mut Geom, x: Option<Node>) -> PgResult<()> {
        let g = self.geometry(x)?;
        geom.add_geom(g).map_err(lwe)
    }

    /// `MultiPoint`, `MultiCurve` y `MultiSurface`: miembros sueltos o en lista.
    fn multi(&mut self, x: Node, typ: u8, plural: &str, singular: &str) -> PgResult<Geom> {
        let (x, mut geom) = self.collection(x, typ)?;
        for xa in Node::siblings(x.children()) {
            if !xa.is_gml_child() {
                continue;
            }
            if xa.is(plural) {
                // Como C: cada nodo (también el texto) avanza hasta el
                // siguiente elemento, así que los miembros pueden repetirse.
                for xb in Node::siblings(xa.children()) {
                    self.add(&mut geom, Some(xb))?;
                }
            } else if xa.is(singular) && xa.children().is_some() {
                self.add(&mut geom, xa.children())?;
            }
        }
        Ok(geom)
    }

    /// `MultiLineString` y `MultiPolygon`.
    fn members(&mut self, x: Node, typ: u8, member: &str) -> PgResult<Geom> {
        let (x, mut geom) = self.collection(x, typ)?;
        for xa in Node::siblings(x.children()) {
            if xa.is_gml_child() && xa.is(member) && xa.children().is_some() {
                self.add(&mut geom, xa.children())?;
            }
        }
        Ok(geom)
    }

    /// `parse_gml_tin`.
    fn tin(&mut self, x: Node) -> PgResult<Geom> {
        let (x, mut geom) = self.collection(x, TINTYPE)?;
        let Some(patches) =
            Node::siblings(x.children()).find(|a| a.is_gml_child() && (a.is("patches") || a.is("trianglePatches")))
        else {
            return Ok(geom);
        };
        for xa in Node::siblings(patches.children()) {
            if xa.is_gml_child() && xa.is("Triangle") && xa.children().is_some() {
                let g = self.triangle(xa)?;
                geom.add_geom(g).map_err(lwe)?;
            }
        }
        Ok(geom)
    }

    /// `parse_gml_psurface`.
    fn psurface(&mut self, x: Node) -> PgResult<Geom> {
        let (x, mut geom) = self.collection(x, POLYHEDRALSURFACETYPE)?;
        let Some(patches) = Node::siblings(x.children()).find(|a| a.is_gml_child() && a.is("polygonPatches")) else {
            return Ok(geom);
        };
        for xa in Node::siblings(patches.children()) {
            if xa.is_gml_child() && xa.is("PolygonPatch") {
                let g = self.patch(xa)?;
                geom.add_geom(g).map_err(lwe)?;
            }
        }
        Ok(geom)
    }

    /// `parse_gml_coll`.
    fn geometry_collection(&mut self, x: Node) -> PgResult<Geom> {
        let (x, mut geom) = self.collection(x, COLLECTIONTYPE)?;
        for xa in Node::siblings(x.children()) {
            if !xa.is_gml_child() {
                continue;
            }
            if ["pointMember", "lineStringMember", "polygonMember", "geometryMember"].iter().any(|n| xa.is(n)) {
                if xa.children().is_none() {
                    break;
                }
                self.add(&mut geom, xa.children())?;
            }
        }
        Ok(geom)
    }

    /// `parse_gml`.
    fn geometry(&mut self, first: Option<Node>) -> PgResult<Geom> {
        self.enter()?;
        let Some(xa) = Node::siblings(first).find(|n| n.is_gml_child()) else {
            return gml_err();
        };
        let srs = self.srs(xa)?;
        if self.root_srid == SRID_UNKNOWN && srs.srid != SRID_UNKNOWN {
            self.root_srid = srs.srid;
        }
        let g = if xa.is("Point") {
            self.point_or_line(xa, POINTTYPE)
        } else if xa.is("LineString") {
            self.point_or_line(xa, LINETYPE)
        } else if xa.is("Curve") {
            self.curve(xa)
        } else if xa.is("LinearRing") {
            self.linear_ring(xa)
        } else if xa.is("Polygon") {
            self.polygon(xa)
        } else if xa.is("Triangle") {
            self.triangle(xa)
        } else if xa.is("Surface") {
            self.surface(xa)
        } else if xa.is("MultiPoint") {
            self.multi(xa, MULTIPOINTTYPE, "pointMembers", "pointMember")
        } else if xa.is("MultiLineString") {
            self.members(xa, MULTILINETYPE, "lineStringMember")
        } else if xa.is("MultiCurve") {
            self.multi(xa, MULTILINETYPE, "curveMembers", "curveMember")
        } else if xa.is("MultiPolygon") {
            self.members(xa, MULTIPOLYGONTYPE, "polygonMember")
        } else if xa.is("MultiSurface") {
            self.multi(xa, MULTIPOLYGONTYPE, "surfaceMembers", "surfaceMember")
        } else if xa.is("PolyhedralSurface") {
            self.psurface(xa)
        } else if xa.is("Tin") || xa.is("TriangulatedSurface") {
            self.tin(xa)
        } else if xa.is("MultiGeometry") {
            self.geometry_collection(xa)
        } else {
            gml_err()
        }?;
        self.depth -= 1;
        Ok(g)
    }
}

#[cfg(feature = "proj")]
fn reproject_points(pa: &mut Pts, from: i32, to: i32) -> PgResult<()> {
    use crate::transform;
    let Some(lp) = transform::lwproj_from_str(&format!("EPSG:{from}"), &format!("EPSG:{to}"))? else {
        return pgerr("Could not create LWPROJ*");
    };
    let mut a = pt_array(std::mem::take(pa));
    let r = transform::ptarray_transform(&mut a, &lp);
    transform::free_proj(&lp);
    *pa = a.pts;
    r
}

#[cfg(not(feature = "proj"))]
fn reproject_points(_pa: &mut Pts, _from: i32, _to: i32) -> PgResult<()> {
    pgerr("Could not create LWPROJ*")
}

/// `geom_from_gml(text, int4)`.
fn geom_from_gml(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // C solo comprueba el primer argumento (`_ST_GeomFromGML` no es STRICT).
    if fcinfo.argisnull(0) {
        return Ok(crate::ret_null(fcinfo));
    }
    let xml = arg_bytes(fcinfo, 0)?;
    let user_srid = fcinfo.arg_i32(1);
    let geom = {
        let Some((_doc, root)) = parse_document(&xml) else {
            return gml_err();
        };
        let mut p = Gml { fcinfo, hasz: true, root_srid: SRID_UNKNOWN, depth: 0, work: 0 };
        let mut g = p.geometry(Some(root))?;
        if p.root_srid != SRID_UNKNOWN {
            g.srid = p.root_srid;
        }
        if !p.hasz {
            let srid = g.srid;
            g = acc::force_dims(&g, false, false, 0.0, 0.0);
            g.srid = srid;
        }
        g
    };
    let mut geom = geom;
    if user_srid != SRID_UNKNOWN {
        geom.srid = user_srid;
    }
    ret_geom(fcinfo, &geom)
}
gfn!(fc_geom_from_gml, geom_from_gml);

// ---------------------------------------------------------------------------
// KML
// ---------------------------------------------------------------------------

struct Kml {
    hasz: bool,
}

fn is_kml_ns(n: Node) -> bool {
    n.in_ns(&[KML_NS], false)
}

fn kml_child(n: Node, name: &str) -> bool {
    n.is_element() && is_kml_ns(n) && n.is(name)
}

impl Kml {
    /// `parse_kml_coordinates`.
    fn coordinates(&mut self, first: Option<Node>) -> PgResult<Pts> {
        let Some(node) = Node::siblings(first).find(|&n| kml_child(n, "coordinates")) else {
            return kml_err();
        };
        let buf = cstr(&node.content());
        let numeric = |c: u8| c.is_ascii_digit() || c == b'+' || c == b'-' || c == b'.';
        let mut pa = Pts::new();
        let mut pt = [0.0f64; 3];
        let mut seen = 0;
        let mut dims = 0;
        let mut p = 0;
        while isspace(buf[p]) {
            p += 1;
        }
        while buf[p] != 0 {
            let c = buf[p];
            if numeric(c) {
                dims += 1;
                let mut end: *mut c_char = std::ptr::null_mut();
                // SAFETY: `buf` termina en NUL y `p` está dentro.
                let (d, q, errno) = unsafe {
                    let start = buf.as_ptr().add(p) as *const c_char;
                    *libc::__errno_location() = 0;
                    let d = libc::strtod(start, &mut end);
                    let errno = *libc::__errno_location();
                    (d, p + end.offset_from(start) as usize, errno)
                };
                if errno != 0 || dims > 3 {
                    return kml_err();
                }
                pt[dims - 1] = d;
                if buf[q] != 0 && !isspace(buf[q]) && buf[q] != b',' {
                    return kml_err();
                }
                let mut look = q;
                while buf[look] != 0 && isspace(buf[look]) {
                    look += 1;
                }
                if numeric(buf[look]) || buf[look] == 0 {
                    if dims < 2 {
                        return kml_err();
                    } else if dims < 3 {
                        self.hasz = false;
                    }
                    if seen == 0 {
                        seen = dims;
                    } else if seen != dims {
                        return pgerr("invalid KML representation: mixed coordinates dimension");
                    }
                    pa.extend_from_slice(&pt);
                    dims = 0;
                }
                p = look;
            } else if c != b',' && !isspace(c) {
                return kml_err();
            } else {
                p += 1;
            }
        }
        Ok(pa)
    }

    fn point_or_line(&mut self, x: Node, typ: u8) -> PgResult<Geom> {
        if x.children().is_none() {
            return kml_err();
        }
        let pa = self.coordinates(x.children())?;
        let n = npoints(&pa);
        if (typ == POINTTYPE && n != 1) || (typ == LINETYPE && n < 2) {
            return kml_err();
        }
        Ok(Geom { typ, srid: 4326, z: true, m: false, body: Body::Pts(pt_array(pa)) })
    }

    fn ring(&mut self, x: Node) -> PgResult<Pts> {
        let mut pa = self.coordinates(x.children())?;
        if npoints(&pa) < 4 {
            return kml_err();
        }
        let a = pt_array(pa.clone());
        let closed = if self.hasz { wkb::is_closed_3d(&a) } else { wkb::is_closed_2d_pub(&a) };
        if !closed {
            pa.extend_from_within(..3);
            push_notice("forced closure on an un-closed KML polygon".to_string());
        }
        Ok(pa)
    }

    /// `parse_kml_polygon`.
    fn polygon(&mut self, x: Node) -> PgResult<Geom> {
        let mut rings: Vec<Pts> = Vec::new();
        for (pass, name) in ["outerBoundaryIs", "innerBoundaryIs"].iter().enumerate() {
            let mut outer = 0;
            for xa in Node::siblings(x.children()) {
                if !kml_child(xa, name) {
                    continue;
                }
                for xb in Node::siblings(xa.children()) {
                    if !kml_child(xb, "LinearRing") {
                        continue;
                    }
                    let pa = self.ring(xb)?;
                    if pass == 0 {
                        rings.clear();
                        outer += 1;
                    }
                    rings.push(pa);
                }
            }
            if pass == 0 && outer != 1 {
                return kml_err();
            }
        }
        Ok(Geom {
            typ: POLYGONTYPE,
            srid: 4326,
            z: true,
            m: false,
            body: Body::Rings(rings.into_iter().map(pt_array).collect()),
        })
    }

    /// `parse_kml_multi`. libxml2 limita el anidamiento a 256 niveles.
    fn multi(&mut self, x: Node) -> PgResult<Geom> {
        let mut geom = Geom::empty(COLLECTIONTYPE, 4326, true, false);
        for xa in Node::siblings(x.children()) {
            if !xa.is_element() || !is_kml_ns(xa) {
                continue;
            }
            if ["Point", "LineString", "Polygon", "MultiGeometry"].iter().any(|n| xa.is(n)) {
                if xa.children().is_none() {
                    break;
                }
                let g = self.geometry(xa)?;
                geom.add_geom(g).map_err(lwe)?;
            }
        }
        Ok(geom)
    }

    /// `parse_kml`.
    fn geometry(&mut self, first: Node) -> PgResult<Geom> {
        postgres_seams::check_for_interrupts::call()?;
        let Some(xa) = Node::siblings(Some(first)).find(|&n| n.is_element() && is_kml_ns(n)) else {
            return kml_err();
        };
        if xa.is("Point") {
            self.point_or_line(xa, POINTTYPE)
        } else if xa.is("LineString") {
            self.point_or_line(xa, LINETYPE)
        } else if xa.is("Polygon") {
            self.polygon(xa)
        } else if xa.is("MultiGeometry") {
            self.multi(xa)
        } else {
            kml_err()
        }
    }
}

/// `lwcollection_build_buffer`: reparte las hojas por tipo.
fn build_buffer(col: &Geom, buf: &mut [Option<Geom>; 16]) -> PgResult<()> {
    if col.is_empty() {
        return Ok(());
    }
    let Body::Coll(subs) = &col.body else { return Ok(()) };
    for g in subs {
        match g.typ {
            POINTTYPE | LINETYPE | CIRCSTRINGTYPE | COMPOUNDTYPE | TRIANGLETYPE | CURVEPOLYTYPE | POLYGONTYPE => {
                let slot = buf[g.typ as usize].get_or_insert_with(|| Geom {
                    typ: match g.typ {
                        POINTTYPE => MULTIPOINTTYPE,
                        LINETYPE => MULTILINETYPE,
                        POLYGONTYPE => MULTIPOLYGONTYPE,
                        _ => COLLECTIONTYPE,
                    },
                    srid: col.srid,
                    z: col.z,
                    m: col.m,
                    body: Body::Coll(Vec::new()),
                });
                slot.add_geom(g.clone()).map_err(lwe)?;
            }
            _ => build_buffer(g, buf)?,
        }
    }
    Ok(())
}

/// `lwgeom_homogenize` de una `GeometryCollection` (lo único que usa KML).
fn homogenize(col: Geom) -> PgResult<Geom> {
    if col.is_empty() {
        return Ok(Geom::empty(col.typ, col.srid, col.z, col.m));
    }
    let mut buf: [Option<Geom>; 16] = std::array::from_fn(|_| None);
    build_buffer(&col, &mut buf)?;
    let mut parts: Vec<Geom> = buf.into_iter().flatten().collect();
    let single = |mut b: Geom| -> Geom {
        match &mut b.body {
            Body::Coll(c) if c.len() == 1 => c.pop().unwrap_or(b),
            _ => b,
        }
    };
    Ok(match parts.len() {
        0 => Geom::empty(COLLECTIONTYPE, col.srid, col.z, col.m),
        1 => {
            let mut g = single(parts.remove(0));
            g.srid = col.srid;
            g
        }
        _ => {
            let mut out = Geom::empty(COLLECTIONTYPE, col.srid, col.z, col.m);
            for b in parts {
                out.add_geom(single(b)).map_err(lwe)?;
            }
            out
        }
    })
}

/// `geom_from_kml(text)`.
fn geom_from_kml(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let xml = arg_bytes(fcinfo, 0)?;
    let geom = {
        let Some((_doc, root)) = parse_document(&xml) else {
            return kml_err();
        };
        let mut p = Kml { hasz: true };
        let mut g = p.geometry(root)?;
        if g.typ == COLLECTIONTYPE {
            g = homogenize(g)?;
        }
        if !p.hasz {
            let srid = g.srid;
            g = acc::force_dims(&g, false, false, 0.0, 0.0);
            g.srid = srid;
        }
        g
    };
    ret_geom(fcinfo, &geom)
}
gfn!(fc_geom_from_kml, geom_from_kml);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "geom_from_gml" => fc_geom_from_gml,
        "geom_from_kml" => fc_geom_from_kml,
        _ => return None,
    })
}
