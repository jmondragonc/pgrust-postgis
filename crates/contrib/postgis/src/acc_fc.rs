//! Funciones SQL de accesores y constructores (`lwgeom_ogc.c`,
//! `lwgeom_functions_basic.c`, `lwgeom_functions_analytic.c`): envoltorios
//! fmgr sobre `acc.rs`.

use datum::Datum;
use types_error::{PgError, PgResult};
use types_fmgr::{FunctionCallInfoBaseData as Fcinfo, PGFunction};

use crate::acc;
use crate::fcutil::gfn;
use crate::lw::*;
use crate::{arg_bytes, arg_geom, gser, lwe, ret_null, ret_varlena};

pub(crate) fn pgerr<T>(msg: impl Into<String>) -> PgResult<T> {
    Err(Box::new(PgError::error(msg.into())))
}

pub(crate) fn ret_ex(fcinfo: &Fcinfo, g: &Geom, force_bbox: bool) -> PgResult<Datum> {
    let b = gser::serialize_ex(g, force_bbox).map_err(lwe)?;
    ret_varlena(fcinfo, &b)
}

pub(crate) fn ret_g(fcinfo: &Fcinfo, g: &Geom) -> PgResult<Datum> {
    ret_ex(fcinfo, g, false)
}

/// ¿Tenía la geometría un `bbox` en memoria en C? (`lwgeom_from_gserialized`
/// lo carga si está almacenado o si `lwgeom_needs_bbox`.)
pub(crate) fn mem_bbox(b: &[u8], g: &Geom) -> bool {
    if let Ok(h) = gser::header(b) {
        if h.has_bbox() {
            return true;
        }
    }
    g.needs_bbox() && !g.is_empty() && calc_gbox(g).is_some()
}

fn ret_opt(fcinfo: &mut Fcinfo, g: Option<Geom>) -> PgResult<Datum> {
    match g {
        Some(g) => ret_g(fcinfo, &g),
        None => Ok(ret_null(fcinfo)),
    }
}

// ---------------------------------------------------------------------------
// Conteos y banderas
// ---------------------------------------------------------------------------

fn numgeometries(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    Ok(Datum::from_i32(acc::count_geometries(&g)))
}
gfn!(fc_numgeometries, numgeometries);

fn nrings(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    Ok(Datum::from_i32(acc::count_rings(&g) as i32))
}
gfn!(fc_nrings, nrings);

fn numpoints_linestring(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    if matches!(g.typ, LINETYPE | CIRCSTRINGTYPE | COMPOUNDTYPE) {
        Ok(Datum::from_i32(g.count_vertices() as i32))
    } else {
        Ok(ret_null(fcinfo))
    }
}
gfn!(fc_numpoints_linestring, numpoints_linestring);

fn dimension(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    let d = acc::dimension(&g).map_err(lwe)?;
    Ok(Datum::from_i32(d))
}
gfn!(fc_dimension, dimension);

fn ndims(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let h = gser::header(&b).map_err(lwe)?;
    Ok(Datum::from_i16(h.ndims() as i16))
}
gfn!(fc_ndims, ndims);

fn zmflag(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let h = gser::header(&b).map_err(lwe)?;
    Ok(Datum::from_i16((h.z() as i16) * 2 + h.m() as i16))
}
gfn!(fc_zmflag, zmflag);

fn hasz(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    Ok(Datum::from_bool(gser::header(&b).map_err(lwe)?.z()))
}
gfn!(fc_hasz, hasz);

fn is_collection_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let t = gser::get_type(&b).map_err(lwe)? as u8;
    Ok(Datum::from_bool(matches!(
        t,
        MULTIPOINTTYPE | MULTILINETYPE | MULTIPOLYGONTYPE | COLLECTIONTYPE | MULTICURVETYPE | MULTISURFACETYPE
    )))
}
gfn!(fc_is_collection, is_collection_fc);

fn hasm(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    Ok(Datum::from_bool(gser::header(&b).map_err(lwe)?.m()))
}
gfn!(fc_hasm, hasm);

fn isclosed(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    Ok(Datum::from_bool(acc::is_closed(&g)))
}
gfn!(fc_isclosed, isclosed);

// ---------------------------------------------------------------------------
// Sub-geometrías
// ---------------------------------------------------------------------------

fn geometryn(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let g = gser::deserialize(&b).map_err(lwe)?;
    let idx = fcinfo.arg_i32(1);
    match acc::extract_geometry_n(&g, idx) {
        None => Ok(ret_null(fcinfo)),
        Some(None) => ret_g(fcinfo, &g),
        Some(Some(s)) => ret_ex(fcinfo, &s, mem_bbox(&b, &g)),
    }
}
gfn!(fc_geometryn, geometryn);

fn numpatches(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    if !matches!(g.typ, TINTYPE | POLYHEDRALSURFACETYPE) {
        return pgerr("ST_NumPatches only supports TIN and PolyhedralSurface geometries");
    }
    let n = if g.is_empty() { 0 } else { acc::coll_children(&g).len() as i32 };
    Ok(Datum::from_i32(n))
}
gfn!(fc_numpatches, numpatches);

fn patchn(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let g = gser::deserialize(&b).map_err(lwe)?;
    if !matches!(g.typ, TINTYPE | POLYHEDRALSURFACETYPE) {
        return pgerr("ST_PatchN only supports TIN and PolyhedralSurface geometries");
    }
    let idx = fcinfo.arg_i32(1) as i64 - 1;
    if g.is_empty() {
        return Ok(ret_null(fcinfo));
    }
    let c = acc::coll_children(&g);
    if idx < 0 || idx >= c.len() as i64 {
        return Ok(ret_null(fcinfo));
    }
    let mut s = c[idx as usize].clone();
    s.srid = g.srid;
    ret_ex(fcinfo, &s, mem_bbox(&b, &g))
}
gfn!(fc_patchn, patchn);

fn line_from_mpoint(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    if gser::get_type(&b).map_err(lwe)? as u8 != MULTIPOINTTYPE {
        return pgerr("makeline: input must be a multipoint");
    }
    let g = gser::deserialize(&b).map_err(lwe)?;
    if g.is_empty() {
        return ret_g(fcinfo, &Geom::empty(LINETYPE, g.srid, g.z, g.m));
    }
    let mut pa = PtArray::new(g.z, g.m);
    for s in acc::coll_children(&g) {
        if s.is_empty() {
            return pgerr("lwgeom_api.c [138] called with n=0 and npoints=0");
        }
        let p = acc::pa_point4(pts_of_pub(s), 0);
        pa.pts.push(p[0]);
        pa.pts.push(p[1]);
        if g.z {
            pa.pts.push(p[2]);
        }
        if g.m {
            pa.pts.push(p[3]);
        }
    }
    ret_g(fcinfo, &acc::line_from_pa(g.srid, pa))
}
gfn!(fc_line_from_mpoint, line_from_mpoint);

fn pts_of_pub(g: &Geom) -> &PtArray {
    match &g.body {
        Body::Pts(p) => p,
        _ => unreachable!("punto"),
    }
}

fn exteriorring(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let g = gser::deserialize(&b).map_err(lwe)?;
    match acc::exterior_ring(&g) {
        None => Ok(ret_null(fcinfo)),
        Some(r) => {
            let force = g.typ != CURVEPOLYTYPE && !g.is_empty() && mem_bbox(&b, &g);
            ret_ex(fcinfo, &r, force)
        }
    }
}
gfn!(fc_exteriorring, exteriorring);

fn numinteriorrings(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    match acc::num_interior_rings(&g) {
        Some(n) => Ok(Datum::from_i32(n)),
        None => Ok(ret_null(fcinfo)),
    }
}
gfn!(fc_numinteriorrings, numinteriorrings);

fn interiorringn(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let n = fcinfo.arg_i32(1);
    if n < 1 {
        return Ok(ret_null(fcinfo));
    }
    let b = arg_bytes(fcinfo, 0)?;
    let ty = gser::get_type(&b).map_err(lwe)? as u8;
    if ty != POLYGONTYPE && ty != CURVEPOLYTYPE {
        return Ok(ret_null(fcinfo));
    }
    let g = gser::deserialize(&b).map_err(lwe)?;
    match acc::interior_ring_n(&g, n) {
        None => Ok(ret_null(fcinfo)),
        Some(r) => ret_ex(fcinfo, &r, g.typ == POLYGONTYPE && mem_bbox(&b, &g)),
    }
}
gfn!(fc_interiorringn, interiorringn);

fn pointn(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    let w = fcinfo.arg_i32(1);
    let p = acc::pointn(&g, w).map_err(lwe)?;
    ret_opt(fcinfo, p)
}
gfn!(fc_pointn, pointn);

fn startpoint(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    match acc::startpoint(&g).map_err(lwe)? {
        None => Ok(ret_null(fcinfo)),
        Some(p) => {
            let pt = acc::make_point(g.srid, g.z, g.m, &p);
            ret_g(fcinfo, &pt)
        }
    }
}
gfn!(fc_startpoint, startpoint);

fn endpoint(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    ret_opt(fcinfo, acc::endpoint(&g))
}
gfn!(fc_endpoint, endpoint);

// ---------------------------------------------------------------------------
// Dimensiones y tipo
// ---------------------------------------------------------------------------

fn force_multi(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let h = gser::header(&b).map_err(lwe)?;
    if h.has_bbox() {
        let ty = gser::get_type(&b).map_err(lwe)? as u8;
        if matches!(
            ty,
            MULTIPOINTTYPE | MULTILINETYPE | MULTIPOLYGONTYPE | COLLECTIONTYPE | MULTICURVETYPE | MULTISURFACETYPE | TINTYPE
        ) {
            return ret_varlena(fcinfo, &b);
        }
    }
    let g = gser::deserialize(&b).map_err(lwe)?;
    ret_g(fcinfo, &acc::as_multi(&g))
}
gfn!(fc_force_multi, force_multi);

fn force_2d(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    if gser::header(&b).map_err(lwe)?.ndims() == 2 {
        return ret_varlena(fcinfo, &b);
    }
    let g = gser::deserialize(&b).map_err(lwe)?;
    ret_g(fcinfo, &acc::force_dims(&g, false, false, 0.0, 0.0))
}
gfn!(fc_force_2d, force_2d);

fn force_3dz(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let z = if fcinfo.nargs < 2 { 0.0 } else { fcinfo.arg_f64(1) };
    let h = gser::header(&b).map_err(lwe)?;
    if h.ndims() == 3 && h.z() {
        return ret_varlena(fcinfo, &b);
    }
    let g = gser::deserialize(&b).map_err(lwe)?;
    ret_g(fcinfo, &acc::force_dims(&g, true, false, z, 0.0))
}
gfn!(fc_force_3dz, force_3dz);

fn force_3dm(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let m = if fcinfo.nargs < 2 { 0.0 } else { fcinfo.arg_f64(1) };
    let h = gser::header(&b).map_err(lwe)?;
    if h.ndims() == 3 && h.m() {
        return ret_varlena(fcinfo, &b);
    }
    let g = gser::deserialize(&b).map_err(lwe)?;
    ret_g(fcinfo, &acc::force_dims(&g, false, true, 0.0, m))
}
gfn!(fc_force_3dm, force_3dm);

fn force_4d(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let (z, m) = if fcinfo.nargs < 3 { (0.0, 0.0) } else { (fcinfo.arg_f64(1), fcinfo.arg_f64(2)) };
    if gser::header(&b).map_err(lwe)?.ndims() == 4 {
        return ret_varlena(fcinfo, &b);
    }
    let g = gser::deserialize(&b).map_err(lwe)?;
    ret_g(fcinfo, &acc::force_dims(&g, true, true, z, m))
}
gfn!(fc_force_4d, force_4d);

fn force_collection(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let h = gser::header(&b).map_err(lwe)?;
    if gser::get_type(&b).map_err(lwe)? as u8 == COLLECTIONTYPE && h.has_bbox() {
        return ret_varlena(fcinfo, &b);
    }
    let g = gser::deserialize(&b).map_err(lwe)?;
    ret_g(fcinfo, &acc::force_collection(&g))
}
gfn!(fc_force_collection, force_collection);

fn reverse(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let mut g = gser::deserialize(&b).map_err(lwe)?;
    let force = mem_bbox(&b, &g);
    acc::reverse_in_place(&mut g);
    ret_ex(fcinfo, &g, force)
}
gfn!(fc_reverse, reverse);

fn flip_coordinates(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let mut g = gser::deserialize(&b).map_err(lwe)?;
    let force = mem_bbox(&b, &g);
    acc::swap_ordinates(&mut g, 0, 1);
    ret_ex(fcinfo, &g, force)
}
gfn!(fc_flip_coordinates, flip_coordinates);

fn boundary(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let g = arg_geom(fcinfo, 0)?;
    let r = acc::boundary(&g).map_err(lwe)?;
    ret_opt(fcinfo, r)
}
gfn!(fc_boundary, boundary);

// ---------------------------------------------------------------------------
// Colecciones
// ---------------------------------------------------------------------------

fn collection_extract(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let extype = if fcinfo.nargs > 1 { fcinfo.arg_i32(1) } else { 0 };
    if !(extype == 0 || extype == POINTTYPE as i32 || extype == LINETYPE as i32 || extype == POLYGONTYPE as i32) {
        return pgerr("ST_CollectionExtract: only point, linestring and polygon may be extracted");
    }
    let b = arg_bytes(fcinfo, 0)?;
    let g = gser::deserialize(&b).map_err(lwe)?;
    if !acc::is_collection(&g) {
        if g.typ as i32 == extype || extype == 0 {
            return ret_varlena(fcinfo, &b);
        }
        let e = Geom::empty(extype as u8, g.srid, g.z, g.m);
        return ret_g(fcinfo, &e);
    }
    let r = acc::collection_extract(&g, extype as u8).map_err(lwe)?;
    let force = !r.is_empty();
    ret_ex(fcinfo, &r, force)
}
gfn!(fc_collection_extract, collection_extract);

fn collection_homogenize(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let g = gser::deserialize(&b).map_err(lwe)?;
    let r = acc::homogenize(&g).map_err(lwe)?;
    let single_multi = !g.is_empty()
        && matches!(
            g.typ,
            MULTIPOINTTYPE
                | MULTILINETYPE
                | MULTIPOLYGONTYPE
                | MULTICURVETYPE
                | MULTISURFACETYPE
                | POLYHEDRALSURFACETYPE
                | TINTYPE
        )
        && acc::coll_children(&g).len() == 1;
    ret_ex(fcinfo, &r, single_multi && mem_bbox(&b, &g))
}
gfn!(fc_collection_homogenize, collection_homogenize);

// ---------------------------------------------------------------------------
// Arrays de geometrías
// ---------------------------------------------------------------------------

/// Imagen del array (cabecera varlena de 4 bytes incluida).
pub(crate) fn arg_array_image(fcinfo: &Fcinfo, i: usize) -> PgResult<Vec<u8>> {
    // SAFETY: argumento no nulo (STRICT) o comprobado por el llamador.
    let v = unsafe { fcinfo.arg_varlena_packed(i)? };
    let p = v.as_ptr();
    // SAFETY: varlena legible en todo su VARSIZE_ANY.
    unsafe {
        let total = types_tuple::varatt::varsize_any(p);
        if types_tuple::varatt::varatt_is_1b(p) {
            let src = core::slice::from_raw_parts(p.add(1), total - 1);
            let mut out = Vec::with_capacity(4 + src.len());
            out.extend_from_slice(&types_tuple::varatt::set_varsize_4b_word((4 + src.len()) as u32).to_ne_bytes());
            out.extend_from_slice(src);
            Ok(out)
        } else {
            Ok(core::slice::from_raw_parts(p, total).to_vec())
        }
    }
}

/// Elementos de un `geometry[]`: carga útil de cada uno o `None` si es NULL.
pub(crate) fn geom_array_elems(image: &[u8]) -> PgResult<Vec<Option<Vec<u8>>>> {
    let scratch = mcx::MemoryContext::new("postgis geometry[]");
    let mcx = scratch.mcx();
    let (elems, nulls) = arrayfuncs::construct::deconstruct_array(mcx, image, -1, false, b'd', true)?;
    let mut out = Vec::with_capacity(elems.len());
    for (d, &isnull) in elems.iter().zip(nulls.iter()) {
        if isnull {
            out.push(None);
            continue;
        }
        let p = d.as_usize() as *const u8;
        // SAFETY: elemento varlena no nulo dentro de `image`.
        let v = unsafe {
            let total = types_tuple::varatt::varsize_any(p);
            let hdr = if types_tuple::varatt::varatt_is_1b(p) { 1 } else { 4 };
            core::slice::from_raw_parts(p.add(hdr), total - hdr).to_vec()
        };
        out.push(Some(v));
    }
    Ok(out)
}

pub(crate) fn array_ndim_items(image: &[u8]) -> usize {
    let (nd, dims, _) = arrayfuncs::foundation::read_dims_lbounds(image);
    if nd <= 0 {
        return 0;
    }
    dims[..nd as usize].iter().map(|&d| d.max(0) as usize).product()
}

fn mixed_srid_ref(func: &str, b: &[u8], srid2: i32) -> PgResult<()> {
    let srid1 = gser::get_srid_from_bytes(b);
    if srid1 != srid2 {
        let t = gser::get_type(b).map_err(lwe)? as u8;
        return pgerr(format!(
            "{}: Operation on mixed SRID geometries {} {} != {}",
            func,
            lwtype_name(t),
            srid1,
            srid2
        ));
    }
    Ok(())
}

/// `LWGEOM_collect` (no estricta).
fn collect(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let n0 = fcinfo.argisnull(0);
    let n1 = fcinfo.argisnull(1);
    if n0 && n1 {
        return Ok(ret_null(fcinfo));
    }
    if n0 {
        let b = arg_bytes(fcinfo, 1)?;
        return ret_varlena(fcinfo, &b);
    }
    if n1 {
        let b = arg_bytes(fcinfo, 0)?;
        return ret_varlena(fcinfo, &b);
    }
    let b1 = arg_bytes(fcinfo, 0)?;
    let b2 = arg_bytes(fcinfo, 1)?;
    crate::pgutil::srid_mismatch(&b1, &b2, "LWGEOM_collect")?;
    let h1 = gser::header(&b1).map_err(lwe)?;
    let h2 = gser::header(&b2).map_err(lwe)?;
    if h1.z() != h2.z() || h1.m() != h2.m() {
        return pgerr("Cannot ST_Collect geometries with differing dimensionality.");
    }
    let srid = gser::get_srid_from_bytes(&b1);
    let g1 = gser::deserialize(&b1).map_err(lwe)?;
    let g2 = gser::deserialize(&b2).map_err(lwe)?;
    let outtype = if g1.typ == g2.typ && !acc::is_collection(&g1) {
        acc::collection_type_of(g1.typ)
    } else {
        COLLECTIONTYPE
    };
    let (z, m) = (g1.z, g1.m);
    let out = Geom {
        typ: outtype,
        srid,
        z,
        m,
        body: Body::Coll(vec![acc::drop_srid(g1), acc::drop_srid(g2)]),
    };
    ret_g(fcinfo, &out)
}
gfn!(fc_collect, collect);

/// Cuerpo de `LWGEOM_collect_garray` sobre elementos ya extraídos.
pub(crate) fn collect_garray_impl(elems: &[Option<Vec<u8>>], nelems: usize) -> PgResult<Option<Geom>> {
    if nelems == 0 {
        return Ok(None);
    }
    let mut geoms: Vec<Geom> = Vec::new();
    let mut srid = SRID_UNKNOWN;
    let mut outtype = 0u8;
    for e in elems {
        let b = match e {
            Some(b) => b,
            None => continue,
        };
        let intype = gser::get_type(b).map_err(lwe)? as u8;
        let mut g = gser::deserialize(b).map_err(lwe)?;
        if geoms.is_empty() {
            srid = g.srid;
        } else {
            mixed_srid_ref("LWGEOM_collect_garray", b, srid)?;
        }
        set_srid_zero(&mut g);
        if outtype == 0 {
            outtype = acc::collection_type_of(intype);
        } else if outtype != COLLECTIONTYPE && acc::collection_type_of(intype) != outtype {
            outtype = COLLECTIONTYPE;
        }
        geoms.push(g);
    }
    if outtype == 0 {
        return Ok(None);
    }
    acc::check_zm(&geoms).map_err(lwe)?;
    let (z, m) = geoms.first().map(|g| (g.z, g.m)).unwrap_or((false, false));
    Ok(Some(Geom { typ: outtype, srid, z, m, body: Body::Coll(geoms) }))
}

fn set_srid_zero(g: &mut Geom) {
    acc::set_srid_deep(g, SRID_UNKNOWN);
}

fn collect_garray(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let image = arg_array_image(fcinfo, 0)?;
    let n = array_ndim_items(&image);
    let elems = geom_array_elems(&image)?;
    match collect_garray_impl(&elems, n)? {
        Some(g) => ret_g(fcinfo, &g),
        None => Ok(ret_null(fcinfo)),
    }
}
gfn!(fc_collect_garray, collect_garray);

fn makeline(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b1 = arg_bytes(fcinfo, 0)?;
    let b2 = arg_bytes(fcinfo, 1)?;
    let t1 = gser::get_type(&b1).map_err(lwe)? as u8;
    let t2 = gser::get_type(&b2).map_err(lwe)? as u8;
    if (t1 != POINTTYPE && t1 != LINETYPE) || (t2 != POINTTYPE && t2 != LINETYPE) {
        return pgerr("Input geometries must be points or lines");
    }
    crate::pgutil::srid_mismatch(&b1, &b2, "LWGEOM_makeline")?;
    let g1 = gser::deserialize(&b1).map_err(lwe)?;
    let g2 = gser::deserialize(&b2).map_err(lwe)?;
    let srid = g1.srid;
    let out = acc::line_from_geoms(srid, &[g1, g2]).map_err(lwe)?;
    ret_g(fcinfo, &out)
}
gfn!(fc_makeline, makeline);

/// Cuerpo de `LWGEOM_makeline_garray`.
pub(crate) fn makeline_garray_impl(elems: &[Option<Vec<u8>>], nelems: usize) -> PgResult<Option<Geom>> {
    if nelems == 0 {
        return Ok(None);
    }
    let mut geoms: Vec<Geom> = Vec::new();
    let mut srid = SRID_UNKNOWN;
    for e in elems {
        let b = match e {
            Some(b) => b,
            None => continue,
        };
        let t = gser::get_type(b).map_err(lwe)? as u8;
        if t != POINTTYPE && t != LINETYPE && t != MULTIPOINTTYPE {
            continue;
        }
        let g = gser::deserialize(b).map_err(lwe)?;
        if geoms.is_empty() {
            srid = g.srid;
        } else {
            mixed_srid_ref("LWGEOM_makeline_garray", b, srid)?;
        }
        geoms.push(g);
    }
    if geoms.is_empty() {
        crate::lw::push_notice("No points or linestrings in input array".to_string());
        return Ok(None);
    }
    Ok(Some(acc::line_from_geoms(srid, &geoms).map_err(lwe)?))
}

fn makeline_garray(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let image = arg_array_image(fcinfo, 0)?;
    let n = array_ndim_items(&image);
    let elems = geom_array_elems(&image)?;
    match makeline_garray_impl(&elems, n)? {
        Some(g) => ret_g(fcinfo, &g),
        None => Ok(ret_null(fcinfo)),
    }
}
gfn!(fc_makeline_garray, makeline_garray);

fn makepoly(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    if gser::get_type(&b).map_err(lwe)? as u8 != LINETYPE {
        return pgerr("Shell is not a line");
    }
    let shell = gser::deserialize(&b).map_err(lwe)?;
    let mut holes = Vec::new();
    if fcinfo.nargs > 1 {
        let image = arg_array_image(fcinfo, 1)?;
        let elems = geom_array_elems(&image)?;
        for (i, e) in elems.iter().enumerate() {
            let hb = match e {
                Some(b) => b,
                // C lee memoria fuera del arreglo (sin bitmap de nulos); su salida habitual es esta.
                None => return pgerr(format!("Hole {} is not a line", i)),
            };
            if gser::get_type(hb).map_err(lwe)? as u8 != LINETYPE {
                return pgerr(format!("Hole {} is not a line", i));
            }
            holes.push(gser::deserialize(hb).map_err(lwe)?);
        }
    }
    let p = acc::poly_from_lines(&shell, &holes).map_err(lwe)?;
    ret_g(fcinfo, &p)
}
gfn!(fc_makepoly, makepoly);

// ---------------------------------------------------------------------------
// Simplificación y retoques
// ---------------------------------------------------------------------------

/// Triángulos compactados en sitio: el prefijo reducido sobre la cola original (largo intacto).
fn pad_tri(orig: &mut Geom, red: &Geom) {
    match (&mut orig.body, &red.body) {
        (Body::Pts(o), Body::Pts(r)) if orig.typ == TRIANGLETYPE => {
            let n = r.pts.len().min(o.pts.len());
            o.pts[..n].copy_from_slice(&r.pts[..n]);
        }
        (Body::Coll(oc), Body::Coll(rc)) => {
            // Los triángulos descartados por vacíos no cambian el recuento si no hubo `modified`.
            for (o, r) in oc.iter_mut().zip(rc.iter()) {
                pad_tri(o, r);
            }
        }
        _ => {}
    }
}

fn simplify2d(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let dist = fcinfo.arg_f64(1);
    let ty = gser::get_type(&b).map_err(lwe)? as u8;
    if ty == POINTTYPE || ty == MULTIPOINTTYPE {
        return ret_varlena(fcinfo, &b);
    }
    let mut preserve = false;
    if fcinfo.nargs > 2 && !fcinfo.argisnull(2) {
        preserve = fcinfo.arg_bool(2);
    }
    let mut g = gser::deserialize(&b).map_err(lwe)?;
    let tri = matches!(g.typ, TRIANGLETYPE | TINTYPE);
    let before = if tri { format!("{:?}", g) } else { String::new() };
    let modified = acc::simplify_in_place(&mut g, dist, preserve).map_err(lwe)?;
    if !modified {
        // C compacta los triángulos sobre el propio datum sin marcar `modified`: la salida
        // es el datum original con esa mutación (cabecera y largo intactos).
        if tri && format!("{:?}", g) != before {
            let hb = gser::header(&b).map_err(lwe)?.has_bbox();
            let mut padded = gser::deserialize(&b).map_err(lwe)?;
            pad_tri(&mut padded, &g);
            return ret_ex(fcinfo, &padded, hb);
        }
        return ret_varlena(fcinfo, &b);
    }
    if g.is_empty() {
        return Ok(ret_null(fcinfo));
    }
    ret_g(fcinfo, &g)
}
gfn!(fc_simplify2d, simplify2d);

fn remove_repeated_points(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let ty = gser::get_type(&b).map_err(lwe)? as u8;
    if ty == POINTTYPE {
        return ret_varlena(fcinfo, &b);
    }
    let mut tol = 0.0;
    if fcinfo.nargs > 1 && !fcinfo.argisnull(1) {
        tol = fcinfo.arg_f64(1);
    }
    let mut g = gser::deserialize(&b).map_err(lwe)?;
    let modified = acc::remove_repeated_in_place(&mut g, tol).map_err(lwe)?;
    if !modified {
        return ret_varlena(fcinfo, &b);
    }
    ret_g(fcinfo, &g)
}
gfn!(fc_remove_repeated_points, remove_repeated_points);

fn snaptogrid(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let mut grid = acc::Grid {
        ipx: fcinfo.arg_f64(1),
        ipy: fcinfo.arg_f64(2),
        xsize: fcinfo.arg_f64(3),
        ysize: fcinfo.arg_f64(4),
        ..Default::default()
    };
    if gser::is_empty(&b).map_err(lwe)? {
        return ret_varlena(fcinfo, &b);
    }
    if grid.xsize == 0.0 && grid.ysize == 0.0 && grid.zsize == 0.0 && grid.msize == 0.0 {
        return ret_varlena(fcinfo, &b);
    }
    let g = gser::deserialize(&b).map_err(lwe)?;
    let force = mem_bbox(&b, &g);
    let mut out = g;
    acc::grid_in_place(&mut out, &mut grid).map_err(lwe)?;
    ret_ex(fcinfo, &out, force)
}
gfn!(fc_snaptogrid, snaptogrid);

fn snaptogrid_pointoff(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    if gser::is_empty(&b).map_err(lwe)? {
        return ret_varlena(fcinfo, &b);
    }
    let pb = arg_bytes(fcinfo, 1)?;
    let pg = gser::deserialize(&pb).map_err(lwe)?;
    if pg.typ != POINTTYPE {
        return pgerr("Offset geometry must be a point");
    }
    let mut grid = acc::Grid {
        xsize: fcinfo.arg_f64(2),
        ysize: fcinfo.arg_f64(3),
        zsize: fcinfo.arg_f64(4),
        msize: fcinfo.arg_f64(5),
        ..Default::default()
    };
    // Un punto vacío no tiene coordenadas: C leería memoria sin inicializar.
    let op = match &pg.body {
        Body::Pts(p) if p.npoints() > 0 => acc::pa_point4(p, 0),
        _ => [f64::NAN; 4],
    };
    grid.ipx = op[0];
    grid.ipy = op[1];
    grid.ipz = if pg.z { op[2] } else { 0.0 };
    grid.ipm = if pg.m { op[3] } else { 0.0 };
    if grid.xsize == 0.0 && grid.ysize == 0.0 && grid.zsize == 0.0 && grid.msize == 0.0 {
        return ret_varlena(fcinfo, &b);
    }
    let g = gser::deserialize(&b).map_err(lwe)?;
    let force = mem_bbox(&b, &g);
    let mut out = g;
    acc::grid_in_place(&mut out, &mut grid).map_err(lwe)?;
    ret_ex(fcinfo, &out, force)
}
gfn!(fc_snaptogrid_pointoff, snaptogrid_pointoff);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "LWGEOM_numgeometries_collection" => fc_numgeometries,
        "LWGEOM_nrings" => fc_nrings,
        "LWGEOM_numpoints_linestring" => fc_numpoints_linestring,
        "LWGEOM_dimension" => fc_dimension,
        "LWGEOM_ndims" => fc_ndims,
        "LWGEOM_zmflag" => fc_zmflag,
        "LWGEOM_hasz" => fc_hasz,
        "ST_IsCollection" => fc_is_collection,
        "LWGEOM_numpatches" => fc_numpatches,
        "LWGEOM_patchn" => fc_patchn,
        "LWGEOM_line_from_mpoint" => fc_line_from_mpoint,
        "LWGEOM_hasm" => fc_hasm,
        "LWGEOM_isclosed" => fc_isclosed,
        "LWGEOM_geometryn_collection" => fc_geometryn,
        "LWGEOM_exteriorring_polygon" => fc_exteriorring,
        "LWGEOM_numinteriorrings_polygon" => fc_numinteriorrings,
        "LWGEOM_interiorringn_polygon" => fc_interiorringn,
        "LWGEOM_pointn_linestring" => fc_pointn,
        "LWGEOM_startpoint_linestring" => fc_startpoint,
        "LWGEOM_endpoint_linestring" => fc_endpoint,
        "LWGEOM_force_multi" => fc_force_multi,
        "LWGEOM_force_2d" => fc_force_2d,
        "LWGEOM_force_3dz" => fc_force_3dz,
        "LWGEOM_force_3dm" => fc_force_3dm,
        "LWGEOM_force_4d" => fc_force_4d,
        "LWGEOM_force_collection" => fc_force_collection,
        "LWGEOM_reverse" => fc_reverse,
        "ST_FlipCoordinates" => fc_flip_coordinates,
        "boundary" => fc_boundary,
        "ST_CollectionExtract" => fc_collection_extract,
        "ST_CollectionHomogenize" => fc_collection_homogenize,
        "LWGEOM_collect" => fc_collect,
        "LWGEOM_collect_garray" => fc_collect_garray,
        "LWGEOM_makeline" => fc_makeline,
        "LWGEOM_makeline_garray" => fc_makeline_garray,
        "LWGEOM_makepoly" => fc_makepoly,
        "LWGEOM_simplify2d" => fc_simplify2d,
        "ST_RemoveRepeatedPoints" => fc_remove_repeated_points,
        "LWGEOM_snaptogrid" => fc_snaptogrid,
        "LWGEOM_snaptogrid_pointoff" => fc_snaptogrid_pointoff,
        _ => return crate::dump::lookup(name).or_else(|| crate::agg::lookup(name)),
    })
}
