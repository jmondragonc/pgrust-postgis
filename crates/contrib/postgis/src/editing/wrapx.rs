//! `ST_WrapX` (lwgeom_wrapx.c) con el corte de líneas y polígonos por una
//! línea (`lwgeom_geos_split.c`).

use std::ffi::{c_char, c_int};

use datum::Datum;
use types_error::PgResult;
use types_fmgr::{FunctionCallInfoBaseData as Fcinfo, PGFunction};

use super::affine::{arg_full, ret_modified, Affine};
use crate::acc::c_multitype;
use crate::fcutil::gfn;
use crate::geos::{self, ffi, G};
use crate::lw::*;
use crate::lwe;

extern "C" {
    fn GEOSPolygonize_r(h: ffi::Handle, geoms: *const *const ffi::Geometry, n: std::ffi::c_uint) -> *mut ffi::Geometry;
}

fn geos_err<T>(label: &str) -> LwResult<T> {
    lwerr(format!("{label}: {}", geos::errmsg()))
}

fn to_geos(g: &Geom) -> LwResult<G> {
    match geos::lwgeom_to_geos(g, false)? {
        Some(x) => Ok(x),
        None => geos_err("LWGEOM2GEOS"),
    }
}

fn owned(p: *mut ffi::Geometry, label: &str) -> LwResult<G> {
    match G::from_raw(p) {
        Some(x) => Ok(x),
        None => geos_err(label),
    }
}

/// `lwline_split_by_line`.
fn split_line(line: &Geom, blade: &Geom) -> LwResult<Vec<Geom>> {
    let h = geos::handle();
    let g1 = to_geos(line)?;
    let g2 = to_geos(blade)?;
    let pat: &[u8] = b"1********\0";
    // SAFETY: geometrías válidas del contexto del hilo.
    let r: c_char = unsafe { ffi::GEOSRelatePattern_r(h, g1.ptr(), g2.ptr(), pat.as_ptr() as *const c_char) };
    if r == 2 {
        return geos_err("GEOSRelatePattern");
    }
    if r != 0 {
        return lwerr("Splitter line has linear intersection with input");
    }
    // SAFETY: ídem.
    let diff = owned(unsafe { ffi::GEOSDifference_r(h, g1.ptr(), g2.ptr()) }, "GEOSDifference")?;
    let out = geos::geos_to_lwgeom(diff.ptr(), line.z)?;
    Ok(match out.body {
        Body::Coll(c) => c,
        _ => vec![out],
    })
}

/// `lwpoly_split_by_line`.
fn split_poly(poly: &Geom, blade: &Geom) -> LwResult<Vec<Geom>> {
    let h = geos::handle();
    let g1 = to_geos(poly)?;
    // SAFETY: geometrías válidas del contexto del hilo.
    let bounds = owned(unsafe { ffi::GEOSBoundary_r(h, g1.ptr()) }, "GEOSBoundary")?;
    let g2 = to_geos(blade)?;
    // SAFETY: ídem.
    let noded = owned(unsafe { ffi::GEOSUnion_r(h, bounds.ptr(), g2.ptr()) }, "GEOSUnion")?;
    let parts = [noded.ptr()];
    // SAFETY: arreglo de una geometría válida.
    let polys = owned(unsafe { GEOSPolygonize_r(h, parts.as_ptr(), 1) }, "GEOSPolygonize")?;
    // SAFETY: colección válida.
    let n: c_int = unsafe { ffi::GEOSGetNumGeometries_r(h, polys.ptr()) };
    let mut out = Vec::new();
    for i in 0..n {
        // SAFETY: índice dentro de rango; la parte pertenece a `polys`.
        let p = unsafe { ffi::GEOSGetGeometryN_r(h, polys.ptr(), i) };
        // SAFETY: ídem.
        let pos = owned(unsafe { ffi::GEOSPointOnSurface_r(h, p) }, "GEOSPointOnSurface")?;
        // SAFETY: ídem.
        let c = unsafe { ffi::GEOSContains_r(h, g1.ptr(), pos.ptr()) };
        if c == 2 {
            return geos_err("GEOSContains");
        }
        if c != 0 {
            out.push(geos::geos_to_lwgeom(p, poly.z)?);
        }
    }
    Ok(out)
}

/// `lwcollection_wrapx`.
fn wrap_collection(typ: u8, srid: i32, parts: &[Geom], cutx: f64, amount: f64) -> LwResult<Geom> {
    let mut outtype = typ;
    let mut out = Vec::with_capacity(parts.len());
    for p in parts {
        let w = wrap(p, None, cutx, amount)?;
        if outtype != COLLECTIONTYPE && c_multitype(w.typ) != outtype {
            outtype = COLLECTIONTYPE;
        }
        out.push(w);
    }
    let (z, m) = out.first().map(|g| (g.z, g.m)).unwrap_or((false, false));
    let zm = |z: bool, m: bool| 2 * z as u8 + m as u8;
    if let Some(g) = out.iter().find(|g| g.z != z || g.m != m) {
        return lwerr(format!("lwcollection_construct: mixed dimension geometries: {}/{}", zm(z, m), zm(g.z, g.m)));
    }
    Ok(Geom { typ: outtype, srid, z, m, body: Body::Coll(out) })
}

/// Parte de la línea y polígono. `stored` es la caja que traía la entrada.
fn split_wrap(g: &Geom, stored: Option<(f64, f64, f64, f64)>, cutx: f64, amount: f64) -> LwResult<Geom> {
    let Some((xmin, xmax, ymin, ymax)) = stored.or_else(|| calc_gbox(g).map(|b| (b.xmin, b.xmax, b.ymin, b.ymax)))
    else {
        return Ok(g.clone());
    };
    if (amount < 0.0 && xmin >= cutx) || (amount > 0.0 && xmax <= cutx) {
        let mut out = g.clone();
        Affine::translation(amount, 0.0, 0.0).transform(&mut out);
        return Ok(out);
    }
    if (amount < 0.0 && xmax <= cutx) || (amount > 0.0 && xmin >= cutx) {
        return Ok(g.clone());
    }
    let blade = Geom {
        typ: LINETYPE,
        srid: g.srid,
        z: false,
        m: false,
        body: Body::Pts(PtArray { z: false, m: false, pts: vec![cutx, ymin - 1.0, cutx, ymax + 1.0] }),
    };
    let parts = if g.typ == LINETYPE { split_line(g, &blade)? } else { split_poly(g, &blade)? };
    let col = wrap_collection(COLLECTIONTYPE, g.srid, &parts, cutx, amount)?;
    crate::geos::ops::lw_unaryunion(&col, -1.0)
}

/// `lwgeom_wrapx`.
fn wrap(g: &Geom, stored: Option<(f64, f64, f64, f64)>, cutx: f64, amount: f64) -> LwResult<Geom> {
    if g.is_empty() || amount == 0.0 {
        return Ok(g.clone());
    }
    match g.typ {
        LINETYPE | POLYGONTYPE => split_wrap(g, stored, cutx, amount),
        POINTTYPE => {
            let mut out = g.clone();
            if let Body::Pts(pa) = &mut out.body {
                let x = pa.pts[0];
                if (amount < 0.0 && x > cutx) || (amount > 0.0 && x < cutx) {
                    pa.pts[0] += amount;
                }
            }
            Ok(out)
        }
        MULTIPOINTTYPE | MULTIPOLYGONTYPE | MULTILINETYPE | COLLECTIONTYPE => {
            let parts = match &g.body {
                Body::Coll(c) => c.as_slice(),
                _ => &[],
            };
            wrap_collection(g.typ, g.srid, parts, cutx, amount)
        }
        t => lwerr(format!("Wrapping of {} geometries is unsupported", lwtype_name(t))),
    }
}

fn wrapx(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let cutx = fcinfo.arg_f64(1);
    let amount = fcinfo.arg_f64(2);
    let (b, had, g) = arg_full(fcinfo, 0)?;
    let stored = crate::gser::read_float_box(&b)
        .map_err(lwe)?
        .map(|v| (v[0] as f64, v[1] as f64, v[2] as f64, v[3] as f64));
    // Línea o polígono sin cortar: C conserva (o calcula) la caja; el
    // resultado de unir las partes cortadas no la trae.
    let keeps_box = match g.typ {
        LINETYPE | POLYGONTYPE if !g.is_empty() && amount != 0.0 => {
            match stored.or_else(|| calc_gbox(&g).map(|b| (b.xmin, b.xmax, b.ymin, b.ymax))) {
                Some((xmin, xmax, _, _)) => {
                    let (lo, hi) = (xmin >= cutx, xmax <= cutx);
                    lo || hi
                }
                None => had,
            }
        }
        _ => had && (g.is_empty() || amount == 0.0),
    };
    let out = match wrap(&g, stored, cutx, amount) {
        Ok(o) => o,
        Err(e) => {
            postgres_seams::check_for_interrupts::call()?;
            return Err(lwe(e));
        }
    };
    ret_modified(fcinfo, &out, keeps_box)
}
gfn!(fc_wrapx, wrapx);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "ST_WrapX" => fc_wrapx,
        _ => return None,
    })
}
