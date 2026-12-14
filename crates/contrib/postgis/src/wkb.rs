//! WKB / EWKB / HEXEWKB (lwin_wkb.c y lwout_wkb.c).

use crate::lw::*;

pub const WKB_ISO: u8 = 0x01;
pub const WKB_EXTENDED: u8 = 0x04;
pub const WKB_NDR: u8 = 0x08;
pub const WKB_XDR: u8 = 0x10;
pub const WKB_NO_SRID: u8 = 0x80;

const WKBZOFFSET: u32 = 0x8000_0000;
const WKBMOFFSET: u32 = 0x4000_0000;
const WKBSRIDFLAG: u32 = 0x2000_0000;

pub const CHECK_MINPOINTS: u8 = 1;
pub const CHECK_ODD: u8 = 2;
pub const CHECK_CLOSURE: u8 = 4;
pub const CHECK_ZCLOSURE: u8 = 8;
pub const CHECK_NONE: u8 = 0;
pub const CHECK_ALL: u8 = CHECK_MINPOINTS | CHECK_ODD | CHECK_CLOSURE;

const MAX_DEPTH: u8 = 200;

// ---------------------------------------------------------------------------
// Hex
// ---------------------------------------------------------------------------

pub fn bytes_from_hex(hex: &[u8]) -> LwResult<Vec<u8>> {
    if hex.len() % 2 != 0 {
        return lwerr(format!(
            "Invalid hex string, length ({}) has to be a multiple of two!",
            hex.len()
        ));
    }
    fn val(c: u8) -> Option<u8> {
        match c {
            b'0'..=b'9' => Some(c - b'0'),
            b'A'..=b'F' => Some(c - b'A' + 10),
            b'a'..=b'f' => Some(c - b'a' + 10),
            _ => None,
        }
    }
    let mut out = Vec::with_capacity(hex.len() / 2);
    for pair in hex.chunks_exact(2) {
        let h1 = match val(pair[0]) {
            Some(v) => v,
            None => return lwerr(format!("Invalid hex character ({}) encountered", pair[0] as char)),
        };
        let h2 = match val(pair[1]) {
            Some(v) => v,
            None => return lwerr(format!("Invalid hex character ({}) encountered", pair[1] as char)),
        };
        out.push((h1 << 4) | h2);
    }
    Ok(out)
}

pub fn hex_from_bytes(b: &[u8]) -> Vec<u8> {
    const H: &[u8; 16] = b"0123456789ABCDEF";
    let mut o = Vec::with_capacity(b.len() * 2);
    for &x in b {
        o.push(H[(x >> 4) as usize]);
        o.push(H[(x & 15) as usize]);
    }
    o
}

// ---------------------------------------------------------------------------
// Lectura
// ---------------------------------------------------------------------------

struct St<'a> {
    wkb: &'a [u8],
    pos: usize,
    srid: i32,
    swap: bool,
    check: u8,
    lwtype: u8,
    z: bool,
    m: bool,
    has_srid: bool,
    depth: u8,
}

impl<'a> St<'a> {
    fn need(&self, n: usize) -> LwResult<()> {
        if self.pos.checked_add(n).map_or(true, |e| e > self.wkb.len()) {
            return lwerr("WKB structure does not match expected size!");
        }
        Ok(())
    }
    fn byte(&mut self) -> LwResult<u8> {
        self.need(1)?;
        let b = self.wkb[self.pos];
        self.pos += 1;
        Ok(b)
    }
    fn int(&mut self) -> LwResult<u32> {
        self.need(4)?;
        let mut a = [0u8; 4];
        a.copy_from_slice(&self.wkb[self.pos..self.pos + 4]);
        self.pos += 4;
        Ok(if self.swap { u32::from_be_bytes(a) } else { u32::from_le_bytes(a) })
    }
    fn double(&mut self) -> f64 {
        let mut a = [0u8; 8];
        a.copy_from_slice(&self.wkb[self.pos..self.pos + 8]);
        self.pos += 8;
        if self.swap {
            f64::from_be_bytes(a)
        } else {
            f64::from_le_bytes(a)
        }
    }
    fn ndims(&self) -> usize {
        2 + self.z as usize + self.m as usize
    }

    fn set_type(&mut self, wkb_type: u32) -> LwResult<()> {
        self.z = false;
        self.m = false;
        self.has_srid = false;
        if wkb_type & 0xF000_0000 != 0 {
            if wkb_type & WKBZOFFSET != 0 {
                self.z = true;
            }
            if wkb_type & WKBMOFFSET != 0 {
                self.m = true;
            }
            if wkb_type & WKBSRIDFLAG != 0 {
                self.has_srid = true;
            }
        }
        let t = wkb_type & 0x0FFF_FFFF;
        if t >= 4000 {
            return lwerr(format!("Unknown WKB type ({})!", t as i32));
        }
        let simple = t % 1000;
        if (3000..4000).contains(&t) {
            self.z = true;
            self.m = true;
        } else if (2000..3000).contains(&t) {
            self.m = true;
        } else if (1000..2000).contains(&t) {
            self.z = true;
        }
        self.lwtype = match simple {
            1 => POINTTYPE,
            2 => LINETYPE,
            3 => POLYGONTYPE,
            4 => MULTIPOINTTYPE,
            5 => MULTILINETYPE,
            6 => MULTIPOLYGONTYPE,
            7 => COLLECTIONTYPE,
            8 => CIRCSTRINGTYPE,
            9 => COMPOUNDTYPE,
            10 => CURVEPOLYTYPE,
            11 => MULTICURVETYPE,
            12 => MULTISURFACETYPE,
            15 => POLYHEDRALSURFACETYPE,
            16 => TINTYPE,
            17 => TRIANGLETYPE,
            13 => CURVEPOLYTYPE,
            14 => MULTICURVETYPE,
            _ => {
                return lwerr(format!(
                    "Unknown WKB type ({})! Full WKB type number was ({}).",
                    simple, t as i32
                ))
            }
        };
        Ok(())
    }

    fn ptarray(&mut self) -> LwResult<PtArray> {
        let np = self.int()?;
        let maxpoints = u32::MAX / 8 / 4;
        if np > maxpoints {
            return lwerr(format!("Pointarray length ({}) is too large", np as i32));
        }
        let nd = self.ndims();
        let mut pa = PtArray::new(self.z, self.m);
        if np == 0 {
            return Ok(pa);
        }
        self.need(np as usize * nd * 8)?;
        pa.pts.reserve(np as usize * nd);
        for _ in 0..np as usize * nd {
            pa.pts.push(self.double());
        }
        Ok(pa)
    }

    fn point(&mut self) -> LwResult<Geom> {
        let nd = self.ndims();
        self.need(nd * 8)?;
        let mut pa = PtArray::new(self.z, self.m);
        for _ in 0..nd {
            pa.pts.push(self.double());
        }
        if pa.pts[0].is_nan() && pa.pts[1].is_nan() {
            return Ok(Geom::empty(POINTTYPE, self.srid, self.z, self.m));
        }
        Ok(Geom { typ: POINTTYPE, srid: self.srid, z: self.z, m: self.m, body: Body::Pts(pa) })
    }

    fn line(&mut self) -> LwResult<Geom> {
        let pa = self.ptarray()?;
        if pa.npoints() == 0 {
            return Ok(Geom::empty(LINETYPE, self.srid, self.z, self.m));
        }
        if self.check & CHECK_MINPOINTS != 0 && pa.npoints() < 2 {
            return lwerr(format!("{} must have at least two points", lwtype_name(self.lwtype)));
        }
        Ok(Geom { typ: LINETYPE, srid: self.srid, z: self.z, m: self.m, body: Body::Pts(pa) })
    }

    fn circ(&mut self) -> LwResult<Geom> {
        let pa = self.ptarray()?;
        if pa.npoints() == 0 {
            return Ok(Geom::empty(CIRCSTRINGTYPE, self.srid, self.z, self.m));
        }
        if self.check & CHECK_MINPOINTS != 0 && pa.npoints() < 3 {
            return lwerr(format!("{} must have at least three points", lwtype_name(self.lwtype)));
        }
        if self.check & CHECK_ODD != 0 && pa.npoints() % 2 == 0 {
            return lwerr(format!("{} must have an odd number of points", lwtype_name(self.lwtype)));
        }
        if pa.npoints() % 2 != 1 || pa.npoints() < 3 {
            crate::lw::push_notice(format!("lwcircstring_construct: invalid point count {}", pa.npoints()));
        }
        Ok(Geom { typ: CIRCSTRINGTYPE, srid: self.srid, z: self.z, m: self.m, body: Body::Pts(pa) })
    }

    fn poly(&mut self) -> LwResult<Geom> {
        let nrings = self.int()?;
        let mut rings = Vec::new();
        if nrings == 0 {
            return Ok(Geom::empty(POLYGONTYPE, self.srid, self.z, self.m));
        }
        for _ in 0..nrings {
            let pa = self.ptarray()?;
            if self.check & CHECK_MINPOINTS != 0 && pa.npoints() < 4 {
                return lwerr(format!(
                    "{} must have at least four points in each ring",
                    lwtype_name(self.lwtype)
                ));
            }
            if self.check & CHECK_CLOSURE != 0 && !is_closed_2d(&pa) {
                return lwerr(format!("{} must have closed rings", lwtype_name(self.lwtype)));
            }
            if pa.npoints() == 0 {
                continue;
            }
            rings.push(pa);
        }
        Ok(Geom { typ: POLYGONTYPE, srid: self.srid, z: self.z, m: self.m, body: Body::Rings(rings) })
    }

    fn triangle(&mut self) -> LwResult<Geom> {
        let nrings = self.int()?;
        if nrings == 0 {
            return Ok(Geom::empty(TRIANGLETYPE, self.srid, self.z, self.m));
        }
        if nrings != 1 {
            return lwerr(format!("Triangle has wrong number of rings: {}", nrings as i32));
        }
        let pa = self.ptarray()?;
        if self.check & CHECK_MINPOINTS != 0 && pa.npoints() < 4 {
            return lwerr(format!("{} must have at least four points", lwtype_name(self.lwtype)));
        }
        if self.check & CHECK_ZCLOSURE != 0 && !is_closed_z(&pa) {
            return lwerr(format!("{} must have closed rings", lwtype_name(self.lwtype)));
        }
        Ok(Geom { typ: TRIANGLETYPE, srid: self.srid, z: self.z, m: self.m, body: Body::Pts(pa) })
    }

    fn collection(&mut self) -> LwResult<Geom> {
        let ngeoms = self.int()?;
        let ty = self.lwtype;
        let mut col = Geom::empty(ty, self.srid, self.z, self.m);
        if ngeoms == 0 {
            return Ok(col);
        }
        if ty == POLYHEDRALSURFACETYPE {
            self.check |= CHECK_ZCLOSURE;
        }
        self.depth += 1;
        if self.depth >= MAX_DEPTH {
            return lwerr(if ty == CURVEPOLYTYPE {
                "Geometry has too many chained curves"
            } else {
                "Geometry has too many chained collections"
            });
        }
        for _ in 0..ngeoms {
            let g = self.geom()?;
            if ty == CURVEPOLYTYPE {
                if !(g.typ == LINETYPE || g.typ == CIRCSTRINGTYPE || g.typ == COMPOUNDTYPE) {
                    return lwerr("Unable to add geometry (0x0) to curvepoly (0x0)");
                }
                if let Body::Coll(c) = &mut col.body {
                    c.push(g);
                }
            } else {
                col.add_geom(g)?;
            }
        }
        self.depth -= 1;
        Ok(col)
    }

    fn geom(&mut self) -> LwResult<Geom> {
        let endian = self.byte()?;
        if endian != 1 && endian != 0 {
            return lwerr("Invalid endian flag value encountered.");
        }
        self.swap = endian == 0;
        let t = self.int()?;
        self.set_type(t)?;
        if self.has_srid {
            self.srid = clamp_srid(self.int()? as i32);
        }
        match self.lwtype {
            POINTTYPE => self.point(),
            LINETYPE => self.line(),
            CIRCSTRINGTYPE => self.circ(),
            POLYGONTYPE => self.poly(),
            TRIANGLETYPE => self.triangle(),
            _ => self.collection(),
        }
    }
}

fn is_closed_2d(pa: &PtArray) -> bool {
    let n = pa.npoints();
    if n <= 1 {
        return n != 0;
    }
    let a = pa.point(0);
    let b = pa.point(n - 1);
    a[0].to_bits() == b[0].to_bits() && a[1].to_bits() == b[1].to_bits()
}

pub fn is_closed_3d(pa: &PtArray) -> bool {
    let n = pa.npoints();
    if n <= 1 {
        return n != 0;
    }
    let a = pa.point(0);
    let b = pa.point(n - 1);
    (0..3).all(|i| a[i].to_bits() == b[i].to_bits())
}

pub fn is_closed_z(pa: &PtArray) -> bool {
    if pa.z {
        is_closed_3d(pa)
    } else {
        is_closed_2d(pa)
    }
}

pub fn is_closed_2d_pub(pa: &PtArray) -> bool {
    is_closed_2d(pa)
}

/// `lwgeom_from_wkb`. `Ok(None)` cuando la entrada está vacía.
pub fn from_wkb(wkb: &[u8], check: u8) -> LwResult<Option<Geom>> {
    if wkb.is_empty() {
        return Ok(None);
    }
    let mut s = St {
        wkb,
        pos: 0,
        srid: SRID_UNKNOWN,
        swap: false,
        check,
        lwtype: 0,
        z: false,
        m: false,
        has_srid: false,
        depth: 1,
    };
    s.geom().map(Some)
}

// ---------------------------------------------------------------------------
// Escritura
// ---------------------------------------------------------------------------

struct W {
    out: Vec<u8>,
    ndr: bool,
}

impl W {
    fn int(&mut self, v: u32) {
        if self.ndr {
            self.out.extend_from_slice(&v.to_le_bytes());
        } else {
            self.out.extend_from_slice(&v.to_be_bytes());
        }
    }
    fn dbl(&mut self, d: f64) {
        if self.ndr {
            self.out.extend_from_slice(&d.to_le_bytes());
        } else {
            self.out.extend_from_slice(&d.to_be_bytes());
        }
    }
    fn nan(&mut self) {
        if self.ndr {
            self.out.extend_from_slice(&[0, 0, 0, 0, 0, 0, 0xf8, 0x7f]);
        } else {
            self.out.extend_from_slice(&[0x7f, 0xf8, 0, 0, 0, 0, 0, 0]);
        }
    }
    fn endian(&mut self) {
        self.out.push(self.ndr as u8);
    }
}

fn needs_srid(g: &Geom, variant: u8) -> bool {
    if variant & WKB_NO_SRID != 0 {
        return false;
    }
    variant & WKB_EXTENDED != 0 && g.srid != SRID_UNKNOWN
}

fn wkb_type(g: &Geom, variant: u8) -> LwResult<u32> {
    let mut t = match g.typ {
        POINTTYPE => 1,
        LINETYPE => 2,
        POLYGONTYPE => 3,
        MULTIPOINTTYPE => 4,
        MULTILINETYPE => 5,
        MULTIPOLYGONTYPE => 6,
        COLLECTIONTYPE => 7,
        CIRCSTRINGTYPE => 8,
        COMPOUNDTYPE => 9,
        CURVEPOLYTYPE => 10,
        MULTICURVETYPE => 11,
        MULTISURFACETYPE => 12,
        POLYHEDRALSURFACETYPE => 15,
        TINTYPE => 16,
        TRIANGLETYPE => 17,
        _ => {
            return lwerr(format!("lwgeom_wkb_type: Unsupported geometry type: {}", lwtype_name(g.typ)))
        }
    };
    if variant & WKB_EXTENDED != 0 {
        if g.z {
            t |= WKBZOFFSET;
        }
        if g.m {
            t |= WKBMOFFSET;
        }
        if needs_srid(g, variant) {
            t |= WKBSRIDFLAG;
        }
    } else if variant & WKB_ISO != 0 {
        if g.z {
            t += 1000;
        }
        if g.m {
            t += 2000;
        }
    }
    Ok(t)
}

fn empty_to_wkb(g: &Geom, w: &mut W, variant: u8) -> LwResult<()> {
    let t = wkb_type(g, variant)?;
    w.endian();
    w.int(t);
    if needs_srid(g, variant) {
        w.int(g.srid as u32);
    }
    if g.typ == POINTTYPE {
        let nd = match &g.body {
            Body::Pts(p) => p.ndims(),
            _ => g.ndims(),
        };
        for _ in 0..nd {
            w.nan();
        }
    } else {
        w.int(0);
    }
    Ok(())
}

fn pa_to_wkb(pa: &PtArray, w: &mut W, variant: u8, with_npoints: bool) {
    let dims = if variant & (WKB_ISO | WKB_EXTENDED) != 0 { pa.ndims() } else { 2 };
    let nd = pa.ndims();
    if with_npoints {
        w.int(pa.npoints() as u32);
    }
    for i in 0..pa.npoints() {
        let p = pa.point(i);
        for j in 0..dims.min(nd) {
            w.dbl(p[j]);
        }
    }
}

fn geom_to_wkb(g: &Geom, w: &mut W, variant: u8) -> LwResult<()> {
    let ext = variant & WKB_EXTENDED != 0;
    if g.is_empty() && !ext {
        return empty_to_wkb(g, w, variant);
    }
    match &g.body {
        Body::Pts(pa) => {
            if ext && g.is_empty() {
                return empty_to_wkb(g, w, variant);
            }
            w.endian();
            let t = wkb_type(g, variant)?;
            w.int(t);
            if needs_srid(g, variant) {
                w.int(g.srid as u32);
            }
            match g.typ {
                POINTTYPE => pa_to_wkb(pa, w, variant, false),
                TRIANGLETYPE => {
                    w.int(1);
                    pa_to_wkb(pa, w, variant, true);
                }
                _ => pa_to_wkb(pa, w, variant, true),
            }
        }
        Body::Rings(rings) => {
            if ext && g.is_empty() {
                return empty_to_wkb(g, w, variant);
            }
            w.endian();
            let t = wkb_type(g, variant)?;
            w.int(t);
            if needs_srid(g, variant) {
                w.int(g.srid as u32);
            }
            w.int(rings.len() as u32);
            for r in rings {
                pa_to_wkb(r, w, variant, true);
            }
        }
        Body::Coll(subs) => {
            w.endian();
            let t = wkb_type(g, variant)?;
            w.int(t);
            if needs_srid(g, variant) {
                w.int(g.srid as u32);
            }
            w.int(subs.len() as u32);
            for s in subs {
                geom_to_wkb(s, w, variant | WKB_NO_SRID)?;
            }
        }
    }
    Ok(())
}

/// `lwgeom_to_wkb_buffer` (binario). Sin XDR ni NDR (o con ambos) elige NDR.
pub fn to_wkb(g: &Geom, variant: u8) -> LwResult<Vec<u8>> {
    let ndr = variant & (WKB_NDR | WKB_XDR) != WKB_XDR;
    let mut w = W { out: Vec::new(), ndr };
    geom_to_wkb(g, &mut w, variant)?;
    Ok(w.out)
}

pub fn to_hexwkb(g: &Geom, variant: u8) -> LwResult<Vec<u8>> {
    Ok(hex_from_bytes(&to_wkb(g, variant)?))
}
