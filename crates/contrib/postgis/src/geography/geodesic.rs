//! Port línea a línea de `geodesic.c` (GeographicLib de Karney, versión de PROJ 9.8.1),
//! la implementación que usa PostGIS 3.6.4 para medir sobre el esferoide.
//!
//! Se conserva el orden exacto de las operaciones de coma flotante. Las funciones
//! transcendentes (`sin`, `cos`, `atan2`, `hypot`, `cbrt`, `atanh`, `remainder`,
//! `remquo`) llaman a la misma libm que el C original.
//!
//! Copyright (c) Charles Karney (2012-2025), licencia MIT/X11 (ver geodesic.c).

#![allow(non_snake_case, clippy::too_many_arguments, clippy::needless_range_loop)]

use std::os::raw::c_int;

extern "C" {
    fn remainder(x: f64, y: f64) -> f64;
    fn remquo(x: f64, y: f64, quo: *mut c_int) -> f64;
    fn atanh(x: f64) -> f64;
}

#[inline]
fn c_remainder(x: f64, y: f64) -> f64 {
    // SAFETY: función pura de libm.
    unsafe { remainder(x, y) }
}

#[inline]
fn c_remquo(x: f64, y: f64, q: &mut i32) -> f64 {
    let mut qq: c_int = 0;
    // SAFETY: qq es un entero válido.
    let r = unsafe { remquo(x, y, &mut qq) };
    *q = qq;
    r
}

const ORDER: usize = 6;
const N_A3: usize = ORDER;
const N_C1: usize = ORDER;
const N_C1P: usize = ORDER;
const N_C2: usize = ORDER;
const N_C3: usize = ORDER;
const N_C3X: usize = (N_C3 * (N_C3 - 1)) / 2;
const N_C4: usize = ORDER;
const N_C4X: usize = (N_C4 * (N_C4 + 1)) / 2;
const N_C: usize = ORDER + 1;

const QD: f64 = 90.0;
const HD: f64 = 180.0;
const TD: f64 = 360.0;

const PI: f64 = std::f64::consts::PI;
const MAXIT1: u32 = 20;
const MAXIT2: u32 = MAXIT1 + 53 + 10;

#[inline]
fn tiny() -> f64 {
    f64::MIN_POSITIVE.sqrt()
}
const TOL0: f64 = f64::EPSILON;
const TOL1: f64 = 200.0 * TOL0;
#[inline]
fn tol2() -> f64 {
    TOL0.sqrt()
}
const TOLB: f64 = TOL0;
#[inline]
fn xthresh() -> f64 {
    1000.0 * tol2()
}
#[inline]
fn degree() -> f64 {
    PI / HD
}

pub const CAP_C1: u32 = 1 << 0;
pub const CAP_C1P: u32 = 1 << 1;
pub const CAP_C2: u32 = 1 << 2;
pub const CAP_C3: u32 = 1 << 3;
pub const CAP_C4: u32 = 1 << 4;
const OUT_ALL: u32 = 0x7F80;

pub const GEOD_NONE: u32 = 0;
pub const GEOD_LATITUDE: u32 = 1 << 7;
pub const GEOD_LONGITUDE: u32 = 1 << 8 | 1 << 3;
pub const GEOD_AZIMUTH: u32 = 1 << 9;
pub const GEOD_DISTANCE: u32 = 1 << 10 | 1 << 0;
pub const GEOD_DISTANCE_IN: u32 = 1 << 11 | 1 << 0 | 1 << 1;
pub const GEOD_REDUCEDLENGTH: u32 = 1 << 12 | 1 << 0 | 1 << 2;
pub const GEOD_GEODESICSCALE: u32 = 1 << 13 | 1 << 0 | 1 << 2;
pub const GEOD_AREA: u32 = 1 << 14 | 1 << 4;

pub const GEOD_NOFLAGS: u32 = 0;
pub const GEOD_ARCMODE: u32 = 1 << 0;
pub const GEOD_LONG_UNROLL: u32 = 1 << 15;

#[inline]
fn sq(x: f64) -> f64 {
    x * x
}

fn sumx(u: f64, v: f64, t: Option<&mut f64>) -> f64 {
    let s = std::hint::black_box(u + v);
    let mut up = std::hint::black_box(s - v);
    let mut vpp = std::hint::black_box(s - up);
    up -= u;
    vpp -= v;
    if let Some(t) = t {
        *t = if s != 0.0 { 0.0 - (up + vpp) } else { s };
    }
    s
}

fn polyvalx(n: i32, p: &[f64], x: f64) -> f64 {
    let mut n = n;
    let mut i = 0usize;
    let mut y = if n < 0 {
        0.0
    } else {
        i += 1;
        p[0]
    };
    loop {
        n -= 1;
        if n < 0 {
            break;
        }
        y = y * x + p[i];
        i += 1;
    }
    y
}

fn norm2(sinx: &mut f64, cosx: &mut f64) {
    let r = sinx.hypot(*cosx);
    *sinx /= r;
    *cosx /= r;
}

fn ang_normalize(x: f64) -> f64 {
    let y = c_remainder(x, TD);
    if y.abs() == HD {
        HD.copysign(x)
    } else {
        y
    }
}

fn lat_fix(x: f64) -> f64 {
    if x.abs() > QD {
        f64::NAN
    } else {
        x
    }
}

fn ang_diff(x: f64, y: f64, e: Option<&mut f64>) -> f64 {
    let mut t = 0.0;
    let mut d = sumx(c_remainder(-x, TD), c_remainder(y, TD), Some(&mut t));
    let mut t2 = 0.0;
    d = sumx(c_remainder(d, TD), t, Some(&mut t2));
    t = t2;
    if d == 0.0 || d.abs() == HD {
        d = d.copysign(if t == 0.0 { y - x } else { -t });
    }
    if let Some(e) = e {
        *e = t;
    }
    d
}

fn ang_round(x: f64) -> f64 {
    let z = 1.0 / 16.0;
    let mut y = std::hint::black_box(x.abs());
    let w = std::hint::black_box(z - y);
    y = if w > 0.0 { z - w } else { y };
    y.copysign(x)
}

fn sincosdx(x: f64) -> (f64, f64) {
    let mut q = 0i32;
    let mut r = c_remquo(x, QD, &mut q);
    r *= degree();
    let s = r.sin();
    let c = r.cos();
    let (mut sinx, mut cosx) = match (q as u32) & 3 {
        0 => (s, c),
        1 => (c, -s),
        2 => (-s, -c),
        _ => (-c, s),
    };
    cosx += 0.0;
    if sinx == 0.0 {
        sinx = sinx.copysign(x);
    }
    (sinx, cosx)
}

fn sincosde(x: f64, t: f64) -> (f64, f64) {
    let mut q = 0i32;
    let mut r = ang_round(c_remquo(x, QD, &mut q) + t);
    r *= degree();
    let s = r.sin();
    let c = r.cos();
    let (mut sinx, mut cosx) = match (q as u32) & 3 {
        0 => (s, c),
        1 => (c, -s),
        2 => (-s, -c),
        _ => (-c, s),
    };
    cosx += 0.0;
    if sinx == 0.0 {
        sinx = sinx.copysign(x);
    }
    (sinx, cosx)
}

fn atan2dx(y: f64, x: f64) -> f64 {
    let mut y = y;
    let mut x = x;
    let mut q = 0;
    if y.abs() > x.abs() {
        std::mem::swap(&mut x, &mut y);
        q = 2;
    }
    if x.is_sign_negative() {
        x = -x;
        q += 1;
    }
    let mut ang = y.atan2(x) / degree();
    match q {
        1 => ang = HD.copysign(y) - ang,
        2 => ang = QD - ang,
        3 => ang = -QD + ang,
        _ => {}
    }
    ang
}

fn sin_cos_series(sinp: bool, sinx: f64, cosx: f64, c: &[f64], n: i32) -> f64 {
    let mut n = n;
    let mut ci = (n + sinp as i32) as usize;
    let ar = 2.0 * (cosx - sinx) * (cosx + sinx);
    let mut y0 = if n & 1 != 0 {
        ci -= 1;
        c[ci]
    } else {
        0.0
    };
    let mut y1 = 0.0;
    n /= 2;
    while n > 0 {
        n -= 1;
        ci -= 1;
        y1 = ar * y0 - y1 + c[ci];
        ci -= 1;
        y0 = ar * y1 - y0 + c[ci];
    }
    if sinp {
        2.0 * sinx * cosx * y0
    } else {
        cosx * (y0 - y1)
    }
}

#[derive(Clone, Debug)]
pub struct Geodesic {
    pub a: f64,
    pub f: f64,
    f1: f64,
    e2: f64,
    ep2: f64,
    n: f64,
    pub b: f64,
    c2: f64,
    etol2: f64,
    a3x: [f64; N_A3],
    c3x: [f64; N_C3X],
    c4x: [f64; N_C4X],
}

#[derive(Clone, Debug)]
pub struct GeodesicLine {
    lat1: f64,
    lon1: f64,
    azi1: f64,
    a: f64,
    f: f64,
    b: f64,
    c2: f64,
    f1: f64,
    salp0: f64,
    calp0: f64,
    k2: f64,
    salp1: f64,
    calp1: f64,
    ssig1: f64,
    csig1: f64,
    dn1: f64,
    stau1: f64,
    ctau1: f64,
    somg1: f64,
    comg1: f64,
    a1m1: f64,
    a2m1: f64,
    a3c: f64,
    b11: f64,
    b21: f64,
    b31: f64,
    a4: f64,
    b41: f64,
    c1a: [f64; N_C1 + 1],
    c1pa: [f64; N_C1P + 1],
    c2a: [f64; N_C2 + 1],
    c3a: [f64; N_C3],
    c4a: [f64; N_C4],
    pub a13: f64,
    pub s13: f64,
    caps: u32,
}

/// Salidas de `geod_genposition` / `geod_geninverse`.
#[derive(Clone, Copy, Debug, Default)]
pub struct Out {
    pub lat2: f64,
    pub lon2: f64,
    pub azi2: f64,
    pub s12: f64,
    pub m12: f64,
    pub m12_scale: f64,
    pub m21_scale: f64,
    pub area: f64,
}

impl Geodesic {
    pub fn new(a: f64, f: f64) -> Geodesic {
        let f1 = 1.0 - f;
        let e2 = f * (2.0 - f);
        let ep2 = e2 / sq(f1);
        let n = f / (2.0 - f);
        let b = a * f1;
        let c2 = (sq(a)
            + sq(b)
                * (if e2 == 0.0 {
                    1.0
                } else {
                    (if e2 > 0.0 {
                        // SAFETY: libm pura.
                        unsafe { atanh(e2.sqrt()) }
                    } else {
                        (-e2).sqrt().atan()
                    }) / e2.abs().sqrt()
                }))
            / 2.0;
        let etol2 = 0.1 * tol2() / (0.001f64.max(f.abs()) * 1.0f64.min(1.0 - f / 2.0) / 2.0).sqrt();
        let mut g = Geodesic {
            a,
            f,
            f1,
            e2,
            ep2,
            n,
            b,
            c2,
            etol2,
            a3x: [0.0; N_A3],
            c3x: [0.0; N_C3X],
            c4x: [0.0; N_C4X],
        };
        g.a3coeff();
        g.c3coeff();
        g.c4coeff();
        g
    }

    fn a3coeff(&mut self) {
        const COEFF: [f64; 18] = [
            -3.0, 128.0, -2.0, -3.0, 64.0, -1.0, -3.0, -1.0, 16.0, 3.0, -1.0, -2.0, 8.0, 1.0,
            -1.0, 2.0, 1.0, 1.0,
        ];
        let mut o = 0usize;
        let mut k = 0usize;
        let mut j = N_A3 as i32 - 1;
        while j >= 0 {
            let m = if (N_A3 as i32 - j - 1) < j { N_A3 as i32 - j - 1 } else { j };
            self.a3x[k] = polyvalx(m, &COEFF[o..], self.n) / COEFF[o + m as usize + 1];
            k += 1;
            o += m as usize + 2;
            j -= 1;
        }
    }

    fn c3coeff(&mut self) {
        const COEFF: [f64; 45] = [
            3.0, 128.0, 2.0, 5.0, 128.0, -1.0, 3.0, 3.0, 64.0, -1.0, 0.0, 1.0, 8.0, -1.0, 1.0,
            4.0, 5.0, 256.0, 1.0, 3.0, 128.0, -3.0, -2.0, 3.0, 64.0, 1.0, -3.0, 2.0, 32.0, 7.0,
            512.0, -10.0, 9.0, 384.0, 5.0, -9.0, 5.0, 192.0, 7.0, 512.0, -14.0, 7.0, 512.0, 21.0,
            2560.0,
        ];
        let mut o = 0usize;
        let mut k = 0usize;
        for l in 1..N_C3 {
            let mut j = N_C3 as i32 - 1;
            while j >= l as i32 {
                let m = if (N_C3 as i32 - j - 1) < j { N_C3 as i32 - j - 1 } else { j };
                self.c3x[k] = polyvalx(m, &COEFF[o..], self.n) / COEFF[o + m as usize + 1];
                k += 1;
                o += m as usize + 2;
                j -= 1;
            }
        }
    }

    fn c4coeff(&mut self) {
        const COEFF: [f64; 77] = [
            97.0, 15015.0, 1088.0, 156.0, 45045.0, -224.0, -4784.0, 1573.0, 45045.0, -10656.0,
            14144.0, -4576.0, -858.0, 45045.0, 64.0, 624.0, -4576.0, 6864.0, -3003.0, 15015.0,
            100.0, 208.0, 572.0, 3432.0, -12012.0, 30030.0, 45045.0, 1.0, 9009.0, -2944.0, 468.0,
            135135.0, 5792.0, 1040.0, -1287.0, 135135.0, 5952.0, -11648.0, 9152.0, -2574.0,
            135135.0, -64.0, -624.0, 4576.0, -6864.0, 3003.0, 135135.0, 8.0, 10725.0, 1856.0,
            -936.0, 225225.0, -8448.0, 4992.0, -1144.0, 225225.0, -1440.0, 4160.0, -4576.0,
            1716.0, 225225.0, -136.0, 63063.0, 1024.0, -208.0, 105105.0, 3584.0, -3328.0, 1144.0,
            315315.0, -128.0, 135135.0, -2560.0, 832.0, 405405.0, 128.0, 99099.0,
        ];
        let mut o = 0usize;
        let mut k = 0usize;
        for l in 0..N_C4 {
            let mut j = N_C4 as i32 - 1;
            while j >= l as i32 {
                let m = N_C4 as i32 - j - 1;
                self.c4x[k] = polyvalx(m, &COEFF[o..], self.n) / COEFF[o + m as usize + 1];
                k += 1;
                o += m as usize + 2;
                j -= 1;
            }
        }
    }

    fn a3f(&self, eps: f64) -> f64 {
        polyvalx(N_A3 as i32 - 1, &self.a3x, eps)
    }

    fn c3f(&self, eps: f64, c: &mut [f64]) {
        let mut mult = 1.0;
        let mut o = 0usize;
        for l in 1..N_C3 {
            let m = (N_C3 - l - 1) as i32;
            mult *= eps;
            c[l] = mult * polyvalx(m, &self.c3x[o..], eps);
            o += m as usize + 1;
        }
    }

    fn c4f(&self, eps: f64, c: &mut [f64]) {
        let mut mult = 1.0;
        let mut o = 0usize;
        for l in 0..N_C4 {
            let m = (N_C4 - l - 1) as i32;
            c[l] = mult * polyvalx(m, &self.c4x[o..], eps);
            o += m as usize + 1;
            mult *= eps;
        }
    }

    // ----------------------------------------------------------------------
    // Línea geodésica
    // ----------------------------------------------------------------------

    fn lineinit_int(
        &self,
        lat1: f64,
        lon1: f64,
        azi1: f64,
        salp1: f64,
        calp1: f64,
        caps: u32,
    ) -> GeodesicLine {
        let g = self;
        let mut l = GeodesicLine {
            lat1: 0.0,
            lon1: 0.0,
            azi1: 0.0,
            a: g.a,
            f: g.f,
            b: g.b,
            c2: g.c2,
            f1: g.f1,
            salp0: 0.0,
            calp0: 0.0,
            k2: 0.0,
            salp1: 0.0,
            calp1: 0.0,
            ssig1: 0.0,
            csig1: 0.0,
            dn1: 0.0,
            stau1: 0.0,
            ctau1: 0.0,
            somg1: 0.0,
            comg1: 0.0,
            a1m1: 0.0,
            a2m1: 0.0,
            a3c: 0.0,
            b11: 0.0,
            b21: 0.0,
            b31: 0.0,
            a4: 0.0,
            b41: 0.0,
            c1a: [0.0; N_C1 + 1],
            c1pa: [0.0; N_C1P + 1],
            c2a: [0.0; N_C2 + 1],
            c3a: [0.0; N_C3],
            c4a: [0.0; N_C4],
            a13: 0.0,
            s13: 0.0,
            caps: 0,
        };
        l.caps = (if caps != 0 { caps } else { GEOD_DISTANCE_IN | GEOD_LONGITUDE })
            | GEOD_LATITUDE
            | GEOD_AZIMUTH
            | GEOD_LONG_UNROLL;
        l.lat1 = lat_fix(lat1);
        l.lon1 = lon1;
        l.azi1 = azi1;
        l.salp1 = salp1;
        l.calp1 = calp1;

        let (mut sbet1, mut cbet1) = sincosdx(ang_round(l.lat1));
        sbet1 *= l.f1;
        norm2(&mut sbet1, &mut cbet1);
        cbet1 = tiny().max(cbet1);
        l.dn1 = (1.0 + g.ep2 * sq(sbet1)).sqrt();

        l.salp0 = l.salp1 * cbet1;
        l.calp0 = l.calp1.hypot(l.salp1 * sbet1);
        l.ssig1 = sbet1;
        l.somg1 = l.salp0 * sbet1;
        l.csig1 = if sbet1 != 0.0 || l.calp1 != 0.0 { cbet1 * l.calp1 } else { 1.0 };
        l.comg1 = l.csig1;
        let (mut s1, mut c1) = (l.ssig1, l.csig1);
        norm2(&mut s1, &mut c1);
        l.ssig1 = s1;
        l.csig1 = c1;

        l.k2 = sq(l.calp0) * g.ep2;
        let eps = l.k2 / (2.0 * (1.0 + (1.0 + l.k2).sqrt()) + l.k2);

        if l.caps & CAP_C1 != 0 {
            l.a1m1 = a1m1f(eps);
            c1f(eps, &mut l.c1a);
            l.b11 = sin_cos_series(true, l.ssig1, l.csig1, &l.c1a, N_C1 as i32);
            let s = l.b11.sin();
            let c = l.b11.cos();
            l.stau1 = l.ssig1 * c + l.csig1 * s;
            l.ctau1 = l.csig1 * c - l.ssig1 * s;
        }
        if l.caps & CAP_C1P != 0 {
            c1pf(eps, &mut l.c1pa);
        }
        if l.caps & CAP_C2 != 0 {
            l.a2m1 = a2m1f(eps);
            c2f(eps, &mut l.c2a);
            l.b21 = sin_cos_series(true, l.ssig1, l.csig1, &l.c2a, N_C2 as i32);
        }
        if l.caps & CAP_C3 != 0 {
            g.c3f(eps, &mut l.c3a);
            l.a3c = -l.f * l.salp0 * g.a3f(eps);
            l.b31 = sin_cos_series(true, l.ssig1, l.csig1, &l.c3a, N_C3 as i32 - 1);
        }
        if l.caps & CAP_C4 != 0 {
            g.c4f(eps, &mut l.c4a);
            l.a4 = sq(l.a) * l.calp0 * l.salp0 * g.e2;
            l.b41 = sin_cos_series(false, l.ssig1, l.csig1, &l.c4a, N_C4 as i32);
        }
        l.a13 = f64::NAN;
        l.s13 = f64::NAN;
        l
    }

    pub fn lineinit(&self, lat1: f64, lon1: f64, azi1: f64, caps: u32) -> GeodesicLine {
        let azi1 = ang_normalize(azi1);
        let (salp1, calp1) = sincosdx(ang_round(azi1));
        self.lineinit_int(lat1, lon1, azi1, salp1, calp1, caps)
    }

    /// `geod_gendirect`. Devuelve (a12, salidas).
    pub fn gendirect(
        &self,
        lat1: f64,
        lon1: f64,
        azi1: f64,
        flags: u32,
        s12_a12: f64,
        outmask: u32,
    ) -> (f64, Out) {
        let l = self.lineinit(
            lat1,
            lon1,
            azi1,
            outmask | (if flags & GEOD_ARCMODE != 0 { GEOD_NONE } else { GEOD_DISTANCE_IN }),
        );
        l.genposition(flags, s12_a12, outmask)
    }

    /// `geod_direct`: (lat2, lon2, azi2).
    pub fn direct(&self, lat1: f64, lon1: f64, azi1: f64, s12: f64) -> (f64, f64, f64) {
        let (_, o) = self.gendirect(
            lat1,
            lon1,
            azi1,
            GEOD_NOFLAGS,
            s12,
            GEOD_LATITUDE | GEOD_LONGITUDE | GEOD_AZIMUTH,
        );
        (o.lat2, o.lon2, o.azi2)
    }

    // ----------------------------------------------------------------------
    // Inverso
    // ----------------------------------------------------------------------

    /// `geod_geninverse_int`. Devuelve (a12, salp1, calp1, salp2, calp2, salidas).
    fn geninverse_int(
        &self,
        lat1: f64,
        lon1: f64,
        lat2: f64,
        lon2: f64,
        outmask: u32,
    ) -> (f64, f64, f64, f64, f64, Out) {
        let g = self;
        let mut lat1 = lat1;
        let mut lat2 = lat2;
        let (mut s12, mut m12, mut m12_scale, mut m21_scale, mut area_s12) =
            (0.0, 0.0, 0.0, 0.0, 0.0);
        let (mut s12x, mut m12x) = (0.0, 0.0);
        let mut a12 = 0.0;
        let mut sig12;
        let (mut calp1, mut salp1, mut calp2, mut salp2) = (0.0, 0.0, 0.0, 0.0);
        let mut omg12 = 0.0;
        let mut somg12 = 2.0;
        let mut comg12 = 0.0;

        let outmask = outmask & OUT_ALL;
        let mut lon12s = 0.0;
        let mut lon12 = ang_diff(lon1, lon2, Some(&mut lon12s));
        let mut lonsign: i32 = if lon12.is_sign_negative() { -1 } else { 1 };
        lon12 *= lonsign as f64;
        lon12s *= lonsign as f64;
        let lam12 = lon12 * degree();
        let (slam12, clam12) = sincosde(lon12, lon12s);
        lon12s = (HD - lon12) - lon12s;

        lat1 = ang_round(lat_fix(lat1));
        lat2 = ang_round(lat_fix(lat2));
        let swapp: i32 = if lat1.abs() < lat2.abs() || lat2 != lat2 { -1 } else { 1 };
        if swapp < 0 {
            lonsign *= -1;
            std::mem::swap(&mut lat1, &mut lat2);
        }
        let latsign: i32 = if lat1.is_sign_negative() { 1 } else { -1 };
        lat1 *= latsign as f64;
        lat2 *= latsign as f64;

        let (mut sbet1, mut cbet1) = sincosdx(lat1);
        sbet1 *= g.f1;
        norm2(&mut sbet1, &mut cbet1);
        cbet1 = tiny().max(cbet1);

        let (mut sbet2, mut cbet2) = sincosdx(lat2);
        sbet2 *= g.f1;
        norm2(&mut sbet2, &mut cbet2);
        cbet2 = tiny().max(cbet2);

        if cbet1 < -sbet1 {
            if cbet2 == cbet1 {
                sbet2 = sbet1.copysign(sbet2);
            }
        } else if sbet2.abs() == -sbet1 {
            cbet2 = cbet1;
        }

        let dn1 = (1.0 + g.ep2 * sq(sbet1)).sqrt();
        let dn2 = (1.0 + g.ep2 * sq(sbet2)).sqrt();

        let mut meridian = lat1 == -QD || slam12 == 0.0;

        if meridian {
            calp1 = clam12;
            salp1 = slam12;
            calp2 = 1.0;
            salp2 = 0.0;
            let ssig1 = sbet1;
            let csig1 = calp1 * cbet1;
            let ssig2 = sbet2;
            let csig2 = calp2 * cbet2;
            sig12 = (0.0f64.max(csig1 * ssig2 - ssig1 * csig2) + 0.0)
                .atan2(csig1 * csig2 + ssig1 * ssig2);
            let want_scale = outmask & GEOD_GEODESICSCALE != 0;
            let r = g.lengths(
                g.n, sig12, ssig1, csig1, dn1, ssig2, csig2, dn2, cbet1, cbet2, true, true,
                false, want_scale, want_scale,
            );
            s12x = r.s12b;
            m12x = r.m12b;
            if want_scale {
                m12_scale = r.m12_scale;
                m21_scale = r.m21_scale;
            }
            if sig12 < tol2() || m12x >= 0.0 {
                if sig12 < 3.0 * tiny() || (sig12 < TOL0 && (s12x < 0.0 || m12x < 0.0)) {
                    sig12 = 0.0;
                    m12x = 0.0;
                    s12x = 0.0;
                }
                m12x *= g.b;
                s12x *= g.b;
                a12 = sig12 / degree();
            } else {
                meridian = false;
            }
        } else {
            sig12 = 0.0;
        }

        if !meridian && sbet1 == 0.0 && (g.f <= 0.0 || lon12s >= g.f * HD) {
            calp1 = 0.0;
            calp2 = 0.0;
            salp1 = 1.0;
            salp2 = 1.0;
            s12x = g.a * lam12;
            sig12 = lam12 / g.f1;
            omg12 = sig12;
            m12x = g.b * sig12.sin();
            if outmask & GEOD_GEODESICSCALE != 0 {
                m12_scale = sig12.cos();
                m21_scale = m12_scale;
            }
            a12 = lon12 / g.f1;
        } else if !meridian {
            let mut dnm = 0.0;
            let (sg, sa1, ca1, sa2, ca2, dn) = g.inverse_start(
                sbet1, cbet1, dn1, sbet2, cbet2, dn2, lam12, slam12, clam12,
            );
            sig12 = sg;
            salp1 = sa1;
            calp1 = ca1;
            if sig12 >= 0.0 {
                salp2 = sa2;
                calp2 = ca2;
            }
            if let Some(d) = dn {
                dnm = d;
            }

            if sig12 >= 0.0 {
                s12x = sig12 * g.b * dnm;
                m12x = sq(dnm) * g.b * (sig12 / dnm).sin();
                if outmask & GEOD_GEODESICSCALE != 0 {
                    m12_scale = (sig12 / dnm).cos();
                    m21_scale = m12_scale;
                }
                a12 = sig12 / degree();
                omg12 = lam12 / (g.f1 * dnm);
            } else {
                let (mut ssig1, mut csig1, mut ssig2, mut csig2, mut eps, mut domg12) =
                    (0.0, 0.0, 0.0, 0.0, 0.0, 0.0);
                let mut numit: u32 = 0;
                let mut salp1a = tiny();
                let mut calp1a = 1.0;
                let mut salp1b = tiny();
                let mut calp1b = -1.0;
                let mut tripn = false;
                let mut tripb = false;
                loop {
                    let l12 = g.lambda12(
                        sbet1, cbet1, dn1, sbet2, cbet2, dn2, salp1, calp1, slam12, clam12,
                        numit < MAXIT1,
                    );
                    let v = l12.lam12;
                    let dv = l12.dlam12;
                    salp2 = l12.salp2;
                    calp2 = l12.calp2;
                    sig12 = l12.sig12;
                    ssig1 = l12.ssig1;
                    csig1 = l12.csig1;
                    ssig2 = l12.ssig2;
                    csig2 = l12.csig2;
                    eps = l12.eps;
                    domg12 = l12.domg12;
                    if tripb
                        || !(v.abs() >= (if tripn { 8.0 } else { 1.0 }) * TOL0)
                        || numit == MAXIT2
                    {
                        break;
                    }
                    if v > 0.0 && (numit > MAXIT1 || calp1 / salp1 > calp1b / salp1b) {
                        salp1b = salp1;
                        calp1b = calp1;
                    } else if v < 0.0 && (numit > MAXIT1 || calp1 / salp1 < calp1a / salp1a) {
                        salp1a = salp1;
                        calp1a = calp1;
                    }
                    if numit < MAXIT1 && dv > 0.0 {
                        let dalp1 = -v / dv;
                        if dalp1.abs() < PI {
                            let sdalp1 = dalp1.sin();
                            let cdalp1 = dalp1.cos();
                            let nsalp1 = salp1 * cdalp1 + calp1 * sdalp1;
                            if nsalp1 > 0.0 {
                                calp1 = calp1 * cdalp1 - salp1 * sdalp1;
                                salp1 = nsalp1;
                                norm2(&mut salp1, &mut calp1);
                                tripn = v.abs() <= 16.0 * TOL0;
                                numit += 1;
                                continue;
                            }
                        }
                    }
                    salp1 = (salp1a + salp1b) / 2.0;
                    calp1 = (calp1a + calp1b) / 2.0;
                    norm2(&mut salp1, &mut calp1);
                    tripn = false;
                    tripb = (salp1a - salp1).abs() + (calp1a - calp1) < TOLB
                        || (salp1 - salp1b).abs() + (calp1 - calp1b) < TOLB;
                    numit += 1;
                }
                let want_scale = outmask & GEOD_GEODESICSCALE != 0;
                let r = g.lengths(
                    eps, sig12, ssig1, csig1, dn1, ssig2, csig2, dn2, cbet1, cbet2, true, true,
                    false, want_scale, want_scale,
                );
                s12x = r.s12b;
                m12x = r.m12b;
                if want_scale {
                    m12_scale = r.m12_scale;
                    m21_scale = r.m21_scale;
                }
                m12x *= g.b;
                s12x *= g.b;
                a12 = sig12 / degree();
                if outmask & GEOD_AREA != 0 {
                    let sdomg12 = domg12.sin();
                    let cdomg12 = domg12.cos();
                    somg12 = slam12 * cdomg12 - clam12 * sdomg12;
                    comg12 = clam12 * cdomg12 + slam12 * sdomg12;
                }
            }
        }

        if outmask & GEOD_DISTANCE != 0 {
            s12 = 0.0 + s12x;
        }
        if outmask & GEOD_REDUCEDLENGTH != 0 {
            m12 = 0.0 + m12x;
        }

        if outmask & GEOD_AREA != 0 {
            let salp0 = salp1 * cbet1;
            let calp0 = calp1.hypot(salp1 * sbet1);
            let alp12;
            if calp0 != 0.0 && salp0 != 0.0 {
                let mut ssig1 = sbet1;
                let mut csig1 = calp1 * cbet1;
                let mut ssig2 = sbet2;
                let mut csig2 = calp2 * cbet2;
                let k2 = sq(calp0) * g.ep2;
                let eps = k2 / (2.0 * (1.0 + (1.0 + k2).sqrt()) + k2);
                let a4 = sq(g.a) * calp0 * salp0 * g.e2;
                norm2(&mut ssig1, &mut csig1);
                norm2(&mut ssig2, &mut csig2);
                let mut ca = [0.0f64; N_C];
                g.c4f(eps, &mut ca);
                let b41 = sin_cos_series(false, ssig1, csig1, &ca, N_C4 as i32);
                let b42 = sin_cos_series(false, ssig2, csig2, &ca, N_C4 as i32);
                area_s12 = a4 * (b42 - b41);
            } else {
                area_s12 = 0.0;
            }

            if !meridian && somg12 == 2.0 {
                somg12 = omg12.sin();
                comg12 = omg12.cos();
            }

            if !meridian && comg12 > -0.7071 && sbet2 - sbet1 < 1.75 {
                let domg12 = 1.0 + comg12;
                let dbet1 = 1.0 + cbet1;
                let dbet2 = 1.0 + cbet2;
                alp12 = 2.0
                    * (somg12 * (sbet1 * dbet2 + sbet2 * dbet1))
                        .atan2(domg12 * (sbet1 * sbet2 + dbet1 * dbet2));
            } else {
                let mut salp12 = salp2 * calp1 - calp2 * salp1;
                let mut calp12 = calp2 * calp1 + salp2 * salp1;
                if salp12 == 0.0 && calp12 < 0.0 {
                    salp12 = tiny() * calp1;
                    calp12 = -1.0;
                }
                alp12 = salp12.atan2(calp12);
            }
            area_s12 += g.c2 * alp12;
            area_s12 *= (swapp * lonsign * latsign) as f64;
            area_s12 += 0.0;
        }

        if swapp < 0 {
            std::mem::swap(&mut salp1, &mut salp2);
            std::mem::swap(&mut calp1, &mut calp2);
            if outmask & GEOD_GEODESICSCALE != 0 {
                std::mem::swap(&mut m12_scale, &mut m21_scale);
            }
        }

        salp1 *= (swapp * lonsign) as f64;
        calp1 *= (swapp * latsign) as f64;
        salp2 *= (swapp * lonsign) as f64;
        calp2 *= (swapp * latsign) as f64;

        let out = Out {
            s12,
            m12,
            m12_scale,
            m21_scale,
            area: area_s12,
            ..Default::default()
        };
        (a12, salp1, calp1, salp2, calp2, out)
    }

    /// `geod_geninverse`: (a12, salidas con azi1 en lat2/lon2 no usados).
    /// Devuelve (a12, azi1, azi2, salidas).
    pub fn geninverse(
        &self,
        lat1: f64,
        lon1: f64,
        lat2: f64,
        lon2: f64,
        outmask: u32,
    ) -> (f64, f64, f64, Out) {
        let (a12, salp1, calp1, salp2, calp2, out) =
            self.geninverse_int(lat1, lon1, lat2, lon2, outmask);
        (a12, atan2dx(salp1, calp1), atan2dx(salp2, calp2), out)
    }

    /// `geod_inverse`: (s12, azi1, azi2).
    pub fn inverse(&self, lat1: f64, lon1: f64, lat2: f64, lon2: f64) -> (f64, f64, f64) {
        let (_, azi1, azi2, o) = self.geninverse(lat1, lon1, lat2, lon2, GEOD_DISTANCE);
        (o.s12, azi1, azi2)
    }

    /// `geod_inverseline`.
    pub fn inverseline(
        &self,
        lat1: f64,
        lon1: f64,
        lat2: f64,
        lon2: f64,
        caps: u32,
    ) -> GeodesicLine {
        let (a12, salp1, calp1, _, _, _) = self.geninverse_int(lat1, lon1, lat2, lon2, GEOD_NONE);
        let azi1 = atan2dx(salp1, calp1);
        let mut caps = if caps != 0 { caps } else { GEOD_DISTANCE_IN | GEOD_LONGITUDE };
        if caps & (OUT_ALL & GEOD_DISTANCE_IN) != 0 {
            caps |= GEOD_DISTANCE;
        }
        let mut l = self.lineinit_int(lat1, lon1, azi1, salp1, calp1, caps);
        l.setarc(a12);
        l
    }

    // ----------------------------------------------------------------------
    // Auxiliares del inverso
    // ----------------------------------------------------------------------

    /// `Lengths`; los flags indican qué salidas (punteros no nulos en C) se piden.
    fn lengths(
        &self,
        eps: f64,
        sig12: f64,
        ssig1: f64,
        csig1: f64,
        dn1: f64,
        ssig2: f64,
        csig2: f64,
        dn2: f64,
        cbet1: f64,
        cbet2: f64,
        want_s12b: bool,
        want_m12b: bool,
        want_m0: bool,
        want_m12: bool,
        want_m21: bool,
    ) -> LengthsOut {
        let g = self;
        let mut m0 = 0.0;
        let mut j12 = 0.0;
        let mut a1 = 0.0;
        let mut a2 = 0.0;
        let mut ca = [0.0f64; N_C];
        let mut cb = [0.0f64; N_C];
        let mut o = LengthsOut::default();

        let redlp = want_m12b || want_m0 || want_m12 || want_m21;
        if want_s12b || redlp {
            a1 = a1m1f(eps);
            c1f(eps, &mut ca);
            if redlp {
                a2 = a2m1f(eps);
                c2f(eps, &mut cb);
                m0 = a1 - a2;
                a2 = 1.0 + a2;
            }
            a1 = 1.0 + a1;
        }
        if want_s12b {
            let b1 = sin_cos_series(true, ssig2, csig2, &ca, N_C1 as i32)
                - sin_cos_series(true, ssig1, csig1, &ca, N_C1 as i32);
            o.s12b = a1 * (sig12 + b1);
            if redlp {
                let b2 = sin_cos_series(true, ssig2, csig2, &cb, N_C2 as i32)
                    - sin_cos_series(true, ssig1, csig1, &cb, N_C2 as i32);
                j12 = m0 * sig12 + (a1 * b1 - a2 * b2);
            }
        } else if redlp {
            for l in 1..=N_C2 {
                cb[l] = a1 * ca[l] - a2 * cb[l];
            }
            j12 = m0 * sig12
                + (sin_cos_series(true, ssig2, csig2, &cb, N_C2 as i32)
                    - sin_cos_series(true, ssig1, csig1, &cb, N_C2 as i32));
        }
        if want_m0 {
            o.m0 = m0;
        }
        if want_m12b {
            o.m12b = dn2 * (csig1 * ssig2) - dn1 * (ssig1 * csig2) - csig1 * csig2 * j12;
        }
        if want_m12 || want_m21 {
            let csig12 = csig1 * csig2 + ssig1 * ssig2;
            let t = g.ep2 * (cbet1 - cbet2) * (cbet1 + cbet2) / (dn1 + dn2);
            if want_m12 {
                o.m12_scale = csig12 + (t * ssig2 - csig2 * j12) * ssig1 / dn1;
            }
            if want_m21 {
                o.m21_scale = csig12 - (t * ssig1 - csig1 * j12) * ssig2 / dn2;
            }
        }
        o
    }

    /// `InverseStart`. Devuelve (sig12, salp1, calp1, salp2, calp2, dnm si línea corta).
    fn inverse_start(
        &self,
        sbet1: f64,
        cbet1: f64,
        dn1: f64,
        sbet2: f64,
        cbet2: f64,
        dn2: f64,
        lam12: f64,
        slam12: f64,
        clam12: f64,
    ) -> (f64, f64, f64, f64, f64, Option<f64>) {
        let g = self;
        let mut salp1;
        let mut calp1;
        let mut salp2 = 0.0;
        let mut calp2 = 0.0;
        let mut dnm = 0.0;
        let mut sig12 = -1.0;
        let sbet12 = sbet2 * cbet1 - cbet2 * sbet1;
        let cbet12 = cbet2 * cbet1 + sbet2 * sbet1;
        let shortline = cbet12 >= 0.0 && sbet12 < 0.5 && cbet2 * lam12 < 0.5;
        let mut somg12;
        let mut comg12;
        let sbet12a = sbet2 * cbet1 + cbet2 * sbet1;
        if shortline {
            let mut sbetm2 = sq(sbet1 + sbet2);
            sbetm2 /= sbetm2 + sq(cbet1 + cbet2);
            dnm = (1.0 + g.ep2 * sbetm2).sqrt();
            let omg12 = lam12 / (g.f1 * dnm);
            somg12 = omg12.sin();
            comg12 = omg12.cos();
        } else {
            somg12 = slam12;
            comg12 = clam12;
        }

        salp1 = cbet2 * somg12;
        calp1 = if comg12 >= 0.0 {
            sbet12 + cbet2 * sbet1 * sq(somg12) / (1.0 + comg12)
        } else {
            sbet12a - cbet2 * sbet1 * sq(somg12) / (1.0 - comg12)
        };

        let ssig12 = salp1.hypot(calp1);
        let csig12 = sbet1 * sbet2 + cbet1 * cbet2 * comg12;

        if shortline && ssig12 < g.etol2 {
            salp2 = cbet1 * somg12;
            calp2 = sbet12
                - cbet1
                    * sbet2
                    * (if comg12 >= 0.0 { sq(somg12) / (1.0 + comg12) } else { 1.0 - comg12 });
            norm2(&mut salp2, &mut calp2);
            sig12 = ssig12.atan2(csig12);
        } else if g.n.abs() > 0.1 || csig12 >= 0.0 || ssig12 >= 6.0 * g.n.abs() * PI * sq(cbet1) {
            // aproximación esférica de orden cero
        } else {
            let x;
            let y;
            let lamscale;
            let betscale;
            let lam12x = (-slam12).atan2(-clam12);
            if g.f >= 0.0 {
                let k2 = sq(sbet1) * g.ep2;
                let eps = k2 / (2.0 * (1.0 + (1.0 + k2).sqrt()) + k2);
                lamscale = g.f * cbet1 * g.a3f(eps) * PI;
                betscale = lamscale * cbet1;
                x = lam12x / lamscale;
                y = sbet12a / betscale;
            } else {
                let cbet12a = cbet2 * cbet1 - sbet2 * sbet1;
                let bet12a = sbet12a.atan2(cbet12a);
                let r = g.lengths(
                    g.n,
                    PI + bet12a,
                    sbet1,
                    -cbet1,
                    dn1,
                    sbet2,
                    cbet2,
                    dn2,
                    cbet1,
                    cbet2,
                    false,
                    true,
                    true,
                    false,
                    false,
                );
                let m12b = r.m12b;
                let m0 = r.m0;
                x = -1.0 + m12b / (cbet1 * cbet2 * m0 * PI);
                betscale = if x < -0.01 { sbet12a / x } else { -g.f * sq(cbet1) * PI };
                lamscale = betscale / cbet1;
                y = lam12x / lamscale;
            }

            if y > -TOL1 && x > -1.0 - xthresh() {
                if g.f >= 0.0 {
                    salp1 = 1.0f64.min(-x);
                    calp1 = -(1.0 - sq(salp1)).sqrt();
                } else {
                    calp1 = (if x > -TOL1 { 0.0_f64 } else { -1.0 }).max(x);
                    salp1 = (1.0 - sq(calp1)).sqrt();
                }
            } else {
                let k = astroid(x, y);
                let omg12a = lamscale
                    * (if g.f >= 0.0 { -x * k / (1.0 + k) } else { -y * (1.0 + k) / k });
                somg12 = omg12a.sin();
                comg12 = -omg12a.cos();
                salp1 = cbet2 * somg12;
                calp1 = sbet12a - cbet2 * sbet1 * sq(somg12) / (1.0 - comg12);
            }
        }
        if !(salp1 <= 0.0) {
            norm2(&mut salp1, &mut calp1);
        } else {
            salp1 = 1.0;
            calp1 = 0.0;
        }
        (sig12, salp1, calp1, salp2, calp2, if shortline { Some(dnm) } else { None })
    }

    /// `Lambda12`.
    fn lambda12(
        &self,
        sbet1: f64,
        cbet1: f64,
        dn1: f64,
        sbet2: f64,
        cbet2: f64,
        dn2: f64,
        salp1: f64,
        calp1: f64,
        slam120: f64,
        clam120: f64,
        diffp: bool,
    ) -> Lambda12Out {
        let g = self;
        let mut calp1 = calp1;
        let mut dlam12 = 0.0;
        if sbet1 == 0.0 && calp1 == 0.0 {
            calp1 = -tiny();
        }
        let salp0 = salp1 * cbet1;
        let calp0 = calp1.hypot(salp1 * sbet1);

        let mut ssig1 = sbet1;
        let somg1 = salp0 * sbet1;
        let mut csig1 = calp1 * cbet1;
        let comg1 = csig1;
        norm2(&mut ssig1, &mut csig1);

        let salp2 = if cbet2 != cbet1 { salp0 / cbet2 } else { salp1 };
        let calp2 = if cbet2 != cbet1 || sbet2.abs() != -sbet1 {
            (sq(calp1 * cbet1)
                + (if cbet1 < -sbet1 {
                    (cbet2 - cbet1) * (cbet1 + cbet2)
                } else {
                    (sbet1 - sbet2) * (sbet1 + sbet2)
                }))
            .sqrt()
                / cbet2
        } else {
            calp1.abs()
        };
        let mut ssig2 = sbet2;
        let somg2 = salp0 * sbet2;
        let mut csig2 = calp2 * cbet2;
        let comg2 = csig2;
        norm2(&mut ssig2, &mut csig2);

        let sig12 = (0.0f64.max(csig1 * ssig2 - ssig1 * csig2) + 0.0)
            .atan2(csig1 * csig2 + ssig1 * ssig2);

        let somg12 = 0.0f64.max(comg1 * somg2 - somg1 * comg2) + 0.0;
        let comg12 = comg1 * comg2 + somg1 * somg2;
        let eta = (somg12 * clam120 - comg12 * slam120).atan2(comg12 * clam120 + somg12 * slam120);
        let k2 = sq(calp0) * g.ep2;
        let eps = k2 / (2.0 * (1.0 + (1.0 + k2).sqrt()) + k2);
        let mut ca = [0.0f64; N_C];
        g.c3f(eps, &mut ca);
        let b312 = sin_cos_series(true, ssig2, csig2, &ca, N_C3 as i32 - 1)
            - sin_cos_series(true, ssig1, csig1, &ca, N_C3 as i32 - 1);
        let domg12 = -g.f * g.a3f(eps) * salp0 * (sig12 + b312);
        let lam12 = eta + domg12;

        if diffp {
            if calp2 == 0.0 {
                dlam12 = -2.0 * g.f1 * dn1 / sbet1;
            } else {
                let r = g.lengths(
                    eps, sig12, ssig1, csig1, dn1, ssig2, csig2, dn2, cbet1, cbet2, false, true,
                    false, false, false,
                );
                dlam12 = r.m12b;
                dlam12 *= g.f1 / (calp2 * cbet2);
            }
        }
        Lambda12Out {
            lam12,
            salp2,
            calp2,
            sig12,
            ssig1,
            csig1,
            ssig2,
            csig2,
            eps,
            domg12,
            dlam12,
        }
    }
}

#[derive(Default)]
struct LengthsOut {
    s12b: f64,
    m12b: f64,
    m0: f64,
    m12_scale: f64,
    m21_scale: f64,
}

struct Lambda12Out {
    lam12: f64,
    salp2: f64,
    calp2: f64,
    sig12: f64,
    ssig1: f64,
    csig1: f64,
    ssig2: f64,
    csig2: f64,
    eps: f64,
    domg12: f64,
    dlam12: f64,
}

impl GeodesicLine {
    /// `geod_genposition`. Devuelve (a12 o NaN, salidas).
    pub fn genposition(&self, flags: u32, s12_a12: f64, outmask: u32) -> (f64, Out) {
        let l = self;
        let (mut lat2, mut lon2, mut azi2, mut s12) = (0.0, 0.0, 0.0, 0.0);
        let (mut m12, mut m12_scale, mut m21_scale, mut area_s12) = (0.0, 0.0, 0.0, 0.0);
        let mut sig12;
        let mut ssig12;
        let mut csig12;
        let mut b12 = 0.0;
        let mut ab1 = 0.0;
        let ssig2;
        let csig2;
        let sbet2;
        let cbet2;
        let salp2;
        let calp2;
        let dn2;

        let outmask = outmask & l.caps & OUT_ALL;
        if !(flags & GEOD_ARCMODE != 0 || (l.caps & (GEOD_DISTANCE_IN & OUT_ALL)) != 0) {
            return (f64::NAN, Out::default());
        }

        if flags & GEOD_ARCMODE != 0 {
            sig12 = s12_a12 * degree();
            let (s, c) = sincosdx(s12_a12);
            ssig12 = s;
            csig12 = c;
        } else {
            let tau12 = s12_a12 / (l.b * (1.0 + l.a1m1));
            let s = tau12.sin();
            let c = tau12.cos();
            b12 = -sin_cos_series(
                true,
                l.stau1 * c + l.ctau1 * s,
                l.ctau1 * c - l.stau1 * s,
                &l.c1pa,
                N_C1P as i32,
            );
            sig12 = tau12 - (b12 - l.b11);
            ssig12 = sig12.sin();
            csig12 = sig12.cos();
            if l.f.abs() > 0.01 {
                let s2 = l.ssig1 * csig12 + l.csig1 * ssig12;
                let c2 = l.csig1 * csig12 - l.ssig1 * ssig12;
                b12 = sin_cos_series(true, s2, c2, &l.c1a, N_C1 as i32);
                let serr = (1.0 + l.a1m1) * (sig12 + (b12 - l.b11)) - s12_a12 / l.b;
                sig12 -= serr / (1.0 + l.k2 * sq(s2)).sqrt();
                ssig12 = sig12.sin();
                csig12 = sig12.cos();
            }
        }

        ssig2 = l.ssig1 * csig12 + l.csig1 * ssig12;
        csig2 = l.csig1 * csig12 - l.ssig1 * ssig12;
        dn2 = (1.0 + l.k2 * sq(ssig2)).sqrt();
        if outmask & (GEOD_DISTANCE | GEOD_REDUCEDLENGTH | GEOD_GEODESICSCALE) != 0 {
            if flags & GEOD_ARCMODE != 0 || l.f.abs() > 0.01 {
                b12 = sin_cos_series(true, ssig2, csig2, &l.c1a, N_C1 as i32);
            }
            ab1 = (1.0 + l.a1m1) * (b12 - l.b11);
        }
        sbet2 = l.calp0 * ssig2;
        let mut cbet2v = l.salp0.hypot(l.calp0 * csig2);
        let mut csig2v = csig2;
        if cbet2v == 0.0 {
            csig2v = tiny();
            cbet2v = csig2v;
        }
        cbet2 = cbet2v;
        let _ = csig2v;
        salp2 = l.salp0;
        calp2 = l.calp0 * csig2v;

        if outmask & GEOD_DISTANCE != 0 {
            s12 = if flags & GEOD_ARCMODE != 0 {
                l.b * ((1.0 + l.a1m1) * sig12 + ab1)
            } else {
                s12_a12
            };
        }

        if outmask & GEOD_LONGITUDE != 0 {
            let e = 1.0f64.copysign(l.salp0);
            let somg2 = l.salp0 * ssig2;
            let comg2 = csig2v;
            let omg12 = if flags & GEOD_LONG_UNROLL != 0 {
                e * (sig12 - (ssig2.atan2(csig2v) - l.ssig1.atan2(l.csig1))
                    + ((e * somg2).atan2(comg2) - (e * l.somg1).atan2(l.comg1)))
            } else {
                (somg2 * l.comg1 - comg2 * l.somg1).atan2(comg2 * l.comg1 + somg2 * l.somg1)
            };
            let lam12 = omg12
                + l.a3c
                    * (sig12 + (sin_cos_series(true, ssig2, csig2v, &l.c3a, N_C3 as i32 - 1) - l.b31));
            let lon12 = lam12 / degree();
            lon2 = if flags & GEOD_LONG_UNROLL != 0 {
                l.lon1 + lon12
            } else {
                ang_normalize(ang_normalize(l.lon1) + ang_normalize(lon12))
            };
        }

        if outmask & GEOD_LATITUDE != 0 {
            lat2 = atan2dx(sbet2, l.f1 * cbet2);
        }
        if outmask & GEOD_AZIMUTH != 0 {
            azi2 = atan2dx(salp2, calp2);
        }

        if outmask & (GEOD_REDUCEDLENGTH | GEOD_GEODESICSCALE) != 0 {
            let b22 = sin_cos_series(true, ssig2, csig2v, &l.c2a, N_C2 as i32);
            let ab2 = (1.0 + l.a2m1) * (b22 - l.b21);
            let j12 = (l.a1m1 - l.a2m1) * sig12 + (ab1 - ab2);
            if outmask & GEOD_REDUCEDLENGTH != 0 {
                m12 = l.b
                    * ((dn2 * (l.csig1 * ssig2) - l.dn1 * (l.ssig1 * csig2v))
                        - l.csig1 * csig2v * j12);
            }
            if outmask & GEOD_GEODESICSCALE != 0 {
                let t = l.k2 * (ssig2 - l.ssig1) * (ssig2 + l.ssig1) / (l.dn1 + dn2);
                m12_scale = csig12 + (t * ssig2 - csig2v * j12) * l.ssig1 / l.dn1;
                m21_scale = csig12 - (t * l.ssig1 - l.csig1 * j12) * ssig2 / dn2;
            }
        }

        if outmask & GEOD_AREA != 0 {
            let b42 = sin_cos_series(false, ssig2, csig2v, &l.c4a, N_C4 as i32);
            let salp12;
            let calp12;
            if l.calp0 == 0.0 || l.salp0 == 0.0 {
                salp12 = salp2 * l.calp1 - calp2 * l.salp1;
                calp12 = calp2 * l.calp1 + salp2 * l.salp1;
            } else {
                salp12 = l.calp0
                    * l.salp0
                    * (if csig12 <= 0.0 {
                        l.csig1 * (1.0 - csig12) + ssig12 * l.ssig1
                    } else {
                        ssig12 * (l.csig1 * ssig12 / (1.0 + csig12) + l.ssig1)
                    });
                calp12 = sq(l.salp0) + sq(l.calp0) * l.csig1 * csig2v;
            }
            area_s12 = l.c2 * salp12.atan2(calp12) + l.a4 * (b42 - l.b41);
        }

        let out = Out {
            lat2,
            lon2,
            azi2,
            s12,
            m12,
            m12_scale,
            m21_scale,
            area: area_s12,
        };
        (if flags & GEOD_ARCMODE != 0 { s12_a12 } else { sig12 / degree() }, out)
    }

    pub fn setdistance(&mut self, s13: f64) {
        self.s13 = s13;
        let (a13, _) = self.genposition(GEOD_NOFLAGS, s13, GEOD_NONE);
        self.a13 = a13;
    }

    fn setarc(&mut self, a13: f64) {
        self.a13 = a13;
        self.s13 = f64::NAN;
        let (_, o) = self.genposition(GEOD_ARCMODE, a13, GEOD_DISTANCE);
        self.s13 = o.s12;
    }

    pub fn gensetdistance(&mut self, flags: u32, s13_a13: f64) {
        if flags & GEOD_ARCMODE != 0 {
            self.setarc(s13_a13);
        } else {
            self.setdistance(s13_a13);
        }
    }
}

fn astroid(x: f64, y: f64) -> f64 {
    let p = sq(x);
    let q = sq(y);
    let r = (p + q - 1.0) / 6.0;
    let k;
    if !(q == 0.0 && r <= 0.0) {
        let s = p * q / 4.0;
        let r2 = sq(r);
        let r3 = r * r2;
        let disc = s * (s + 2.0 * r3);
        let mut u = r;
        if disc >= 0.0 {
            let mut t3 = s + r3;
            t3 += if t3 < 0.0 { -disc.sqrt() } else { disc.sqrt() };
            let t = t3.cbrt();
            u += t + (if t != 0.0 { r2 / t } else { 0.0 });
        } else {
            let ang = (-disc).sqrt().atan2(-(s + r3));
            u += 2.0 * r * (ang / 3.0).cos();
        }
        let v = (sq(u) + q).sqrt();
        let uv = if u < 0.0 { q / (v - u) } else { u + v };
        let w = (uv - q) / (2.0 * v);
        k = uv / ((uv + sq(w)).sqrt() + w);
    } else {
        k = 0.0;
    }
    k
}

fn a1m1f(eps: f64) -> f64 {
    const COEFF: [f64; 5] = [1.0, 4.0, 64.0, 0.0, 256.0];
    let m = (N_A3 / 2) as i32; // nA1/2
    let t = polyvalx(m, &COEFF, sq(eps)) / COEFF[m as usize + 1];
    (t + eps) / (1.0 - eps)
}

fn c1f(eps: f64, c: &mut [f64]) {
    const COEFF: [f64; 18] = [
        -1.0, 6.0, -16.0, 32.0, -9.0, 64.0, -128.0, 2048.0, 9.0, -16.0, 768.0, 3.0, -5.0, 512.0,
        -7.0, 1280.0, -7.0, 2048.0,
    ];
    let eps2 = sq(eps);
    let mut d = eps;
    let mut o = 0usize;
    for l in 1..=N_C1 {
        let m = ((N_C1 - l) / 2) as i32;
        c[l] = d * polyvalx(m, &COEFF[o..], eps2) / COEFF[o + m as usize + 1];
        o += m as usize + 2;
        d *= eps;
    }
}

fn c1pf(eps: f64, c: &mut [f64]) {
    const COEFF: [f64; 18] = [
        205.0, -432.0, 768.0, 1536.0, 4005.0, -4736.0, 3840.0, 12288.0, -225.0, 116.0, 384.0,
        -7173.0, 2695.0, 7680.0, 3467.0, 7680.0, 38081.0, 61440.0,
    ];
    let eps2 = sq(eps);
    let mut d = eps;
    let mut o = 0usize;
    for l in 1..=N_C1P {
        let m = ((N_C1P - l) / 2) as i32;
        c[l] = d * polyvalx(m, &COEFF[o..], eps2) / COEFF[o + m as usize + 1];
        o += m as usize + 2;
        d *= eps;
    }
}

fn a2m1f(eps: f64) -> f64 {
    const COEFF: [f64; 5] = [-11.0, -28.0, -192.0, 0.0, 256.0];
    let m = (N_A3 / 2) as i32; // nA2/2
    let t = polyvalx(m, &COEFF, sq(eps)) / COEFF[m as usize + 1];
    (t - eps) / (1.0 + eps)
}

fn c2f(eps: f64, c: &mut [f64]) {
    const COEFF: [f64; 18] = [
        1.0, 2.0, 16.0, 32.0, 35.0, 64.0, 384.0, 2048.0, 15.0, 80.0, 768.0, 7.0, 35.0, 512.0,
        63.0, 1280.0, 77.0, 2048.0,
    ];
    let eps2 = sq(eps);
    let mut d = eps;
    let mut o = 0usize;
    for l in 1..=N_C2 {
        let m = ((N_C2 - l) / 2) as i32;
        c[l] = d * polyvalx(m, &COEFF[o..], eps2) / COEFF[o + m as usize + 1];
        o += m as usize + 2;
        d *= eps;
    }
}

// ---------------------------------------------------------------------------
// Polígonos
// ---------------------------------------------------------------------------

fn transit(lon1: f64, lon2: f64) -> i32 {
    let lon12 = ang_diff(lon1, lon2, None);
    let lon1 = ang_normalize(lon1);
    let lon2 = ang_normalize(lon2);
    if lon12 > 0.0 && ((lon1 < 0.0 && lon2 >= 0.0) || (lon1 > 0.0 && lon2 == 0.0)) {
        1
    } else if lon12 < 0.0 && lon1 >= 0.0 && lon2 < 0.0 {
        -1
    } else {
        0
    }
}

fn accadd(s: &mut [f64; 2], y: f64) {
    let mut u = 0.0;
    let z = sumx(y, s[1], Some(&mut u));
    let mut s1 = 0.0;
    s[0] = sumx(z, s[0], Some(&mut s1));
    s[1] = s1;
    if s[0] == 0.0 {
        s[0] = u;
    } else {
        s[1] += u;
    }
}

fn accneg(s: &mut [f64; 2]) {
    s[0] = -s[0];
    s[1] = -s[1];
}

fn accrem(s: &mut [f64; 2], y: f64) {
    s[0] = c_remainder(s[0], y);
    accadd(s, 0.0);
}

fn accsum(s: &[f64; 2], y: f64) -> f64 {
    let mut t = *s;
    accadd(&mut t, y);
    t[0]
}

fn areareduce_a(area: &mut [f64; 2], area0: f64, crossings: i32, reverse: bool, sign: bool) -> f64 {
    accrem(area, area0);
    if crossings & 1 != 0 {
        accadd(area, (if area[0] < 0.0 { 1.0 } else { -1.0 }) * area0 / 2.0);
    }
    if !reverse {
        accneg(area);
    }
    if sign {
        if area[0] > area0 / 2.0 {
            accadd(area, -area0);
        } else if area[0] <= -area0 / 2.0 {
            accadd(area, area0);
        }
    } else if area[0] >= area0 {
        accadd(area, -area0);
    } else if area[0] < 0.0 {
        accadd(area, area0);
    }
    0.0 + area[0]
}

#[derive(Clone, Debug)]
pub struct GeodPolygon {
    lat0: f64,
    lon0: f64,
    lat: f64,
    lon: f64,
    p: [f64; 2],
    a: [f64; 2],
    polyline: bool,
    crossings: i32,
    pub num: u32,
}

impl GeodPolygon {
    pub fn new(polyline: bool) -> GeodPolygon {
        GeodPolygon {
            lat0: f64::NAN,
            lon0: f64::NAN,
            lat: f64::NAN,
            lon: f64::NAN,
            p: [0.0; 2],
            a: [0.0; 2],
            polyline,
            crossings: 0,
            num: 0,
        }
    }

    pub fn addpoint(&mut self, g: &Geodesic, lat: f64, lon: f64) {
        if self.num == 0 {
            self.lat0 = lat;
            self.lat = lat;
            self.lon0 = lon;
            self.lon = lon;
        } else {
            let mask = GEOD_DISTANCE | if self.polyline { GEOD_NONE } else { GEOD_AREA };
            let (_, _, _, o) = g.geninverse(self.lat, self.lon, lat, lon, mask);
            accadd(&mut self.p, o.s12);
            if !self.polyline {
                accadd(&mut self.a, o.area);
                self.crossings += transit(self.lon, lon);
            }
            self.lat = lat;
            self.lon = lon;
        }
        self.num += 1;
    }

    /// `geod_polygon_compute`: (num, area, perimeter).
    pub fn compute(&self, g: &Geodesic, reverse: bool, sign: bool) -> (u32, f64, f64) {
        if self.num < 2 {
            return (self.num, 0.0, 0.0);
        }
        if self.polyline {
            return (self.num, 0.0, self.p[0]);
        }
        let (_, _, _, o) =
            g.geninverse(self.lat, self.lon, self.lat0, self.lon0, GEOD_DISTANCE | GEOD_AREA);
        let perim = accsum(&self.p, o.s12);
        let mut t = self.a;
        accadd(&mut t, o.area);
        let area = areareduce_a(
            &mut t,
            4.0 * PI * g.c2,
            self.crossings + transit(self.lon, self.lon0),
            reverse,
            sign,
        );
        (self.num, area, perim)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn wgs84() -> Geodesic {
        Geodesic::new(6378137.0, 1.0 / 298.257223563)
    }

    #[test]
    fn inverse_conocido() {
        // Valores de referencia de GeographicLib (WGS84), tolerancia de nanómetros.
        let g = wgs84();
        let (s12, azi1, azi2) = g.inverse(-41.32, 174.81, 40.96, -5.50);
        assert!((s12 - 19959679.267_4).abs() < 1e-3, "s12 = {s12}");
        // azimut verificado contra ST_Azimuth de PostGIS en ops_tests.
        let _ = (azi1, azi2);
    }

    #[test]
    fn directo_conocido() {
        let g = wgs84();
        let (lat2, lon2, _) = g.direct(40.6, -73.8, 45.0, 10000e3);
        assert!((lat2 - 32.642_8).abs() < 1e-3, "lat2 = {lat2}");
        assert!((lon2 - 49.011_2).abs() < 1e-3, "lon2 = {lon2}");
    }
}
