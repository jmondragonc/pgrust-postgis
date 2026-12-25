//! Extracción de cajas desde un GSERIALIZED v2 (carga útil sin cabecera
//! varlena): `gserialized_get_gbox_p`, `gserialized_datum_get_box2df_p` y
//! `gserialized_datum_get_gidx_p` de PostGIS.

use crate::gser;
use crate::lw::{self, next_float_down, next_float_up, GBox};

/// `FLT_MAX` como f32.
pub const FLT_MAX: f32 = f32::MAX;

fn rd_f64(p: &[u8], off: usize) -> Option<f64> {
    p.get(off..off + 8).map(|s| f64::from_le_bytes(s.try_into().unwrap()))
}
fn rd_i32(p: &[u8], off: usize) -> Option<i32> {
    p.get(off..off + 4).map(|s| i32::from_le_bytes(s.try_into().unwrap()))
}

/// `gbox_float_round`.
pub fn gbox_float_round(b: &mut GBox) {
    b.xmin = next_float_down(b.xmin) as f64;
    b.xmax = next_float_up(b.xmax) as f64;
    b.ymin = next_float_down(b.ymin) as f64;
    b.ymax = next_float_up(b.ymax) as f64;
    if b.m {
        b.mmin = next_float_down(b.mmin) as f64;
        b.mmax = next_float_up(b.mmax) as f64;
    }
    if b.z {
        b.zmin = next_float_down(b.zmin) as f64;
        b.zmax = next_float_up(b.zmax) as f64;
    }
}

/// `gserialized2_read_gbox_p`.
pub(crate) fn read_gbox(p: &[u8]) -> Option<GBox> {
    let h = gser::header(p).ok()?;
    if !h.has_bbox() {
        return None;
    }
    let f = gser::read_float_box(p).ok()??;
    let mut b = GBox { z: h.z(), m: h.m(), ..Default::default() };
    b.xmin = f[0] as f64;
    b.xmax = f[1] as f64;
    b.ymin = f[2] as f64;
    b.ymax = f[3] as f64;
    if h.is_geodetic() {
        b.zmin = f[4] as f64;
        b.zmax = f[5] as f64;
        return Some(b);
    }
    let mut i = 4;
    if h.z() {
        b.zmin = f[i] as f64;
        b.zmax = f[i + 1] as f64;
        i += 2;
    }
    if h.m() {
        b.mmin = f[i] as f64;
        b.mmax = f[i + 1] as f64;
    }
    Some(b)
}

/// `gserialized2_peek_gbox_p`.
fn peek_gbox(p: &[u8]) -> Option<GBox> {
    let h = gser::header(p).ok()?;
    if h.is_geodetic() || h.has_bbox() {
        return None;
    }
    let start = h.geometry_offset();
    let ty = rd_i32(p, start)? as u32;
    let dbl = |i: usize| rd_f64(p, start + 8 * i);
    let int = |i: usize| rd_i32(p, start + 4 * i);
    let nd = h.ndims();
    let mut b = GBox { z: h.z(), m: h.m(), ..Default::default() };
    let minf = |a: f64, c: f64| if a < c { a } else { c };
    let maxf = |a: f64, c: f64| if a > c { a } else { c };
    if ty == lw::POINTTYPE as u32 {
        if int(1)? == 0 {
            return None;
        }
        let mut i = 1;
        b.xmin = dbl(i)?;
        b.xmax = b.xmin;
        i += 1;
        b.ymin = dbl(i)?;
        b.ymax = b.ymin;
        i += 1;
        if h.z() {
            b.zmin = dbl(i)?;
            b.zmax = b.zmin;
            i += 1;
        }
        if h.m() {
            b.mmin = dbl(i)?;
            b.mmax = b.mmin;
        }
        gbox_float_round(&mut b);
        return Some(b);
    }
    // línea de 2 puntos (índice base: tras <tipo><npuntos>)
    let two_point = |b: &mut GBox, base: usize| -> Option<()> {
        let mut i = base;
        b.xmin = minf(dbl(i)?, dbl(i + nd)?);
        b.xmax = maxf(dbl(i)?, dbl(i + nd)?);
        i += 1;
        b.ymin = minf(dbl(i)?, dbl(i + nd)?);
        b.ymax = maxf(dbl(i)?, dbl(i + nd)?);
        if h.z() {
            i += 1;
            b.zmin = minf(dbl(i)?, dbl(i + nd)?);
            b.zmax = maxf(dbl(i)?, dbl(i + nd)?);
        }
        if h.m() {
            i += 1;
            b.mmin = minf(dbl(i)?, dbl(i + nd)?);
            b.mmax = maxf(dbl(i)?, dbl(i + nd)?);
        }
        gbox_float_round(b);
        Some(())
    };
    if ty == lw::LINETYPE as u32 {
        if int(1)? != 2 {
            return None;
        }
        two_point(&mut b, 1)?;
        return Some(b);
    }
    if ty == lw::MULTIPOINTTYPE as u32 {
        if int(1)? != 1 {
            return None;
        }
        if int(3)? != 1 {
            return None;
        }
        let mut i = 2;
        b.xmin = dbl(i)?;
        b.xmax = b.xmin;
        i += 1;
        b.ymin = dbl(i)?;
        b.ymax = b.ymin;
        i += 1;
        if h.z() {
            b.zmin = dbl(i)?;
            b.zmax = b.zmin;
            i += 1;
        }
        if h.m() {
            b.mmin = dbl(i)?;
            b.mmax = b.mmin;
        }
        gbox_float_round(&mut b);
        return Some(b);
    }
    if ty == lw::MULTILINETYPE as u32 {
        if int(1)? != 1 {
            return None;
        }
        if int(3)? != 2 {
            return None;
        }
        two_point(&mut b, 2)?;
        return Some(b);
    }
    None
}

/// `lwgeom_calculate_gbox_geodetic` + `gbox_float_round`.
pub fn geodetic_gbox_rounded(g: &crate::lw::Geom) -> Option<GBox> {
    if g.is_empty() {
        return None;
    }
    let gb = crate::geography::ops::gbox_geodetic(g).ok()??;
    let mut b = GBox {
        z: g.z,
        m: g.m,
        xmin: gb.xmin,
        xmax: gb.xmax,
        ymin: gb.ymin,
        ymax: gb.ymax,
        zmin: gb.zmin,
        zmax: gb.zmax,
        ..Default::default()
    };
    gbox_float_round(&mut b);
    Some(b)
}

/// `gserialized_get_gbox_p`: caja flotante almacenada, o la deducida; `None`
/// si no hay caja (vacía o no calculable).
pub fn get_gbox(p: &[u8]) -> Option<GBox> {
    if let Some(b) = read_gbox(p) {
        return Some(b);
    }
    if let Some(b) = peek_gbox(p) {
        return Some(b);
    }
    let h = gser::header(p).ok()?;
    if h.is_geodetic() {
        // geography sin caja guardada: caja geocéntrica con `gbox_float_round`
        // (x/y siempre; z solo si la geometría tiene Z).
        let g = gser::deserialize(p).ok()?;
        return geodetic_gbox_rounded(&g);
    }
    let g = gser::deserialize(p).ok()?;
    if g.is_empty() {
        return None;
    }
    let mut b = lw::calc_gbox(&g)?;
    b.z = g.z;
    b.m = g.m;
    gbox_float_round(&mut b);
    Some(b)
}

// ---------------------------------------------------------------------------
// BOX2DF
// ---------------------------------------------------------------------------

#[derive(Clone, Copy, Debug)]
pub struct Box2df {
    pub xmin: f32,
    pub xmax: f32,
    pub ymin: f32,
    pub ymax: f32,
}

impl Box2df {
    pub const LEN: usize = 16;
    pub fn from_bytes(b: &[u8]) -> Box2df {
        let f = |o: usize| f32::from_le_bytes(b[o..o + 4].try_into().unwrap());
        Box2df { xmin: f(0), xmax: f(4), ymin: f(8), ymax: f(12) }
    }
    pub fn to_bytes(&self) -> [u8; 16] {
        let mut o = [0u8; 16];
        o[0..4].copy_from_slice(&self.xmin.to_le_bytes());
        o[4..8].copy_from_slice(&self.xmax.to_le_bytes());
        o[8..12].copy_from_slice(&self.ymin.to_le_bytes());
        o[12..16].copy_from_slice(&self.ymax.to_le_bytes());
        o
    }
    pub fn empty() -> Box2df {
        Box2df { xmin: f32::NAN, xmax: f32::NAN, ymin: f32::NAN, ymax: f32::NAN }
    }
    pub fn is_empty(&self) -> bool {
        self.xmin.is_nan()
    }
    pub fn set_finite(&mut self) {
        if !self.xmax.is_finite() {
            self.xmax = FLT_MAX;
        }
        if !self.ymax.is_finite() {
            self.ymax = FLT_MAX;
        }
        if !self.ymin.is_finite() {
            self.ymin = -FLT_MAX;
        }
        if !self.xmin.is_finite() {
            self.xmin = -FLT_MAX;
        }
    }
    pub fn validate(&mut self) {
        if self.is_empty() {
            return;
        }
        if self.xmax < self.xmin {
            std::mem::swap(&mut self.xmin, &mut self.xmax);
        }
        if self.ymax < self.ymin {
            std::mem::swap(&mut self.ymin, &mut self.ymax);
        }
    }
    /// `box2df_merge`.
    pub fn merge(&mut self, n: &Box2df) {
        if self.xmin > n.xmin || self.xmin.is_nan() {
            self.xmin = n.xmin;
        }
        if self.ymin > n.ymin || self.ymin.is_nan() {
            self.ymin = n.ymin;
        }
        if self.xmax < n.xmax || self.xmax.is_nan() {
            self.xmax = n.xmax;
        }
        if self.ymax < n.ymax || self.ymax.is_nan() {
            self.ymax = n.ymax;
        }
    }
    /// `adjustBox` de picksplit (misma lógica que `merge`).
    pub fn adjust(&mut self, a: &Box2df) {
        self.merge(a)
    }
    pub fn from_gbox(b: &GBox) -> Box2df {
        Box2df {
            xmin: next_float_down(b.xmin),
            xmax: next_float_up(b.xmax),
            ymin: next_float_down(b.ymin),
            ymax: next_float_up(b.ymax),
        }
    }
}

// Predicados (los `Option` modelan los punteros NULL de C).
pub fn overlaps(a: Option<&Box2df>, b: Option<&Box2df>) -> bool {
    let (Some(a), Some(b)) = (a, b) else { return false };
    if a.is_empty() || b.is_empty() {
        return false;
    }
    !(a.xmin > b.xmax || b.xmin > a.xmax || a.ymin > b.ymax || b.ymin > a.ymax)
}

pub fn contains(a: Option<&Box2df>, b: Option<&Box2df>) -> bool {
    let (Some(a), Some(b)) = (a, b) else { return false };
    if b.is_empty() && !a.is_empty() {
        return true;
    }
    !(a.xmin > b.xmin || a.xmax < b.xmax || a.ymin > b.ymin || a.ymax < b.ymax)
}

pub fn within(a: Option<&Box2df>, b: Option<&Box2df>) -> bool {
    let (Some(a), Some(b)) = (a, b) else { return false };
    if a.is_empty() && !b.is_empty() {
        return true;
    }
    !(a.xmin < b.xmin || a.xmax > b.xmax || a.ymin < b.ymin || a.ymax > b.ymax)
}

pub fn equals(a: Option<&Box2df>, b: Option<&Box2df>) -> bool {
    match (a, b) {
        (None, None) => true,
        (None, _) | (_, None) => false,
        (Some(a), Some(b)) => {
            if a.is_empty() && b.is_empty() {
                true
            } else if a.is_empty() || b.is_empty() {
                false
            } else {
                a.xmin == b.xmin && a.xmax == b.xmax && a.ymin == b.ymin && a.ymax == b.ymax
            }
        }
    }
}

macro_rules! side_pred {
    ($name:ident, |$a:ident, $b:ident| $e:expr) => {
        pub fn $name(a: Option<&Box2df>, b: Option<&Box2df>) -> bool {
            let (Some($a), Some($b)) = (a, b) else { return false };
            if $a.is_empty() || $b.is_empty() {
                return false;
            }
            $e
        }
    };
}
side_pred!(overleft, |a, b| a.xmax <= b.xmax);
side_pred!(left, |a, b| a.xmax < b.xmin);
side_pred!(right, |a, b| a.xmin > b.xmax);
side_pred!(overright, |a, b| a.xmin >= b.xmin);
side_pred!(overbelow, |a, b| a.ymax <= b.ymax);
side_pred!(below, |a, b| a.ymax < b.ymin);
side_pred!(above, |a, b| a.ymin > b.ymax);
side_pred!(overabove, |a, b| a.ymin >= b.ymin);

fn pt_distance(ax: f64, ay: f64, bx: f64, by: f64) -> f64 {
    ((ax - bx) * (ax - bx) + (ay - by) * (ay - by)).sqrt()
}

/// `box2df_distance`.
pub fn distance(a: &Box2df, b: &Box2df) -> f64 {
    let (a_, b_) = (Some(a), Some(b));
    if overlaps(a_, b_) {
        return 0.0;
    }
    let (axmin, axmax, aymin, aymax) = (a.xmin as f64, a.xmax as f64, a.ymin as f64, a.ymax as f64);
    let (bxmin, bxmax, bymin, bymax) = (b.xmin as f64, b.xmax as f64, b.ymin as f64, b.ymax as f64);
    if left(a_, b_) {
        if above(a_, b_) {
            return pt_distance(axmax, aymin, bxmin, bymax);
        }
        if below(a_, b_) {
            return pt_distance(axmax, aymax, bxmin, bymin);
        }
        return bxmin - axmax;
    }
    if right(a_, b_) {
        if above(a_, b_) {
            return pt_distance(axmin, aymin, bxmax, bymax);
        }
        if below(a_, b_) {
            return pt_distance(axmin, aymax, bxmax, bymin);
        }
        return axmin - bxmax;
    }
    if above(a_, b_) {
        if left(a_, b_) {
            return pt_distance(axmax, aymin, bxmin, bymax);
        }
        if right(a_, b_) {
            return pt_distance(axmin, aymin, bxmax, bymax);
        }
        return aymin - bymax;
    }
    if below(a_, b_) {
        if left(a_, b_) {
            return pt_distance(axmax, aymax, bxmin, bymin);
        }
        if right(a_, b_) {
            return pt_distance(axmin, aymax, bxmax, bymin);
        }
        return bymin - aymax;
    }
    FLT_MAX as f64
}

/// `box2df_distance_leaf_centroid`.
pub fn distance_leaf_centroid(a: &Box2df, b: &Box2df) -> f64 {
    let a_x = ((a.xmax + a.xmin) as f64) / 2.0;
    let a_y = ((a.ymax + a.ymin) as f64) / 2.0;
    let b_x = ((b.xmax + b.xmin) as f64) / 2.0;
    let b_y = ((b.ymax + b.ymin) as f64) / 2.0;
    ((a_x - b_x) * (a_x - b_x) + (a_y - b_y) * (a_y - b_y)).sqrt()
}

/// `gserialized_datum_get_box2df_p`: `None` = LW_FAILURE.
pub fn get_box2df(p: &[u8]) -> Option<Box2df> {
    if let Ok(h) = gser::header(p) {
        if h.has_bbox() {
            let f = gser::read_float_box(p).ok()??;
            return Some(Box2df { xmin: f[0], xmax: f[1], ymin: f[2], ymax: f[3] });
        }
    } else {
        return None;
    }
    match get_gbox(p) {
        Some(g) => Some(Box2df::from_gbox(&g)),
        None => {
            if gser::is_empty(p).unwrap_or(false) {
                Some(Box2df::empty())
            } else {
                None
            }
        }
    }
}

// ---------------------------------------------------------------------------
// GIDX: vector plano [min0,max0,min1,max1,...]; vacío = "unknown".
// ---------------------------------------------------------------------------

pub type Gidx = Vec<f32>;

pub fn gidx_ndims(g: &Gidx) -> usize {
    g.len() / 2
}
pub fn gidx_is_unknown(g: &Gidx) -> bool {
    g.is_empty()
}
fn gmin(g: &Gidx, i: usize) -> f32 {
    g[2 * i]
}
fn gmax(g: &Gidx, i: usize) -> f32 {
    g[2 * i + 1]
}

pub fn gidx_from_bytes(b: &[u8]) -> Gidx {
    b.chunks_exact(4).map(|c| f32::from_le_bytes(c.try_into().unwrap())).collect()
}
pub fn gidx_to_bytes(g: &Gidx) -> Vec<u8> {
    g.iter().flat_map(|f| f.to_le_bytes()).collect()
}

pub fn gidx_validate(b: &mut Gidx) {
    for i in 0..gidx_ndims(b) {
        if b[2 * i] > b[2 * i + 1] {
            b.swap(2 * i, 2 * i + 1);
        }
    }
}

/// `gidx_merge`.
pub fn gidx_merge(u: &mut Gidx, n: &Gidx) {
    if gidx_is_unknown(n) {
        return;
    }
    if gidx_is_unknown(u) {
        *u = n.clone();
        return;
    }
    let dims_new = gidx_ndims(n);
    if dims_new < gidx_ndims(u) {
        u.truncate(2 * dims_new);
    }
    for i in 0..gidx_ndims(u) {
        u[2 * i] = pg_min(u[2 * i], n[2 * i]);
        u[2 * i + 1] = pg_max(u[2 * i + 1], n[2 * i + 1]);
    }
}

fn pg_min(a: f32, b: f32) -> f32 {
    if a < b {
        a
    } else {
        b
    }
}
fn pg_max(a: f32, b: f32) -> f32 {
    if a > b {
        a
    } else {
        b
    }
}

pub fn gidx_volume(a: &Gidx) -> f32 {
    if gidx_is_unknown(a) {
        return 0.0;
    }
    let mut r = gmax(a, 0) - gmin(a, 0);
    for i in 1..gidx_ndims(a) {
        r *= gmax(a, i) - gmin(a, i);
    }
    r
}

pub fn gidx_edge(a: &Gidx) -> f32 {
    if gidx_is_unknown(a) {
        return 0.0;
    }
    let mut r = gmax(a, 0) - gmin(a, 0);
    for i in 1..gidx_ndims(a) {
        r += gmax(a, i) - gmin(a, i);
    }
    r
}

/// Devuelve (a, b) con `a` de más dimensiones.
fn dim_order<'a>(a: &'a Gidx, b: &'a Gidx) -> (&'a Gidx, &'a Gidx) {
    if gidx_ndims(a) < gidx_ndims(b) {
        (b, a)
    } else {
        (a, b)
    }
}

pub fn gidx_union_volume(a: &Gidx, b: &Gidx) -> f32 {
    if gidx_is_unknown(a) {
        return gidx_volume(b);
    }
    if gidx_is_unknown(b) {
        return gidx_volume(a);
    }
    let (a, b) = dim_order(a, b);
    let (na, nb) = (gidx_ndims(a), gidx_ndims(b));
    let mut r = pg_max(gmax(a, 0), gmax(b, 0)) - pg_min(gmin(a, 0), gmin(b, 0));
    for i in 1..nb {
        r *= pg_max(gmax(a, i), gmax(b, i)) - pg_min(gmin(a, i), gmin(b, i));
    }
    for i in nb..na {
        r *= gmax(a, i) - gmin(a, i);
    }
    r
}

pub fn gidx_union_edge(a: &Gidx, b: &Gidx) -> f32 {
    if gidx_is_unknown(a) {
        return gidx_volume(b);
    }
    if gidx_is_unknown(b) {
        return gidx_volume(a);
    }
    let (a, b) = dim_order(a, b);
    let (na, nb) = (gidx_ndims(a), gidx_ndims(b));
    let mut r = pg_max(gmax(a, 0), gmax(b, 0)) - pg_min(gmin(a, 0), gmin(b, 0));
    for i in 1..nb {
        r += pg_max(gmax(a, i), gmax(b, i)) - pg_min(gmin(a, i), gmin(b, i));
    }
    for i in nb..na {
        r += gmax(a, i) - gmin(a, i);
    }
    r
}

pub fn gidx_inter_volume(a: &Gidx, b: &Gidx) -> f32 {
    if gidx_is_unknown(a) || gidx_is_unknown(b) {
        return 0.0;
    }
    let (a, b) = dim_order(a, b);
    let mut r = pg_min(gmax(a, 0), gmax(b, 0)) - pg_max(gmin(a, 0), gmin(b, 0));
    if r < 0.0 {
        return 0.0;
    }
    for i in 1..gidx_ndims(b) {
        let w = pg_min(gmax(a, i), gmax(b, i)) - pg_max(gmin(a, i), gmin(b, i));
        if w < 0.0 {
            return 0.0;
        }
        r *= w;
    }
    r
}

pub fn gidx_overlaps(a: &Gidx, b: &Gidx) -> bool {
    if gidx_is_unknown(a) || gidx_is_unknown(b) {
        return false;
    }
    for i in 0..gidx_ndims(a).min(gidx_ndims(b)) {
        if gmax(a, i) != FLT_MAX && gmax(b, i) != FLT_MAX {
            if gmin(a, i) > gmax(b, i) {
                return false;
            }
            if gmin(b, i) > gmax(a, i) {
                return false;
            }
        }
    }
    true
}

pub fn gidx_contains(a: &Gidx, b: &Gidx) -> bool {
    if gidx_is_unknown(a) || gidx_is_unknown(b) {
        return false;
    }
    for i in 0..gidx_ndims(a).min(gidx_ndims(b)) {
        if gmax(a, i) != FLT_MAX && gmax(b, i) != FLT_MAX {
            if gmin(a, i) > gmin(b, i) {
                return false;
            }
            if gmax(a, i) < gmax(b, i) {
                return false;
            }
        }
    }
    true
}

pub fn gidx_equals(a: &Gidx, b: &Gidx) -> bool {
    if gidx_is_unknown(a) && gidx_is_unknown(b) {
        return true;
    }
    if gidx_is_unknown(a) || gidx_is_unknown(b) {
        return false;
    }
    for i in 0..gidx_ndims(a).min(gidx_ndims(b)) {
        if gmax(a, i) != FLT_MAX && gmax(b, i) != FLT_MAX {
            if gmin(a, i) != gmin(b, i) {
                return false;
            }
            if gmax(a, i) != gmax(b, i) {
                return false;
            }
        }
    }
    true
}

/// `gidx_distance`.
pub fn gidx_distance(a: &Gidx, b: &Gidx, m_is_time: bool) -> f64 {
    let nd = gidx_ndims(a).min(gidx_ndims(b));
    let mut sum = 0.0f64;
    for i in 0..nd {
        let (amin, amax) = (gmin(a, i) as f64, gmax(a, i) as f64);
        let (bmin, bmax) = (gmin(b, i) as f64, gmax(b, i) as f64);
        let d = if amin <= bmax && amax >= bmin {
            0.0
        } else if i == 4 && m_is_time {
            return FLT_MAX as f64;
        } else if bmax < amin {
            amin - bmax
        } else {
            bmin - amax
        };
        if !d.is_finite() {
            continue;
        }
        sum += d * d;
    }
    sum.sqrt()
}

fn gidx_from_gbox(b: &GBox, geodetic: bool) -> Gidx {
    let ndims = if geodetic {
        3
    } else if b.m {
        4
    } else if b.z {
        3
    } else {
        2
    };
    let mut g = vec![0f32; 2 * ndims];
    g[0] = next_float_down(b.xmin);
    g[1] = next_float_up(b.xmax);
    g[2] = next_float_down(b.ymin);
    g[3] = next_float_up(b.ymax);
    if geodetic {
        g[4] = next_float_down(b.zmin);
        g[5] = next_float_up(b.zmax);
    } else {
        if b.z {
            g[4] = next_float_down(b.zmin);
            g[5] = next_float_up(b.zmax);
        }
        if b.m {
            if !b.z {
                g[4] = -FLT_MAX;
                g[5] = FLT_MAX;
            }
            g[6] = next_float_down(b.mmin);
            g[7] = next_float_up(b.mmax);
        }
    }
    g
}

/// `gserialized_datum_get_gidx_p`; `None` = LW_FAILURE.
pub fn get_gidx(p: &[u8]) -> Option<Gidx> {
    let h = gser::header(p).ok()?;
    if h.has_bbox() {
        let f = gser::read_float_box(p).ok()??;
        let mut g: Gidx = f.clone();
        if h.m() && !h.z() {
            // M sin Z: rellenar Z y desplazar M.
            let (m0, m1) = (g[4], g[5]);
            g.truncate(4);
            g.extend_from_slice(&[-FLT_MAX, FLT_MAX, m0, m1]);
        }
        return Some(g);
    }
    let gm = gser::deserialize(p).ok()?;
    if h.is_geodetic() {
        // geography sin caja guardada (p. ej. un punto): caja geocéntrica
        // (`lwgeom_calculate_gbox_geodetic`).
        if gm.is_empty() {
            return None;
        }
        let gb = crate::geography::ops::gbox_geodetic(&gm).ok()??;
        let b = GBox {
            z: true,
            xmin: gb.xmin,
            xmax: gb.xmax,
            ymin: gb.ymin,
            ymax: gb.ymax,
            zmin: gb.zmin,
            zmax: gb.zmax,
            ..Default::default()
        };
        return Some(gidx_from_gbox(&b, true));
    }
    let mut b = lw::calc_gbox(&gm)?;
    if gm.is_empty() {
        return None;
    }
    b.z = gm.z;
    b.m = gm.m;
    Some(gidx_from_gbox(&b, h.is_geodetic()))
}
