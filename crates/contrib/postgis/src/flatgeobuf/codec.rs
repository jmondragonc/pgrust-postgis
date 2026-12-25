//! Cabecera, entidades, geometrías e índice R empaquetado de FlatGeobuf: port
//! de `deps/flatgeobuf` de PostGIS 3.6.4 (`flatgeobuf_c.cpp`,
//! `geometrywriter.cpp`, `geometryreader.cpp`; GPLv2+, (C) Björn Harrtell) y
//! de `packedrtree.cpp` (licencia BSD de 2 cláusulas/MIT, (C) 2018-2020
//! Björn Harrtell). El lector comprueba toda la entrada: C no lo hace (su
//! llamada a `Verifier` está invertida y nunca falla).

use types_error::{PgError, PgResult};

use super::fb::{Builder, Table};
use crate::lw::*;
use crate::lwe;

pub const MAGIC: [u8; 8] = [0x66, 0x67, 0x62, 0x03, 0x66, 0x67, 0x62, 0x01];
/// Anidamiento máximo de `parts` al leer.
const MAX_DEPTH: u32 = 200;

fn pgerr<T>(msg: impl Into<String>) -> PgResult<T> {
    Err(Box::new(PgError::error(msg.into())))
}

pub fn corrupt<T>() -> PgResult<T> {
    pgerr("buffer did not pass verification")
}

fn need<T>(v: Option<T>) -> PgResult<T> {
    match v {
        Some(v) => Ok(v),
        None => corrupt(),
    }
}

#[derive(Clone)]
pub struct Column {
    pub name: Vec<u8>,
    pub typ: u8,
}

/// `flatgeobuf_ctx` en lo que respecta a la cabecera.
#[derive(Default)]
pub struct Meta {
    pub srid: i32,
    pub has_z: bool,
    pub has_m: bool,
    pub lwgeom_type: u8,
    pub geometry_type: u8,
    pub columns: Vec<Column>,
    pub features_count: u64,
    pub index_node_size: u16,
    pub extent: Option<[f64; 4]>,
}

/// `GeometryWriter::get_geometrytype`.
pub fn geometry_type(typ: u8) -> PgResult<u8> {
    Ok(match typ {
        POINTTYPE => 1,
        LINETYPE => 2,
        TRIANGLETYPE => 17,
        POLYGONTYPE => 3,
        MULTIPOINTTYPE => 4,
        MULTILINETYPE => 5,
        MULTIPOLYGONTYPE => 6,
        TINTYPE | COLLECTIONTYPE => 7,
        _ => {
            return pgerr(format!(
                "flatgeobuf: get_geometrytype: '{}' geometry type not supported",
                lwtype_name(typ)
            ))
        }
    })
}

/// `flatgeobuf_encode_header` (`geom` es `ctx->lwgeom`).
pub fn encode_header(meta: &mut Meta, geom: Option<&Geom>) -> PgResult<Vec<u8>> {
    match geom {
        Some(g) => {
            if g.srid != 0 {
                meta.srid = g.srid;
            }
            meta.has_z = g.z;
            meta.has_m = g.m;
            meta.lwgeom_type = g.typ;
            meta.geometry_type = geometry_type(g.typ)?;
        }
        None => meta.geometry_type = 0,
    }
    let mut b = Builder::new();
    let mut columns = Vec::with_capacity(meta.columns.len());
    for c in &meta.columns {
        let name = b.string(&c.name);
        let t = b.start_table();
        b.add_offset(4, name);
        b.add(6, [c.typ], [0]);
        columns.push(b.end_table(t));
    }
    let crs = if meta.srid > 0 {
        let t = b.start_table();
        b.add(6, meta.srid.to_le_bytes(), 0i32.to_le_bytes());
        b.end_table(t)
    } else {
        0
    };
    let envelope = meta.extent.map_or(0, |e| b.vec_f64(&e));
    let columns = if columns.is_empty() { 0 } else { b.vec_offsets(&columns) };
    let t = b.start_table();
    b.add(20, meta.features_count.to_le_bytes(), 0u64.to_le_bytes());
    b.add_offset(24, crs);
    b.add_offset(18, columns);
    b.add_offset(6, envelope);
    b.add(22, meta.index_node_size.to_le_bytes(), 16u16.to_le_bytes());
    b.add(12, [meta.has_m as u8], [0]);
    b.add(10, [meta.has_z as u8], [0]);
    b.add(8, [meta.geometry_type], [0]);
    let root = b.end_table(t);
    Ok(b.finish(root))
}

// ---------------------------------------------------------------------------
// GeometryWriter
// ---------------------------------------------------------------------------

#[derive(Default)]
struct Arrays {
    ends: Vec<u32>,
    xy: Vec<f64>,
    z: Vec<f64>,
    m: Vec<f64>,
}

impl Arrays {
    /// `writePA` (`getPoint4d_p` rellena Z y M ausentes con 0).
    fn pa(&mut self, meta: &Meta, pa: &PtArray) {
        for i in 0..pa.npoints() {
            let p = pa.point(i);
            self.xy.extend_from_slice(&p[..2]);
            if meta.has_z {
                self.z.push(if pa.z { p[2] } else { 0.0 });
            }
            if meta.has_m {
                self.m.push(if pa.m { p[2 + pa.z as usize] } else { 0.0 });
            }
        }
    }

    /// `writePPA`.
    fn ppa(&mut self, meta: &Meta, ppa: &[&PtArray]) {
        let Some(first) = ppa.first() else { return };
        self.pa(meta, first);
        if ppa.len() > 1 {
            let mut e = first.npoints() as u32;
            self.ends.push(e);
            for pa in &ppa[1..] {
                self.pa(meta, pa);
                e = e.wrapping_add(pa.npoints() as u32);
                self.ends.push(e);
            }
        }
    }
}

fn pts(g: &Geom) -> Option<&PtArray> {
    match &g.body {
        Body::Pts(p) => Some(p),
        _ => None,
    }
}

fn subs(g: &Geom) -> &[Geom] {
    match &g.body {
        Body::Coll(v) => v,
        _ => &[],
    }
}

/// `GeometryWriter::write`; `gtype` es `m_geometry_type`.
fn write_geometry(b: &mut Builder, meta: &Meta, g: &Geom, mut gtype: u8, depth: u32) -> PgResult<u32> {
    stack_depth::check_stack_depth()?;
    let mut unknown = false;
    if depth == 0 && gtype == 0 {
        gtype = geometry_type(g.typ)?;
        unknown = true;
    }
    let mut a = Arrays::default();
    match gtype {
        1 | 2 => {
            if let Some(pa) = pts(g) {
                a.pa(meta, pa);
            }
        }
        // MultiPoint
        4 => {
            if !g.is_empty() {
                for s in subs(g) {
                    match pts(s).filter(|p| p.npoints() > 0) {
                        Some(p) => {
                            let p = PtArray { z: p.z, m: p.m, pts: p.point(0).to_vec() };
                            a.pa(meta, &p);
                        }
                        None => return pgerr("lwgeom_api.c [138] called with n=0 and npoints=0"),
                    }
                }
            }
        }
        // MultiLineString
        5 => {
            let lines: Vec<&PtArray> = subs(g).iter().filter_map(pts).collect();
            if lines.len() == 1 {
                a.pa(meta, lines[0]);
            } else {
                a.ppa(meta, &lines);
            }
        }
        3 => {
            if let Body::Rings(r) = &g.body {
                let r: Vec<&PtArray> = r.iter().collect();
                a.ppa(meta, &r);
            }
        }
        // MultiPolygon y GeometryCollection
        6 | 7 => {
            let mut parts = Vec::new();
            for s in subs(g) {
                if gtype == 6 {
                    if matches!(&s.body, Body::Rings(r) if !r.is_empty()) {
                        parts.push(write_geometry(b, meta, s, 3, depth + 1)?);
                    }
                } else {
                    let t = geometry_type(s.typ)?;
                    parts.push(write_geometry(b, meta, s, t, depth + 1)?);
                }
            }
            let parts = b.vec_offsets(&parts);
            let t = b.start_table();
            b.add_offset(18, parts);
            b.add(16, [gtype], [0]);
            return Ok(b.end_table(t));
        }
        _ => {
            return pgerr(format!(
                "flatgeobuf: GeometryWriter::write: '{}' geometry type not supported",
                lwtype_name(g.typ)
            ))
        }
    }
    let ends = if a.ends.is_empty() { 0 } else { b.vec_u32(&a.ends) };
    let xy = if a.xy.is_empty() { 0 } else { b.vec_f64(&a.xy) };
    let z = if a.z.is_empty() { 0 } else { b.vec_f64(&a.z) };
    let m = if a.m.is_empty() { 0 } else { b.vec_f64(&a.m) };
    let t = b.start_table();
    b.add_offset(10, m);
    b.add_offset(8, z);
    b.add_offset(6, xy);
    b.add_offset(4, ends);
    b.add(16, [if depth > 0 || unknown { gtype } else { 0 }], [0]);
    Ok(b.end_table(t))
}

/// `flatgeobuf_encode_feature`: la entidad con su prefijo de tamaño.
pub fn encode_feature(meta: &Meta, geom: Option<&Geom>, properties: &[u8]) -> PgResult<Vec<u8>> {
    let mut b = Builder::new();
    let mut geometry = 0;
    if let Some(g) = geom.filter(|g| !g.is_empty()) {
        if meta.lwgeom_type != g.typ {
            return pgerr("mixed geometry type is not supported");
        }
        geometry = write_geometry(&mut b, meta, g, meta.geometry_type, 0)?;
    }
    let props = if properties.is_empty() { 0 } else { b.vec_bytes(properties) };
    let t = b.start_table();
    b.add_offset(4, geometry);
    b.add_offset(6, props);
    let root = b.end_table(t);
    Ok(b.finish(root))
}

// ---------------------------------------------------------------------------
// Índice R empaquetado
// ---------------------------------------------------------------------------

/// Una entidad ya codificada: caja y posición en el búfer de entidades.
#[derive(Clone, Copy)]
pub struct Item {
    pub bbox: [f64; 4],
    pub offset: usize,
    pub size: usize,
}

#[derive(Clone, Copy)]
struct Node {
    bbox: [f64; 4],
    offset: u64,
}

const EMPTY_BOX: [f64; 4] = [f64::INFINITY, f64::INFINITY, f64::NEG_INFINITY, f64::NEG_INFINITY];

fn expand(a: &mut [f64; 4], r: &[f64; 4]) {
    if r[0] < a[0] {
        a[0] = r[0];
    }
    if r[1] < a[1] {
        a[1] = r[1];
    }
    if r[2] > a[2] {
        a[2] = r[2];
    }
    if r[3] > a[3] {
        a[3] = r[3];
    }
}

fn hilbert_xy(x: u32, y: u32) -> u32 {
    let mut a = x ^ y;
    let mut b = 0xFFFF ^ a;
    let mut c = 0xFFFF ^ (x | y);
    let mut d = x & (y ^ 0xFFFF);
    let mut aa = a | (b >> 1);
    let mut bb = (a >> 1) ^ a;
    let mut cc = ((c >> 1) ^ (b & (d >> 1))) ^ c;
    let mut dd = ((a & (c >> 1)) ^ (d >> 1)) ^ d;
    for s in [2, 4] {
        a = aa;
        b = bb;
        c = cc;
        d = dd;
        aa = (a & (a >> s)) ^ (b & (b >> s));
        bb = (a & (b >> s)) ^ (b & ((a ^ b) >> s));
        cc ^= (a & (c >> s)) ^ (b & (d >> s));
        dd ^= (b & (c >> s)) ^ ((a ^ b) & (d >> s));
    }
    a = aa;
    b = bb;
    c = cc;
    d = dd;
    cc ^= (a & (c >> 8)) ^ (b & (d >> 8));
    dd ^= (b & (c >> 8)) ^ ((a ^ b) & (d >> 8));
    a = cc ^ (cc >> 1);
    b = dd ^ (dd >> 1);
    let mut i0 = x ^ y;
    let mut i1 = b | (0xFFFF ^ (i0 | a));
    for (s, m) in [(8, 0x00FF00FFu32), (4, 0x0F0F0F0F), (2, 0x33333333), (1, 0x55555555)] {
        i0 = (i0 | (i0 << s)) & m;
        i1 = (i1 | (i1 << s)) & m;
    }
    (i1 << 1) | i0
}

/// `static_cast<uint32_t>` de x86: NaN y fuera de `int64` dan 0.
fn to_u32(v: f64) -> u32 {
    if v.is_finite() && v.abs() < 9.2e18 {
        v as i64 as u32
    } else {
        0
    }
}

extern "C" {
    /// `std::sort` de libstdc++ (no es estable: el orden de los empates tiene
    /// que ser el mismo que el de C). Ver `csrc/hilbert_sort.cpp`.
    fn pgrust_hilbert_sort(keys: *const u32, order: *mut usize, n: usize);
}

/// Cabecera final, índice y entidades en orden de Hilbert.
pub fn create_index(meta: &mut Meta, last: Option<&Geom>, items: &[Item], features: &[u8]) -> PgResult<Vec<u8>> {
    const NODE: usize = 16;
    let mut extent = EMPTY_BOX;
    for i in items {
        expand(&mut extent, &i.bbox);
    }
    let (width, height) = (extent[2] - extent[0], extent[3] - extent[1]);
    let max = 65535.0;
    let keys: Vec<u32> = items
        .iter()
        .map(|i| {
            let r = &i.bbox;
            let x = if width != 0.0 { to_u32((max * ((r[0] + r[2]) / 2.0 - extent[0]) / width).floor()) } else { 0 };
            let y = if height != 0.0 { to_u32((max * ((r[1] + r[3]) / 2.0 - extent[1]) / height).floor()) } else { 0 };
            hilbert_xy(x, y)
        })
        .collect();
    let mut order: Vec<usize> = (0..items.len()).collect();
    // SAFETY: `order` es una permutación de 0..n y `keys` tiene n elementos.
    unsafe { pgrust_hilbert_sort(keys.as_ptr(), order.as_mut_ptr(), items.len()) };

    meta.index_node_size = NODE as u16;
    meta.extent = Some(extent);
    let mut out = MAGIC.to_vec();
    out.extend_from_slice(&encode_header(meta, last)?);

    // Límites de nivel: hojas al final, raíz al principio.
    let mut levels = vec![items.len()];
    let mut n = items.len();
    let mut total = n;
    loop {
        n = n.div_ceil(NODE);
        total += n;
        levels.push(n);
        if n == 1 {
            break;
        }
    }
    let mut starts = Vec::with_capacity(levels.len());
    let mut rest = total;
    for &l in &levels {
        rest -= l;
        starts.push(rest);
    }
    let mut nodes = vec![Node { bbox: [0.0; 4], offset: 0 }; total];
    let mut offset = 0u64;
    for (k, &i) in order.iter().enumerate() {
        nodes[total - items.len() + k] = Node { bbox: items[i].bbox, offset };
        offset += items[i].size as u64;
    }
    for level in 0..levels.len() - 1 {
        let mut pos = starts[level];
        let end = pos + levels[level];
        let mut new = starts[level + 1];
        while pos < end {
            let mut node = Node { bbox: EMPTY_BOX, offset: pos as u64 };
            for _ in 0..NODE {
                if pos >= end {
                    break;
                }
                expand(&mut node.bbox, &nodes[pos].bbox);
                pos += 1;
            }
            nodes[new] = node;
            new += 1;
        }
    }
    for node in &nodes {
        for v in node.bbox {
            out.extend_from_slice(&v.to_le_bytes());
        }
        out.extend_from_slice(&node.offset.to_le_bytes());
    }
    for &i in &order {
        let it = &items[i];
        out.extend_from_slice(&features[it.offset..it.offset + it.size]);
    }
    Ok(out)
}

/// `PackedRTree::size`; C lanza una excepción (y cae) si el nodo es menor de 2.
fn tree_size(items: u64, node: u16) -> PgResult<u64> {
    if node < 2 || items > 1 << 56 {
        return corrupt();
    }
    let mut n = items;
    let mut total = n;
    loop {
        n = n.div_ceil(node as u64);
        total += n;
        if n == 1 {
            break;
        }
    }
    need(total.checked_mul(40))
}

// ---------------------------------------------------------------------------
// Lectura
// ---------------------------------------------------------------------------

/// Cuerpo de un bloque con prefijo de tamaño en `offset`; avanza `offset`.
fn sized<'a>(data: &'a [u8], offset: &mut usize) -> PgResult<&'a [u8]> {
    let head = need(data.get(*offset..).and_then(|d| d.get(..4)))?;
    let size = u32::from_le_bytes([head[0], head[1], head[2], head[3]]) as usize;
    let start = *offset + 4;
    let body = need(start.checked_add(size).and_then(|end| data.get(start..end)))?;
    *offset = start + size;
    Ok(body)
}

fn u8_field(t: &Table<'_>, id: usize, default: u8) -> PgResult<u8> {
    Ok(need(t.scalar::<1>(id))?.map_or(default, |v| v[0]))
}

/// `flatgeobuf_check_magicbytes` + `flatgeobuf_decode_header`. Devuelve los
/// metadatos y la posición de la primera entidad.
pub fn decode_header(data: &[u8]) -> PgResult<(Meta, usize)> {
    if data.len() < 8 || data[..4] != MAGIC[..4] {
        return pgerr("Data is not FlatGeobuf");
    }
    let mut offset = 8;
    let h = need(Table::root(sized(data, &mut offset)?))?;
    let mut meta = Meta {
        geometry_type: u8_field(&h, 8, 0)?,
        has_z: u8_field(&h, 10, 0)? != 0,
        has_m: u8_field(&h, 12, 0)? != 0,
        features_count: need(h.scalar::<8>(20))?.map_or(0, u64::from_le_bytes),
        index_node_size: need(h.scalar::<2>(22))?.map_or(16, u16::from_le_bytes),
        ..Default::default()
    };
    if let Some(crs) = need(h.table(24))? {
        meta.srid = need(crs.scalar::<4>(6))?.map_or(0, i32::from_le_bytes);
    }
    if let Some(cols) = need(h.tables(18))? {
        // Más columnas que las que admite una tabla: entrada corrupta.
        if cols.len > 1664 {
            return corrupt();
        }
        for i in 0..cols.len {
            let c = need(cols.get(i))?;
            let name = need(need(c.vector(4, 1))?)?;
            let end = name.iter().position(|&x| x == 0).unwrap_or(name.len());
            meta.columns.push(Column { name: name[..end].to_vec(), typ: u8_field(&c, 6, 0)? });
        }
    }
    if meta.index_node_size > 0 && meta.features_count > 0 {
        let tree = tree_size(meta.features_count, meta.index_node_size)?;
        offset = need(usize::try_from(tree).ok().and_then(|t| offset.checked_add(t)))?;
        if offset > data.len() {
            return corrupt();
        }
    }
    Ok((meta, offset))
}

/// `GeometryReader`; `budget` limita las geometrías y puntos que puede
/// producir un archivo cuyas partes se referencian entre sí.
struct Reader<'m> {
    meta: &'m Meta,
    budget: usize,
}

struct Raw<'a> {
    xy: &'a [u8],
    z: &'a [u8],
    m: &'a [u8],
}

fn f64_at(v: &[u8], i: usize) -> PgResult<f64> {
    let b = need(v.get(i * 8..i * 8 + 8))?;
    Ok(f64::from_le_bytes([b[0], b[1], b[2], b[3], b[4], b[5], b[6], b[7]]))
}

impl Reader<'_> {
    fn charge(&mut self, n: usize) -> PgResult<()> {
        self.budget = need(self.budget.checked_sub(n + 1))?;
        postgres_seams::check_for_interrupts::call()?;
        Ok(())
    }

    /// `readPA`: los puntos `from..to`.
    fn pa(&mut self, raw: &Raw<'_>, from: usize, to: usize) -> PgResult<PtArray> {
        let n = need(to.checked_sub(from))?;
        if to > raw.xy.len() / 16 {
            return corrupt();
        }
        self.charge(n)?;
        let (z, m) = (self.meta.has_z, self.meta.has_m);
        let mut pa = PtArray { z, m, pts: Vec::with_capacity(n * (2 + z as usize + m as usize)) };
        for i in from..to {
            pa.pts.push(f64_at(raw.xy, i * 2)?);
            pa.pts.push(f64_at(raw.xy, i * 2 + 1)?);
            if z {
                pa.pts.push(f64_at(raw.z, i)?);
            }
            if m {
                pa.pts.push(f64_at(raw.m, i)?);
            }
        }
        Ok(pa)
    }

    /// Anillos o líneas según `ends` (ignorado si tiene menos de 2).
    fn split(&mut self, t: &Table<'_>, raw: &Raw<'_>) -> PgResult<Vec<PtArray>> {
        let ends = need(t.vector(4, 4))?.unwrap_or(&[]);
        if ends.len() / 4 <= 1 {
            return Ok(vec![self.pa(raw, 0, raw.xy.len() / 16)?]);
        }
        let mut from = 0;
        let mut out = Vec::new();
        for e in ends.chunks_exact(4) {
            let to = u32::from_le_bytes([e[0], e[1], e[2], e[3]]) as usize;
            out.push(self.pa(raw, from, to)?);
            from = to;
        }
        Ok(out)
    }

    fn read(&mut self, t: &Table<'_>, gtype: u8, depth: u32) -> PgResult<Geom> {
        stack_depth::check_stack_depth()?;
        if depth > MAX_DEPTH {
            return corrupt();
        }
        self.charge(1)?;
        let (z, m) = (self.meta.has_z, self.meta.has_m);
        let geom = |typ: u8, body: Body| Geom { typ, srid: 0, z, m, body };
        if gtype == 6 || gtype == 7 {
            let parts = need(need(t.tables(18))?)?;
            let mut out = geom(if gtype == 6 { MULTIPOLYGONTYPE } else { COLLECTIONTYPE }, Body::Coll(Vec::new()));
            for i in 0..parts.len {
                let part = need(parts.get(i))?;
                let pt = if gtype == 6 { 3 } else { u8_field(&part, 16, 0)? };
                let g = self.read(&part, pt, depth + 1)?;
                out.add_geom(g).map_err(lwe)?;
            }
            return Ok(out);
        }
        // Una parte vacía no lleva `xy` (C cae al leerla).
        let xy = need(t.vector(6, 8))?.unwrap_or(&[]);
        let raw = Raw { xy, z: need(t.vector(8, 8))?.unwrap_or(&[]), m: need(t.vector(10, 8))?.unwrap_or(&[]) };
        let all = xy.len() / 16;
        Ok(match gtype {
            1 => geom(POINTTYPE, Body::Pts(self.pa(&raw, 0, all.min(1))?)),
            4 => {
                let pa = self.pa(&raw, 0, all)?;
                let points = (0..pa.npoints())
                    .map(|i| geom(POINTTYPE, Body::Pts(PtArray { z, m, pts: pa.point(i).to_vec() })))
                    .collect();
                geom(MULTIPOINTTYPE, Body::Coll(points))
            }
            2 => geom(LINETYPE, Body::Pts(self.pa(&raw, 0, all)?)),
            5 => {
                let lines = self.split(t, &raw)?.into_iter().map(|p| geom(LINETYPE, Body::Pts(p))).collect();
                geom(MULTILINETYPE, Body::Coll(lines))
            }
            3 => geom(POLYGONTYPE, Body::Rings(if all == 0 { Vec::new() } else { self.split(t, &raw)? })),
            _ => return pgerr(format!("flatgeobuf: GeometryReader::read: Unknown type {gtype}")),
        })
    }
}

/// `flatgeobuf_decode_feature`: geometría y propiedades; avanza `offset`.
pub fn decode_feature<'a>(meta: &Meta, data: &'a [u8], offset: &mut usize) -> PgResult<(Option<Geom>, &'a [u8])> {
    let f = need(Table::root(sized(data, offset)?))?;
    let geom = match need(f.table(4))? {
        Some(t) => {
            let mut r = Reader { meta, budget: 4 * data.len() + 1024 };
            let mut g = r.read(&t, meta.geometry_type, 0)?;
            if meta.srid > 0 {
                set_srid(&mut g, meta.srid);
            }
            Some(g)
        }
        None => None,
    };
    let props = need(f.vector(6, 1))?.unwrap_or(&[]);
    Ok((geom, props))
}

/// `lwgeom_set_srid`.
fn set_srid(g: &mut Geom, srid: i32) {
    g.srid = srid;
    if let Body::Coll(c) = &mut g.body {
        for s in c {
            set_srid(s, srid);
        }
    }
}
