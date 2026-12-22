//! Transformaciones afines: `LWGEOM_affine`, `ST_Scale`, `ST_SwapOrdinates`,
//! `LWGEOM_longitude_shift` (port de lwgeom_functions_basic.c, ptarray.c).

use datum::Datum;
use types_error::{PgError, PgResult};
use types_fmgr::{FunctionCallInfoBaseData as Fcinfo, PGFunction};

use crate::acc::pa_point4;
use crate::fcutil::gfn;
use crate::lw::*;
use crate::{arg_bytes, gser, lwe, ret_varlena};

fn err(msg: String) -> Box<PgError> {
    Box::new(PgError::error(msg))
}

/// Aplica `f` a cada arreglo de puntos de la geometría (recursivo).
pub(super) fn each_pa(g: &mut Geom, f: &mut impl FnMut(&mut PtArray)) {
    match &mut g.body {
        Body::Pts(p) => f(p),
        Body::Rings(r) => r.iter_mut().for_each(f),
        Body::Coll(c) => c.iter_mut().for_each(|s| each_pa(s, f)),
    }
}

pub(super) struct Affine {
    /// afac, bfac, cfac, dfac, efac, ffac, gfac, hfac, ifac, xoff, yoff, zoff.
    pub f: [f64; 12],
}

impl Affine {
    pub fn translation(x: f64, y: f64, z: f64) -> Affine {
        Affine { f: [1.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0, 1.0, x, y, z] }
    }

    /// `ptarray_affine`.
    fn apply(&self, pa: &mut PtArray) {
        let [a, b, c, d, e, f, g, h, i, xoff, yoff, zoff] = self.f;
        let n = pa.ndims();
        let has_z = pa.z;
        for p in pa.pts.chunks_mut(n) {
            let (x, y) = (p[0], p[1]);
            if has_z {
                let z = p[2];
                p[0] = a * x + b * y + c * z + xoff;
                p[1] = d * x + e * y + f * z + yoff;
                p[2] = g * x + h * y + i * z + zoff;
            } else {
                p[0] = a * x + b * y + xoff;
                p[1] = d * x + e * y + yoff;
            }
        }
    }

    /// `lwgeom_affine` (sin el refresco de la caja: lo hace la serialización).
    pub fn transform(&self, g: &mut Geom) {
        each_pa(g, &mut |pa| self.apply(pa));
    }
}

/// Serializa una geometría modificada: `had_bbox` = la entrada traía caja y C
/// la refresca (`lwgeom_refresh_bbox`).
pub(super) fn ret_modified(fcinfo: &Fcinfo, g: &Geom, had_bbox: bool) -> PgResult<Datum> {
    let out = gser::serialize_ex(g, had_bbox).map_err(lwe)?;
    ret_varlena(fcinfo, &out)
}

/// Argumento geometry: bytes, si trae caja, y geometría.
pub(super) fn arg_full(fcinfo: &Fcinfo, i: usize) -> PgResult<(Vec<u8>, bool, Geom)> {
    let b = arg_bytes(fcinfo, i)?;
    let had = gser::header(&b).map_err(lwe)?.has_bbox();
    let g = gser::deserialize(&b).map_err(lwe)?;
    Ok((b, had, g))
}

fn affine(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let (_, had, mut g) = arg_full(fcinfo, 0)?;
    let mut f = [0.0; 12];
    for (i, v) in f.iter_mut().enumerate() {
        *v = fcinfo.arg_f64(i + 1);
    }
    Affine { f }.transform(&mut g);
    ret_modified(fcinfo, &g, had)
}
gfn!(fc_affine, affine);

/// Primer punto como POINT4D (ceros donde no hay dimensión).
fn first_point(g: &Geom) -> Option<[f64; 4]> {
    match &g.body {
        Body::Pts(p) if p.npoints() > 0 => Some(pa_point4(p, 0)),
        _ => None,
    }
}

fn scale(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let factor = crate::arg_geom(fcinfo, 1)?;
    if factor.typ != POINTTYPE {
        return Err(err("Scale factor geometry parameter must be a point".into()));
    }
    let (b, had, mut g) = arg_full(fcinfo, 0)?;
    if g.is_empty() {
        return ret_varlena(fcinfo, &b);
    }
    // Un punto de factor vacío deja en C memoria sin inicializar; aquí, ceros.
    let mut factors = first_point(&factor).unwrap_or([0.0; 4]);
    if !factor.z {
        factors[2] = 1.0;
    }
    if !factor.m {
        factors[3] = 1.0;
    }
    let mut origin = None;
    if fcinfo.nargs > 2 && !fcinfo.argisnull(2) {
        let o = crate::arg_geom(fcinfo, 2)?;
        if o.typ == POINTTYPE {
            origin = Some(first_point(&o).unwrap_or([0.0; 4]));
        }
    }
    if let Some(o) = origin {
        Affine::translation(-o[0], -o[1], -o[2]).transform(&mut g);
    }
    each_pa(&mut g, &mut |pa| {
        let (z, m, n) = (pa.z, pa.m, pa.ndims());
        for p in pa.pts.chunks_mut(n) {
            p[0] *= factors[0];
            p[1] *= factors[1];
            if z {
                p[2] *= factors[2];
            }
            if m {
                p[n - 1] *= factors[3];
            }
        }
    });
    if let Some(o) = origin {
        // C niega los desplazamientos ya negados.
        Affine::translation(o[0], o[1], o[2]).transform(&mut g);
    }
    ret_modified(fcinfo, &g, had)
}
gfn!(fc_scale, scale);

fn ordinate(c: u8) -> PgResult<usize> {
    Ok(match c {
        b'x' | b'X' => 0,
        b'y' | b'Y' => 1,
        b'z' | b'Z' => 2,
        b'm' | b'M' => 3,
        _ => return Err(err(format!("Invalid ordinate name '{}'. Expected x,y,z or m", c as char))),
    })
}

fn swap_ordinates(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: arg 1 es cstring por catálogo.
    let spec = unsafe { fcinfo.arg_cstring(1) }.to_bytes().to_vec();
    if spec.len() != 2 {
        return Err(err(format!(
            "Invalid ordinate specification. Need two letters from the set (x,y,z,m). Got '{}'",
            String::from_utf8_lossy(&spec)
        )));
    }
    let o1 = ordinate(spec[0])?;
    let o2 = ordinate(spec[1])?;
    let b = arg_bytes(fcinfo, 0)?;
    let h = gser::header(&b).map_err(lwe)?;
    if (o1 == 3 || o2 == 3) && !h.m() {
        return Err(err("Geometry does not have an M ordinate".into()));
    }
    if (o1 == 2 || o2 == 2) && !h.z() {
        return Err(err("Geometry does not have a Z ordinate".into()));
    }
    if o1 == o2 {
        return ret_varlena(fcinfo, &b);
    }
    let mut g = gser::deserialize(&b).map_err(lwe)?;
    each_pa(&mut g, &mut |pa| {
        // Posición dentro del punto almacenado (M va tras Z si la hay).
        let slot = |o: usize| if o == 3 { pa.ndims() - 1 } else { o };
        let (a, b, n) = (slot(o1), slot(o2), pa.ndims());
        for p in pa.pts.chunks_mut(n) {
            p.swap(a, b);
        }
    });
    let mut out = gser::serialize_ex(&g, h.has_bbox()).map_err(lwe)?;
    // C solo refresca la caja si se toca X o Y: si no, conserva la de entrada.
    if o1 >= 2 && o2 >= 2 && h.has_bbox() {
        let start = 4 + if h.has_extended() { 8 } else { 0 };
        let end = h.geometry_offset();
        let oh = gser::header(&out).map_err(lwe)?;
        if oh.has_bbox() && oh.geometry_offset() == end {
            out[start..end].copy_from_slice(&b[start..end]);
        }
    }
    ret_varlena(fcinfo, &out)
}
gfn!(fc_swap_ordinates, swap_ordinates);

fn longitude_shift(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let mut g = crate::arg_geom(fcinfo, 0)?;
    shift(&mut g)?;
    crate::ret_geom(fcinfo, &g)
}
gfn!(fc_longitude_shift, longitude_shift);

/// `lwgeom_longitude_shift`: no admite curvas.
fn shift(g: &mut Geom) -> PgResult<()> {
    match g.typ {
        POINTTYPE | LINETYPE | POLYGONTYPE | TRIANGLETYPE => {
            each_pa(g, &mut |pa| {
                let n = pa.ndims();
                for p in pa.pts.chunks_mut(n) {
                    if p[0] < 0.0 {
                        p[0] += 360.0;
                    } else if p[0] > 180.0 {
                        p[0] -= 360.0;
                    }
                }
            });
            Ok(())
        }
        MULTIPOINTTYPE | MULTILINETYPE | MULTIPOLYGONTYPE | POLYHEDRALSURFACETYPE | TINTYPE | COLLECTIONTYPE => {
            if let Body::Coll(c) = &mut g.body {
                for s in c {
                    shift(s)?;
                }
            }
            Ok(())
        }
        t => Err(err(format!("lwgeom_longitude_shift: unsupported geom type: {}", lwtype_name(t)))),
    }
}

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "LWGEOM_affine" => fc_affine,
        "ST_Scale" => fc_scale,
        "ST_SwapOrdinates" => fc_swap_ordinates,
        "LWGEOM_longitude_shift" => fc_longitude_shift,
        _ => return None,
    })
}
