//! Edición de puntos y anillos, orientación, curvas, resumen y segmentación
//! (port de lwgeom_functions_basic.c, lwgeom_ogc.c, lwgeom_sqlmm.c y las
//! rutinas de liblwgeom que usan).

use datum::Datum;
use types_error::{PgError, PgResult};
use types_fmgr::{FunctionCallInfoBaseData as Fcinfo, PGFunction};

use super::affine::{arg_full, each_pa, ret_modified};
use crate::acc::{pa_point4, pa_reverse, reverse_in_place};
use crate::fcutil::gfn;
use crate::lw::*;
use crate::{arg_bytes, arg_geom, gser, lwe, ret_geom, ret_null, ret_varlena};

fn err(msg: impl Into<String>) -> Box<PgError> {
    Box::new(PgError::error(msg.into()))
}

fn check_interrupts() -> PgResult<()> {
    postgres_seams::check_for_interrupts::call()
}

/// Copia la caja flotante de `src` a `dst` si ambos la tienen (C conserva la
/// caja de entrada sin recalcularla).
pub(super) fn keep_box(dst: &mut [u8], src: &[u8]) -> PgResult<()> {
    let hs = gser::header(src).map_err(lwe)?;
    let hd = gser::header(dst).map_err(lwe)?;
    if !hs.has_bbox() || !hd.has_bbox() {
        return Ok(());
    }
    let (s, d) = (4 + if hs.has_extended() { 8 } else { 0 }, 4 + if hd.has_extended() { 8 } else { 0 });
    let n = hs.geometry_offset() - s;
    if hd.geometry_offset() - d == n {
        dst[d..d + n].copy_from_slice(&src[s..s + n]);
    }
    Ok(())
}

/// Serializa conservando la caja de la entrada `src` (si la traía).
fn ret_keep(fcinfo: &Fcinfo, g: &Geom, src: &[u8]) -> PgResult<Datum> {
    let had = gser::header(src).map_err(lwe)?.has_bbox();
    let mut out = gser::serialize_ex(g, had).map_err(lwe)?;
    keep_box(&mut out, src)?;
    ret_varlena(fcinfo, &out)
}

fn type_of(b: &[u8]) -> PgResult<u8> {
    Ok(gser::get_type(b).map_err(lwe)? as u8)
}

fn line_pa(g: &mut Geom) -> Option<&mut PtArray> {
    match (&mut g.body, g.typ) {
        (Body::Pts(p), LINETYPE) => Some(p),
        _ => None,
    }
}

/// POINT4D del primer punto de un punto no vacío.
fn point4(g: &Geom) -> PgResult<[f64; 4]> {
    match &g.body {
        Body::Pts(p) if p.npoints() > 0 => Ok(pa_point4(p, 0)),
        _ => Err(err("lwgeom_api.c [138] called with n=0 and npoints=0")),
    }
}

/// Escribe un POINT4D en el punto `i` (`ptarray_set_point4d`).
fn to_slot(pa: &PtArray, p: &[f64; 4]) -> Vec<f64> {
    let mut v = vec![p[0], p[1]];
    if pa.z {
        v.push(p[2]);
    }
    if pa.m {
        v.push(p[3]);
    }
    v
}

fn add_point(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b1 = arg_bytes(fcinfo, 0)?;
    let b2 = arg_bytes(fcinfo, 1)?;
    if type_of(&b1)? != LINETYPE {
        return Err(err("First argument must be a LINESTRING"));
    }
    if type_of(&b2)? != POINTTYPE {
        return Err(err("Second argument must be a POINT"));
    }
    if gser::is_empty(&b2).map_err(lwe)? {
        return ret_varlena(fcinfo, &b1);
    }
    let had = gser::header(&b1).map_err(lwe)?.has_bbox();
    let mut g = gser::deserialize(&b1).map_err(lwe)?;
    let np = match line_pa(&mut g) {
        Some(p) => p.npoints() as i32,
        None => 0,
    };
    let mut at = np;
    if fcinfo.nargs > 2 {
        let w = fcinfo.arg_i32(2);
        if w != -1 {
            if w < 0 || w > np {
                return Err(err("LWGEOM_addpoint: Invalid offset"));
            }
            at = w;
        }
    }
    let p = point4(&gser::deserialize(&b2).map_err(lwe)?)?;
    if let Some(pa) = line_pa(&mut g) {
        let v = to_slot(pa, &p);
        let pos = at as usize * pa.ndims();
        pa.pts.splice(pos..pos, v);
    }
    ret_modified(fcinfo, &g, had)
}
gfn!(fc_add_point, add_point);

fn remove_point(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let which = fcinfo.arg_i32(1);
    if type_of(&b)? != LINETYPE {
        return Err(err("First argument must be a LINESTRING"));
    }
    let mut g = gser::deserialize(&b).map_err(lwe)?;
    if let Some(pa) = line_pa(&mut g) {
        let np = pa.npoints() as u32;
        let last = np.wrapping_sub(1);
        if which < 0 || which as u32 > last {
            return Err(err(format!("Point index out of range (0..{last})")));
        }
        if np < 3 {
            return Err(err("Can't remove points from a single segment line"));
        }
        let n = pa.ndims();
        let pos = which as usize * n;
        pa.pts.drain(pos..pos + n);
    }
    // lwline_removepoint: lwgeom_add_bbox al resultado.
    ret_modified(fcinfo, &g, true)
}
gfn!(fc_remove_point, remove_point);

fn set_point(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let which = fcinfo.arg_i32(1) as i64;
    let pt = arg_geom(fcinfo, 2)?;
    if pt.typ != POINTTYPE {
        return Err(err("Third argument must be a POINT"));
    }
    let new = point4(&pt)?;
    let (_, had, mut g) = arg_full(fcinfo, 0)?;
    let Some(pa) = line_pa(&mut g) else {
        return Err(err("First argument must be a LINESTRING"));
    };
    let np = pa.npoints() as u32;
    if np < 1 {
        return Err(err("Line has no points"));
    }
    let which = if which < 0 { which + np as i64 } else { which };
    if which as u32 > np - 1 {
        return Err(err(format!("abs(Point index) out of range (-)(0..{})", np - 1)));
    }
    let v = to_slot(pa, &new);
    let n = pa.ndims();
    let pos = which as u32 as usize * n;
    pa.pts[pos..pos + n].copy_from_slice(&v);
    ret_modified(fcinfo, &g, had)
}
gfn!(fc_set_point, set_point);

fn makepoint3dm(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let pts = vec![fcinfo.arg_f64(0), fcinfo.arg_f64(1), fcinfo.arg_f64(2)];
    let g = Geom {
        typ: POINTTYPE,
        srid: SRID_UNKNOWN,
        z: false,
        m: true,
        body: Body::Pts(PtArray { z: false, m: true, pts }),
    };
    ret_geom(fcinfo, &g)
}
gfn!(fc_makepoint3dm, makepoint3dm);

// ---------------------------------------------------------------------------
// Orientación
// ---------------------------------------------------------------------------

/// `ptarray_signed_area`.
pub(super) fn signed_area(pa: &PtArray) -> f64 {
    let np = pa.npoints();
    if np < 3 {
        return 0.0;
    }
    let mut sum = 0.0;
    let x0 = pa.point(0)[0];
    for i in 2..np {
        let x = pa.point(i - 1)[0] - x0;
        sum += x * (pa.point(i - 2)[1] - pa.point(i)[1]);
    }
    sum / 2.0
}

fn isccw(pa: &PtArray) -> bool {
    // Como C: `if (area > 0) falso; si no verdadero`.
    !(signed_area(pa) > 0.0)
}

/// `lwgeom_force_clockwise`.
fn force_clockwise(g: &mut Geom) {
    let typ = g.typ;
    match &mut g.body {
        Body::Rings(r) => {
            if r.is_empty() || r[0].npoints() < 1 {
                return;
            }
            for (i, ring) in r.iter_mut().enumerate() {
                if isccw(ring) == (i == 0) {
                    pa_reverse(ring);
                }
            }
        }
        Body::Pts(p) if typ == TRIANGLETYPE => {
            if isccw(p) {
                pa_reverse(p);
            }
        }
        Body::Coll(c) if typ == MULTIPOLYGONTYPE || typ == COLLECTIONTYPE => c.iter_mut().for_each(force_clockwise),
        _ => {}
    }
}

/// `lwgeom_is_clockwise`.
fn is_clockwise(g: &Geom) -> bool {
    match &g.body {
        Body::Rings(r) => {
            if r.is_empty() || r[0].npoints() < 1 {
                return true;
            }
            r.iter().enumerate().all(|(i, ring)| isccw(ring) != (i == 0))
        }
        Body::Pts(p) if g.typ == TRIANGLETYPE => !isccw(p),
        Body::Coll(c) if g.typ == MULTIPOLYGONTYPE || g.typ == COLLECTIONTYPE => c.iter().all(is_clockwise),
        _ => true,
    }
}

fn force_clockwise_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let mut g = gser::deserialize(&b).map_err(lwe)?;
    force_clockwise(&mut g);
    ret_keep(fcinfo, &g, &b)
}
gfn!(fc_force_clockwise, force_clockwise_fc);

fn is_polygon_cw(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(Datum::from_bool(is_clockwise(&arg_geom(fcinfo, 0)?)))
}
gfn!(fc_is_polygon_cw, is_polygon_cw);

fn is_polygon_ccw(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let mut g = arg_geom(fcinfo, 0)?;
    reverse_in_place(&mut g);
    Ok(Datum::from_bool(is_clockwise(&g)))
}
gfn!(fc_is_polygon_ccw, is_polygon_ccw);

// ---------------------------------------------------------------------------
// Tipos: SFS, curvas
// ---------------------------------------------------------------------------

/// `lwpoly_from_lwlines` de un triángulo.
fn triangle_to_polygon(g: &Geom) -> PgResult<Geom> {
    let Body::Pts(pa) = &g.body else {
        return Err(err("lwpoly_from_lwlines: shell must have at least 4 points"));
    };
    let np = pa.npoints();
    if np < 4 {
        return Err(err("lwpoly_from_lwlines: shell must have at least 4 points"));
    }
    let (a, b) = (pa.point(0), pa.point(np - 1));
    if a[0].to_bits() != b[0].to_bits() || a[1].to_bits() != b[1].to_bits() {
        return Err(err("lwpoly_from_lwlines: shell must be closed"));
    }
    Ok(Geom { typ: POLYGONTYPE, srid: g.srid, z: g.z, m: g.m, body: Body::Rings(vec![pa.clone()]) })
}

fn force_sfs(mut g: Geom, v120: bool) -> PgResult<Geom> {
    match g.typ {
        CIRCSTRINGTYPE | COMPOUNDTYPE | CURVEPOLYTYPE | MULTICURVETYPE | MULTISURFACETYPE => {
            return crate::curves::stroke(&g, 32).map_err(lwe);
        }
        COLLECTIONTYPE => {}
        TRIANGLETYPE if !v120 => return triangle_to_polygon(&g),
        TINTYPE if !v120 => {
            if let Body::Coll(c) = &mut g.body {
                for s in c.iter_mut() {
                    *s = triangle_to_polygon(s)?;
                }
            }
            g.typ = COLLECTIONTYPE;
            return Ok(g);
        }
        POLYHEDRALSURFACETYPE if !v120 => {
            g.typ = COLLECTIONTYPE;
            return Ok(g);
        }
        _ => return Ok(g),
    }
    if let Body::Coll(c) = &mut g.body {
        let parts = std::mem::take(c);
        for s in parts {
            c.push(force_sfs(s, v120)?);
        }
    }
    Ok(g)
}

fn force_sfs_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let v120 = fcinfo.nargs > 1 && !fcinfo.argisnull(1) && arg_bytes(fcinfo, 1)?.starts_with(b"1.2");
    let (_, had, g) = arg_full(fcinfo, 0)?;
    // La geometría linealizada es nueva: su caja se recalcula.
    let keep = had && !(g.typ == TRIANGLETYPE && !v120) && !crate::curves::type_arc(g.typ);
    let out = force_sfs(g, v120)?;
    ret_modified(fcinfo, &out, keep)
}
gfn!(fc_force_sfs, force_sfs_fc);

fn wrap_line(srid: i32, pa: &PtArray) -> Geom {
    Geom { typ: LINETYPE, srid, z: pa.z, m: pa.m, body: Body::Pts(pa.clone()) }
}

fn force_curve_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let (_, had, g) = arg_full(fcinfo, 0)?;
    let (srid, z, m) = (g.srid, g.z, g.m);
    let coll = |typ, parts| Geom { typ, srid, z, m, body: Body::Coll(parts) };
    let (out, had) = match (&g.body, g.typ) {
        (Body::Pts(pa), LINETYPE) => {
            let parts = if pa.npoints() == 0 { vec![] } else { vec![wrap_line(srid, pa)] };
            (coll(COMPOUNDTYPE, parts), false)
        }
        (Body::Rings(r), POLYGONTYPE) => {
            (coll(CURVEPOLYTYPE, r.iter().map(|pa| wrap_line(srid, pa)).collect()), had)
        }
        (Body::Coll(c), MULTILINETYPE) => (coll(MULTICURVETYPE, c.clone()), had),
        (Body::Coll(c), MULTIPOLYGONTYPE) => (coll(MULTISURFACETYPE, c.clone()), had),
        _ => (g.clone(), had),
    };
    ret_modified(fcinfo, &out, had)
}
gfn!(fc_force_curve, force_curve_fc);

fn has_arc(g: &Geom) -> bool {
    match g.typ {
        CIRCSTRINGTYPE => true,
        _ => match &g.body {
            Body::Coll(c) => c.iter().any(has_arc),
            _ => false,
        },
    }
}

fn has_arc_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    Ok(Datum::from_bool(has_arc(&arg_geom(fcinfo, 0)?)))
}
gfn!(fc_has_arc, has_arc_fc);

fn num_curves(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    match &g.body {
        Body::Coll(c) if g.typ == COMPOUNDTYPE => Ok(Datum::from_i32(c.len() as i32)),
        _ => Ok(ret_null(fcinfo)),
    }
}
gfn!(fc_num_curves, num_curves);

fn curve_n(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let index = fcinfo.arg_i32(1);
    let g = arg_geom(fcinfo, 0)?;
    match &g.body {
        Body::Coll(c) if g.typ == COMPOUNDTYPE && index >= 1 && index as usize <= c.len() => {
            let mut sub = c[index as usize - 1].clone();
            sub.srid = g.srid;
            ret_geom(fcinfo, &sub)
        }
        _ => Ok(ret_null(fcinfo)),
    }
}
gfn!(fc_curve_n, curve_n);

// ---------------------------------------------------------------------------
// ST_Summary
// ---------------------------------------------------------------------------

struct Flags {
    bbox: bool,
    geodetic: bool,
    srid: bool,
}

/// `lwgeom_summary`: los hijos heredan SRID y geodésica, nunca la caja.
fn summary(g: &Geom, offset: usize, f: &Flags, out: &mut String) {
    let mut zm = String::new();
    for (on, c) in [(g.z, 'Z'), (g.m, 'M'), (f.bbox, 'B'), (f.geodetic, 'G'), (f.srid, 'S')] {
        if on {
            zm.push(c);
        }
    }
    let pad = " ".repeat(offset);
    let name = lwtype_name(g.typ);
    let plural = |n: usize| match n {
        0 => "s",
        1 => ":\n",
        _ => "s:\n",
    };
    match &g.body {
        _ if g.typ == POINTTYPE => out.push_str(&format!("{pad}{name}[{zm}]")),
        Body::Pts(p) => out.push_str(&format!("{pad}{name}[{zm}] with {} points", p.npoints())),
        Body::Rings(r) => {
            out.push_str(&format!("{pad}{name}[{zm}] with {} ring{}", r.len(), plural(r.len())));
            for (i, ring) in r.iter().enumerate() {
                if i > 0 {
                    out.push('\n');
                }
                out.push_str(&format!("   ring {i} has {} points", ring.npoints()));
            }
        }
        Body::Coll(_) if g.typ == POLYHEDRALSURFACETYPE => {
            out.push_str(&format!("Object is of unknown type: {}", g.typ));
        }
        Body::Coll(c) => {
            out.push_str(&format!("{pad}{name}[{zm}] with {} element{}", c.len(), plural(c.len())));
            let child = Flags { bbox: false, ..*f };
            for (i, s) in c.iter().enumerate() {
                if i > 0 {
                    out.push('\n');
                }
                summary(s, offset + 2, &child, out);
            }
        }
    }
}

fn summary_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let h = gser::header(&b).map_err(lwe)?;
    let g = gser::deserialize(&b).map_err(lwe)?;
    let f = Flags { bbox: h.has_bbox(), geodetic: h.is_geodetic(), srid: g.srid != SRID_UNKNOWN };
    let mut s = String::new();
    summary(&g, 0, &f, &mut s);
    ret_varlena(fcinfo, s.as_bytes())
}
gfn!(fc_summary, summary_fc);

// ---------------------------------------------------------------------------
// Puntos, cuantización, rotación de anillos, segmentación
// ---------------------------------------------------------------------------

fn collect_points(g: &Geom, out: &mut Vec<Geom>) {
    match &g.body {
        Body::Pts(p) => push_points(g, p, out),
        Body::Rings(r) => r.iter().for_each(|p| push_points(g, p, out)),
        Body::Coll(c) => c.iter().for_each(|s| collect_points(s, out)),
    }
}

fn push_points(g: &Geom, p: &PtArray, out: &mut Vec<Geom>) {
    for i in 0..p.npoints() {
        out.push(Geom {
            typ: POINTTYPE,
            srid: SRID_UNKNOWN,
            z: g.z,
            m: g.m,
            body: Body::Pts(PtArray { z: p.z, m: p.m, pts: p.point(i).to_vec() }),
        });
    }
}

fn points_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    let mut pts = Vec::new();
    collect_points(&g, &mut pts);
    let out = Geom { typ: MULTIPOINTTYPE, srid: g.srid, z: g.z, m: g.m, body: Body::Coll(pts) };
    ret_geom(fcinfo, &out)
}
gfn!(fc_points, points_fc);

/// `trim_preserve_decimal_digits`.
fn trim_digits(d: f64, digits: i32) -> f64 {
    let bits = d.to_bits();
    let exponent = ((bits >> 52) & 2047) as i32 - 1023;
    let mut needed = 1 + exponent + (digits.wrapping_mul(851).wrapping_add(255)) / 256;
    if digits < 0 {
        needed -= 1;
    }
    if needed >= 52 {
        return d;
    }
    let needed = needed.max(1);
    f64::from_bits(bits & (u64::MAX << (52 - needed)))
}

fn quantize(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    if fcinfo.argisnull(0) {
        return Ok(ret_null(fcinfo));
    }
    if fcinfo.argisnull(1) {
        return Err(err("Must specify precision"));
    }
    let px = fcinfo.arg_i32(1);
    let pick = |i: usize| if fcinfo.argisnull(i) { px } else { fcinfo.arg_i32(i) };
    let (py, pz, pm) = (pick(2), pick(3), pick(4));
    let b = arg_bytes(fcinfo, 0)?;
    let mut g = gser::deserialize(&b).map_err(lwe)?;
    each_pa(&mut g, &mut |pa| {
        let (z, m, n) = (pa.z, pa.m, pa.ndims());
        for p in pa.pts.chunks_mut(n) {
            p[0] = trim_digits(p[0], px);
            p[1] = trim_digits(p[1], py);
            if z {
                p[2] = trim_digits(p[2], pz);
            }
            if m {
                p[n - 1] = trim_digits(p[n - 1], pm);
            }
        }
    });
    ret_keep(fcinfo, &g, &b)
}
gfn!(fc_quantize, quantize);

fn scroll(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let mut g = gser::deserialize(&b).map_err(lwe)?;
    if g.typ != LINETYPE {
        return Err(err("First argument must be a line"));
    }
    let pt = arg_geom(fcinfo, 1)?;
    if pt.typ != POINTTYPE {
        return Err(err("Second argument must be a point"));
    }
    if pt.is_empty() {
        return Err(err("Second argument must be a non-empty point"));
    }
    let p = point4(&pt)?;
    if let Some(pa) = line_pa(&mut g) {
        let (np, n) = (pa.npoints(), pa.ndims());
        let same2d = |a: &[f64], b: &[f64]| a[0].to_bits() == b[0].to_bits() && a[1].to_bits() == b[1].to_bits();
        // `ptarray_is_closed_2d`: un punto es cerrado; vacío no.
        if np == 0 || (np > 1 && !same2d(pa.point(0), pa.point(np - 1))) {
            return Err(err("ptarray_scroll_in_place: input POINTARRAY is not closed"));
        }
        // C compara con memcmp el POINT4D (x,y,z,m) recortado al tamaño del punto.
        let found = (0..np).find(|&i| pa.point(i).iter().zip(p.iter()).all(|(a, b)| a.to_bits() == b.to_bits()));
        let Some(it) = found else {
            return Err(err("ptarray_scroll_in_place: input POINTARRAY does not contain the given point"));
        };
        if it != 0 {
            let mut v = pa.pts[it * n..].to_vec();
            v.extend_from_slice(&pa.pts[n..(it + 1) * n]);
            pa.pts = v;
        }
    }
    ret_keep(fcinfo, &g, &b)
}
gfn!(fc_scroll, scroll);

/// `ptarray_segmentize2d`. `None`: demasiados segmentos (aviso y NULL).
fn segmentize_pa(pa: &PtArray, dist: f64) -> PgResult<Option<PtArray>> {
    let np = pa.npoints();
    let n = pa.ndims();
    // `getPoint4d_p(ipa, 0)` sobre un anillo o línea vacíos.
    if np == 0 {
        return Err(err("lwgeom_api.c [138] called with n=0 and npoints=0"));
    }
    let mut out = PtArray::new(pa.z, pa.m);
    let same = |a: &[f64], b: &[f64]| a.iter().zip(b).all(|(x, y)| x == y);
    let append = |out: &mut PtArray, p: &[f64], repeated: bool| {
        let len = out.pts.len();
        if repeated || len == 0 || !same(&out.pts[len - n..], p) {
            out.pts.extend_from_slice(p);
        }
    };
    append(&mut out, pa.point(0), false);
    let mut buf = vec![0.0; n];
    for i in 1..np {
        let (p1, p2) = (pa.point(i - 1), pa.point(i));
        let segments = ((p2[0] - p1[0]).hypot(p2[1] - p1[1]) / dist).ceil();
        if segments >= i32::MAX as f64 {
            // `%e` de C (mantisa con seis decimales y exponente de dos cifras).
            let e = format!("{segments:.6e}");
            let (m, x) = e.split_once('e').unwrap_or((&e, "0"));
            let x: i32 = x.parse().unwrap_or(0);
            push_notice(format!("ptarray.c:457 - ptarray_segmentize2d: Too many segments required ({m}e{x:+03})"));
            return Ok(None);
        }
        let nseg = segments as u32;
        for j in 1..nseg {
            for k in 0..n {
                buf[k] = p1[k] + (p2[k] - p1[k]) * j as f64 / nseg as f64;
            }
            append(&mut out, &buf, false);
            if j % 1024 == 0 {
                check_interrupts()?;
                // Como C, un resultado mayor que el límite de palloc es un error.
                if out.pts.len() > (1 << 30) / 8 {
                    return Err(Box::new(
                        PgError::error("invalid memory alloc request size")
                            .with_sqlstate(types_error::ERRCODE_INTERNAL_ERROR),
                    ));
                }
            }
        }
        append(&mut out, p2, np == 2);
        check_interrupts()?;
    }
    Ok(Some(out))
}

fn segmentize(g: &Geom, dist: f64) -> PgResult<Option<Geom>> {
    let mut out = g.clone();
    match (&mut out.body, g.typ) {
        (Body::Pts(p), LINETYPE) => match segmentize_pa(p, dist)? {
            Some(q) => *p = q,
            None => return Ok(None),
        },
        (Body::Rings(r), _) if r.is_empty() => return Err(err("lwpoly_construct: need at least 1 ring")),
        (Body::Rings(r), POLYGONTYPE) => {
            for p in r {
                match segmentize_pa(p, dist)? {
                    Some(q) => *p = q,
                    None => return Ok(None),
                }
            }
        }
        (Body::Coll(c), MULTILINETYPE | MULTIPOLYGONTYPE | COLLECTIONTYPE) => {
            for s in c {
                match segmentize(s, dist)? {
                    Some(q) => *s = q,
                    None => return Ok(None),
                }
            }
        }
        _ => {}
    }
    Ok(Some(out))
}

fn segmentize_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let dist = fcinfo.arg_f64(1);
    if matches!(type_of(&b)?, POINTTYPE | MULTIPOINTTYPE | TRIANGLETYPE | TINTYPE | POLYHEDRALSURFACETYPE) {
        return ret_varlena(fcinfo, &b);
    }
    if dist <= 0.0 {
        return Err(err(format!(
            "ST_Segmentize: invalid max_distance {} (must be >= 0)",
            crate::geography::ops::fmt_g(dist)
        )));
    }
    let g = gser::deserialize(&b).map_err(lwe)?;
    if g.is_empty() {
        return ret_varlena(fcinfo, &b);
    }
    match segmentize(&g, dist)? {
        Some(out) => ret_keep(fcinfo, &out, &b),
        None => Ok(ret_null(fcinfo)),
    }
}
gfn!(fc_segmentize, segmentize_fc);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "LWGEOM_addpoint" => fc_add_point,
        "LWGEOM_removepoint" => fc_remove_point,
        "LWGEOM_setpoint_linestring" => fc_set_point,
        "LWGEOM_makepoint3dm" => fc_makepoint3dm,
        "LWGEOM_force_clockwise_poly" => fc_force_clockwise,
        "ST_IsPolygonCW" => fc_is_polygon_cw,
        "ST_IsPolygonCCW" => fc_is_polygon_ccw,
        "LWGEOM_force_sfs" => fc_force_sfs,
        "LWGEOM_force_curve" => fc_force_curve,
        "LWGEOM_has_arc" => fc_has_arc,
        "ST_NumCurves" => fc_num_curves,
        "ST_CurveN" => fc_curve_n,
        "LWGEOM_summary" => fc_summary,
        "ST_Points" => fc_points,
        "ST_QuantizeCoordinates" => fc_quantize,
        "ST_Scroll" => fc_scroll,
        "LWGEOM_segmentize2d" => fc_segmentize,
        _ => return None,
    })
}
