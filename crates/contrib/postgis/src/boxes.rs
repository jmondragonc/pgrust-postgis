//! Tipos `box2d` y `box3d` y las funciones de cajas de PostGIS
//! (`lwgeom_box.c`, `lwgeom_box3d.c`, partes de `lwgeom_functions_basic.c`).
//!
//! Disposición en disco idéntica a C:
//! * `box2d` = primeros 65 bytes de `GBOX` (flags u16, 6 de relleno, 8 doubles,
//!   y el primer byte de `mmax`).
//! * `box3d` = `BOX3D`: 6 doubles + `srid` int32 (52 bytes).

use datum::Datum;
use types_error::{PgError, PgResult};
use types_fmgr::{FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};

use crate::lw::{self, Body, Geom, GBox, PtArray, SRID_UNKNOWN};
use crate::wkt_out;
use crate::{arg_bytes, gser, lwe, ret_cstring, ret_geom, ret_null, ret_varlena};

pub const BOX2D_LEN: usize = 65;
pub const BOX3D_LEN: usize = 52;

// ---------------------------------------------------------------------------
// Estructuras
// ---------------------------------------------------------------------------

#[derive(Clone, Copy, Debug, Default)]
pub struct Box2d {
    pub flags: u16,
    pub xmin: f64,
    pub xmax: f64,
    pub ymin: f64,
    pub ymax: f64,
    pub zmin: f64,
    pub zmax: f64,
    pub mmin: f64,
    pub mmax: f64,
}

impl Box2d {
    pub fn from_bytes(b: &[u8]) -> Box2d {
        let mut full = [0u8; 72];
        let n = b.len().min(72);
        full[..n].copy_from_slice(&b[..n]);
        let d = |o: usize| f64::from_le_bytes(full[o..o + 8].try_into().unwrap());
        Box2d {
            flags: u16::from_le_bytes([full[0], full[1]]),
            xmin: d(8),
            xmax: d(16),
            ymin: d(24),
            ymax: d(32),
            zmin: d(40),
            zmax: d(48),
            mmin: d(56),
            mmax: d(64),
        }
    }

    pub fn to_bytes(&self) -> [u8; BOX2D_LEN] {
        let mut full = [0u8; 72];
        full[0..2].copy_from_slice(&self.flags.to_le_bytes());
        let vals = [
            self.xmin, self.xmax, self.ymin, self.ymax, self.zmin, self.zmax, self.mmin, self.mmax,
        ];
        for (i, v) in vals.iter().enumerate() {
            full[8 + 8 * i..16 + 8 * i].copy_from_slice(&v.to_le_bytes());
        }
        let mut out = [0u8; BOX2D_LEN];
        out.copy_from_slice(&full[..BOX2D_LEN]);
        out
    }

    pub fn from_gbox(g: &GBox) -> Box2d {
        Box2d {
            flags: (g.z as u16) | ((g.m as u16) << 1),
            xmin: g.xmin,
            xmax: g.xmax,
            ymin: g.ymin,
            ymax: g.ymax,
            zmin: g.zmin,
            zmax: g.zmax,
            mmin: g.mmin,
            mmax: g.mmax,
        }
    }
}

#[derive(Clone, Copy, Debug, Default)]
pub struct Box3d {
    pub xmin: f64,
    pub ymin: f64,
    pub zmin: f64,
    pub xmax: f64,
    pub ymax: f64,
    pub zmax: f64,
    pub srid: i32,
}

impl Box3d {
    pub fn from_bytes(b: &[u8]) -> Box3d {
        let d = |o: usize| f64::from_le_bytes(b[o..o + 8].try_into().unwrap());
        Box3d {
            xmin: d(0),
            ymin: d(8),
            zmin: d(16),
            xmax: d(24),
            ymax: d(32),
            zmax: d(40),
            srid: i32::from_le_bytes(b[48..52].try_into().unwrap()),
        }
    }
    pub fn to_bytes(&self) -> [u8; BOX3D_LEN] {
        let mut out = [0u8; BOX3D_LEN];
        let vals = [self.xmin, self.ymin, self.zmin, self.xmax, self.ymax, self.zmax];
        for (i, v) in vals.iter().enumerate() {
            out[8 * i..8 * i + 8].copy_from_slice(&v.to_le_bytes());
        }
        out[48..52].copy_from_slice(&self.srid.to_le_bytes());
        out
    }
    /// `box3d_from_gbox`.
    pub fn from_gbox(g: &GBox) -> Box3d {
        let (zmin, zmax) = if g.z { (g.zmin, g.zmax) } else { (0.0, 0.0) };
        Box3d {
            xmin: g.xmin,
            ymin: g.ymin,
            zmin,
            xmax: g.xmax,
            ymax: g.ymax,
            zmax,
            srid: SRID_UNKNOWN,
        }
    }
}

pub(crate) fn arg_box2d(fcinfo: &Fcinfo, i: usize) -> Box2d {
    // SAFETY: tipo de longitud fija 65 por catálogo, argumento no nulo.
    Box2d::from_bytes(unsafe { fcinfo.arg_fixed(i, BOX2D_LEN) })
}

fn arg_box3d(fcinfo: &Fcinfo, i: usize) -> Box3d {
    // SAFETY: tipo de longitud fija 52 por catálogo, argumento no nulo.
    Box3d::from_bytes(unsafe { fcinfo.arg_fixed(i, BOX3D_LEN) })
}

fn ret_fixed(fcinfo: &Fcinfo, b: &[u8]) -> PgResult<Datum> {
    types_fmgr::byref_result(fcinfo.result_mcx(), b)
}

fn ret_box2d(fcinfo: &Fcinfo, b: &Box2d) -> PgResult<Datum> {
    ret_fixed(fcinfo, &b.to_bytes())
}

fn ret_box3d(fcinfo: &Fcinfo, b: &Box3d) -> PgResult<Datum> {
    ret_fixed(fcinfo, &b.to_bytes())
}

fn err(msg: impl Into<String>) -> Box<PgError> {
    Box::new(PgError::error(msg.into()))
}

// ---------------------------------------------------------------------------
// sscanf mínimo (%lf / %le, espacios, literales)
// ---------------------------------------------------------------------------

enum Tok {
    Lit(u8),
    Space,
    Dbl,
}

/// `strtod` sobre el prefijo de `s`; devuelve (valor, bytes consumidos).
pub(crate) fn strtod(s: &[u8]) -> Option<(f64, usize)> {
    let mut i = 0;
    while i < s.len() && (s[i] == b' ' || (9..=13).contains(&s[i])) {
        i += 1;
    }
    let start = i;
    if i < s.len() && (s[i] == b'+' || s[i] == b'-') {
        i += 1;
    }
    let rest = &s[i..];
    let lower: Vec<u8> = rest.iter().take(8).map(|c| c.to_ascii_lowercase()).collect();
    if lower.starts_with(b"infinity") {
        let v = if s[start] == b'-' { f64::NEG_INFINITY } else { f64::INFINITY };
        return Some((v, i + 8));
    }
    if lower.starts_with(b"inf") {
        let v = if s[start] == b'-' { f64::NEG_INFINITY } else { f64::INFINITY };
        return Some((v, i + 3));
    }
    if lower.starts_with(b"nan") {
        return Some((f64::NAN, i + 3));
    }
    let ds = i;
    while i < s.len() && s[i].is_ascii_digit() {
        i += 1;
    }
    let mut ndig = i - ds;
    if i < s.len() && s[i] == b'.' {
        i += 1;
        let fs = i;
        while i < s.len() && s[i].is_ascii_digit() {
            i += 1;
        }
        ndig += i - fs;
    }
    if ndig == 0 {
        return None;
    }
    if i < s.len() && (s[i] == b'e' || s[i] == b'E') {
        let mut j = i + 1;
        if j < s.len() && (s[j] == b'+' || s[j] == b'-') {
            j += 1;
        }
        let es = j;
        while j < s.len() && s[j].is_ascii_digit() {
            j += 1;
        }
        if j > es {
            i = j;
        }
    }
    let txt = std::str::from_utf8(&s[start..i]).ok()?;
    txt.parse::<f64>().ok().map(|v| (v, i))
}

fn scan(s: &[u8], pat: &[Tok], out: &mut [f64]) -> usize {
    let mut pos = 0;
    let mut n = 0;
    for t in pat {
        match t {
            Tok::Space => {
                while pos < s.len() && (s[pos] == b' ' || (9..=13).contains(&s[pos])) {
                    pos += 1;
                }
            }
            Tok::Lit(c) => {
                if pos < s.len() && s[pos] == *c {
                    pos += 1;
                } else {
                    return n;
                }
            }
            Tok::Dbl => match strtod(&s[pos..]) {
                Some((v, used)) => {
                    out[n] = v;
                    n += 1;
                    pos += used;
                }
                None => return n,
            },
        }
    }
    n
}

fn pat(text: &str) -> Vec<Tok> {
    let mut v = Vec::new();
    let b = text.as_bytes();
    let mut i = 0;
    while i < b.len() {
        if b[i] == b'%' {
            v.push(Tok::Dbl);
            i += 3;
        } else if b[i] == b' ' {
            v.push(Tok::Space);
            i += 1;
        } else {
            v.push(Tok::Lit(b[i]));
            i += 1;
        }
    }
    v
}

// ---------------------------------------------------------------------------
// E/S
// ---------------------------------------------------------------------------

fn fc_box2d_in(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: arg 0 es cstring por catálogo.
    let s: Vec<u8> = unsafe { fcinfo.arg_cstring(0) }
        .to_bytes()
        .iter()
        .map(|c| c.to_ascii_lowercase())
        .collect();
    let mut v = [0f64; 4];
    let n = scan(&s, &pat("box(%lf %lf,%lf %lf)"), &mut v);
    if n != 4 {
        return Err(err(
            "box2d parser - couldn't parse.  It should look like: BOX(xmin ymin,xmax ymax)",
        ));
    }
    let mut b = Box2d { xmin: v[0], ymin: v[1], xmax: v[2], ymax: v[3], ..Default::default() };
    if b.xmin > b.xmax {
        std::mem::swap(&mut b.xmin, &mut b.xmax);
    }
    if b.ymin > b.ymax {
        std::mem::swap(&mut b.ymin, &mut b.ymax);
    }
    ret_box2d(fcinfo, &b)
}

fn fc_box2d_out(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_box2d(fcinfo, 0);
    let mut s = String::from("BOX(");
    wkt_out::print_double(b.xmin, 15, &mut s);
    s.push(' ');
    wkt_out::print_double(b.ymin, 15, &mut s);
    s.push(',');
    wkt_out::print_double(b.xmax, 15, &mut s);
    s.push(' ');
    wkt_out::print_double(b.ymax, 15, &mut s);
    s.push(')');
    ret_cstring(fcinfo, s.as_bytes())
}

fn fc_box3d_in(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: arg 0 es cstring por catálogo.
    let s = unsafe { fcinfo.arg_cstring(0) }.to_bytes().to_vec();
    if !s.starts_with(b"BOX3D(") {
        return Err(err("BOX3D parser - doesn't start with BOX3D("));
    }
    let mut v = [0f64; 6];
    let n = scan(&s, &pat("BOX3D(%le %le %le ,%le %le %le)"), &mut v);
    let mut b = Box3d::default();
    if n == 6 {
        b = Box3d { xmin: v[0], ymin: v[1], zmin: v[2], xmax: v[3], ymax: v[4], zmax: v[5], srid: 0 };
    } else {
        let mut w = [0f64; 4];
        let n2 = scan(&s, &pat("BOX3D(%le %le ,%le %le)"), &mut w);
        if n2 != 4 {
            return Err(err(
                "BOX3D parser - couldn't parse. It should look like: BOX3D(xmin ymin zmin,xmax ymax zmax) or BOX3D(xmin ymin,xmax ymax)",
            ));
        }
        b.xmin = w[0];
        b.ymin = w[1];
        b.xmax = w[2];
        b.ymax = w[3];
        // El primer sscanf puede haber asignado z antes de fallar.
        if n >= 3 {
            b.zmin = v[2];
        }
    }
    // C intercambia con un `float tmp` (se pierde precisión).
    if b.xmin > b.xmax {
        let tmp = b.xmin as f32;
        b.xmin = b.xmax;
        b.xmax = tmp as f64;
    }
    if b.ymin > b.ymax {
        let tmp = b.ymin as f32;
        b.ymin = b.ymax;
        b.ymax = tmp as f64;
    }
    if b.zmin > b.zmax {
        let tmp = b.zmin as f32;
        b.zmin = b.zmax;
        b.zmax = tmp as f64;
    }
    b.srid = SRID_UNKNOWN;
    ret_box3d(fcinfo, &b)
}

fn fc_box3d_out(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_box3d(fcinfo, 0);
    let mut s = String::from("BOX3D(");
    for (i, v) in [b.xmin, b.ymin, b.zmin].iter().enumerate() {
        if i > 0 {
            s.push(' ');
        }
        wkt_out::print_double(*v, 15, &mut s);
    }
    s.push(',');
    for (i, v) in [b.xmax, b.ymax, b.zmax].iter().enumerate() {
        if i > 0 {
            s.push(' ');
        }
        wkt_out::print_double(*v, 15, &mut s);
    }
    s.push(')');
    ret_cstring(fcinfo, s.as_bytes())
}

// ---------------------------------------------------------------------------
// Conversión geometry <-> cajas
// ---------------------------------------------------------------------------

/// Caja calculada a partir de la geometría completa (`lwgeom_calculate_gbox`).
fn calc_box(g: &Geom) -> Option<GBox> {
    if g.is_empty() {
        return None;
    }
    lw::calc_gbox(g).map(|mut b| {
        b.z = g.z;
        b.m = g.m;
        b
    })
}

fn fc_lwgeom_to_box2d(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let g = gser::deserialize(&b).map_err(lwe)?;
    match calc_box(&g) {
        None => Ok(ret_null(fcinfo)),
        Some(gb) => ret_box2d(fcinfo, &Box2d::from_gbox(&gb)),
    }
}

fn fc_lwgeom_to_box2df(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    match crate::gist::bbox::get_gbox(&b) {
        None => Ok(ret_null(fcinfo)),
        Some(gb) => ret_box2d(fcinfo, &Box2d::from_gbox(&gb)),
    }
}

fn fc_lwgeom_to_box3d(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let g = gser::deserialize(&b).map_err(lwe)?;
    match calc_box(&g) {
        None => Ok(ret_null(fcinfo)),
        Some(gb) => {
            let mut r = Box3d::from_gbox(&gb);
            r.srid = g.srid;
            ret_box3d(fcinfo, &r)
        }
    }
}

fn fc_box2d_to_box3d(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_box2d(fcinfo, 0);
    let mut g = GBox { xmin: b.xmin, xmax: b.xmax, ymin: b.ymin, ymax: b.ymax, ..Default::default() };
    g.z = b.flags & 0x01 != 0;
    g.zmin = b.zmin;
    g.zmax = b.zmax;
    ret_box3d(fcinfo, &Box3d::from_gbox(&g))
}

fn fc_box3d_to_box2d(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_box3d(fcinfo, 0);
    let r = Box2d {
        flags: 0,
        xmin: b.xmin,
        xmax: b.xmax,
        ymin: b.ymin,
        ymax: b.ymax,
        zmin: b.zmin,
        zmax: b.zmax,
        mmin: 0.0,
        mmax: 0.0,
    };
    ret_box2d(fcinfo, &r)
}

fn pts_geom(typ: u8, srid: i32, z: bool, pts: Vec<f64>) -> Geom {
    Geom { typ, srid, z, m: false, body: Body::Pts(PtArray { z, m: false, pts }) }
}

fn rect_poly(srid: i32, z: bool, p: [[f64; 3]; 4]) -> Geom {
    let mut pts = Vec::new();
    for q in [p[0], p[1], p[2], p[3], p[0]] {
        pts.push(q[0]);
        pts.push(q[1]);
        if z {
            pts.push(q[2]);
        }
    }
    Geom {
        typ: lw::POLYGONTYPE,
        srid,
        z,
        m: false,
        body: Body::Rings(vec![PtArray { z, m: false, pts }]),
    }
}

fn fc_box2d_to_lwgeom(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_box2d(fcinfo, 0);
    let g = if b.xmin == b.xmax && b.ymin == b.ymax {
        pts_geom(lw::POINTTYPE, SRID_UNKNOWN, false, vec![b.xmin, b.ymin])
    } else if b.xmin == b.xmax || b.ymin == b.ymax {
        pts_geom(lw::LINETYPE, SRID_UNKNOWN, false, vec![b.xmin, b.ymin, b.xmax, b.ymax])
    } else {
        rect_poly(
            SRID_UNKNOWN,
            false,
            [
                [b.xmin, b.ymin, 0.0],
                [b.xmin, b.ymax, 0.0],
                [b.xmax, b.ymax, 0.0],
                [b.xmax, b.ymin, 0.0],
            ],
        )
    };
    ret_geom(fcinfo, &g)
}

fn fc_box3d_to_lwgeom(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_box3d(fcinfo, 0);
    let (x0, y0, z0, x1, y1, z1) = (b.xmin, b.ymin, b.zmin, b.xmax, b.ymax, b.zmax);
    let srid = SRID_UNKNOWN;
    let g = if x0 == x1 && y0 == y1 && z0 == z1 {
        pts_geom(lw::POINTTYPE, srid, true, vec![x0, y0, z0])
    } else if ((x0 == x1 || y0 == y1) && z0 == z1)
        || ((x0 == x1 || z0 == z1) && y0 == y1)
        || ((y0 == y1 || z0 == z1) && x0 == x1)
    {
        pts_geom(lw::LINETYPE, srid, true, vec![x0, y0, z0, x1, y1, z1])
    } else if x0 == x1 {
        rect_poly(srid, true, [[x0, y0, z0], [x0, y1, z0], [x0, y1, z1], [x0, y0, z1]])
    } else if y0 == y1 {
        rect_poly(srid, true, [[x0, y0, z0], [x1, y0, z0], [x1, y0, z1], [x0, y0, z1]])
    } else if z0 == z1 {
        rect_poly(srid, true, [[x0, y0, z0], [x0, y1, z0], [x1, y1, z0], [x1, y0, z0]])
    } else {
        let p = [
            [x0, y0, z0],
            [x0, y1, z0],
            [x1, y1, z0],
            [x1, y0, z0],
            [x0, y0, z1],
            [x0, y1, z1],
            [x1, y1, z1],
            [x1, y0, z1],
        ];
        let face = |a: usize, b: usize, c: usize, d: usize| rect_poly(srid, true, [p[a], p[b], p[c], p[d]]);
        let subs = vec![
            face(0, 1, 2, 3),
            face(4, 7, 6, 5),
            face(0, 4, 5, 1),
            face(3, 2, 6, 7),
            face(0, 3, 7, 4),
            face(1, 5, 6, 2),
        ];
        Geom {
            typ: lw::POLYHEDRALSURFACETYPE,
            srid,
            z: true,
            m: false,
            body: Body::Coll(subs),
        }
    };
    let mut bytes = gser::serialize(&g).map_err(lwe)?;
    // El indicador SOLID (banderas extendidas) de C: se añade la cabecera extendida.
    if g.typ == lw::POLYHEDRALSURFACETYPE {
        bytes = add_solid_flag(bytes);
    }
    gser::set_srid_in_bytes(&mut bytes, b.srid);
    ret_varlena(fcinfo, &bytes)
}

/// `FLAGS_SET_SOLID` en un poliedro: GSERIALIZED v2 con banderas extendidas.
fn add_solid_flag(mut bytes: Vec<u8>) -> Vec<u8> {
    bytes[3] |= 0x10; // G2FLAG_EXTENDED
    let mut ext = vec![0u8; 8];
    ext[0] = 0x01; // G2FLAG_X_SOLID
    let mut out = Vec::with_capacity(bytes.len() + 8);
    out.extend_from_slice(&bytes[..4]);
    out.extend_from_slice(&ext);
    out.extend_from_slice(&bytes[4..]);
    out
}

// ---------------------------------------------------------------------------
// Expand / construct / accesores
// ---------------------------------------------------------------------------

fn fc_box2d_expand(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let mut b = arg_box2d(fcinfo, 0);
    let z = b.flags & 0x01 != 0;
    let m = b.flags & 0x02 != 0;
    if fcinfo.nargs == 2 {
        let d = fcinfo.arg_f64(1);
        b.xmin -= d;
        b.xmax += d;
        b.ymin -= d;
        b.ymax += d;
        if z {
            b.zmin -= d;
            b.zmax += d;
        }
        if m {
            b.mmin -= d;
            b.mmax += d;
        }
    } else {
        let dx = fcinfo.arg_f64(1);
        let dy = fcinfo.arg_f64(2);
        b.xmin -= dx;
        b.xmax += dx;
        b.ymin -= dy;
        b.ymax += dy;
    }
    ret_box2d(fcinfo, &b)
}

fn fc_box3d_expand(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let mut b = arg_box3d(fcinfo, 0);
    let (dx, dy, dz) = if fcinfo.nargs == 2 {
        let d = fcinfo.arg_f64(1);
        (d, d, d)
    } else {
        (fcinfo.arg_f64(1), fcinfo.arg_f64(2), fcinfo.arg_f64(3))
    };
    b.xmin -= dx;
    b.xmax += dx;
    b.ymin -= dy;
    b.ymax += dy;
    b.zmin -= dz;
    b.zmax += dz;
    ret_box3d(fcinfo, &b)
}

fn srid_mismatch(fname: &str, a: &[u8], b: &[u8]) -> PgResult<()> {
    let s1 = gser::get_srid_from_bytes(a);
    let s2 = gser::get_srid_from_bytes(b);
    if s1 != s2 {
        let t1 = gser::get_type(a).map_err(lwe)?;
        let t2 = gser::get_type(b).map_err(lwe)?;
        return Err(err(format!(
            "{}: Operation on mixed SRID geometries ({}, {}) != ({}, {})",
            fname,
            lw::lwtype_name(t1.min(255) as u8),
            s1,
            lw::lwtype_name(t2.min(255) as u8),
            s2
        )));
    }
    Ok(())
}

fn first_point(g: &Geom) -> Option<[f64; 3]> {
    if let Body::Pts(pa) = &g.body {
        if pa.npoints() == 0 {
            return None;
        }
        let p = pa.point(0);
        Some([p[0], p[1], if g.z { p[2] } else { 0.0 }])
    } else {
        None
    }
}

fn fc_box2d_construct(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = arg_bytes(fcinfo, 0)?;
    let b = arg_bytes(fcinfo, 1)?;
    srid_mismatch("BOX2D_construct", &a, &b)?;
    let ga = gser::deserialize(&a).map_err(lwe)?;
    let gb = gser::deserialize(&b).map_err(lwe)?;
    if ga.typ != lw::POINTTYPE || gb.typ != lw::POINTTYPE {
        return Err(err("BOX2D_construct: arguments must be points"));
    }
    if ga.is_empty() || gb.is_empty() {
        return Err(err("BOX2D_construct: args can not be empty points"));
    }
    let pa = first_point(&ga).unwrap();
    let pb = first_point(&gb).unwrap();
    let (mut x0, mut x1) = (pa[0], pb[0]);
    if x0 > x1 {
        std::mem::swap(&mut x0, &mut x1);
    }
    let (mut y0, mut y1) = (pa[1], pb[1]);
    if y0 > y1 {
        std::mem::swap(&mut y0, &mut y1);
    }
    ret_box2d(fcinfo, &Box2d { xmin: x0, xmax: x1, ymin: y0, ymax: y1, ..Default::default() })
}

fn fc_box3d_construct(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let a = arg_bytes(fcinfo, 0)?;
    let b = arg_bytes(fcinfo, 1)?;
    let ga = gser::deserialize(&a).map_err(lwe)?;
    let gb = gser::deserialize(&b).map_err(lwe)?;
    if ga.typ != lw::POINTTYPE || gb.typ != lw::POINTTYPE {
        return Err(err("BOX3D_construct: args must be points"));
    }
    if ga.is_empty() || gb.is_empty() {
        return Err(err("BOX3D_construct: args can not be empty points"));
    }
    srid_mismatch("BOX3D_construct", &a, &b)?;
    let pa = first_point(&ga).unwrap();
    let pb = first_point(&gb).unwrap();
    let r = Box3d {
        xmin: pa[0],
        ymin: pa[1],
        zmin: pa[2],
        xmax: pb[0],
        ymax: pb[1],
        zmax: pb[2],
        srid: ga.srid,
    };
    ret_box3d(fcinfo, &r)
}

fn fc_box3d_xmin(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_box3d(fcinfo, 0);
    Ok(Datum::from_f64(fmin(b.xmin, b.xmax)))
}
fn fc_box3d_ymin(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_box3d(fcinfo, 0);
    Ok(Datum::from_f64(fmin(b.ymin, b.ymax)))
}
fn fc_box3d_zmin(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_box3d(fcinfo, 0);
    Ok(Datum::from_f64(fmin(b.zmin, b.zmax)))
}
fn fc_box3d_xmax(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_box3d(fcinfo, 0);
    Ok(Datum::from_f64(fmax(b.xmin, b.xmax)))
}
fn fc_box3d_ymax(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_box3d(fcinfo, 0);
    Ok(Datum::from_f64(fmax(b.ymin, b.ymax)))
}
fn fc_box3d_zmax(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_box3d(fcinfo, 0);
    Ok(Datum::from_f64(fmax(b.zmin, b.zmax)))
}

/// `Min`/`Max` de PostgreSQL: `((a) < (b) ? (a) : (b))`.
fn fmin(a: f64, b: f64) -> f64 {
    if a < b {
        a
    } else {
        b
    }
}
fn fmax(a: f64, b: f64) -> f64 {
    if a > b {
        a
    } else {
        b
    }
}

// ---------------------------------------------------------------------------
// Combinación de cajas (agregados ST_Extent / ST_3DExtent)
// ---------------------------------------------------------------------------

fn fc_box3d_combine(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let box_null = fcinfo.argisnull(0);
    let geom_null = fcinfo.argisnull(1);
    if box_null && geom_null {
        return Ok(ret_null(fcinfo));
    }
    if geom_null {
        let b = arg_box3d(fcinfo, 0);
        return ret_box3d(fcinfo, &b);
    }
    let gbytes = arg_bytes(fcinfo, 1)?;
    let g = gser::deserialize(&gbytes).map_err(lwe)?;
    let gbox = calc_box(&g);
    let gb = match gbox {
        None => {
            if box_null {
                return Ok(ret_null(fcinfo));
            }
            let b = arg_box3d(fcinfo, 0);
            return ret_box3d(fcinfo, &b);
        }
        Some(gb) => gb,
    };
    if box_null {
        let mut r = Box3d::from_gbox(&gb);
        r.srid = g.srid;
        return ret_box3d(fcinfo, &r);
    }
    let b = arg_box3d(fcinfo, 0);
    let r = Box3d {
        xmax: fmax(b.xmax, gb.xmax),
        ymax: fmax(b.ymax, gb.ymax),
        zmax: fmax(b.zmax, gb.zmax),
        xmin: fmin(b.xmin, gb.xmin),
        ymin: fmin(b.ymin, gb.ymin),
        zmin: fmin(b.zmin, gb.zmin),
        srid: g.srid,
    };
    ret_box3d(fcinfo, &r)
}

fn fc_box3d_combine_box3d(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let n0 = fcinfo.argisnull(0);
    let n1 = fcinfo.argisnull(1);
    if n0 && n1 {
        return Ok(ret_null(fcinfo));
    }
    if n1 {
        let b = arg_box3d(fcinfo, 0);
        return ret_box3d(fcinfo, &b);
    }
    if n0 {
        let b = arg_box3d(fcinfo, 1);
        return ret_box3d(fcinfo, &b);
    }
    let a = arg_box3d(fcinfo, 0);
    let b = arg_box3d(fcinfo, 1);
    let r = Box3d {
        xmax: fmax(a.xmax, b.xmax),
        ymax: fmax(a.ymax, b.ymax),
        zmax: fmax(a.zmax, b.zmax),
        xmin: fmin(a.xmin, b.xmin),
        ymin: fmin(a.ymin, b.ymin),
        zmin: fmin(a.zmin, b.zmin),
        srid: a.srid,
    };
    ret_box3d(fcinfo, &r)
}

fn fc_box2d_combine(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let n0 = fcinfo.argisnull(0);
    let n1 = fcinfo.argisnull(1);
    if n0 && n1 {
        return Ok(ret_null(fcinfo));
    }
    if n0 {
        let g = arg_bytes(fcinfo, 1)?;
        return match crate::gist::bbox::get_gbox(&g) {
            None => Ok(ret_null(fcinfo)),
            Some(gb) => ret_box2d(fcinfo, &Box2d::from_gbox(&gb)),
        };
    }
    if n1 {
        let b = arg_box2d(fcinfo, 0);
        return ret_box2d(fcinfo, &b);
    }
    let g = arg_bytes(fcinfo, 1)?;
    let a = arg_box2d(fcinfo, 0);
    match crate::gist::bbox::get_gbox(&g) {
        None => ret_box2d(fcinfo, &a),
        Some(gb) => {
            // C solo copia xmax..ymin en un GBOX recién reservado (resto sin definir).
            let r = Box2d {
                xmax: fmax(a.xmax, gb.xmax),
                ymax: fmax(a.ymax, gb.ymax),
                xmin: fmin(a.xmin, gb.xmin),
                ymin: fmin(a.ymin, gb.ymin),
                ..Default::default()
            };
            ret_box2d(fcinfo, &r)
        }
    }
}

// ---------------------------------------------------------------------------
// Geometrías derivadas de la caja: ST_Envelope, ST_MakeEnvelope, ST_Expand
// ---------------------------------------------------------------------------

fn fc_lwgeom_envelope(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let bytes = arg_bytes(fcinfo, 0)?;
    let g = gser::deserialize(&bytes).map_err(lwe)?;
    let b = match calc_box(&g) {
        None => return ret_varlena(fcinfo, &bytes),
        Some(b) => b,
    };
    let srid = g.srid;
    let out = if b.xmin == b.xmax && b.ymin == b.ymax {
        pts_geom(lw::POINTTYPE, srid, false, vec![b.xmin, b.ymin])
    } else if b.xmin == b.xmax || b.ymin == b.ymax {
        pts_geom(lw::LINETYPE, srid, false, vec![b.xmin, b.ymin, b.xmax, b.ymax])
    } else {
        rect_poly(
            srid,
            false,
            [
                [b.xmin, b.ymin, 0.0],
                [b.xmin, b.ymax, 0.0],
                [b.xmax, b.ymax, 0.0],
                [b.xmax, b.ymin, 0.0],
            ],
        )
    };
    ret_geom(fcinfo, &out)
}

fn fc_st_makeenvelope(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let (x1, y1, x2, y2) = (fcinfo.arg_f64(0), fcinfo.arg_f64(1), fcinfo.arg_f64(2), fcinfo.arg_f64(3));
    let srid = if fcinfo.nargs > 4 { fcinfo.arg_i32(4) } else { SRID_UNKNOWN };
    let g = rect_poly(
        srid,
        false,
        [[x1, y1, 0.0], [x1, y2, 0.0], [x2, y2, 0.0], [x2, y1, 0.0]],
    );
    ret_geom(fcinfo, &g)
}

fn fc_lwgeom_expand(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let bytes = arg_bytes(fcinfo, 0)?;
    let g = gser::deserialize(&bytes).map_err(lwe)?;
    let mut b = match calc_box(&g) {
        None => return ret_varlena(fcinfo, &bytes),
        Some(b) => b,
    };
    if fcinfo.nargs == 2 {
        let d = fcinfo.arg_f64(1);
        b.xmin -= d;
        b.xmax += d;
        b.ymin -= d;
        b.ymax += d;
        if b.z {
            b.zmin -= d;
            b.zmax += d;
        }
        if b.m {
            b.mmin -= d;
            b.mmax += d;
        }
    } else {
        let (dx, dy, dz, dm) = (fcinfo.arg_f64(1), fcinfo.arg_f64(2), fcinfo.arg_f64(3), fcinfo.arg_f64(4));
        b.xmin -= dx;
        b.xmax += dx;
        b.ymin -= dy;
        b.ymax += dy;
        if b.z {
            b.zmin -= dz;
            b.zmax += dz;
        }
        if b.m {
            b.mmin -= dm;
            b.mmax += dm;
        }
    }
    let p = |x: f64, y: f64, z: f64, m: f64| -> Vec<f64> {
        let mut v = vec![x, y];
        if g.z {
            v.push(z);
        }
        if g.m {
            v.push(m);
        }
        v
    };
    let mut pts = Vec::new();
    let p1 = p(b.xmin, b.ymin, b.zmin, b.mmin);
    pts.extend_from_slice(&p1);
    pts.extend(p(b.xmin, b.ymax, b.zmin, b.mmin));
    pts.extend(p(b.xmax, b.ymax, b.zmax, b.mmax));
    pts.extend(p(b.xmax, b.ymin, b.zmax, b.mmax));
    pts.extend_from_slice(&p1);
    let poly = Geom {
        typ: lw::POLYGONTYPE,
        srid: g.srid,
        z: g.z,
        m: g.m,
        body: Body::Rings(vec![PtArray { z: g.z, m: g.m, pts }]),
    };
    ret_geom(fcinfo, &poly)
}

// ---------------------------------------------------------------------------
// Registro
// ---------------------------------------------------------------------------

pub fn lookup(name: &str) -> Option<PGFunction> {
    macro_rules! w {
        ($f:ident) => {{
            fn wrapped(f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
                lw::take_notices();
                let r = $f(f, fcinfo);
                crate::flush_notices();
                r
            }
            wrapped as PGFunction
        }};
    }
    Some(match name {
        "BOX2D_in" => w!(fc_box2d_in),
        "BOX2D_out" => w!(fc_box2d_out),
        "BOX3D_in" => w!(fc_box3d_in),
        "BOX3D_out" => w!(fc_box3d_out),
        "LWGEOM_to_BOX2D" => w!(fc_lwgeom_to_box2d),
        "LWGEOM_to_BOX2DF" => w!(fc_lwgeom_to_box2df),
        "LWGEOM_to_BOX3D" => w!(fc_lwgeom_to_box3d),
        "BOX2D_to_BOX3D" => w!(fc_box2d_to_box3d),
        "BOX3D_to_BOX2D" => w!(fc_box3d_to_box2d),
        "BOX2D_to_LWGEOM" => w!(fc_box2d_to_lwgeom),
        "BOX3D_to_LWGEOM" => w!(fc_box3d_to_lwgeom),
        "BOX2D_expand" => w!(fc_box2d_expand),
        "BOX3D_expand" => w!(fc_box3d_expand),
        "BOX2D_construct" => w!(fc_box2d_construct),
        "BOX3D_construct" => w!(fc_box3d_construct),
        "BOX3D_xmin" => w!(fc_box3d_xmin),
        "BOX3D_ymin" => w!(fc_box3d_ymin),
        "BOX3D_zmin" => w!(fc_box3d_zmin),
        "BOX3D_xmax" => w!(fc_box3d_xmax),
        "BOX3D_ymax" => w!(fc_box3d_ymax),
        "BOX3D_zmax" => w!(fc_box3d_zmax),
        "BOX3D_combine" => w!(fc_box3d_combine),
        "BOX3D_combine_BOX3D" => w!(fc_box3d_combine_box3d),
        "BOX2D_combine" => w!(fc_box2d_combine),
        "LWGEOM_envelope" => w!(fc_lwgeom_envelope),
        "ST_MakeEnvelope" => w!(fc_st_makeenvelope),
        "LWGEOM_expand" => w!(fc_lwgeom_expand),
        _ => return None,
    })
}
