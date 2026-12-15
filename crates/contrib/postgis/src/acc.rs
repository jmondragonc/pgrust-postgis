//! Accesores, constructores y transformaciones puras de liblwgeom (lwgeom.c,
//! lwcollection.c, lwline.c, lwpoly.c, lwhomogenize.c, ptarray.c): todo lo que
//! no necesita GEOS ni Postgres. Los mensajes de error son los de C.

use crate::lw::*;

// ---------------------------------------------------------------------------
// Ayudas de bajo nivel
// ---------------------------------------------------------------------------

/// `getPoint4d_p`: x, y, z, m (0 en las dimensiones ausentes).
pub fn pa_point4(pa: &PtArray, i: usize) -> [f64; 4] {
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
        if pa.z {
            o[3] = p[k];
        } else {
            o[3] = p[k];
        }
    }
    o
}

/// `lwpoint_make`.
pub fn make_point(srid: i32, z: bool, m: bool, p: &[f64; 4]) -> Geom {
    let mut pts = vec![p[0], p[1]];
    if z {
        pts.push(p[2]);
    }
    if m {
        pts.push(p[3]);
    }
    Geom { typ: POINTTYPE, srid, z, m, body: Body::Pts(PtArray { z, m, pts }) }
}

pub fn line_from_pa(srid: i32, pa: PtArray) -> Geom {
    Geom { typ: LINETYPE, srid, z: pa.z, m: pa.m, body: Body::Pts(pa) }
}

pub fn is_collection(g: &Geom) -> bool {
    lwtype_is_collection(g.typ)
}

/// `lwtype_is_unitary`.
pub fn is_unitary(t: u8) -> bool {
    matches!(
        t,
        POINTTYPE
            | LINETYPE
            | POLYGONTYPE
            | CURVEPOLYTYPE
            | COMPOUNDTYPE
            | CIRCSTRINGTYPE
            | TRIANGLETYPE
            | POLYHEDRALSURFACETYPE
            | TINTYPE
    )
}

/// Tabla MULTITYPE de lwgeom.c (con su desliz en el tipo 11).
pub fn c_multitype(t: u8) -> u8 {
    match t {
        1 => MULTIPOINTTYPE,
        2 => MULTILINETYPE,
        3 => MULTIPOLYGONTYPE,
        8 | 9 => MULTICURVETYPE,
        10 => MULTISURFACETYPE,
        11 => POLYHEDRALSURFACETYPE,
        14 => TINTYPE,
        _ => 0,
    }
}

/// `lwtype_get_collectiontype`.
pub fn collection_type_of(t: u8) -> u8 {
    match t {
        POINTTYPE => MULTIPOINTTYPE,
        LINETYPE => MULTILINETYPE,
        POLYGONTYPE => MULTIPOLYGONTYPE,
        CIRCSTRINGTYPE | COMPOUNDTYPE => MULTICURVETYPE,
        CURVEPOLYTYPE => MULTISURFACETYPE,
        TRIANGLETYPE => TINTYPE,
        _ => COLLECTIONTYPE,
    }
}

pub fn coll_children(g: &Geom) -> &[Geom] {
    match &g.body {
        Body::Coll(c) => c,
        _ => &[],
    }
}

/// `lwgeom_as_multi` con la tabla de C.
pub fn as_multi(g: &Geom) -> Geom {
    let mt = c_multitype(g.typ);
    if mt == 0 {
        return g.clone();
    }
    if g.is_empty() {
        return Geom::empty(mt, g.srid, g.z, g.m);
    }
    let mut sub = g.clone();
    sub.srid = SRID_UNKNOWN;
    Geom { typ: mt, srid: g.srid, z: g.z, m: g.m, body: Body::Coll(vec![sub]) }
}

pub fn set_srid_deep(g: &mut Geom, srid: i32) {
    g.srid = srid;
    if let Body::Coll(c) = &mut g.body {
        for s in c {
            set_srid_deep(s, srid);
        }
    }
}

// ---------------------------------------------------------------------------
// Conteos y dimensión
// ---------------------------------------------------------------------------

/// `lwgeom_count_geometries(g, false)`.
pub fn count_geometries(g: &Geom) -> i32 {
    if g.is_empty() {
        0
    } else if is_unitary(g.typ) {
        1
    } else {
        coll_children(g).len() as i32
    }
}

/// `lwgeom_extract_geometry_n(g, idx, false)`: `None` es NULL; `Some(None)`
/// equivale a "devolver la geometría original".
pub fn extract_geometry_n(g: &Geom, idx: i32) -> Option<Option<Geom>> {
    if g.is_empty() {
        return None;
    }
    if is_unitary(g.typ) {
        return if idx == 1 { Some(None) } else { None };
    }
    let c = coll_children(g);
    let i = idx as i64 - 1;
    if i < 0 || i >= c.len() as i64 {
        return None;
    }
    let mut s = c[i as usize].clone();
    s.srid = g.srid;
    Some(Some(s))
}

pub fn count_rings(g: &Geom) -> u32 {
    if g.is_empty() {
        return 0;
    }
    match g.typ {
        TRIANGLETYPE => 1,
        POLYGONTYPE => match &g.body {
            Body::Rings(r) => r.len() as u32,
            _ => 0,
        },
        CURVEPOLYTYPE => coll_children(g).len() as u32,
        MULTISURFACETYPE | MULTIPOLYGONTYPE | POLYHEDRALSURFACETYPE | TINTYPE | COLLECTIONTYPE => {
            coll_children(g).iter().map(count_rings).sum()
        }
        _ => 0,
    }
}

fn arcs_closed(arcs: &mut Vec<([f64; 6], u32, u32)>, pa: [f64; 4], pb: [f64; 4], face: u32) -> bool {
    // Devuelve false si el conjunto ya no puede ser cerrado.
    let (mut a, mut b) = (pa, pb);
    if a[0] > b[0] || (a[0] == b[0] && a[1] > b[1]) || (a[0] == b[0] && a[1] == b[1] && a[2] > b[2]) {
        std::mem::swap(&mut a, &mut b);
    }
    let key = [a[0], a[1], a[2], b[0], b[1], b[2]];
    let mut found = false;
    for e in arcs.iter_mut() {
        if e.0 == key && e.2 != face {
            e.1 += 1;
            found = true;
            if e.1 > 2 {
                return false;
            }
        }
    }
    if !found {
        arcs.push((key, 1, face));
    }
    true
}

fn psurface_closed(g: &Geom) -> bool {
    if !g.z {
        return false;
    }
    let c = coll_children(g);
    if c.len() < 4 {
        return false;
    }
    let mut narcs = 0usize;
    for p in c {
        if let Body::Rings(r) = &p.body {
            if let Some(r0) = r.first() {
                narcs += r0.npoints().saturating_sub(1);
            }
        }
    }
    let mut arcs = Vec::new();
    for (i, p) in c.iter().enumerate() {
        let r0 = match &p.body {
            Body::Rings(r) if !r.is_empty() => &r[0],
            _ => continue,
        };
        for j in 0..r0.npoints().saturating_sub(1) {
            let pa = pa_point4(r0, j);
            let pb = pa_point4(r0, j + 1);
            if pa[0] == pb[0] && pa[1] == pb[1] && pa[2] == pb[2] {
                continue;
            }
            let (mut a, mut b) = (pa, pb);
            if a[0] > b[0] || (a[0] == b[0] && a[1] > b[1]) || (a[0] == b[0] && a[1] == b[1] && a[2] > b[2]) {
                a = pb;
                b = pa;
            }
            if !arcs_closed(&mut arcs, a, b, i as u32) {
                return false;
            }
            if arcs.len() > narcs {
                return false;
            }
        }
    }
    if arcs.iter().any(|e| e.1 != 2) {
        return false;
    }
    arcs.len() as usize >= c.len()
}

fn tin_closed(g: &Geom) -> bool {
    if !g.z {
        return false;
    }
    let c = coll_children(g);
    let mut arcs = Vec::new();
    for (i, p) in c.iter().enumerate() {
        let pa_ = match &p.body {
            Body::Pts(pa) => pa,
            _ => continue,
        };
        for j in 0..3usize {
            if j + 1 >= pa_.npoints() {
                break;
            }
            let pa = pa_point4(pa_, j);
            let pb = pa_point4(pa_, j + 1);
            if !arcs_closed(&mut arcs, pa, pb, i as u32) {
                return false;
            }
        }
    }
    !arcs.iter().any(|e| e.1 != 2)
}

/// `lwgeom_dimension`; `None` = error de tipo no soportado (-1).
pub fn dimension(g: &Geom) -> Result<i32, LwErr> {
    Ok(match g.typ {
        POINTTYPE | MULTIPOINTTYPE => 0,
        CIRCSTRINGTYPE | LINETYPE | COMPOUNDTYPE | MULTICURVETYPE | MULTILINETYPE => 1,
        TRIANGLETYPE | POLYGONTYPE | CURVEPOLYTYPE | MULTISURFACETYPE | MULTIPOLYGONTYPE | TINTYPE => 2,
        POLYHEDRALSURFACETYPE => {
            if psurface_closed(g) {
                3
            } else {
                2
            }
        }
        COLLECTIONTYPE => {
            let mut m = 0;
            for s in coll_children(g) {
                m = m.max(dimension(s)?);
            }
            m
        }
        t => return lwerr(format!("lwgeom_dimension: unsupported input geometry type: {}", lwtype_name(t))),
    })
}

// ---------------------------------------------------------------------------
// Cierre
// ---------------------------------------------------------------------------

fn pa_closed(pa: &PtArray, z: bool) -> bool {
    let n = pa.npoints();
    if n <= 1 {
        return n == 1;
    }
    let a = pa.point(0);
    let b = pa.point(n - 1);
    let eq = |i: usize| a[i].to_bits() == b[i].to_bits();
    eq(0) && eq(1) && (!z || eq(2))
}

fn pts_of(g: &Geom) -> Option<&PtArray> {
    match &g.body {
        Body::Pts(p) => Some(p),
        _ => None,
    }
}

fn compound_valid(g: &Geom) -> bool {
    if g.is_empty() {
        return true;
    }
    let c = coll_children(g);
    if c.len() == 1 {
        return true;
    }
    for i in 1..c.len() {
        let (ls, le) = (&c[i], &c[i - 1]);
        if ls.is_empty() || le.is_empty() {
            return false;
        }
        let (ps, pe) = match (pts_of(ls), pts_of(le)) {
            (Some(a), Some(b)) => (a, b),
            _ => return false,
        };
        let s = ps.point(0);
        let e = pe.point(pe.npoints() - 1);
        if g.z {
            if !(s[0] == e[0] && s[1] == e[1] && s[2] == e[2]) {
                return false;
            }
        } else if !(s[0] == e[0] && s[1] == e[1]) {
            return false;
        }
    }
    true
}

fn compound_closed(g: &Geom) -> bool {
    if g.is_empty() {
        return false;
    }
    let c = coll_children(g);
    if c.len() == 1 {
        if let Some(p) = pts_of(&c[0]) {
            if pa_closed(p, c[0].z) {
                return true;
            }
        }
    }
    if !compound_valid(g) {
        return false;
    }
    let (first, last) = match (c.first().and_then(pts_of), c.last().and_then(pts_of)) {
        (Some(a), Some(b)) => (a, b),
        _ => return false,
    };
    let s = first.point(0);
    let e = last.point(last.npoints() - 1);
    if g.z {
        s[0] == e[0] && s[1] == e[1] && s[2] == e[2]
    } else {
        s[0] == e[0] && s[1] == e[1]
    }
}

/// `lwgeom_is_closed`.
pub fn is_closed(g: &Geom) -> bool {
    if g.is_empty() {
        return false;
    }
    match g.typ {
        LINETYPE | CIRCSTRINGTYPE => return pts_of(g).map(|p| pa_closed(p, g.z)).unwrap_or(false),
        POLYGONTYPE => {
            if let Body::Rings(r) = &g.body {
                if r.is_empty() {
                    return true;
                }
                return r.iter().all(|p| pa_closed(p, g.z));
            }
            return true;
        }
        COMPOUNDTYPE => return compound_closed(g),
        TINTYPE => return tin_closed(g),
        POLYHEDRALSURFACETYPE => return psurface_closed(g),
        _ => {}
    }
    if is_collection(g) {
        return coll_children(g).iter().all(is_closed);
    }
    true
}

// ---------------------------------------------------------------------------
// Puntos
// ---------------------------------------------------------------------------

/// `lwgeom_startpoint`.
pub fn startpoint(g: &Geom) -> LwResult<Option<[f64; 4]>> {
    if g.is_empty() {
        return Ok(None);
    }
    if matches!(g.typ, MULTICURVETYPE | MULTISURFACETYPE) {
        return lwerr(format!("lwgeom_startpoint: unsupported geometry type: {}", lwtype_name(g.typ)));
    }
    Ok(match &g.body {
        Body::Pts(p) => (p.npoints() > 0).then(|| pa_point4(p, 0)),
        Body::Rings(r) => r.first().and_then(|p| (p.npoints() > 0).then(|| pa_point4(p, 0))),
        Body::Coll(c) => match c.first() {
            Some(f) => startpoint(f)?,
            None => None,
        },
    })
}

fn line_get_point(g: &Geom, where_: u32) -> Option<Geom> {
    let p = pts_of(g)?;
    if g.is_empty() || where_ as usize >= p.npoints() {
        return None;
    }
    Some(make_point(g.srid, g.z, g.m, &pa_point4(p, where_ as usize)))
}

fn compound_get_point(g: &Geom, where_: u32) -> LwResult<Option<Geom>> {
    if g.is_empty() {
        return Ok(None);
    }
    let npoints = g.count_vertices();
    if where_ >= npoints {
        return lwerr(format!(
            "lwcompound_get_lwpoint: index {} is not in range of number of vertices ({}) in input",
            where_, npoints
        ));
    }
    let mut count = 0u32;
    for part in coll_children(g) {
        let np = part.count_vertices();
        if where_ >= count && where_ < count + np {
            return Ok(line_get_point(part, where_ - count).map(|mut p| {
                p.srid = g.srid;
                p
            }));
        }
        count += np;
    }
    Ok(None)
}

/// `LWGEOM_pointn_linestring`.
pub fn pointn(g: &Geom, mut where_: i32) -> LwResult<Option<Geom>> {
    if where_ < 1 {
        let mut count: i64 = -1;
        if matches!(g.typ, LINETYPE | CIRCSTRINGTYPE | COMPOUNDTYPE) {
            count = g.count_vertices() as i64;
        }
        if count > 0 {
            where_ = (where_ as i64 + count + 1) as i32;
        }
        if where_ < 1 {
            return Ok(None);
        }
    }
    let w = (where_ - 1) as u32;
    match g.typ {
        LINETYPE | CIRCSTRINGTYPE => Ok(line_get_point(g, w)),
        COMPOUNDTYPE => compound_get_point(g, w),
        _ => Ok(None),
    }
}

/// `LWGEOM_endpoint_linestring`.
pub fn endpoint(g: &Geom) -> Option<Geom> {
    match g.typ {
        LINETYPE | CIRCSTRINGTYPE => {
            let p = pts_of(g)?;
            if g.is_empty() {
                return None;
            }
            line_get_point(g, (p.npoints() - 1) as u32)
        }
        COMPOUNDTYPE => {
            let c = coll_children(g);
            let last = c.last()?;
            let p = pts_of(last)?;
            if p.npoints() < 1 {
                return None;
            }
            let mut pt = make_point(g.srid, last.z, last.m, &pa_point4(p, p.npoints() - 1));
            pt.srid = g.srid;
            Some(pt)
        }
        _ => None,
    }
}

// ---------------------------------------------------------------------------
// Anillos
// ---------------------------------------------------------------------------

pub fn has_rings(t: u8) -> bool {
    matches!(t, POLYGONTYPE | CURVEPOLYTYPE | TRIANGLETYPE)
}

/// `LWGEOM_exteriorring_polygon` (None = NULL).
pub fn exterior_ring(g: &Geom) -> Option<Geom> {
    if !has_rings(g.typ) {
        return None;
    }
    if g.is_empty() {
        return Some(Geom::empty(LINETYPE, g.srid, g.z, g.m));
    }
    match (&g.body, g.typ) {
        (Body::Rings(r), POLYGONTYPE) => Some(line_from_pa(g.srid, r[0].clone())),
        (Body::Pts(p), TRIANGLETYPE) => Some(line_from_pa(g.srid, p.clone())),
        (Body::Coll(c), _) => c.first().cloned(),
        _ => None,
    }
}

/// `LWGEOM_numinteriorrings_polygon`.
pub fn num_interior_rings(g: &Geom) -> Option<i32> {
    if !has_rings(g.typ) {
        return None;
    }
    if g.is_empty() || g.typ == TRIANGLETYPE {
        return Some(0);
    }
    let r = match (&g.body, g.typ) {
        (Body::Rings(r), POLYGONTYPE) => r.len() as i32 - 1,
        (Body::Coll(c), CURVEPOLYTYPE) => c.len() as i32 - 1,
        _ => -1,
    };
    if r < 0 {
        None
    } else {
        Some(r)
    }
}

/// `LWGEOM_interiorringn_polygon` (índice 1 en base 1).
pub fn interior_ring_n(g: &Geom, n: i32) -> Option<Geom> {
    if n < 1 {
        return None;
    }
    if g.typ != POLYGONTYPE && g.typ != CURVEPOLYTYPE {
        return None;
    }
    if g.is_empty() {
        return None;
    }
    match &g.body {
        Body::Rings(r) => {
            if n as usize >= r.len() {
                return None;
            }
            Some(line_from_pa(g.srid, r[n as usize].clone()))
        }
        Body::Coll(c) => {
            if n as usize >= c.len() {
                return None;
            }
            Some(c[n as usize].clone())
        }
        _ => None,
    }
}

// ---------------------------------------------------------------------------
// Dimensiones forzadas
// ---------------------------------------------------------------------------

fn force_pa(pa: &PtArray, hz: bool, hm: bool, zv: f64, mv: f64) -> PtArray {
    let mut out = PtArray::new(hz, hm);
    for i in 0..pa.npoints() {
        let p = pa_point4(pa, i);
        out.pts.push(p[0]);
        out.pts.push(p[1]);
        if hz {
            out.pts.push(if pa.z { p[2] } else { zv });
        }
        if hm {
            out.pts.push(if pa.m { p[3] } else { mv });
        }
    }
    out
}

/// `lwgeom_force_dims`.
pub fn force_dims(g: &Geom, hz: bool, hm: bool, zv: f64, mv: f64) -> Geom {
    if g.is_empty() {
        return Geom::empty(g.typ, g.srid, hz, hm);
    }
    let body = match &g.body {
        Body::Pts(p) => Body::Pts(force_pa(p, hz, hm, zv, mv)),
        Body::Rings(r) => Body::Rings(r.iter().map(|p| force_pa(p, hz, hm, zv, mv)).collect()),
        Body::Coll(c) => Body::Coll(c.iter().map(|s| force_dims(s, hz, hm, zv, mv)).collect()),
    };
    Geom { typ: g.typ, srid: g.srid, z: hz, m: hm, body }
}

/// `LWGEOM_force_collection` (sin el atajo por bbox).
pub fn force_collection(g: &Geom) -> Geom {
    if is_collection(g) {
        let mut o = g.clone();
        o.typ = COLLECTIONTYPE;
        o
    } else {
        let mut sub = g.clone();
        sub.srid = SRID_UNKNOWN;
        Geom { typ: COLLECTIONTYPE, srid: g.srid, z: g.z, m: g.m, body: Body::Coll(vec![sub]) }
    }
}

// ---------------------------------------------------------------------------
// Homogeneizar y extraer
// ---------------------------------------------------------------------------

struct HBuf {
    cnt: [i32; 16],
    buf: [Option<Geom>; 16],
}

fn build_buffer(col: &Geom, b: &mut HBuf) {
    if col.is_empty() {
        return;
    }
    for g in coll_children(col) {
        match g.typ {
            POINTTYPE | LINETYPE | CIRCSTRINGTYPE | COMPOUNDTYPE | TRIANGLETYPE | CURVEPOLYTYPE | POLYGONTYPE => {
                let t = g.typ as usize;
                if b.buf[t].is_none() {
                    b.buf[t] = Some(Geom::empty(collection_type_of(g.typ), col.srid, col.z, col.m));
                }
                if let Some(Geom { body: Body::Coll(c), .. }) = &mut b.buf[t] {
                    c.push(g.clone());
                }
                b.cnt[t] += 1;
            }
            _ => build_buffer(g, b),
        }
    }
}

fn col_homogenize(col: &Geom) -> Geom {
    let mut b = HBuf { cnt: [0; 16], buf: Default::default() };
    build_buffer(col, &mut b);
    let mut ntypes = 0;
    let mut ty = 0usize;
    for i in 0..16 {
        if b.cnt[i] > 0 {
            ntypes += 1;
            ty = i;
        }
    }
    if ntypes == 0 {
        return Geom::empty(COLLECTIONTYPE, col.srid, col.z, col.m);
    }
    if ntypes == 1 {
        let mut oc = b.buf[ty].take().unwrap();
        let single = matches!(&oc.body, Body::Coll(c) if c.len() == 1);
        if single {
            if let Body::Coll(c) = &mut oc.body {
                let mut g = c.pop().unwrap();
                g.srid = col.srid;
                return g;
            }
        }
        oc.srid = col.srid;
        return oc;
    }
    let mut out = Geom::empty(COLLECTIONTYPE, col.srid, col.z, col.m);
    for j in 0..16 {
        if let Some(mut bc) = b.buf[j].take() {
            let single = matches!(&bc.body, Body::Coll(c) if c.len() == 1);
            let item = if single {
                if let Body::Coll(c) = &mut bc.body {
                    c.pop().unwrap()
                } else {
                    unreachable!()
                }
            } else {
                bc
            };
            if let Body::Coll(c) = &mut out.body {
                c.push(item);
            }
        }
    }
    out
}

/// `lwgeom_homogenize`.
pub fn homogenize(g: &Geom) -> LwResult<Geom> {
    if g.is_empty() {
        if is_collection(g) {
            return Ok(Geom::empty(g.typ, g.srid, g.z, g.m));
        }
        return Ok(g.clone());
    }
    match g.typ {
        POINTTYPE | LINETYPE | CIRCSTRINGTYPE | COMPOUNDTYPE | TRIANGLETYPE | CURVEPOLYTYPE | POLYGONTYPE => {
            Ok(g.clone())
        }
        MULTIPOINTTYPE | MULTILINETYPE | MULTIPOLYGONTYPE | MULTICURVETYPE | MULTISURFACETYPE
        | POLYHEDRALSURFACETYPE | TINTYPE => {
            let c = coll_children(g);
            if c.len() == 1 {
                let mut h = c[0].clone();
                h.srid = g.srid;
                return Ok(h);
            }
            Ok(g.clone())
        }
        COLLECTIONTYPE => Ok(col_homogenize(g)),
        t => lwerr(format!("lwgeom_homogenize: Geometry Type not supported ({})", lwtype_name(t))),
    }
}

fn largest_dimension(col: &Geom) -> u8 {
    let mut largest = 0u8;
    for g in coll_children(col) {
        let mut gt = g.typ;
        if is_collection(g) {
            gt = largest_dimension(g);
        }
        if (gt == POINTTYPE || gt == LINETYPE || gt == POLYGONTYPE) && gt > largest {
            largest = gt;
        }
    }
    largest
}

fn extract_rec(col: &Geom, t: u8, out: &mut Vec<Geom>) {
    for g in coll_children(col) {
        if is_collection(g) {
            extract_rec(g, t, out);
        }
        if g.typ == t && !g.is_empty() {
            out.push(g.clone());
        }
    }
}

/// `lwcollection_extract`.
pub fn collection_extract(col: &Geom, mut t: u8) -> LwResult<Geom> {
    if t == 0 {
        t = largest_dimension(col);
    }
    if t == 0 {
        return Ok(Geom::empty(COLLECTIONTYPE, col.srid, col.z, col.m));
    }
    if !(t == POINTTYPE || t == LINETYPE || t == POLYGONTYPE) {
        return lwerr(format!(
            "Only POLYGON, LINESTRING and POINT are supported by lwcollection_extract. {} requested.",
            lwtype_name(t)
        ));
    }
    let mut out = Geom::empty(c_multitype(t), col.srid, col.z, col.m);
    let mut v = Vec::new();
    extract_rec(col, t, &mut v);
    if let Body::Coll(c) = &mut out.body {
        *c = v;
    }
    Ok(out)
}

// ---------------------------------------------------------------------------
// Reverse, flip, ordenadas
// ---------------------------------------------------------------------------

pub fn pa_reverse(pa: &mut PtArray) {
    let n = pa.ndims();
    let np = pa.npoints();
    for i in 0..np / 2 {
        let j = np - 1 - i;
        for k in 0..n {
            pa.pts.swap(i * n + k, j * n + k);
        }
    }
}

/// `lwgeom_reverse_in_place`.
pub fn reverse_in_place(g: &mut Geom) {
    match &mut g.body {
        Body::Pts(p) => {
            if matches!(g.typ, TRIANGLETYPE | CIRCSTRINGTYPE | LINETYPE) {
                pa_reverse(p);
            }
        }
        Body::Rings(r) => {
            for p in r {
                pa_reverse(p);
            }
        }
        Body::Coll(c) => {
            for s in c.iter_mut() {
                reverse_in_place(s);
            }
            if g.typ == COMPOUNDTYPE {
                c.reverse();
            }
        }
    }
}

fn pa_swap(pa: &mut PtArray, o1: usize, o2: usize) {
    // Las ordenadas se intercambian en el POINT4D (x,y,z,m); con solo M, M va
    // en la posición 3 de POINT4D.
    let n = pa.ndims();
    let idx = |o: usize| -> Option<usize> {
        match o {
            0 | 1 => Some(o),
            2 => pa.z.then_some(2),
            _ => {
                if pa.m {
                    Some(if pa.z { 3 } else { 2 })
                } else {
                    None
                }
            }
        }
    };
    let (a, b) = (idx(o1), idx(o2));
    for i in 0..pa.npoints() {
        let mut p = [0.0f64; 4];
        for k in 0..4 {
            if let Some(ix) = idx(k) {
                p[k] = pa.pts[i * n + ix];
            }
        }
        p.swap(o1, o2);
        let _ = (a, b);
        for k in 0..4 {
            if let Some(ix) = idx(k) {
                pa.pts[i * n + ix] = p[k];
            }
        }
    }
}

/// `lwgeom_swap_ordinates`.
pub fn swap_ordinates(g: &mut Geom, o1: usize, o2: usize) {
    if g.is_empty() {
        return;
    }
    match &mut g.body {
        Body::Pts(p) => pa_swap(p, o1, o2),
        Body::Rings(r) => {
            for p in r {
                pa_swap(p, o1, o2);
            }
        }
        Body::Coll(c) => {
            for s in c.iter_mut() {
                swap_ordinates(s, o1, o2);
            }
        }
    }
}

// ---------------------------------------------------------------------------
// Puntos repetidos
// ---------------------------------------------------------------------------

fn dsq(a: &[f64], b: &[f64]) -> f64 {
    let dx = a[0] - b[0];
    let dy = a[1] - b[1];
    dx * dx + dy * dy
}

/// `ptarray_remove_repeated_points_in_place`.
pub fn pa_remove_repeated(pa: &mut PtArray, tolerance: f64, min_points: usize) {
    let n_points = pa.npoints();
    if n_points <= min_points {
        return;
    }
    let nd = pa.ndims();
    let tolsq = tolerance * tolerance;
    let mut out: Vec<f64> = Vec::with_capacity(pa.pts.len());
    out.extend_from_slice(pa.point(0));
    let mut n_out = 1usize;
    let mut last: Vec<f64> = pa.point(0).to_vec();
    let mut dsqv = f32::MAX as f64;
    for i in 1..n_points {
        let last_point = i == n_points - 1;
        let pt = pa.point(i).to_vec();
        if n_points + n_out > min_points + i {
            if tolerance > 0.0 {
                dsqv = dsq(&last, &pt);
                if !last_point && dsqv <= tolsq {
                    continue;
                }
            } else {
                let same = last.iter().zip(pt.iter()).all(|(a, b)| a.to_bits() == b.to_bits());
                if same {
                    continue;
                }
            }
            if last_point && n_out > 1 && tolerance > 0.0 && dsqv <= tolsq {
                n_out -= 1;
                out.truncate(n_out * nd);
            }
        }
        out.extend_from_slice(&pt);
        n_out += 1;
        last = pt;
    }
    pa.pts = out;
}

fn pt2d_of(g: &Geom) -> Option<[f64; 2]> {
    match &g.body {
        Body::Pts(p) if p.npoints() > 0 => Some([p.pts[0], p.pts[1]]),
        _ => None,
    }
}

/// `lwgeom_remove_repeated_points_in_place`.
pub fn remove_repeated_in_place(g: &mut Geom, tolerance: f64) -> LwResult<bool> {
    let mut modified = false;
    match g.typ {
        POINTTYPE | TRIANGLETYPE => return Ok(false),
        LINETYPE => {
            if let Body::Pts(pa) = &mut g.body {
                let n = pa.npoints();
                pa_remove_repeated(pa, tolerance, 2);
                modified = n != pa.npoints();
                if pa.npoints() < 2 {
                    pa.pts.clear();
                    modified = true;
                }
            }
        }
        POLYGONTYPE => {
            if let Body::Rings(rings) = &mut g.body {
                let mut keep = Vec::new();
                for mut pa in std::mem::take(rings) {
                    let n = pa.npoints();
                    pa_remove_repeated(&mut pa, tolerance, 4);
                    modified |= n != pa.npoints();
                    if pa.npoints() < 4 {
                        modified = true;
                        continue;
                    }
                    keep.push(pa);
                }
                *rings = keep;
            }
        }
        MULTIPOINTTYPE => {
            let tolsq = tolerance * tolerance;
            if let Body::Coll(c) = &mut g.body {
                let mut v: Vec<Option<Geom>> = std::mem::take(c).into_iter().map(Some).collect();
                for dim in 0..2usize {
                    // por y y luego por x (orden estable como el mergesort de glibc)
                    let key = |g: &Option<Geom>| -> Option<f64> {
                        g.as_ref().and_then(pt2d_of).map(|p| if dim == 1 { p[0] } else { p[1] })
                    };
                    v.sort_by(|a, b| match (key(a), key(b)) {
                        (Some(x), Some(y)) => {
                            if x > y {
                                std::cmp::Ordering::Greater
                            } else if x < y {
                                std::cmp::Ordering::Less
                            } else {
                                std::cmp::Ordering::Equal
                            }
                        }
                        (Some(_), None) => std::cmp::Ordering::Less,
                        (None, Some(_)) => std::cmp::Ordering::Greater,
                        (None, None) => std::cmp::Ordering::Equal,
                    });
                    for i in 0..v.len() {
                        let pti = match v[i].as_ref().and_then(pt2d_of) {
                            Some(p) => p,
                            None => continue,
                        };
                        for j in i + 1..v.len() {
                            let ptj = match v[j].as_ref().and_then(pt2d_of) {
                                Some(p) => p,
                                None => continue,
                            };
                            let d = if dim == 1 { ptj[0] - pti[0] } else { ptj[1] - pti[1] };
                            if d > tolerance {
                                break;
                            }
                            if dsq(&pti, &ptj) <= tolsq {
                                v[j] = None;
                                modified = true;
                            }
                        }
                    }
                    for j in 0..v.len() {
                        if v[j].as_ref().map(|g| g.is_empty()).unwrap_or(false) {
                            v[j] = None;
                            modified = true;
                        }
                    }
                    v.retain(|x| x.is_some());
                }
                *c = v.into_iter().flatten().collect();
            }
        }
        CIRCSTRINGTYPE => return Ok(false),
        MULTILINETYPE | MULTIPOLYGONTYPE | TINTYPE | COLLECTIONTYPE | MULTICURVETYPE | CURVEPOLYTYPE
        | MULTISURFACETYPE | COMPOUNDTYPE => {
            if let Body::Coll(c) = &mut g.body {
                let mut keep = Vec::new();
                for mut s in std::mem::take(c) {
                    modified |= remove_repeated_in_place(&mut s, tolerance)?;
                    if s.is_empty() {
                        continue;
                    }
                    keep.push(s);
                }
                *c = keep;
            }
        }
        t => {
            return lwerr(format!(
                "lwgeom_remove_repeated_points_in_place: unsupported geometry type: {}",
                lwtype_name(t)
            ))
        }
    }
    Ok(modified)
}

// ---------------------------------------------------------------------------
// Simplificación Douglas-Peucker
// ---------------------------------------------------------------------------

fn dp_findsplit(pa: &PtArray, it_first: u32, it_last: u32, mut max_distance_sqr: f64) -> u32 {
    let mut split = it_first;
    if it_first.wrapping_sub(it_last) < 2 {
        return it_first;
    }
    let a = pa.point(it_first as usize);
    let b = pa.point(it_last as usize);
    if dsq(a, b) < f64::EPSILON {
        for itk in it_first + 1..it_last {
            let d = dsq(pa.point(itk as usize), a);
            if d > max_distance_sqr {
                split = itk;
                max_distance_sqr = d;
            }
        }
        return split;
    }
    let ba_x = b[0] - a[0];
    let ba_y = b[1] - a[1];
    let ab_length_sqr = ba_x * ba_x + ba_y * ba_y;
    max_distance_sqr *= ab_length_sqr;
    for itk in it_first + 1..it_last {
        let c = pa.point(itk as usize);
        let ca_x = c[0] - a[0];
        let ca_y = c[1] - a[1];
        let dot = ca_x * ba_x + ca_y * ba_y;
        let d = if dot <= 0.0 {
            dsq(c, a) * ab_length_sqr
        } else if dot >= ab_length_sqr {
            dsq(c, b) * ab_length_sqr
        } else {
            let s = ca_x * ba_y - ca_y * ba_x;
            s * s
        };
        if d > max_distance_sqr {
            split = itk;
            max_distance_sqr = d;
        }
    }
    split
}

fn simplify_tol0(pa: &mut PtArray) {
    let nd = pa.ndims();
    let np = pa.npoints();
    let last_it = np - 1;
    let mut kept_it = 0usize;
    let mut kept_pt = [pa.pts[0], pa.pts[1]];
    for i in 1..last_it {
        let c = pa.point(i);
        let n = pa.point(i + 1);
        let (cx, cy, nx, ny) = (c[0], c[1], n[0], n[1]);
        let ba_x = nx - kept_pt[0];
        let ba_y = ny - kept_pt[1];
        let ab = ba_x * ba_x + ba_y * ba_y;
        let ca_x = cx - kept_pt[0];
        let ca_y = cy - kept_pt[1];
        let dot = ca_x * ba_x + ca_y * ba_y;
        let s = ca_x * ba_y - ca_y * ba_x;
        if (kept_pt[0] == nx && kept_pt[1] == ny) || dot < 0.0 || dot > ab || s != 0.0 {
            kept_it += 1;
            kept_pt = [cx, cy];
            if kept_it != i {
                let (src, dst) = (i * nd, kept_it * nd);
                for k in 0..nd {
                    pa.pts[dst + k] = pa.pts[src + k];
                }
            }
        }
    }
    kept_it += 1;
    if kept_it != last_it {
        let (src, dst) = (last_it * nd, kept_it * nd);
        for k in 0..nd {
            pa.pts[dst + k] = pa.pts[src + k];
        }
    }
    pa.pts.truncate((kept_it + 1) * nd);
}

/// `ptarray_simplify_in_place`.
pub fn pa_simplify(pa: &mut PtArray, tolerance: f64, minpts: usize) {
    let np = pa.npoints();
    if np < 3 || np <= minpts {
        return;
    }
    if tolerance == 0.0 && minpts <= 2 {
        simplify_tol0(pa);
        return;
    }
    let mut kept = vec![false; np];
    kept[0] = true;
    kept[np - 1] = true;
    let mut keptn = 2usize;
    let mut stack: Vec<u32> = vec![0];
    let mut it_first = 0u32;
    let mut it_last = (np - 1) as u32;
    let tol_sqr = tolerance * tolerance;
    let mut it_tol = if keptn >= minpts { tol_sqr } else { -1.0 };
    while !stack.is_empty() {
        let split = dp_findsplit(pa, it_first, it_last, it_tol);
        if split == it_first {
            it_first = it_last;
            it_last = stack.pop().unwrap();
        } else {
            kept[split as usize] = true;
            keptn += 1;
            stack.push(it_last);
            it_last = split;
            it_tol = if keptn >= minpts { tol_sqr } else { -1.0 };
        }
    }
    let nd = pa.ndims();
    let mut out = Vec::with_capacity(keptn * nd);
    for i in 0..np {
        if kept[i] {
            out.extend_from_slice(pa.point(i));
        }
    }
    pa.pts = out;
}

/// `lwgeom_simplify_in_place`.
pub fn simplify_in_place(g: &mut Geom, eps: f64, preserve: bool) -> LwResult<bool> {
    let mut modified = false;
    match g.typ {
        POINTTYPE => return Ok(false),
        TRIANGLETYPE => {
            if preserve {
                return Ok(false);
            }
            if let Body::Pts(pa) = &mut g.body {
                pa_simplify(pa, eps, 0);
                let collapsed = pa.npoints() < 3;
                if collapsed {
                    pa.pts.clear();
                    modified = true;
                }
            }
        }
        LINETYPE => {
            if let Body::Pts(pa) = &mut g.body {
                let n = pa.npoints();
                pa_simplify(pa, eps, 2);
                modified = n != pa.npoints();
                if pa.npoints() == 2 && !preserve {
                    let (a, b) = (pa.point(0), pa.point(1));
                    if a[0] == b[0] && a[1] == b[1] {
                        pa.pts.clear();
                    }
                }
            }
        }
        POLYGONTYPE => {
            if let Body::Rings(rings) = &mut g.body {
                let old = std::mem::take(rings);
                let mut keep = Vec::new();
                for (i, mut pa) in old.into_iter().enumerate() {
                    let minpoints = if preserve && i == 0 { 4 } else { 0 };
                    let n = pa.npoints();
                    pa_simplify(&mut pa, eps, minpoints);
                    modified |= n != pa.npoints();
                    if pa.npoints() < 4 {
                        if i == 0 {
                            keep.clear();
                            break;
                        }
                        continue;
                    }
                    keep.push(pa);
                }
                *rings = keep;
            }
        }
        MULTIPOINTTYPE | MULTILINETYPE | MULTIPOLYGONTYPE | TINTYPE | COLLECTIONTYPE => {
            if let Body::Coll(c) = &mut g.body {
                let mut keep = Vec::new();
                for mut s in std::mem::take(c) {
                    modified |= simplify_in_place(&mut s, eps, preserve)?;
                    if s.is_empty() {
                        continue;
                    }
                    keep.push(s);
                }
                *c = keep;
            }
        }
        t => {
            return lwerr(format!(
                "lwgeom_simplify_in_place: unsupported geometry type: {}",
                lwtype_name(t)
            ))
        }
    }
    Ok(modified)
}

// ---------------------------------------------------------------------------
// SnapToGrid
// ---------------------------------------------------------------------------

#[derive(Clone, Copy, Default, Debug)]
pub struct Grid {
    pub ipx: f64,
    pub ipy: f64,
    pub ipz: f64,
    pub ipm: f64,
    pub xsize: f64,
    pub ysize: f64,
    pub zsize: f64,
    pub msize: f64,
    pub xscale: f64,
    pub yscale: f64,
}

fn snap_to_int(v: f64) -> f64 {
    let r = v.round_ties_even();
    if (v - r).abs() < 1e-6 {
        r
    } else {
        v
    }
}

fn condition_grid(g: &mut Grid) {
    if g.xsize > 0.0 {
        if g.xsize < 1.0 {
            g.xscale = snap_to_int(1.0 / g.xsize);
        } else {
            g.xsize = snap_to_int(g.xsize);
        }
    }
    if g.ysize > 0.0 {
        if g.ysize < 1.0 {
            g.yscale = snap_to_int(1.0 / g.ysize);
        } else {
            g.ysize = snap_to_int(g.ysize);
        }
    }
}

fn pa_grid(pa: &mut PtArray, g: &Grid) {
    let nd = pa.ndims();
    let (hz, hm) = (pa.z, pa.m);
    let mut out: Vec<f64> = Vec::with_capacity(pa.pts.len());
    let mut last: Option<Vec<f64>> = None;
    for i in 0..pa.npoints() {
        let p = pa.point(i);
        let mut x = p[0];
        let mut y = p[1];
        let mut c2 = if nd > 2 { p[2] } else { 0.0 };
        let mut c3 = if nd > 3 { p[3] } else { 0.0 };
        if g.xsize > 0.0 {
            x = if g.xsize < 1.0 {
                ((x - g.ipx) * g.xscale).round_ties_even() / g.xscale + g.ipx
            } else {
                ((x - g.ipx) / g.xsize).round_ties_even() * g.xsize + g.ipx
            };
        }
        if g.ysize > 0.0 {
            y = if g.ysize < 1.0 {
                ((y - g.ipy) * g.yscale).round_ties_even() / g.yscale + g.ipy
            } else {
                ((y - g.ipy) / g.ysize).round_ties_even() * g.ysize + g.ipy
            };
        }
        if hz && g.zsize > 0.0 {
            c2 = ((c2 - g.ipz) / g.zsize).round_ties_even() * g.zsize + g.ipz;
        }
        if hm && g.msize > 0.0 {
            if hz {
                c3 = ((c3 - g.ipm) / g.msize).round_ties_even() * g.msize + g.ipm;
            } else {
                c2 = ((c2 - g.ipm) / g.msize).round_ties_even() * g.msize + g.ipm;
            }
        }
        if let Some(l) = &last {
            if l[0] == x && l[1] == y && (nd <= 2 || l[2] == c2) && (nd <= 3 || l[3] == c3) {
                continue;
            }
        }
        let mut np = vec![x, y];
        if nd > 2 {
            np.push(c2);
        }
        if nd > 3 {
            np.push(c3);
        }
        out.extend_from_slice(&np);
        last = Some(np);
    }
    pa.pts = out;
}

/// `lwgeom_grid_in_place`.
pub fn grid_in_place(g: &mut Geom, grid: &mut Grid) -> LwResult<()> {
    if g.is_empty() {
        return Ok(());
    }
    condition_grid(grid);
    match g.typ {
        POINTTYPE => {
            if let Body::Pts(p) = &mut g.body {
                pa_grid(p, grid);
            }
        }
        CIRCSTRINGTYPE | TRIANGLETYPE | LINETYPE => {
            if let Body::Pts(p) = &mut g.body {
                pa_grid(p, grid);
                if p.npoints() < 2 {
                    p.pts.clear();
                }
            }
        }
        POLYGONTYPE => {
            if let Body::Rings(rings) = &mut g.body {
                if rings.is_empty() {
                    return Ok(());
                }
                pa_grid(&mut rings[0], grid);
                if rings[0].npoints() < 4 {
                    rings.clear();
                    return Ok(());
                }
                let old = std::mem::take(rings);
                let mut keep = Vec::new();
                for (i, mut pa) in old.into_iter().enumerate() {
                    if i == 0 {
                        keep.push(pa);
                        continue;
                    }
                    pa_grid(&mut pa, grid);
                    if pa.npoints() >= 4 {
                        keep.push(pa);
                    }
                }
                *rings = keep;
            }
        }
        MULTIPOINTTYPE | MULTILINETYPE | MULTIPOLYGONTYPE | TINTYPE | COLLECTIONTYPE | COMPOUNDTYPE => {
            if let Body::Coll(c) = &mut g.body {
                let mut keep = Vec::new();
                for mut s in std::mem::take(c) {
                    grid_in_place(&mut s, grid)?;
                    if s.is_empty() {
                        continue;
                    }
                    keep.push(s);
                }
                *c = keep;
            }
        }
        t => {
            return lwerr(format!(
                "lwgeom_grid_in_place: Unsupported geometry type: {}",
                lwtype_name(t)
            ))
        }
    }
    Ok(())
}

// ---------------------------------------------------------------------------
// Frontera (lwgeom_boundary)
// ---------------------------------------------------------------------------

pub fn boundary(g: &Geom) -> LwResult<Option<Geom>> {
    let (srid, hz, hm) = (g.srid, g.z, g.m);
    match g.typ {
        POINTTYPE | MULTIPOINTTYPE => Ok(Some(Geom::empty(g.typ, srid, hz, hm))),
        LINETYPE | CIRCSTRINGTYPE => {
            if is_closed(g) || g.is_empty() {
                return Ok(Some(Geom::empty(MULTIPOINTTYPE, srid, hz, hm)));
            }
            let p = pts_of(g).unwrap();
            let mut mp = Geom::empty(MULTIPOINTTYPE, srid, hz, hm);
            if let Body::Coll(c) = &mut mp.body {
                c.push(make_point(srid, hz, hm, &pa_point4(p, 0)));
                c.push(make_point(srid, hz, hm, &pa_point4(p, p.npoints() - 1)));
            }
            Ok(Some(mp))
        }
        MULTILINETYPE | MULTICURVETYPE => {
            let mut out: Vec<[f64; 4]> = Vec::new();
            for sub in coll_children(g) {
                let b = match boundary(sub)? {
                    Some(b) => b,
                    None => continue,
                };
                if b.typ != MULTIPOINTTYPE {
                    continue;
                }
                for pt in coll_children(&b) {
                    let p = pa_point4(pts_of(pt).unwrap(), 0);
                    let mut seen = false;
                    for j in 0..out.len() {
                        if out[j].iter().zip(p.iter()).all(|(a, b)| a.to_bits() == b.to_bits()) {
                            seen = true;
                            let last = out.len() - 1;
                            out[j] = out[last];
                            out.truncate(last);
                            break;
                        }
                    }
                    if !seen {
                        out.push(p);
                    }
                }
            }
            let mut mp = Geom::empty(MULTIPOINTTYPE, srid, hz, hm);
            if let Body::Coll(c) = &mut mp.body {
                for p in &out {
                    c.push(make_point(srid, hz, hm, p));
                }
            }
            Ok(Some(mp))
        }
        TRIANGLETYPE => {
            let p = pts_of(g).unwrap().clone();
            Ok(Some(Geom { typ: LINETYPE, srid, z: p.z, m: p.m, body: Body::Pts(p) }))
        }
        POLYGONTYPE => {
            let mut ml = Geom::empty(MULTILINETYPE, srid, hz, hm);
            if let (Body::Coll(c), Body::Rings(r)) = (&mut ml.body, &g.body) {
                for ring in r {
                    c.push(line_from_pa(srid, ring.clone()));
                }
            }
            Ok(Some(homogenize(&ml)?))
        }
        CURVEPOLYTYPE => {
            let mut col = Geom::empty(MULTICURVETYPE, srid, hz, hm);
            if let Body::Coll(c) = &mut col.body {
                for r in coll_children(g) {
                    c.push(r.clone());
                }
            }
            Ok(Some(col))
        }
        MULTIPOLYGONTYPE | COLLECTIONTYPE | TINTYPE => {
            let mut col = Geom::empty(COLLECTIONTYPE, srid, hz, hm);
            for s in coll_children(g) {
                if let Some(b) = boundary(s)? {
                    col.add_geom(b)?;
                }
            }
            Ok(Some(homogenize(&col)?))
        }
        t => lwerr(format!("lwgeom_boundary: unsupported geometry type: {}", lwtype_name(t))),
    }
}

// ---------------------------------------------------------------------------
// Construcción: collect, makeline, makepoly
// ---------------------------------------------------------------------------

/// Quita SRID de un hijo (`lwgeom_drop_srid`).
pub fn drop_srid(mut g: Geom) -> Geom {
    set_srid_deep(&mut g, SRID_UNKNOWN);
    g
}

/// Anexa un `ptarray` a otro (`ptarray_append_ptarray` con tolerancia -1).
fn pa_append(pa1: &mut PtArray, pa2: &PtArray) -> LwResult<()> {
    let n2 = pa2.npoints();
    if n2 == 0 {
        return Ok(());
    }
    if (pa1.z, pa1.m) != (pa2.z, pa2.m) {
        return lwerr("ptarray_append_ptarray: appending mixed dimensionality is not allowed");
    }
    let mut start = 0;
    let n1 = pa1.npoints();
    if n1 > 0 {
        let a = pa1.point(n1 - 1);
        let b = pa2.point(0);
        if a[0] == b[0] && a[1] == b[1] {
            start = 1;
        }
    }
    let nd = pa2.ndims();
    pa1.pts.extend_from_slice(&pa2.pts[start * nd..]);
    Ok(())
}

/// `lwline_from_lwgeom_array`.
pub fn line_from_geoms(srid: i32, geoms: &[Geom]) -> LwResult<Geom> {
    let hz = geoms.iter().any(|g| g.z);
    let hm = geoms.iter().any(|g| g.m);
    let mut pa = PtArray::new(hz, hm);
    let push = |pa: &mut PtArray, p: [f64; 4]| {
        pa.pts.push(p[0]);
        pa.pts.push(p[1]);
        if hz {
            pa.pts.push(p[2]);
        }
        if hm {
            pa.pts.push(p[3]);
        }
    };
    for g in geoms {
        if g.is_empty() {
            continue;
        }
        match g.typ {
            POINTTYPE => push(&mut pa, pa_point4(pts_of(g).unwrap(), 0)),
            LINETYPE => {
                let src = pts_of(g).unwrap();
                // ptarray_append_ptarray exige la misma dimensionalidad.
                pa_append(&mut pa, src)?;
            }
            MULTIPOINTTYPE => {
                for p in coll_children(g) {
                    if let Some(pp) = pts_of(p) {
                        for i in 0..pp.npoints() {
                            push(&mut pa, pa_point4(pp, i));
                        }
                    }
                }
            }
            t => return lwerr(format!("lwline_from_ptarray: invalid input type: {}", lwtype_name(t))),
        }
    }
    if pa.npoints() > 0 {
        Ok(line_from_pa(srid, pa))
    } else {
        Ok(Geom::empty(LINETYPE, srid, hz, hm))
    }
}

fn closed_2d(pa: &PtArray) -> bool {
    let n = pa.npoints();
    if n <= 1 {
        return n == 1;
    }
    let (a, b) = (pa.point(0), pa.point(n - 1));
    a[0].to_bits() == b[0].to_bits() && a[1].to_bits() == b[1].to_bits()
}

/// `lwpoly_from_lwlines`.
pub fn poly_from_lines(shell: &Geom, holes: &[Geom]) -> LwResult<Geom> {
    let sp = pts_of(shell).unwrap();
    let srid = shell.srid;
    if sp.npoints() < 4 {
        return lwerr("lwpoly_from_lwlines: shell must have at least 4 points");
    }
    if !closed_2d(sp) {
        return lwerr("lwpoly_from_lwlines: shell must be closed");
    }
    let mut rings = vec![sp.clone()];
    for h in holes {
        let hp = pts_of(h).unwrap();
        if h.srid != srid {
            return lwerr("lwpoly_from_lwlines: mixed SRIDs in input lines");
        }
        if hp.npoints() < 4 {
            return lwerr("lwpoly_from_lwlines: holes must have at least 4 points");
        }
        if !closed_2d(hp) {
            return lwerr("lwpoly_from_lwlines: holes must be closed");
        }
        rings.push(hp.clone());
    }
    let (z, m) = (rings[0].z, rings[0].m);
    for r in &rings[1..] {
        if (r.z, r.m) != (z, m) {
            return lwerr("lwpoly_construct: mixed dimensioned rings");
        }
    }
    Ok(Geom { typ: POLYGONTYPE, srid, z, m, body: Body::Rings(rings) })
}

/// `lwcollection_construct` con CHECK_LWGEOM_ZM: todas las geometrías con las mismas banderas ZM.
pub fn check_zm(geoms: &[Geom]) -> LwResult<()> {
    if let Some(f) = geoms.first() {
        let zm = |g: &Geom| (g.z as i32) * 2 + g.m as i32;
        for g in &geoms[1..] {
            if zm(f) != zm(g) {
                return lwerr(format!(
                    "lwcollection_construct: mixed dimension geometries: {}/{}",
                    zm(f),
                    zm(g)
                ));
            }
        }
    }
    Ok(())
}
