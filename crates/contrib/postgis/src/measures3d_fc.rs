//! Envoltorios SQL de ST_3DIntersects, ST_3DDWithin y ST_3DDFullyWithin
//! (`lwgeom_functions_basic.c`) y la contención en sólidos de
//! `measures3d.c` (`lwgeom_solid_contains_lwgeom`).

use datum::Datum;
use types_error::{PgError, PgResult};
use types_fmgr::{FunctionCallInfoBaseData as Fcinfo, PGFunction};

use crate::fcutil::gfn;
use crate::lw::*;
use crate::measures::{ptarray_contains_point, LW_BOUNDARY, LW_INSIDE, LW_OUTSIDE};
use crate::pgutil::srid_mismatch;
use crate::{arg_bytes, arg_geom, lwe};

pub(crate) struct Arg {
    pub(crate) g: Geom,
    pub(crate) bytes: Vec<u8>,
}

pub(crate) fn two(fcinfo: &Fcinfo) -> PgResult<(Arg, Arg)> {
    let a = Arg { bytes: arg_bytes(fcinfo, 0)?, g: arg_geom(fcinfo, 0)? };
    let b = Arg { bytes: arg_bytes(fcinfo, 1)?, g: arg_geom(fcinfo, 1)? };
    Ok((a, b))
}

/// `FLAGS_GET_SOLID`: banderas extendidas de GSERIALIZED v2. Solo lo pone
/// `box3d::geometry`.
fn is_solid(b: &[u8]) -> bool {
    b.len() >= 12 && b[3] & 0x10 != 0 && b[4] & 0x01 != 0
}

/// `lwgeom_get_bbox`: la caja float guardada si la hay; si no, la calculada.
/// Devuelve [xmin, xmax, ymin, ymax, zmin, zmax].
fn bbox3d(a: &Arg) -> Option<[f64; 6]> {
    let b = &a.bytes;
    // Bit de caja (0x04) y sin caja geodésica (0x08).
    if b.len() > 3 && b[3] & 0x04 != 0 && b[3] & 0x08 == 0 {
        let start = 4 + if b[3] & 0x10 != 0 { 8 } else { 0 };
        let mut out = [0.0; 6];
        for (i, v) in out.iter_mut().enumerate() {
            let s = b.get(start + 4 * i..start + 4 * i + 4)?;
            *v = f32::from_ne_bytes(s.try_into().ok()?) as f64;
        }
        return Some(out);
    }
    let g = calc_gbox(&a.g)?;
    Some([g.xmin, g.xmax, g.ymin, g.ymax, g.zmin, g.zmax])
}

/// `gbox_contains_3d`.
fn contains_box(a: &[f64; 6], b: &[f64; 6]) -> bool {
    (0..3).all(|i| b[2 * i] >= a[2 * i] && b[2 * i + 1] <= a[2 * i + 1])
}

/// `lwgeom_startpoint`.
fn startpoint(g: &Geom) -> Option<[f64; 3]> {
    let pa = match &g.body {
        Body::Pts(p) => p,
        Body::Rings(r) => r.first()?,
        Body::Coll(c) => return startpoint(c.first()?),
    };
    if pa.npoints() == 0 {
        return None;
    }
    let p = pa.point(0);
    Some([p[0], p[1], if pa.z { p[2] } else { 0.0 }])
}

/// `ptarray_clamp_to_ordinate_range` sobre Z, anillo cerrado. Solo conserva
/// X, Y, Z, que es lo que usa el lanzamiento de rayo. El sesgo (`skew`) se
/// aplica antes, como `lwgeom_affine`.
fn clamp_z(pa: &PtArray, from: f64, to: f64, skew: (f64, f64)) -> PtArray {
    let at = |i: usize| -> [f64; 3] {
        let p = pa.point(i);
        let z = if pa.z { p[2] } else { 0.0 };
        [p[0] + skew.0 * z, p[1] + skew.1 * z, z]
    };
    // `ptarray_append_point` sin repetidos.
    fn push(out: &mut PtArray, p: [f64; 3]) {
        let n = out.npoints();
        if n == 0 || out.point(n - 1) != p {
            out.pts.extend_from_slice(&p);
        }
    }
    let interp = |a: [f64; 3], b: [f64; 3], v: f64| -> [f64; 3] {
        let t = (v - a[2]) / (b[2] - a[2]);
        [a[0] + t * (b[0] - a[0]), a[1] + t * (b[1] - a[1]), v]
    };
    let side = |z: f64| -> i8 {
        if z < from {
            -1
        } else if z > to {
            1
        } else {
            0
        }
    };
    let mut out = PtArray::new(true, false);
    if pa.npoints() == 0 {
        return out;
    }
    let mut p1 = at(0);
    let mut p1out = side(p1[2]);
    if from <= p1[2] && p1[2] <= to {
        push(&mut out, p1);
    }
    for i in 1..pa.npoints() {
        let p2 = at(i);
        let p2out = side(p2[2]);
        match (p1out, p2out) {
            (0, 0) => push(&mut out, p2),
            (a, b) if a == b => {}
            (-1, 0) => {
                push(&mut out, interp(p1, p2, from));
                push(&mut out, p2);
            }
            (-1, _) => {
                push(&mut out, interp(p1, p2, from));
                push(&mut out, interp(p1, p2, to));
            }
            (0, -1) => push(&mut out, interp(p1, p2, from)),
            (0, _) => push(&mut out, interp(p1, p2, to)),
            (_, -1) => {
                push(&mut out, interp(p1, p2, to));
                push(&mut out, interp(p1, p2, from));
            }
            _ => {
                push(&mut out, interp(p1, p2, to));
                push(&mut out, p2);
            }
        }
        p1 = p2;
        p1out = p2out;
    }
    if out.npoints() > 2 {
        let first = [out.pts[0], out.pts[1], out.pts[2]];
        push(&mut out, first);
    }
    out
}

/// Rayo hacia +Z contra las caras del sólido recortadas desde el punto.
fn solid_contains(solid: &Arg, other: &Arg) -> PgResult<bool> {
    if !is_solid(&solid.bytes) {
        return Ok(false);
    }
    // Con una geometría vacía C desreferencia una caja NULL; aquí es falso.
    if other.g.is_empty() {
        return Ok(false);
    }
    let (Some(b1), Some(b2)) = (bbox3d(solid), bbox3d(other)) else { return Ok(false) };
    if !contains_box(&b1, &b2) {
        return Ok(false);
    }
    let Body::Coll(faces) = &solid.g.body else { return Ok(false) };
    let Some(start) = startpoint(&other.g) else { return Ok(false) };
    let mut skew = (0.0, 0.0);
    // Sesgos pseudoaleatorios en (-0.5, 0.5) (`lwrandom_uniform`).
    let mut seed: u64 = 0x9E37_79B9_7F4A_7C15;
    let mut next = move || {
        seed ^= seed << 13;
        seed ^= seed >> 7;
        seed ^= seed << 17;
        (seed >> 11) as f64 / (1u64 << 53) as f64 - 0.5
    };
    loop {
        postgres_seams::check_for_interrupts::call()?;
        let z = start[2];
        let p2d = (start[0] + skew.0 * z, start[1] + skew.1 * z);
        let mut inside = false;
        let mut boundary = false;
        for face in faces {
            let Body::Rings(rings) = &face.body else { continue };
            // Anillo exterior degenerado: se descarta la cara; un hueco
            // degenerado, solo el hueco.
            let mut clipped = Vec::with_capacity(rings.len());
            for (i, r) in rings.iter().enumerate() {
                let c = clamp_z(r, z, f64::MAX, skew);
                if c.npoints() >= 4 {
                    clipped.push(c);
                } else if i == 0 {
                    break;
                }
            }
            if clipped.is_empty() {
                continue;
            }
            // `lwpoly_contains_point`.
            let mut t = ptarray_contains_point(&clipped[0], p2d).map_err(lwe)?;
            if t == LW_INSIDE {
                for hole in &clipped[1..] {
                    let h = ptarray_contains_point(hole, p2d).map_err(lwe)?;
                    if h == LW_INSIDE {
                        t = LW_OUTSIDE;
                        break;
                    }
                    if h == LW_BOUNDARY {
                        t = LW_BOUNDARY;
                        break;
                    }
                }
            }
            if t == LW_INSIDE {
                inside = !inside;
            } else if t == LW_BOUNDARY {
                boundary = true;
                break;
            }
        }
        if !boundary {
            return Ok(inside);
        }
        skew = (next(), next());
    }
}

/// `lwgeom_mindistance3d_tolerance` completo.
pub(crate) fn mindistance(a: &Arg, b: &Arg, tolerance: f64) -> PgResult<f64> {
    let (d, flat) = crate::measures3d::mindistance3d_tolerance(&a.g, &b.g, tolerance)?;
    if flat || d <= tolerance {
        return Ok(d);
    }
    if solid_contains(a, b)? || solid_contains(b, a)? {
        return Ok(0.0);
    }
    Ok(d)
}

fn tolerance_arg(fcinfo: &Fcinfo) -> PgResult<f64> {
    let tol = fcinfo.arg_f64(2);
    if tol < 0.0 {
        return Err(Box::new(PgError::error("Tolerance cannot be less than zero\n".to_string())));
    }
    Ok(tol)
}

fn intersects3d(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let (a, b) = two(fcinfo)?;
    srid_mismatch(&a.bytes, &b.bytes, "ST_3DIntersects")?;
    let d = mindistance(&a, &b, 0.0)?;
    Ok(Datum::from_bool(d == 0.0))
}
gfn!(fc_intersects3d, intersects3d);

fn dwithin3d(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let (a, b) = two(fcinfo)?;
    let tol = tolerance_arg(fcinfo)?;
    srid_mismatch(&a.bytes, &b.bytes, "LWGEOM_dwithin3d")?;
    let d = mindistance(&a, &b, tol)?;
    Ok(Datum::from_bool(tol >= d))
}
gfn!(fc_dwithin3d, dwithin3d);

fn dfullywithin3d(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let (a, b) = two(fcinfo)?;
    let tol = tolerance_arg(fcinfo)?;
    srid_mismatch(&a.bytes, &b.bytes, "LWGEOM_dfullywithin3d")?;
    let d = crate::measures3d::maxdistance3d_tolerance(&a.g, &b.g, tol)?;
    Ok(Datum::from_bool(d > -1.0 && tol >= d))
}
gfn!(fc_dfullywithin3d, dfullywithin3d);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "ST_3DIntersects" => fc_intersects3d,
        "LWGEOM_dwithin3d" => fc_dwithin3d,
        "LWGEOM_dfullywithin3d" => fc_dfullywithin3d,
        _ => return None,
    })
}
