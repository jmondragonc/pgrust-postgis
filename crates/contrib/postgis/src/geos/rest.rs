//! Operaciones GEOS restantes sobre una o dos geometrías
//! (`lwgeom_geos.c`, `lwgeom_geos_node.c`, `lwgeom_geos_split.c`,
//! `lwgeom_geos_clean.c`): líneas, áreas, cascos, triangulaciones, Voronoi,
//! distancias, holgura y validez detallada.

use datum::Datum;
use types_error::{PgError, PgResult};
use types_fmgr::{byref_result, FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};

use super::predicates::{handle_geos_error, postgis2geos};
use super::{errmsg, ffi, geos_to_lwgeom, gfn, handle, lwgeom_to_geos, take_interrupted, G};
use crate::boxes::Box2d;
use crate::lw::*;
use crate::{acc, arg_bytes, gser, lwe, ret_geom, ret_null, ret_varlena};

const AUTOFIX: bool = true;
const BOX2D_LEN: usize = 65;

pub(crate) fn pgerr<T>(msg: impl Into<String>) -> PgResult<T> {
    Err(Box::new(PgError::error(msg.into())))
}

/// `GEOS_FAIL()`: "<func>: GEOS Error: <msg>" (o la cancelación pendiente).
pub(crate) fn fail<T>(func: &str) -> PgResult<T> {
    check_interrupt()?;
    pgerr(format!("{}: GEOS Error: {}", func, errmsg()))
}

/// Error `<etiqueta>: <msg>` de una llamada GEOS.
fn fail_label<T>(label: &str) -> PgResult<T> {
    check_interrupt()?;
    pgerr(format!("{}: {}", label, errmsg()))
}

pub(crate) fn check_interrupt() -> PgResult<()> {
    if take_interrupted() {
        postgres_seams::check_for_interrupts::call()?;
    }
    Ok(())
}

/// `RESULT_SRID(...)`.
fn result_srid(func: &str, a: &Geom, b: &Geom) -> PgResult<i32> {
    if a.srid != b.srid {
        return pgerr(format!("{}: Operation on mixed SRID geometries ({} != {})", func, a.srid, b.srid));
    }
    Ok(a.srid)
}

/// `LWGEOM2GEOS(g, AUTOFIX)` con `GEOS_FAIL()`.
fn to_geos(g: &Geom, func: &str) -> PgResult<G> {
    match lwgeom_to_geos(g, AUTOFIX).map_err(lwe)? {
        Some(x) => Ok(x),
        None => fail(func),
    }
}

/// Toma posesión del resultado GEOS o falla con `func`.
fn owned(p: *mut ffi::Geometry, func: &str) -> PgResult<G> {
    match G::from_raw(p) {
        Some(g) => Ok(g),
        None => fail(func),
    }
}

fn from_geos(g: &G, is3d: bool) -> PgResult<Geom> {
    geos_to_lwgeom(g.ptr(), is3d).map_err(lwe)
}

/// Resultado GEOS -> Geom con el SRID dado.
fn finish(p: *mut ffi::Geometry, srid: i32, is3d: bool, func: &str) -> PgResult<Geom> {
    let g = owned(p, func)?;
    g.set_srid(srid);
    from_geos(&g, is3d)
}

fn load(fcinfo: &Fcinfo, i: usize) -> PgResult<(Vec<u8>, Geom)> {
    let b = arg_bytes(fcinfo, i)?;
    let g = gser::deserialize(&b).map_err(lwe)?;
    Ok((b, g))
}

fn arg_geom(fcinfo: &Fcinfo, i: usize) -> PgResult<Geom> {
    Ok(load(fcinfo, i)?.1)
}

// ---------------------------------------------------------------------------
// Normalize, ReducePrecision, LineMerge, BuildArea, Snap, SharedPaths
// ---------------------------------------------------------------------------

fn normalize_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    const FUNC: &str = "lwgeom_normalize";
    let g = arg_geom(fcinfo, 0)?;
    let g1 = to_geos(&g, FUNC)?;
    if unsafe { ffi::GEOSNormalize_r(handle(), g1.0) } == -1 {
        return fail(FUNC);
    }
    g1.set_srid(g.srid);
    let out = from_geos(&g1, g.z)?;
    ret_geom(fcinfo, &out)
}
gfn!(fc_normalize, normalize_fc);

fn reduceprecision_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    const FUNC: &str = "lwgeom_reduceprecision";
    let g = arg_geom(fcinfo, 0)?;
    let grid = fcinfo.arg_f64(1);
    if g.is_empty() {
        return ret_geom(fcinfo, &g);
    }
    let g1 = to_geos(&g, FUNC)?;
    let r = unsafe { ffi::GEOSGeom_setPrecision_r(handle(), g1.ptr(), grid, 0) };
    let out = finish(r, g.srid, g.z, FUNC)?;
    ret_geom(fcinfo, &out)
}
gfn!(fc_reduceprecision, reduceprecision_fc);

fn linemerge_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    const FUNC: &str = "lwgeom_linemerge_directed";
    let g = arg_geom(fcinfo, 0)?;
    let directed = fcinfo.nargs() > 1 && fcinfo.arg_bool(1);
    if g.is_empty() {
        return ret_geom(fcinfo, &g);
    }
    let g1 = to_geos(&g, FUNC)?;
    let h = handle();
    let r = unsafe {
        if directed {
            ffi::GEOSLineMergeDirected_r(h, g1.ptr())
        } else {
            ffi::GEOSLineMerge_r(h, g1.ptr())
        }
    };
    let out = finish(r, g.srid, g.z, FUNC)?;
    ret_geom(fcinfo, &out)
}
gfn!(fc_linemerge, linemerge_fc);

fn buildarea_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    const FUNC: &str = "lwgeom_buildarea";
    let g = arg_geom(fcinfo, 0)?;
    if g.is_empty() {
        return ret_geom(fcinfo, &Geom::empty(POLYGONTYPE, g.srid, g.z, false));
    }
    let g1 = to_geos(&g, FUNC)?;
    let g3 = owned(unsafe { ffi::GEOSBuildArea_r(handle(), g1.ptr()) }, FUNC)?;
    g3.set_srid(g.srid);
    if unsafe { ffi::GEOSGetNumGeometries_r(handle(), g3.ptr()) } == 0 {
        return Ok(ret_null(fcinfo));
    }
    let out = from_geos(&g3, g.z)?;
    ret_geom(fcinfo, &out)
}
gfn!(fc_buildarea, buildarea_fc);

fn pair_fc(
    fcinfo: &mut Fcinfo,
    func: &str,
    op: impl Fn(ffi::Handle, &G, &G) -> *mut ffi::Geometry,
) -> PgResult<Datum> {
    let a = arg_geom(fcinfo, 0)?;
    let b = arg_geom(fcinfo, 1)?;
    let srid = result_srid(func, &a, &b)?;
    let g1 = to_geos(&a, func)?;
    let g2 = to_geos(&b, func)?;
    let r = op(handle(), &g1, &g2);
    let out = finish(r, srid, a.z || b.z, func)?;
    ret_geom(fcinfo, &out)
}

fn snap_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let tol = fcinfo.arg_f64(2);
    // SAFETY: geometrías GEOS válidas.
    pair_fc(fcinfo, "lwgeom_snap", |h, a, b| unsafe { ffi::GEOSSnap_r(h, a.ptr(), b.ptr(), tol) })
}
gfn!(fc_snap, snap_fc);

fn sharedpaths_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: geometrías GEOS válidas.
    pair_fc(fcinfo, "lwgeom_sharedpaths", |h, a, b| unsafe { ffi::GEOSSharedPaths_r(h, a.ptr(), b.ptr()) })
}
gfn!(fc_sharedpaths, sharedpaths_fc);

// ---------------------------------------------------------------------------
// ClipByBox2D
// ---------------------------------------------------------------------------

fn clipbybox2d_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    // SAFETY: argumento box2d no nulo (STRICT), de BOX2D_LEN bytes.
    let bx = Box2d::from_bytes(unsafe { fcinfo.arg_fixed(1, BOX2D_LEN) });
    // Sin caja (vacía): se devuelve la entrada.
    let gb = match crate::gist::bbox::get_gbox(&b) {
        Some(g) => g,
        None => return ret_varlena(fcinfo, &b),
    };
    // Caja estrictamente dentro del recorte.
    if gb.xmin > bx.xmin && gb.ymin > bx.ymin && gb.xmax < bx.xmax && gb.ymax < bx.ymax {
        return ret_varlena(fcinfo, &b);
    }
    let g = gser::deserialize(&b).map_err(lwe)?;
    // `gbox_overlaps_2d`
    if gb.xmax < bx.xmin || gb.ymax < bx.ymin || gb.xmin > bx.xmax || gb.ymin > bx.ymax {
        // `lwgeom_construct_empty` no conoce TIN ni PolyhedralSurface.
        if matches!(g.typ, TINTYPE | POLYHEDRALSURFACETYPE) {
            return pgerr(format!("lwgeom_construct_empty: unsupported geometry type: {}", lwtype_name(g.typ)));
        }
        return ret_geom(fcinfo, &Geom::empty(g.typ, g.srid, false, false));
    }
    match clip_by_rect(&g, bx.xmin, bx.ymin, bx.xmax, bx.ymax)? {
        Some(out) => ret_geom(fcinfo, &out),
        None => Ok(ret_null(fcinfo)),
    }
}
gfn!(fc_clipbybox2d, clipbybox2d_fc);

/// `lwgeom_clip_by_rect`: los fallos de GEOS no son error (devuelve NULL).
fn clip_by_rect(g: &Geom, x1: f64, y1: f64, x2: f64, y2: f64) -> PgResult<Option<Geom>> {
    if g.is_empty() {
        return Ok(Some(g.clone()));
    }
    let g1 = match lwgeom_to_geos(g, AUTOFIX).map_err(lwe)? {
        Some(x) => x,
        None => return check_interrupt().map(|()| None),
    };
    let g3 = match G::from_raw(unsafe { ffi::GEOSClipByRect_r(handle(), g1.ptr(), x1, y1, x2, y2) }) {
        Some(x) => x,
        None => return check_interrupt().map(|()| None),
    };
    let mut out = from_geos(&g3, g.z)?;
    out.srid = g.srid;
    Ok(Some(out))
}

// ---------------------------------------------------------------------------
// OffsetCurve
// ---------------------------------------------------------------------------

pub(crate) struct OffsetParams {
    pub(crate) quadsegs: i32,
    pub(crate) join: i32,
    pub(crate) mitre: f64,
}

fn line_offsetcurve(g: &Geom, size: f64, p: &OffsetParams) -> PgResult<Option<Geom>> {
    const FUNC: &str = "lwline_offsetcurve";
    let g1 = to_geos(g, FUNC)?;
    let r = unsafe { ffi::GEOSOffsetCurve_r(handle(), g1.ptr(), size, p.quadsegs, p.join, p.mitre) };
    let g3 = match G::from_raw(r) {
        Some(x) => x,
        None => return check_interrupt().map(|()| None),
    };
    g3.set_srid(g.srid);
    Ok(Some(from_geos(&g3, g.z)?))
}

fn collection_offsetcurve(g: &Geom, size: f64, p: &OffsetParams) -> PgResult<Option<Geom>> {
    let mut result = Geom::empty(MULTILINETYPE, g.srid, g.z, false);
    for sub in acc::coll_children(g) {
        let tmp = match offsetcurve(sub, size, p)? {
            Some(t) => t,
            None => return Ok(None),
        };
        if !tmp.is_empty() {
            if acc::is_collection(&tmp) {
                if let (Body::Coll(r), Body::Coll(c)) = (&mut result.body, tmp.body) {
                    r.extend(c);
                }
            } else {
                result.add_geom(tmp).map_err(lwe)?;
            }
        }
    }
    if let Body::Coll(c) = &mut result.body {
        if c.len() == 1 {
            return Ok(c.pop());
        }
    }
    Ok(Some(result))
}

/// `lwgeom_offsetcurve`.
pub(crate) fn offsetcurve(g: &Geom, size: f64, p: &OffsetParams) -> PgResult<Option<Geom>> {
    if acc::dimension(g).map_err(lwe)? != 1 {
        return pgerr(format!("lwgeom_offsetcurve: input is not linear (type {})", lwtype_name(g.typ)));
    }
    let mut noded: Option<Geom> = None;
    loop {
        let cur = noded.as_ref().unwrap_or(g);
        let result = match cur.typ {
            LINETYPE => line_offsetcurve(cur, size, p)?,
            COLLECTIONTYPE | MULTILINETYPE => collection_offsetcurve(cur, size, p)?,
            t => return pgerr(format!("lwgeom_offsetcurve: unsupported geometry type: {}", lwtype_name(t))),
        };
        if result.is_some() {
            return Ok(result);
        }
        if noded.is_some() {
            return pgerr("lwgeom_offsetcurve: noded geometry cannot be offset");
        }
        noded = Some(node(g)?);
    }
}

fn strtok_spaces(s: &str) -> impl Iterator<Item = &str> {
    s.split(' ').filter(|t| !t.is_empty())
}

fn offsetcurve_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let size = fcinfo.arg_f64(1);
    let g = gser::deserialize(&b).map_err(lwe)?;
    // Distancia cero o entrada vacía: se devuelve la entrada.
    if size == 0.0 || g.is_empty() {
        return ret_varlena(fcinfo, &b);
    }
    let mut p = OffsetParams { quadsegs: 8, join: 1, mitre: 5.0 };
    if fcinfo.nargs() > 2 {
        let text = arg_bytes(fcinfo, 2)?;
        let text = String::from_utf8_lossy(&text).into_owned();
        for param in strtok_spaces(&text) {
            let (key, val) = match param.split_once('=') {
                Some(kv) => kv,
                None => return pgerr(format!("ST_OffsetCurve: Missing value for buffer parameter {}", param)),
            };
            match key {
                "join" => {
                    p.join = match val {
                        "round" => 1,
                        "mitre" | "miter" => 2,
                        "bevel" => 3,
                        _ => {
                            return pgerr(format!(
                                "Invalid buffer end cap style: {} (accept: 'round', 'mitre', 'miter' or 'bevel')",
                                val
                            ))
                        }
                    }
                }
                "mitre_limit" | "miter_limit" => p.mitre = super::ops::atof(val),
                "quad_segs" => p.quadsegs = super::ops::atoi(val),
                _ => {
                    return pgerr(format!(
                        "Invalid buffer parameter: {} (accept: 'join', 'mitre_limit', 'miter_limit and 'quad_segs')",
                        key
                    ))
                }
            }
        }
    }
    match offsetcurve(&g, size, &p)? {
        Some(out) => ret_geom(fcinfo, &out),
        None => pgerr("ST_OffsetCurve: lwgeom_offsetcurve returned NULL"),
    }
}
gfn!(fc_offsetcurve, offsetcurve_fc);

// ---------------------------------------------------------------------------
// Node
// ---------------------------------------------------------------------------

fn collect_endpoints(g: &Geom, out: &mut Vec<Geom>) -> PgResult<()> {
    match (g.typ, &g.body) {
        (MULTILINETYPE, Body::Coll(c)) => {
            for sub in c {
                collect_endpoints(sub, out)?;
            }
        }
        (LINETYPE, Body::Pts(pa)) => {
            if pa.npoints() > 0 {
                for i in [0, pa.npoints() - 1] {
                    out.push(acc::make_point(g.srid, pa.z, pa.m, &acc::pa_point4(pa, i)));
                }
            }
        }
        (t, _) => return pgerr(format!("lwgeom_collect_endpoints: invalid type {}", lwtype_name(t))),
    }
    Ok(())
}

fn unique_endpoints(g: &Geom) -> PgResult<Geom> {
    let mut pts = Vec::new();
    collect_endpoints(g, &mut pts)?;
    let mp = Geom { typ: MULTIPOINTTYPE, srid: g.srid, z: g.z, m: g.m, body: Body::Coll(pts) };
    let gall = match lwgeom_to_geos(&mp, true).map_err(lwe)? {
        Some(x) => x,
        None => return fail_label("LWGEOM2GEOS"),
    };
    let gu = match G::from_raw(unsafe { ffi::GEOSUnaryUnion_r(handle(), gall.ptr()) }) {
        Some(x) => x,
        None => return fail_label("GEOSUnaryUnion"),
    };
    from_geos(&gu, g.z)
}

/// Distancia al cuadrado punto-segmento (`distance2d_sqr_pt_seg`).
fn dist_sqr_pt_seg(c: &[f64], a: &[f64], b: &[f64]) -> f64 {
    let pt_pt = |p: &[f64], q: &[f64]| {
        let hside = q[0] - p[0];
        let vside = q[1] - p[1];
        hside * hside + vside * vside
    };
    if a[0] == b[0] && a[1] == b[1] {
        return pt_pt(c, a);
    }
    let ba_x = b[0] - a[0];
    let ba_y = b[1] - a[1];
    let ab_length_sqr = ba_x * ba_x + ba_y * ba_y;
    let ca_x = c[0] - a[0];
    let ca_y = c[1] - a[1];
    let dot = ca_x * ba_x + ca_y * ba_y;
    if dot <= 0.0 {
        return pt_pt(c, a);
    }
    if dot >= ab_length_sqr {
        return pt_pt(c, b);
    }
    let s = ca_x * ba_y - ca_y * ba_x;
    s * s / ab_length_sqr
}

/// `closest_point_on_segment` (X/Y/Z/M).
fn closest_on_segment(p: &[f64; 4], a: &[f64; 4], b: &[f64; 4]) -> [f64; 4] {
    if (a[0] - b[0]).abs() <= 1e-12 && (a[1] - b[1]).abs() <= 1e-12 {
        return *a;
    }
    let r = ((p[0] - a[0]) * (b[0] - a[0]) + (p[1] - a[1]) * (b[1] - a[1]))
        / ((b[0] - a[0]) * (b[0] - a[0]) + (b[1] - a[1]) * (b[1] - a[1]));
    if r <= 0.0 {
        return *a;
    }
    if r >= 1.0 {
        return *b;
    }
    let mut out = [0.0; 4];
    for i in 0..4 {
        out[i] = a[i] + ((b[i] - a[i]) * r);
    }
    out
}

/// `ptarray_append_point(..., LW_FALSE)`: no repite el último punto.
fn append_unique(pa: &mut PtArray, p: &[f64; 4]) {
    let mut v = vec![p[0], p[1]];
    if pa.z {
        v.push(p[2]);
    }
    if pa.m {
        v.push(p[3]);
    }
    let n = pa.npoints();
    if n > 0 && pa.point(n - 1) == v.as_slice() {
        return;
    }
    pa.pts.extend_from_slice(&v);
}

/// `lwline_split_by_point_to`: 0 = no está, 1 = en el borde, 2 = partida
/// (las dos mitades quedan en `out`).
fn split_by_point_to(line: &Geom, pt: &Geom, out: &mut Vec<Geom>) -> u8 {
    let (ipa, ppa) = match (&line.body, &pt.body) {
        (Body::Pts(a), Body::Pts(b)) => (a, b),
        _ => return 0,
    };
    if ipa.npoints() < 1 || ppa.npoints() < 1 {
        return 0;
    }
    let pt = acc::pa_point4(ppa, 0);
    let nsegs = ipa.npoints() - 1;
    let mut mindist = -1.0;
    let mut seg = usize::MAX;
    for i in 0..nsegs {
        let d = dist_sqr_pt_seg(&pt, ipa.point(i), ipa.point(i + 1));
        if i == 0 || d < mindist {
            mindist = d;
            seg = i;
            if mindist == 0.0 {
                break;
            }
        }
    }
    if mindist > 0.0 {
        return 0;
    }
    if seg == usize::MAX {
        return 1;
    }
    let p1 = acc::pa_point4(ipa, seg);
    let p2 = acc::pa_point4(ipa, seg + 1);
    let mut proj = closest_on_segment(&pt, &p1, &p2);
    proj[0] = pt[0];
    proj[1] = pt[1];
    if (seg == nsegs - 1 && proj[0] == p2[0] && proj[1] == p2[1]) || (seg == 0 && proj[0] == p1[0] && proj[1] == p1[1]) {
        return 1;
    }
    let mut pa1 = PtArray::new(ipa.z, ipa.m);
    for i in 0..=seg {
        append_unique(&mut pa1, &acc::pa_point4(ipa, i));
    }
    append_unique(&mut pa1, &proj);
    let mut pa2 = PtArray::new(ipa.z, ipa.m);
    append_unique(&mut pa2, &proj);
    for i in seg + 1..ipa.npoints() {
        append_unique(&mut pa2, &acc::pa_point4(ipa, i));
    }
    if pa1.npoints() == 0 || pa2.npoints() == 0 {
        return 1;
    }
    out.push(acc::line_from_pa(SRID_UNKNOWN, pa1));
    out.push(acc::line_from_pa(SRID_UNKNOWN, pa2));
    2
}

fn set_srid(g: &mut Geom, srid: i32) {
    g.srid = srid;
}

/// `lwgeom_node`.
fn geom_vacia(g: &Geom) -> bool {
    matches!(&g.body, Body::Pts(pa) if pa.npoints() == 0)
}

fn node(g: &Geom) -> PgResult<Geom> {
    if acc::dimension(g).map_err(lwe)? != 1 {
        return pgerr("Noding geometries of dimension != 1 is unsupported");
    }
    // DIVERGENCE: una parte vacía junto a otras no vacías tumba el backend de
    // C (GEOSNode); aquí se descarta antes de nodar.
    let filtrado;
    let g = match &g.body {
        Body::Coll(c) if c.iter().any(geom_vacia) && !c.iter().all(geom_vacia) => {
            let partes = c.iter().filter(|s| !geom_vacia(s)).cloned().collect();
            filtrado = Geom { typ: g.typ, srid: g.srid, z: g.z, m: g.m, body: Body::Coll(partes) };
            &filtrado
        }
        _ => g,
    };
    let g1 = match lwgeom_to_geos(g, true).map_err(lwe)? {
        Some(x) => x,
        None => return fail_label("LWGEOM2GEOS"),
    };
    let ep = unique_endpoints(g)?;
    let gn = match G::from_raw(unsafe { ffi::GEOSNode_r(handle(), g1.ptr()) }) {
        Some(x) => x,
        None => return fail_label("GEOSNode"),
    };
    drop(g1);
    let nl = unsafe { ffi::GEOSGetNumGeometries_r(handle(), gn.ptr()) };
    let mut lines = if nl > 1 {
        let gm = match G::from_raw(unsafe { ffi::GEOSLineMerge_r(handle(), gn.ptr()) }) {
            Some(x) => x,
            None => return fail_label("GEOSLineMerge"),
        };
        from_geos(&gm, g.z)?
    } else if nl == 1 {
        let sub = unsafe { ffi::GEOSGetGeometryN_r(handle(), gn.ptr(), 0) };
        geos_to_lwgeom(sub, g.z).map_err(lwe)?
    } else {
        let mut l = from_geos(&gn, g.z)?;
        set_srid(&mut l, g.srid);
        return Ok(l);
    };
    let points: Vec<Geom> = if acc::is_collection(&ep) { acc::coll_children(&ep).to_vec() } else { vec![ep] };
    for p in &points {
        let n = if acc::is_collection(&lines) { acc::coll_children(&lines).len() } else { 1 };
        for ln in 0..n {
            let mut col = Vec::new();
            let s = {
                let l = if acc::is_collection(&lines) { &acc::coll_children(&lines)[ln] } else { &lines };
                split_by_point_to(l, p, &mut col)
            };
            if s == 0 {
                continue;
            }
            if s == 1 {
                break;
            }
            if acc::is_collection(&lines) {
                if let Body::Coll(c) = &mut lines.body {
                    c.splice(ln..=ln, col);
                }
            } else {
                lines = Geom { typ: MULTILINETYPE, srid: g.srid, z: g.z, m: g.m, body: Body::Coll(col) };
            }
            break;
        }
    }
    set_srid(&mut lines, g.srid);
    Ok(lines)
}

fn node_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    let out = node(&g)?;
    ret_geom(fcinfo, &out)
}
gfn!(fc_node, node_fc);

// ---------------------------------------------------------------------------
// Split
// ---------------------------------------------------------------------------

fn split_line_by_point(line: &Geom, blade: &Geom) -> Geom {
    let mut out = Vec::new();
    if split_by_point_to(line, blade, &mut out) < 2 {
        out.push(line.clone());
    }
    Geom { typ: COLLECTIONTYPE, srid: line.srid, z: line.z, m: line.m, body: Body::Coll(out) }
}

fn split_line_by_mpoint(line: &Geom, blade: &Geom) -> Geom {
    let mut out = vec![line.clone()];
    for p in acc::coll_children(blade) {
        let mut j = 0;
        while j < out.len() {
            let mut halves = Vec::new();
            if split_by_point_to(&out[j], p, &mut halves) == 2 {
                out.append(&mut halves);
                // La última mitad añadida ocupa el hueco de la línea partida.
                out.swap_remove(j);
            }
            j += 1;
        }
    }
    Geom { typ: COLLECTIONTYPE, srid: line.srid, z: line.z, m: line.m, body: Body::Coll(out) }
}

/// `LWGEOM2GEOS` sin reparar, con el error de `lwgeom_geos_split.c`.
fn to_geos_split(g: &Geom) -> PgResult<G> {
    match lwgeom_to_geos(g, false).map_err(lwe)? {
        Some(x) => Ok(x),
        None => fail_label("LWGEOM2GEOS"),
    }
}

fn split_owned(p: *mut ffi::Geometry, label: &str) -> PgResult<G> {
    match G::from_raw(p) {
        Some(g) => Ok(g),
        None => fail_label(label),
    }
}

fn split_line_by_line(line: &Geom, blade: &Geom) -> PgResult<Geom> {
    let h = handle();
    let g1 = to_geos_split(line)?;
    let mut g2 = to_geos_split(blade)?;
    if blade.typ == POLYGONTYPE || blade.typ == MULTIPOLYGONTYPE {
        g2 = split_owned(unsafe { ffi::GEOSBoundary_r(h, g2.ptr()) }, "GEOSBoundary")?;
    }
    let pat = c"1********";
    let r = unsafe { ffi::GEOSRelatePattern_r(h, g1.ptr(), g2.ptr(), pat.as_ptr()) };
    if r == 2 {
        return fail_label("GEOSRelatePattern");
    }
    if r != 0 {
        return pgerr("Splitter line has linear intersection with input");
    }
    let diff = split_owned(unsafe { ffi::GEOSDifference_r(h, g1.ptr(), g2.ptr()) }, "GEOSDifference")?;
    let mut d = from_geos(&diff, line.z)?;
    if acc::is_collection(&d) {
        d.typ = COLLECTIONTYPE;
        d.srid = line.srid;
        Ok(d)
    } else {
        let (z, m) = (d.z, d.m);
        Ok(Geom { typ: COLLECTIONTYPE, srid: line.srid, z, m, body: Body::Coll(vec![d]) })
    }
}

fn split_poly_by_line(poly: &Geom, blade: &Geom) -> PgResult<Geom> {
    let h = handle();
    let g1 = to_geos_split(poly)?;
    let bounds = split_owned(unsafe { ffi::GEOSBoundary_r(h, g1.ptr()) }, "GEOSBoundary")?;
    let g2 = to_geos_split(blade)?;
    let un = split_owned(unsafe { ffi::GEOSUnion_r(h, bounds.ptr(), g2.ptr()) }, "GEOSUnion")?;
    let vgeoms = [un.ptr()];
    let polys = split_owned(unsafe { ffi::GEOSPolygonize_r(h, vgeoms.as_ptr(), 1) }, "GEOSPolygonize")?;
    let n = unsafe { ffi::GEOSGetNumGeometries_r(h, polys.ptr()) };
    let mut out = Vec::new();
    for i in 0..n {
        let p = unsafe { ffi::GEOSGetGeometryN_r(h, polys.ptr(), i) };
        let pos = split_owned(unsafe { ffi::GEOSPointOnSurface_r(h, p) }, "GEOSPointOnSurface")?;
        let c = unsafe { ffi::GEOSContains_r(h, g1.ptr(), pos.ptr()) };
        if c == 2 {
            return fail_label("GEOSContains");
        }
        if c != 0 {
            out.push(geos_to_lwgeom(p, poly.z).map_err(lwe)?);
        }
    }
    Ok(Geom { typ: COLLECTIONTYPE, srid: poly.srid, z: poly.z, m: false, body: Body::Coll(out) })
}

fn punto_vacio(blade: &Geom) -> bool {
    match blade.typ {
        POINTTYPE => geom_vacia(blade),
        MULTIPOINTTYPE => acc::coll_children(blade).iter().any(geom_vacia),
        _ => false,
    }
}

fn split(g: &Geom, blade: &Geom) -> PgResult<Geom> {
    match g.typ {
        // C lee el punto de corte sin mirar si está vacío.
        LINETYPE if punto_vacio(blade) => pgerr("lwgeom_api.c [138] called with n=0 and npoints=0"),
        LINETYPE => match blade.typ {
            POINTTYPE => Ok(split_line_by_point(g, blade)),
            MULTIPOINTTYPE => Ok(split_line_by_mpoint(g, blade)),
            LINETYPE | MULTILINETYPE | POLYGONTYPE | MULTIPOLYGONTYPE => split_line_by_line(g, blade),
            t => pgerr(format!("Splitting a Line by a {} is unsupported", lwtype_name(t))),
        },
        POLYGONTYPE => match blade.typ {
            LINETYPE | MULTILINETYPE => split_poly_by_line(g, blade),
            t => pgerr(format!("Splitting a Polygon by a {} is unsupported", lwtype_name(t))),
        },
        MULTIPOLYGONTYPE | MULTILINETYPE | COLLECTIONTYPE => {
            let mut all = Vec::new();
            for sub in acc::coll_children(g) {
                if let Body::Coll(c) = split(sub, blade)?.body {
                    all.extend(c.into_iter().map(|mut s| {
                        s.srid = SRID_UNKNOWN;
                        s
                    }));
                }
            }
            let (z, m) = all.first().map(|f| (f.z, f.m)).unwrap_or((false, false));
            Ok(Geom { typ: COLLECTIONTYPE, srid: g.srid, z, m, body: Body::Coll(all) })
        }
        t => pgerr(format!("Splitting of {} geometries is unsupported", lwtype_name(t))),
    }
}

fn split_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b1 = arg_bytes(fcinfo, 0)?;
    let b2 = arg_bytes(fcinfo, 1)?;
    crate::pgutil::srid_mismatch(&b1, &b2, "ST_Split")?;
    let g = gser::deserialize(&b1).map_err(lwe)?;
    let blade = gser::deserialize(&b2).map_err(lwe)?;
    if !super::ops::isfinite(&g) {
        return pgerr("Input Geometry contains invalid coordinates");
    }
    if !super::ops::isfinite(&blade) {
        return pgerr("Blade Geometry contains invalid coordinates");
    }
    let out = split(&g, &blade)?;
    ret_geom(fcinfo, &out)
}
gfn!(fc_split, split_fc);

// ---------------------------------------------------------------------------
// RelateMatch, CleanGeometry
// ---------------------------------------------------------------------------

fn cstring(v: &[u8]) -> std::ffi::CString {
    let end = v.iter().position(|&c| c == 0).unwrap_or(v.len());
    std::ffi::CString::new(&v[..end]).expect("sin NUL")
}

fn relatematch_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let mat = cstring(&arg_bytes(fcinfo, 0)?);
    let pat = cstring(&arg_bytes(fcinfo, 1)?);
    let r = unsafe { ffi::GEOSRelatePatternMatch_r(handle(), mat.as_ptr(), pat.as_ptr()) };
    if r == 2 {
        return fail_label("GEOSRelatePatternMatch");
    }
    Ok(Datum::from_bool(r != 0))
}
gfn!(fc_relatematch, relatematch_fc);

/// `lwgeom_dimensionality`.
fn dimensionality(g: &Geom) -> i32 {
    match g.typ {
        POINTTYPE | MULTIPOINTTYPE => 0,
        LINETYPE | CIRCSTRINGTYPE | MULTILINETYPE | COMPOUNDTYPE | MULTICURVETYPE => 1,
        POLYGONTYPE | TRIANGLETYPE | CURVEPOLYTYPE | MULTIPOLYGONTYPE | MULTISURFACETYPE => 2,
        POLYHEDRALSURFACETYPE | TINTYPE => {
            if acc::is_closed(g) {
                3
            } else {
                2
            }
        }
        _ => acc::coll_children(g).iter().map(dimensionality).max().unwrap_or(0),
    }
}

fn cleangeometry_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    let out = match super::ops::make_valid(&g, None).map_err(lwe)? {
        Some(o) => o,
        None => return Ok(ret_null(fcinfo)),
    };
    let (d1, d2) = (dimensionality(&g), dimensionality(&out));
    if d1 != d2 {
        push_notice(format!("lwgeom_clean: dimensional collapse ({} to {})", d1, d2));
        return Ok(ret_null(fcinfo));
    }
    if out.typ == COLLECTIONTYPE && g.typ != COLLECTIONTYPE {
        push_notice(format!(
            "lwgeom_clean: mixed-type output ({}) from single-type input ({})",
            lwtype_name(out.typ),
            lwtype_name(g.typ)
        ));
        return Ok(ret_null(fcinfo));
    }
    ret_geom(fcinfo, &out)
}
gfn!(fc_cleangeometry, cleangeometry_fc);

// ---------------------------------------------------------------------------
// Cascos y triangulaciones
// ---------------------------------------------------------------------------

fn concavehull_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    const FUNC: &str = "lwgeom_concavehull";
    let g = arg_geom(fcinfo, 0)?;
    let ratio = fcinfo.arg_f64(1);
    let holes = fcinfo.arg_bool(2) as u32;
    let g1 = to_geos(&g, FUNC)?;
    let h = handle();
    let r = unsafe {
        // C decide por el tipo GEOS; un triángulo pasa como polígono.
        if matches!(g.typ, POLYGONTYPE | MULTIPOLYGONTYPE | TRIANGLETYPE) {
            ffi::GEOSConcaveHullOfPolygons_r(h, g1.ptr(), ratio, 0, holes)
        } else {
            ffi::GEOSConcaveHull_r(h, g1.ptr(), ratio, holes)
        }
    };
    let out = finish(r, g.srid, g.z, FUNC)?;
    ret_geom(fcinfo, &out)
}
gfn!(fc_concavehull, concavehull_fc);

fn simplifypolygonhull_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    const FUNC: &str = "lwgeom_simplify_polygonal";
    let g = arg_geom(fcinfo, 0)?;
    let fraction = fcinfo.arg_f64(1);
    let outer = if fcinfo.nargs() > 2 { fcinfo.arg_bool(2) } else { true };
    let g1 = to_geos(&g, FUNC)?;
    let r = unsafe { ffi::GEOSPolygonHullSimplify_r(handle(), g1.ptr(), outer as u32, fraction) };
    let out = finish(r, g.srid, g.z, FUNC)?;
    ret_geom(fcinfo, &out)
}
gfn!(fc_simplifypolygonhull, simplifypolygonhull_fc);

fn delaunay_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    const FUNC: &str = "lwgeom_delaunay_triangulation";
    let g = arg_geom(fcinfo, 0)?;
    let tol = fcinfo.arg_f64(1);
    let output = fcinfo.arg_i32(2);
    if !(0..=2).contains(&output) {
        return pgerr(format!("{}: invalid output type specified {}", FUNC, output));
    }
    let g1 = to_geos(&g, FUNC)?;
    let g3 = owned(
        unsafe { ffi::GEOSDelaunayTriangulation_r(handle(), g1.ptr(), tol, (output == 1) as i32) },
        FUNC,
    )?;
    g3.set_srid(g.srid);
    let out = if output == 2 { tin_from_geos(&g3, g.z, g.srid)? } else { from_geos(&g3, g.z)? };
    ret_geom(fcinfo, &out)
}
gfn!(fc_delaunay, delaunay_fc);

/// `lwtin_from_geos`.
fn tin_from_geos(g: &G, mut want3d: bool, srid: i32) -> PgResult<Geom> {
    let h = handle();
    let ty = unsafe { ffi::GEOSGeomTypeId_r(h, g.ptr()) };
    if ty != ffi::GEOS_GEOMETRYCOLLECTION {
        return pgerr(format!("lwtin_from_geos: invalid geometry type for tin: {}", ty));
    }
    if want3d && unsafe { ffi::GEOSHasZ_r(h, g.ptr()) } == 0 {
        want3d = false;
    }
    let n = unsafe { ffi::GEOSGetNumGeometries_r(h, g.ptr()) };
    let mut tris = Vec::with_capacity(n.max(0) as usize);
    for i in 0..n {
        let poly = unsafe { ffi::GEOSGetGeometryN_r(h, g.ptr(), i) };
        let ring = unsafe { ffi::GEOSGetExteriorRing_r(h, poly) };
        let line = geos_to_lwgeom(ring, want3d).map_err(lwe)?;
        let (z, m, body) = (line.z, line.m, line.body);
        tris.push(Geom { typ: TRIANGLETYPE, srid: SRID_UNKNOWN, z, m, body });
    }
    let z = tris.first().map(|t| t.z).unwrap_or(false);
    Ok(Geom { typ: TINTYPE, srid, z, m: false, body: Body::Coll(tris) })
}

fn triangulatepolygon_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    const FUNC: &str = "lwgeom_triangulate_polygon";
    let g = arg_geom(fcinfo, 0)?;
    let g1 = to_geos(&g, FUNC)?;
    let r = unsafe { ffi::GEOSConstrainedDelaunayTriangulation_r(handle(), g1.ptr()) };
    let out = finish(r, g.srid, g.z, FUNC)?;
    ret_geom(fcinfo, &out)
}
gfn!(fc_triangulatepolygon, triangulatepolygon_fc);

/// `GBOX2GEOS`.
fn gbox_to_geos(xmin: f64, ymin: f64, xmax: f64, ymax: f64) -> PgResult<G> {
    let env = Geom {
        typ: POLYGONTYPE,
        srid: SRID_UNKNOWN,
        z: false,
        m: false,
        body: Body::Rings(vec![PtArray {
            z: false,
            m: false,
            pts: vec![xmin, ymin, xmax, ymin, xmax, ymax, xmin, ymax, xmin, ymin],
        }]),
    };
    to_geos(&env, "GBOX2GEOS")
}

/// Vértices en el orden de `lwpointiterator` (solo X/Y).
fn all_points_2d(g: &Geom, out: &mut Vec<f64>) {
    match &g.body {
        Body::Pts(pa) => {
            for i in 0..pa.npoints() {
                out.extend_from_slice(&pa.point(i)[..2]);
            }
        }
        Body::Rings(r) => {
            for pa in r {
                for i in 0..pa.npoints() {
                    out.extend_from_slice(&pa.point(i)[..2]);
                }
            }
        }
        Body::Coll(c) => {
            for s in c {
                all_points_2d(s, out);
            }
        }
    }
}

/// `ST_Voronoi` (no estricta).
fn voronoi_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    if fcinfo.argisnull(0) {
        return Ok(ret_null(fcinfo));
    }
    if fcinfo.argisnull(2) || fcinfo.arg_f64(2) < 0.0 {
        return pgerr("Tolerance must be a positive number.");
    }
    let tol = fcinfo.arg_f64(2);
    if fcinfo.argisnull(3) {
        return pgerr("return_polygons must be true or false.");
    }
    let edges = !fcinfo.arg_bool(3);
    let g = arg_geom(fcinfo, 0)?;
    let env = if fcinfo.argisnull(1) {
        None
    } else {
        let c = arg_bytes(fcinfo, 1)?;
        match crate::gist::bbox::get_gbox(&c) {
            Some(b) => Some(b),
            None => return pgerr("Could not determine envelope of clipping geometry."),
        }
    };
    if g.count_vertices() < 2 {
        return ret_geom(fcinfo, &Geom::empty(COLLECTIONTYPE, g.srid, false, false));
    }
    let mut pts = Vec::new();
    all_points_2d(&g, &mut pts);
    let line = acc::line_from_pa(SRID_UNKNOWN, PtArray { z: false, m: false, pts });
    let g1 = match lwgeom_to_geos(&line, false).map_err(lwe)? {
        Some(x) => x,
        None => {
            check_interrupt()?;
            return pgerr("Error computing Voronoi diagram.");
        }
    };
    let genv = match env {
        Some(b) => Some(gbox_to_geos(b.xmin, b.ymin, b.xmax, b.ymax)?),
        None => None,
    };
    let envp = genv.as_ref().map(|e| e.ptr()).unwrap_or(std::ptr::null());
    let r = unsafe { ffi::GEOSVoronoiDiagram_r(handle(), g1.ptr(), envp, tol, edges as i32) };
    let g3 = match G::from_raw(r) {
        Some(x) => x,
        None => return fail_label("GEOSVoronoiDiagram"),
    };
    let mut out = from_geos(&g3, false)?;
    out.srid = g.srid;
    ret_geom(fcinfo, &out)
}
gfn!(fc_voronoi, voronoi_fc);

// ---------------------------------------------------------------------------
// Rectángulo orientado, holgura y círculo inscrito
// ---------------------------------------------------------------------------

/// `POSTGIS2GEOS` con `HANDLE_GEOS_ERROR(label)`.
fn p2g_label(b: &[u8], label: &str) -> PgResult<Result<G, Datum>> {
    Ok(match postgis2geos(b)? {
        Some(g) => Ok(g),
        None => Err(handle_geos_error(label)?),
    })
}

fn orientedenvelope_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let g1 = match p2g_label(&b, "Geometry could not be converted to GEOS")? {
        Ok(g) => g,
        Err(d) => return Ok(d),
    };
    let r = unsafe { ffi::GEOSMinimumRotatedRectangle_r(handle(), g1.ptr()) };
    let g3 = match G::from_raw(r) {
        Some(x) => x,
        None => return handle_geos_error("Error computing oriented envelope"),
    };
    g3.set_srid(gser::get_srid_from_bytes(&b));
    let out = from_geos(&g3, false)?;
    ret_geom(fcinfo, &out)
}
gfn!(fc_orientedenvelope, orientedenvelope_fc);

fn minimumclearance_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let g1 = match p2g_label(&b, "Geometry could not be converted to GEOS")? {
        Ok(g) => g,
        Err(d) => return Ok(d),
    };
    let mut d = 0.0;
    if unsafe { ffi::GEOSMinimumClearance_r(handle(), g1.ptr(), &mut d) } != 0 {
        return handle_geos_error("Error computing minimum clearance");
    }
    Ok(Datum::from_f64(d))
}
gfn!(fc_minimumclearance, minimumclearance_fc);

fn minimumclearanceline_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let g1 = match p2g_label(&b, "Geometry could not be converted to GEOS")? {
        Ok(g) => g,
        Err(d) => return Ok(d),
    };
    let r = unsafe { ffi::GEOSMinimumClearanceLine_r(handle(), g1.ptr()) };
    let g3 = match G::from_raw(r) {
        Some(x) => x,
        None => return handle_geos_error("Error computing minimum clearance"),
    };
    g3.set_srid(gser::get_srid_from_bytes(&b));
    let out = from_geos(&g3, false)?;
    ret_geom(fcinfo, &out)
}
gfn!(fc_minimumclearanceline, minimumclearanceline_fc);

/// Imagen de la tupla compuesta que devuelve la función (parámetros OUT o tipo).
fn composite(
    flinfo: Option<&mut FmgrInfo>,
    fcinfo: &Fcinfo,
    values: &[Datum],
    nulls: &[bool],
) -> PgResult<Datum> {
    let flinfo = match flinfo {
        Some(f) => f,
        None => return pgerr("return type must be a row type"),
    };
    let mcx = fcinfo.result_mcx();
    let resolved = ::funcapi::get_call_result_type(mcx, flinfo, None)?;
    if resolved.class != ::funcapi::TypeFuncClass::Composite {
        return pgerr("return type must be a row type");
    }
    let mut desc = resolved.result_tuple_desc.expect("composite result carries a tupdesc");
    if desc.tdtypeid == types_core::RECORDOID && desc.tdtypmod < 0 {
        ::typcache_seams::assign_record_type_typmod::call(&mut desc)?;
    }
    let tuple = heaptuple::heap_form_tuple(mcx, &desc, values, nulls)?;
    byref_result(mcx, &tuple.image())
}

/// Datum geometry en el contexto del resultado.
fn geom_datum(fcinfo: &Fcinfo, g: &Geom) -> PgResult<Datum> {
    let b = gser::serialize(g).map_err(lwe)?;
    ret_varlena(fcinfo, &b)
}

fn fc_maximuminscribedcircle(f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    crate::lw::take_notices();
    let r = mic(f, fcinfo);
    crate::flush_notices();
    if crate::fcutil::take_null() {
        fcinfo.isnull = true;
    }
    r
}

fn mic(f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let g = gser::deserialize(&b).map_err(lwe)?;
    let srid = g.srid;
    let (center, nearest, radius) = if g.is_empty() {
        let e = Geom::empty(POINTTYPE, srid, false, false);
        (e.clone(), e, 0.0)
    } else {
        if !super::ops::isfinite(&g) {
            return pgerr("Geometry contains invalid coordinates");
        }
        let gbox = match crate::gist::bbox::get_gbox(&b) {
            Some(x) => x,
            None => return Ok(ret_null(fcinfo)),
        };
        let width = gbox.xmax - gbox.xmin;
        let height = gbox.ymax - gbox.ymin;
        let size = if width > height { width } else { height };
        let tolerance = size / 1000.0;
        let g1 = match p2g_label(&b, "Geometry could not be converted to GEOS")? {
            Ok(x) => x,
            Err(d) => return Ok(d),
        };
        let h = handle();
        let poly = g.typ == POLYGONTYPE || g.typ == MULTIPOLYGONTYPE;
        let gresult = unsafe {
            if poly {
                ffi::GEOSMaximumInscribedCircle_r(h, g1.ptr(), tolerance)
            } else {
                ffi::GEOSLargestEmptyCircle_r(h, g1.ptr(), std::ptr::null(), tolerance)
            }
        };
        let gresult = match G::from_raw(gresult) {
            Some(x) => x,
            None => {
                check_interrupt()?;
                return pgerr(if poly {
                    "Error calculating GEOSMaximumInscribedCircle."
                } else {
                    "Error calculating GEOSLargestEmptyCircle."
                });
            }
        };
        let gc = owned(unsafe { ffi::GEOSGeomGetStartPoint_r(h, gresult.ptr()) }, "GEOSGeomGetStartPoint")?;
        let gn = owned(unsafe { ffi::GEOSGeomGetEndPoint_r(h, gresult.ptr()) }, "GEOSGeomGetEndPoint")?;
        let mut radius = 0.0;
        unsafe { ffi::GEOSDistance_r(h, gc.ptr(), gn.ptr(), &mut radius) };
        gc.set_srid(srid);
        gn.set_srid(srid);
        (from_geos(&gc, g.z)?, from_geos(&gn, g.z)?, radius)
    };
    let c = geom_datum(fcinfo, &center)?;
    let n = geom_datum(fcinfo, &nearest)?;
    composite(f, fcinfo, &[c, n, Datum::from_f64(radius)], &[false; 3])
}

fn fc_largestemptycircle(f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    crate::lw::take_notices();
    let r = lec(f, fcinfo);
    crate::flush_notices();
    if crate::fcutil::take_null() {
        fcinfo.isnull = true;
    }
    r
}

/// `ST_LargestEmptyCircle(geom, tolerance, boundary)`.
fn lec(f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let mut tolerance = fcinfo.arg_f64(1);
    let bb = arg_bytes(fcinfo, 2)?;
    let srid = gser::get_srid_from_bytes(&b);
    let is3d = gser::header(&b).map_err(lwe)?.z();
    let has_boundary = !gser::is_empty(&bb).map_err(lwe)?;
    let (center, nearest, radius) = if gser::is_empty(&b).map_err(lwe)? {
        let e = Geom::empty(POINTTYPE, srid, false, false);
        (e.clone(), e, 0.0)
    } else {
        let g = gser::deserialize(&b).map_err(lwe)?;
        if !super::ops::isfinite(&g) {
            return pgerr("Geometry contains invalid coordinates");
        }
        let gbox = match crate::gist::bbox::get_gbox(&b) {
            Some(x) => x,
            None => return Ok(ret_null(fcinfo)),
        };
        if tolerance <= 0.0 {
            let width = gbox.xmax - gbox.xmin;
            let height = gbox.ymax - gbox.ymin;
            let size = if width > height { width } else { height };
            tolerance = size / 1000.0;
        }
        let input = match p2g_label(&b, "Geometry could not be converted to GEOS")? {
            Ok(x) => x,
            Err(d) => return Ok(d),
        };
        let boundary = if has_boundary {
            match p2g_label(&bb, "Boundary could not be converted to GEOS")? {
                Ok(x) => Some(x),
                Err(d) => return Ok(d),
            }
        } else {
            None
        };
        let h = handle();
        let bptr = boundary.as_ref().map_or(std::ptr::null(), |x| x.ptr() as *const _);
        let circle = unsafe { ffi::GEOSLargestEmptyCircle_r(h, input.ptr(), bptr, tolerance) };
        let circle = match G::from_raw(circle) {
            Some(x) => x,
            None => {
                check_interrupt()?;
                return pgerr("Error calculating GEOSLargestEmptyCircle.");
            }
        };
        let gc = owned(unsafe { ffi::GEOSGeomGetStartPoint_r(h, circle.ptr()) }, "GEOSGeomGetStartPoint")?;
        let gn = owned(unsafe { ffi::GEOSGeomGetEndPoint_r(h, circle.ptr()) }, "GEOSGeomGetEndPoint")?;
        let mut radius = 0.0;
        unsafe { ffi::GEOSDistance_r(h, gc.ptr(), gn.ptr(), &mut radius) };
        gc.set_srid(srid);
        gn.set_srid(srid);
        (from_geos(&gc, is3d)?, from_geos(&gn, is3d)?, radius)
    };
    let c = geom_datum(fcinfo, &center)?;
    let n = geom_datum(fcinfo, &nearest)?;
    composite(f, fcinfo, &[c, n, Datum::from_f64(radius)], &[false; 3])
}

// ---------------------------------------------------------------------------
// Hausdorff y Fréchet
// ---------------------------------------------------------------------------

fn two_geos(fcinfo: &mut Fcinfo) -> PgResult<Result<(G, G), Datum>> {
    let b1 = arg_bytes(fcinfo, 0)?;
    let b2 = arg_bytes(fcinfo, 1)?;
    if gser::is_empty(&b1).map_err(lwe)? || gser::is_empty(&b2).map_err(lwe)? {
        return Ok(Err(ret_null(fcinfo)));
    }
    let g1 = match p2g_label(&b1, "First argument geometry could not be converted to GEOS")? {
        Ok(g) => g,
        Err(d) => return Ok(Err(d)),
    };
    let g2 = match p2g_label(&b2, "Second argument geometry could not be converted to GEOS")? {
        Ok(g) => g,
        Err(d) => return Ok(Err(d)),
    };
    Ok(Ok((g1, g2)))
}

fn hausdorff_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let (a, b) = match two_geos(fcinfo)? {
        Ok(x) => x,
        Err(d) => return Ok(d),
    };
    let mut r = 0.0;
    if unsafe { ffi::GEOSHausdorffDistance_r(handle(), a.ptr(), b.ptr(), &mut r) } == 0 {
        return handle_geos_error("GEOSHausdorffDistance");
    }
    Ok(Datum::from_f64(r))
}
gfn!(fc_hausdorff, hausdorff_fc);

fn hausdorff_densify_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let frac = fcinfo.arg_f64(2);
    let (a, b) = match two_geos(fcinfo)? {
        Ok(x) => x,
        Err(d) => return Ok(d),
    };
    let mut r = 0.0;
    if unsafe { ffi::GEOSHausdorffDistanceDensify_r(handle(), a.ptr(), b.ptr(), frac, &mut r) } == 0 {
        return handle_geos_error("GEOSHausdorffDistanceDensify");
    }
    Ok(Datum::from_f64(r))
}
gfn!(fc_hausdorff_densify, hausdorff_densify_fc);

fn frechet_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let frac = fcinfo.arg_f64(2);
    let (a, b) = match two_geos(fcinfo)? {
        Ok(x) => x,
        Err(d) => return Ok(d),
    };
    let mut r = 0.0;
    let h = handle();
    let code = unsafe {
        if frac <= 0.0 {
            ffi::GEOSFrechetDistance_r(h, a.ptr(), b.ptr(), &mut r)
        } else {
            ffi::GEOSFrechetDistanceDensify_r(h, a.ptr(), b.ptr(), frac, &mut r)
        }
    };
    if code == 0 {
        return handle_geos_error("GEOSFrechetDistance");
    }
    Ok(Datum::from_f64(r))
}
gfn!(fc_frechet, frechet_fc);

// ---------------------------------------------------------------------------
// ST_IsValidDetail
// ---------------------------------------------------------------------------

fn take_cstr(p: *mut std::os::raw::c_char) -> Vec<u8> {
    // SAFETY: cadena devuelta por GEOS.
    let v = unsafe { std::ffi::CStr::from_ptr(p) }.to_bytes().to_vec();
    unsafe { ffi::GEOSFree_r(handle(), p as *mut _) };
    v
}

fn fc_isvaliddetail(f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    crate::lw::take_notices();
    let r = isvaliddetail(f, fcinfo);
    crate::flush_notices();
    if crate::fcutil::take_null() {
        fcinfo.isnull = true;
    }
    r
}

fn isvaliddetail(f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let flags = fcinfo.arg_i32(1);
    let mut valid = false;
    let mut reason: Option<Vec<u8>> = None;
    let mut location: Option<Geom> = None;
    match postgis2geos(&b)? {
        Some(g1) => {
            let mut preason = std::ptr::null_mut();
            let mut plocation = std::ptr::null_mut();
            let v = unsafe { ffi::GEOSisValidDetail_r(handle(), g1.ptr(), flags, &mut preason, &mut plocation) };
            let loc = G::from_raw(plocation);
            if !preason.is_null() {
                reason = Some(take_cstr(preason));
            }
            if v == 2 {
                check_interrupt()?;
                return pgerr("GEOS isvaliddetail() threw an exception!");
            }
            valid = v == 1;
            if let Some(l) = loc {
                let z = unsafe { ffi::GEOSHasZ_r(handle(), l.ptr()) } == 1;
                location = Some(from_geos(&l, z)?);
            }
        }
        None => {
            check_interrupt()?;
            reason = Some(errmsg().into_bytes());
        }
    }
    let mut nulls = [false, reason.is_none(), location.is_none()];
    let reason = match &reason {
        Some(r) => ret_varlena(fcinfo, r)?,
        None => Datum::null(),
    };
    let location = match &location {
        Some(g) => geom_datum(fcinfo, g)?,
        None => Datum::null(),
    };
    nulls[0] = false;
    composite(f, fcinfo, &[Datum::from_bool(valid), reason, location], &nulls)
}

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "ST_Normalize" => fc_normalize,
        "ST_ReducePrecision" => fc_reduceprecision,
        "linemerge" => fc_linemerge,
        "ST_BuildArea" => fc_buildarea,
        "ST_Snap" => fc_snap,
        "ST_SharedPaths" => fc_sharedpaths,
        "ST_ClipByBox2d" => fc_clipbybox2d,
        "ST_OffsetCurve" => fc_offsetcurve,
        "ST_Node" => fc_node,
        "ST_Split" => fc_split,
        "ST_RelateMatch" => fc_relatematch,
        "ST_CleanGeometry" => fc_cleangeometry,
        "ST_ConcaveHull" => fc_concavehull,
        "ST_SimplifyPolygonHull" => fc_simplifypolygonhull,
        "ST_DelaunayTriangles" => fc_delaunay,
        "ST_TriangulatePolygon" => fc_triangulatepolygon,
        "ST_Voronoi" => fc_voronoi,
        "ST_OrientedEnvelope" => fc_orientedenvelope,
        "ST_MinimumClearance" => fc_minimumclearance,
        "ST_MinimumClearanceLine" => fc_minimumclearanceline,
        "ST_MaximumInscribedCircle" => fc_maximuminscribedcircle,
        "ST_LargestEmptyCircle" => fc_largestemptycircle,
        "hausdorffdistance" => fc_hausdorff,
        "hausdorffdistancedensify" => fc_hausdorff_densify,
        "ST_FrechetDistance" => fc_frechet,
        "isvaliddetail" => fc_isvaliddetail,
        _ => return None,
    })
}
