//! Núcleo del modelo liblwgeom: geometrías, arreglos de puntos con banderas Z/M,
//! SRID y cálculo de GBOX cartesiano. Equivale a liblwgeom.h / lwgeom.c / gbox.c.

pub const POINTTYPE: u8 = 1;
pub const LINETYPE: u8 = 2;
pub const POLYGONTYPE: u8 = 3;
pub const MULTIPOINTTYPE: u8 = 4;
pub const MULTILINETYPE: u8 = 5;
pub const MULTIPOLYGONTYPE: u8 = 6;
pub const COLLECTIONTYPE: u8 = 7;
pub const CIRCSTRINGTYPE: u8 = 8;
pub const COMPOUNDTYPE: u8 = 9;
pub const CURVEPOLYTYPE: u8 = 10;
pub const MULTICURVETYPE: u8 = 11;
pub const MULTISURFACETYPE: u8 = 12;
pub const POLYHEDRALSURFACETYPE: u8 = 13;
pub const TRIANGLETYPE: u8 = 14;
pub const TINTYPE: u8 = 15;

pub const SRID_UNKNOWN: i32 = 0;
pub const SRID_MAXIMUM: i32 = 999999;
pub const SRID_USER_MAXIMUM: i32 = 998999;

/// Error de liblwgeom (`lwerror`): llega a Postgres como ERROR XX000.
#[derive(Debug, Clone)]
pub struct LwErr(pub String);

pub type LwResult<T> = Result<T, LwErr>;

pub fn lwerr<T>(msg: impl Into<String>) -> LwResult<T> {
    Err(LwErr(msg.into()))
}

pub fn lwtype_name(t: u8) -> &'static str {
    match t {
        1 => "Point",
        2 => "LineString",
        3 => "Polygon",
        4 => "MultiPoint",
        5 => "MultiLineString",
        6 => "MultiPolygon",
        7 => "GeometryCollection",
        8 => "CircularString",
        9 => "CompoundCurve",
        10 => "CurvePolygon",
        11 => "MultiCurve",
        12 => "MultiSurface",
        13 => "PolyhedralSurface",
        14 => "Triangle",
        15 => "Tin",
        0 => "Unknown",
        _ => "Invalid type",
    }
}

pub fn lwtype_is_collection(t: u8) -> bool {
    matches!(
        t,
        MULTIPOINTTYPE
            | MULTILINETYPE
            | MULTIPOLYGONTYPE
            | COLLECTIONTYPE
            | COMPOUNDTYPE
            | CURVEPOLYTYPE
            | MULTICURVETYPE
            | MULTISURFACETYPE
            | POLYHEDRALSURFACETYPE
            | TINTYPE
    )
}

/// `lwtype_multitype` (tabla MULTITYPE de lwgeom.c).
pub fn lwtype_multitype(t: u8) -> u8 {
    match t {
        POINTTYPE | MULTIPOINTTYPE => MULTIPOINTTYPE,
        LINETYPE | MULTILINETYPE => MULTILINETYPE,
        POLYGONTYPE | MULTIPOLYGONTYPE => MULTIPOLYGONTYPE,
        COLLECTIONTYPE => COLLECTIONTYPE,
        CIRCSTRINGTYPE | COMPOUNDTYPE | MULTICURVETYPE => MULTICURVETYPE,
        CURVEPOLYTYPE | MULTISURFACETYPE => MULTISURFACETYPE,
        POLYHEDRALSURFACETYPE => POLYHEDRALSURFACETYPE,
        TRIANGLETYPE | TINTYPE => TINTYPE,
        _ => 0,
    }
}

pub fn lwcollection_allows_subtype(coll: u8, sub: u8) -> bool {
    match coll {
        COLLECTIONTYPE => true,
        MULTIPOINTTYPE => sub == POINTTYPE,
        MULTILINETYPE => sub == LINETYPE,
        MULTIPOLYGONTYPE => sub == POLYGONTYPE,
        COMPOUNDTYPE => sub == LINETYPE || sub == CIRCSTRINGTYPE,
        CURVEPOLYTYPE | MULTICURVETYPE => {
            sub == CIRCSTRINGTYPE || sub == LINETYPE || sub == COMPOUNDTYPE
        }
        MULTISURFACETYPE => sub == POLYGONTYPE || sub == CURVEPOLYTYPE,
        POLYHEDRALSURFACETYPE => sub == POLYGONTYPE,
        TINTYPE => sub == TRIANGLETYPE,
        _ => false,
    }
}

thread_local! {
    /// Avisos de `lwnotice` pendientes de emitir (los backends son hilos).
    static NOTICES: std::cell::RefCell<Vec<String>> = const { std::cell::RefCell::new(Vec::new()) };
}

pub fn push_notice(msg: String) {
    NOTICES.with(|n| n.borrow_mut().push(msg));
}

/// Vacía los avisos acumulados desde la última llamada.
pub fn take_notices() -> Vec<String> {
    NOTICES.with(|n| std::mem::take(&mut *n.borrow_mut()))
}

/// `clamp_srid`, con sus NOTICE en cola.
pub fn clamp_srid(srid: i32) -> i32 {
    let mut newsrid = srid;
    if newsrid <= 0 {
        if newsrid != SRID_UNKNOWN {
            newsrid = SRID_UNKNOWN;
            push_notice(format!(
                "SRID value {} converted to the officially unknown SRID value {}",
                srid, newsrid
            ));
        }
    } else if srid > SRID_MAXIMUM {
        newsrid = SRID_USER_MAXIMUM + 1 + (srid % (SRID_MAXIMUM - SRID_USER_MAXIMUM - 1));
        push_notice(format!("SRID value {} > SRID_MAXIMUM converted to {}", srid, newsrid));
    }
    newsrid
}

#[derive(Clone, Debug)]
pub struct PtArray {
    pub z: bool,
    pub m: bool,
    /// Coordenadas intercaladas, ndims por punto.
    pub pts: Vec<f64>,
}

impl PtArray {
    pub fn new(z: bool, m: bool) -> PtArray {
        PtArray { z, m, pts: Vec::new() }
    }
    pub fn ndims(&self) -> usize {
        2 + self.z as usize + self.m as usize
    }
    pub fn npoints(&self) -> usize {
        self.pts.len() / self.ndims()
    }
    pub fn point(&self, i: usize) -> &[f64] {
        let n = self.ndims();
        &self.pts[i * n..(i + 1) * n]
    }
}

#[derive(Clone, Debug)]
pub enum Body {
    /// Point, LineString, CircularString, Triangle.
    Pts(PtArray),
    /// Polygon.
    Rings(Vec<PtArray>),
    /// Todas las colecciones.
    Coll(Vec<Geom>),
}

#[derive(Clone, Debug)]
pub struct Geom {
    pub typ: u8,
    pub srid: i32,
    pub z: bool,
    pub m: bool,
    pub body: Body,
}

impl Geom {
    pub fn ndims(&self) -> usize {
        2 + self.z as usize + self.m as usize
    }

    pub fn empty(typ: u8, srid: i32, z: bool, m: bool) -> Geom {
        let body = match typ {
            POINTTYPE | LINETYPE | CIRCSTRINGTYPE | TRIANGLETYPE => Body::Pts(PtArray::new(z, m)),
            POLYGONTYPE => Body::Rings(Vec::new()),
            _ => Body::Coll(Vec::new()),
        };
        Geom { typ, srid, z, m, body }
    }

    pub fn point2d(srid: i32, x: f64, y: f64) -> Geom {
        Geom {
            typ: POINTTYPE,
            srid,
            z: false,
            m: false,
            body: Body::Pts(PtArray { z: false, m: false, pts: vec![x, y] }),
        }
    }

    pub fn is_empty(&self) -> bool {
        match &self.body {
            Body::Pts(p) => p.npoints() < 1,
            Body::Rings(r) => r.is_empty() || r[0].npoints() < 1,
            Body::Coll(c) => c.iter().all(|g| g.is_empty()),
        }
    }

    pub fn count_vertices(&self) -> u32 {
        if self.is_empty() {
            return 0;
        }
        match &self.body {
            Body::Pts(p) => p.npoints() as u32,
            Body::Rings(r) => r.iter().map(|p| p.npoints() as u32).sum(),
            Body::Coll(c) => c.iter().map(|g| g.count_vertices()).sum(),
        }
    }

    /// `lwgeom_needs_bbox`.
    pub fn needs_bbox(&self) -> bool {
        match self.typ {
            POINTTYPE => false,
            LINETYPE => self.count_vertices() > 2,
            MULTIPOINTTYPE => !matches!(&self.body, Body::Coll(c) if c.len() == 1),
            MULTILINETYPE => {
                !(matches!(&self.body, Body::Coll(c) if c.len() == 1) && self.count_vertices() <= 2)
            }
            _ => true,
        }
    }

    /// `lwgeom_as_multi`.
    pub fn as_multi(&self) -> Geom {
        let mt = lwtype_multitype(self.typ);
        if mt == 0 || mt == self.typ {
            return self.clone();
        }
        if self.is_empty() {
            return Geom::empty(mt, self.srid, self.z, self.m);
        }
        let mut sub = self.clone();
        sub.srid = SRID_UNKNOWN;
        Geom { typ: mt, srid: self.srid, z: self.z, m: self.m, body: Body::Coll(vec![sub]) }
    }

    /// `lwcollection_add_lwgeom` (con la comprobación de subtipo).
    pub fn add_geom(&mut self, g: Geom) -> LwResult<()> {
        if !lwcollection_allows_subtype(self.typ, g.typ) {
            return lwerr(format!(
                "{} cannot contain {} element",
                lwtype_name(self.typ),
                lwtype_name(g.typ)
            ));
        }
        match &mut self.body {
            Body::Coll(c) => {
                c.push(g);
                Ok(())
            }
            _ => lwerr("Collection is in inconsistent state. Null memory but non-zero collection counts."),
        }
    }
}

// ---------------------------------------------------------------------------
// GBOX cartesiano
// ---------------------------------------------------------------------------

#[derive(Clone, Copy, Debug, Default)]
pub struct GBox {
    pub z: bool,
    pub m: bool,
    pub xmin: f64,
    pub xmax: f64,
    pub ymin: f64,
    pub ymax: f64,
    pub zmin: f64,
    pub zmax: f64,
    pub mmin: f64,
    pub mmax: f64,
}

fn fp_min(a: f64, b: f64) -> f64 {
    if a < b {
        a
    } else {
        b
    }
}
fn fp_max(a: f64, b: f64) -> f64 {
    if a > b {
        a
    } else {
        b
    }
}

fn gbox_merge(new: &GBox, merge: &mut GBox) -> bool {
    if (merge.z, merge.m) != (new.z, new.m) {
        return false;
    }
    if new.xmin < merge.xmin {
        merge.xmin = new.xmin;
    }
    if new.ymin < merge.ymin {
        merge.ymin = new.ymin;
    }
    if new.xmax > merge.xmax {
        merge.xmax = new.xmax;
    }
    if new.ymax > merge.ymax {
        merge.ymax = new.ymax;
    }
    if merge.z {
        if new.zmin < merge.zmin {
            merge.zmin = new.zmin;
        }
        if new.zmax > merge.zmax {
            merge.zmax = new.zmax;
        }
    }
    if merge.m {
        if new.mmin < merge.mmin {
            merge.mmin = new.mmin;
        }
        if new.mmax > merge.mmax {
            merge.mmax = new.mmax;
        }
    }
    true
}

pub(crate) fn ptarray_gbox(pa: &PtArray) -> Option<GBox> {
    let n = pa.npoints();
    if n == 0 {
        return None;
    }
    let nd = pa.ndims();
    let mut b = GBox { z: pa.z, m: pa.m, ..Default::default() };
    let p0 = pa.point(0);
    b.xmin = p0[0];
    b.xmax = p0[0];
    b.ymin = p0[1];
    b.ymax = p0[1];
    match nd {
        2 => {
            for i in 1..n {
                let p = pa.point(i);
                b.xmin = fp_min(b.xmin, p[0]);
                b.xmax = fp_max(b.xmax, p[0]);
                b.ymin = fp_min(b.ymin, p[1]);
                b.ymax = fp_max(b.ymax, p[1]);
            }
        }
        3 => {
            let (mut lo, mut hi) = (p0[2], p0[2]);
            for i in 1..n {
                let p = pa.point(i);
                b.xmin = fp_min(b.xmin, p[0]);
                b.xmax = fp_max(b.xmax, p[0]);
                b.ymin = fp_min(b.ymin, p[1]);
                b.ymax = fp_max(b.ymax, p[1]);
                lo = fp_min(lo, p[2]);
                hi = fp_max(hi, p[2]);
            }
            if pa.z {
                b.zmin = lo;
                b.zmax = hi;
            } else {
                b.mmin = lo;
                b.mmax = hi;
            }
        }
        _ => {
            b.zmin = p0[2];
            b.zmax = p0[2];
            b.mmin = p0[3];
            b.mmax = p0[3];
            for i in 1..n {
                let p = pa.point(i);
                b.xmin = fp_min(b.xmin, p[0]);
                b.xmax = fp_max(b.xmax, p[0]);
                b.ymin = fp_min(b.ymin, p[1]);
                b.ymax = fp_max(b.ymax, p[1]);
                b.zmin = fp_min(b.zmin, p[2]);
                b.zmax = fp_max(b.zmax, p[2]);
                b.mmin = fp_min(b.mmin, p[3]);
                b.mmax = fp_max(b.mmax, p[3]);
            }
        }
    }
    Some(b)
}

const EPSILON_SQLMM: f64 = 1e-8;

pub(crate) fn arc_center(p1: (f64, f64), p2: (f64, f64), p3: (f64, f64)) -> (f64, (f64, f64)) {
    if (p1.0 - p3.0).abs() < EPSILON_SQLMM && (p1.1 - p3.1).abs() < EPSILON_SQLMM {
        let cx = p1.0 + (p2.0 - p1.0) / 2.0;
        let cy = p1.1 + (p2.1 - p1.1) / 2.0;
        let cr = ((cx - p1.0) * (cx - p1.0) + (cy - p1.1) * (cy - p1.1)).sqrt();
        return (cr, (cx, cy));
    }
    let dx21 = p2.0 - p1.0;
    let dy21 = p2.1 - p1.1;
    let dx31 = p3.0 - p1.0;
    let dy31 = p3.1 - p1.1;
    let h21 = dx21 * dx21 + dy21 * dy21;
    let h31 = dx31 * dx31 + dy31 * dy31;
    let d = 2.0 * (dx21 * dy31 - dx31 * dy21);
    if d.abs() < EPSILON_SQLMM {
        return (-1.0, (0.0, 0.0));
    }
    let cx = p1.0 + (h21 * dy31 - h31 * dy21) / d;
    let cy = p1.1 - (h21 * dx31 - h31 * dx21) / d;
    let cr = ((cx - p1.0) * (cx - p1.0) + (cy - p1.1) * (cy - p1.1)).sqrt();
    (cr, (cx, cy))
}

pub(crate) fn segment_side(p1: (f64, f64), p2: (f64, f64), q: (f64, f64)) -> i32 {
    let side = (q.0 - p1.0) * (p2.1 - p1.1) - (p2.0 - p1.0) * (q.1 - p1.1);
    (side > 0.0) as i32 - (side < 0.0) as i32
}

pub(crate) fn arc_gbox_2d(a1: (f64, f64), a2: (f64, f64), a3: (f64, f64), g: &mut GBox) {
    let (r, c) = arc_center(a1, a2, a3);
    if r < 0.0 {
        g.xmin = fp_min(a1.0, a3.0);
        g.ymin = fp_min(a1.1, a3.1);
        g.xmax = fp_max(a1.0, a3.0);
        g.ymax = fp_max(a1.1, a3.1);
        return;
    }
    if a1.0 == a3.0 && a1.1 == a3.1 {
        g.xmin = c.0 - r;
        g.ymin = c.1 - r;
        g.xmax = c.0 + r;
        g.ymax = c.1 + r;
        return;
    }
    g.xmin = fp_min(a1.0, a3.0);
    g.ymin = fp_min(a1.1, a3.1);
    g.xmax = fp_max(a1.0, a3.0);
    g.ymax = fp_max(a1.1, a3.1);
    let xmin = (c.0 - r, c.1);
    let ymin = (c.0, c.1 - r);
    let xmax = (c.0 + r, c.1);
    let ymax = (c.0, c.1 + r);
    let side = segment_side(a1, a3, a2);
    if side == segment_side(a1, a3, xmin) {
        g.xmin = xmin.0;
    }
    if side == segment_side(a1, a3, ymin) {
        g.ymin = ymin.1;
    }
    if side == segment_side(a1, a3, xmax) {
        g.xmax = xmax.0;
    }
    if side == segment_side(a1, a3, ymax) {
        g.ymax = ymax.1;
    }
}

fn point4(pa: &PtArray, i: usize) -> [f64; 4] {
    let p = pa.point(i);
    let mut o = [0.0; 4];
    o[0] = p[0];
    o[1] = p[1];
    let mut k = 2;
    if pa.z {
        o[2] = p[k];
        k += 1;
    }
    if pa.m {
        o[3] = p[k];
    }
    o
}

fn circstring_gbox(g: &Geom, pa: &PtArray) -> Option<GBox> {
    if pa.npoints() < 3 {
        return None;
    }
    let mut out = GBox {
        z: g.z,
        m: g.m,
        xmin: f32::MAX as f64,
        ymin: f32::MAX as f64,
        zmin: f32::MAX as f64,
        mmin: f32::MAX as f64,
        xmax: -(f32::MAX as f64),
        ymax: -(f32::MAX as f64),
        zmax: -(f32::MAX as f64),
        mmax: -(f32::MAX as f64),
    };
    let mut i = 2;
    while i < pa.npoints() {
        let p1 = point4(pa, i - 2);
        let p2 = point4(pa, i - 1);
        let p3 = point4(pa, i);
        let mut tmp = GBox { z: g.z, m: g.m, ..Default::default() };
        arc_gbox_2d((p1[0], p1[1]), (p2[0], p2[1]), (p3[0], p3[1]), &mut tmp);
        tmp.zmin = fp_min(p1[2], p3[2]);
        tmp.mmin = fp_min(p1[3], p3[3]);
        tmp.zmax = fp_max(p1[2], p3[2]);
        tmp.mmax = fp_max(p1[3], p3[3]);
        gbox_merge(&tmp, &mut out);
        i += 2;
    }
    Some(out)
}

pub fn calc_gbox(g: &Geom) -> Option<GBox> {
    match (&g.typ, &g.body) {
        (&CIRCSTRINGTYPE, Body::Pts(pa)) => circstring_gbox(g, pa),
        (_, Body::Pts(pa)) => ptarray_gbox(pa),
        (_, Body::Rings(r)) => {
            if r.is_empty() {
                None
            } else {
                ptarray_gbox(&r[0])
            }
        }
        (_, Body::Coll(c)) => {
            if c.is_empty() {
                return None;
            }
            let mut result: Option<GBox> = None;
            for sub in c {
                if let Some(sb) = calc_gbox(sub) {
                    match &mut result {
                        None => result = Some(sb),
                        Some(acc) => {
                            gbox_merge(&sb, acc);
                        }
                    }
                }
            }
            result
        }
    }
}

/// `next_float_down` / `next_float_up` de lwgeom_api.c.
pub fn next_float_down(d: f64) -> f32 {
    if d > f32::MAX as f64 {
        return f32::MAX;
    }
    if d <= -(f32::MAX as f64) {
        return -f32::MAX;
    }
    let r = d as f32;
    if (r as f64) <= d {
        return r;
    }
    nextafterf(r, -f32::MAX)
}

pub fn next_float_up(d: f64) -> f32 {
    if d >= f32::MAX as f64 {
        return f32::MAX;
    }
    if d < -(f32::MAX as f64) {
        return -f32::MAX;
    }
    let r = d as f32;
    if (r as f64) >= d {
        return r;
    }
    nextafterf(r, f32::MAX)
}

fn nextafterf(x: f32, toward: f32) -> f32 {
    if x.is_nan() || toward.is_nan() {
        return f32::NAN;
    }
    if x == toward {
        return toward;
    }
    if x == 0.0 {
        let tiny = f32::from_bits(1);
        return if toward > 0.0 { tiny } else { -tiny };
    }
    let bits = x.to_bits();
    let up = (toward > x) == (x > 0.0);
    f32::from_bits(if up { bits + 1 } else { bits - 1 })
}

/// `lwgeom_isfinite`
pub fn geom_isfinite(g: &Geom) -> bool {
    fn pa_ok(pa: &PtArray) -> bool {
        let n = pa.ndims();
        (0..pa.npoints()).all(|i| {
            let p = pa.point(i);
            p[0].is_finite() && p[1].is_finite() && (!pa.z || p[2].is_finite()) && (!pa.m || p[n - 1].is_finite())
        })
    }
    match &g.body {
        Body::Pts(pa) => pa_ok(pa),
        Body::Rings(r) => r.iter().all(pa_ok),
        Body::Coll(c) => c.iter().all(geom_isfinite),
    }
}
