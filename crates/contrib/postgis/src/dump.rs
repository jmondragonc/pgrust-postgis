//! ST_Dump, ST_DumpRings, ST_DumpPoints y ST_DumpSegments
//! (`lwgeom_dump.c`, `lwgeom_dumppoints.c`): funciones que devuelven
//! `SETOF geometry_dump (path integer[], geom geometry)`.
//!
//! C produce las filas una a una con una máquina de estados; aquí se calculan
//! todas en la primera llamada y cada llamada entrega una (como `hstore each`).

use datum::Datum;
use types_error::{PgError, PgResult};
use types_fmgr::{byref_result, FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};
use types_tuple::TupleDescData;

use crate::acc;
use crate::lw::*;
use crate::{arg_geom, gser, lwe, wkb};

type Row = (Vec<i32>, Vec<u8>);

fn pgerr<T>(msg: impl Into<String>) -> PgResult<T> {
    Err(Box::new(PgError::error(msg.into())))
}

fn is_coll(g: &Geom) -> bool {
    acc::is_collection(g)
}

fn hex_geom(g: &Geom) -> PgResult<Vec<u8>> {
    // lwgeom_to_hexwkb_buffer(.., WKB_EXTENDED) + geometry_in (typmod -1).
    let hex = wkb::to_hexwkb(g, wkb::WKB_EXTENDED).map_err(lwe)?;
    crate::geometry_in_bytes(&hex, -1, None)
}

fn ser(g: &Geom) -> PgResult<Vec<u8>> {
    gser::serialize(g).map_err(lwe)
}

// --- ST_Dump -----------------------------------------------------------------

fn walk_dump(node: &Geom, path: &mut Vec<i32>, stacklen: usize, root_srid: i32, rows: &mut Vec<Row>) -> PgResult<()> {
    for (i, child) in acc::coll_children(node).iter().enumerate() {
        if !is_coll(child) {
            path.push(i as i32 + 1);
            let mut c = child.clone();
            c.srid = root_srid;
            rows.push((path.clone(), hex_geom(&c)?));
            path.pop();
        } else {
            if stacklen > 32 {
                return pgerr("Unable to dump overly nested collection.");
            }
            path.push(i as i32 + 1);
            walk_dump(child, path, stacklen + 1, root_srid, rows)?;
            path.pop();
        }
    }
    Ok(())
}

fn dump_rows(g: &Geom) -> PgResult<Vec<Row>> {
    let mut rows = Vec::new();
    if g.is_empty() {
        return Ok(rows);
    }
    if !is_coll(g) {
        rows.push((Vec::new(), hex_geom(g)?));
        return Ok(rows);
    }
    walk_dump(g, &mut Vec::new(), 1, g.srid, &mut rows)?;
    Ok(rows)
}

// --- ST_DumpRings ------------------------------------------------------------

fn dump_rings_rows(g: &Geom) -> PgResult<Vec<Row>> {
    let mut rows = Vec::new();
    if let Body::Rings(r) = &g.body {
        for (i, ring) in r.iter().enumerate() {
            let poly = Geom {
                typ: POLYGONTYPE,
                srid: g.srid,
                z: ring.z,
                m: ring.m,
                body: Body::Rings(vec![ring.clone()]),
            };
            rows.push((vec![i as i32], hex_geom(&poly)?));
        }
    }
    Ok(rows)
}

// --- ST_DumpPoints -----------------------------------------------------------

fn walk_points(g: &Geom, path: &mut Vec<i32>, stacklen: usize, rows: &mut Vec<Row>) -> PgResult<()> {
    if !is_coll(g) {
        if g.is_empty() {
            return Ok(());
        }
        match (&g.body, g.typ) {
            (Body::Pts(_), POINTTYPE) => {
                let mut p = path.clone();
                p.push(1);
                rows.push((p, ser(g)?));
            }
            (Body::Pts(pa), LINETYPE | CIRCSTRINGTYPE) => {
                for i in 0..pa.npoints() {
                    let mut p = path.clone();
                    p.push(i as i32 + 1);
                    rows.push((p, ser(&acc::make_point(g.srid, g.z, g.m, &acc::pa_point4(pa, i)))?));
                }
            }
            (Body::Pts(pa), TRIANGLETYPE) => {
                for i in 0..4.min(pa.npoints()) {
                    let mut p = path.clone();
                    p.push(1);
                    p.push(i as i32 + 1);
                    rows.push((p, ser(&acc::make_point(g.srid, g.z, g.m, &acc::pa_point4(pa, i)))?));
                }
            }
            (Body::Rings(rings), POLYGONTYPE) => {
                for (r, pa) in rings.iter().enumerate() {
                    for i in 0..pa.npoints() {
                        let mut p = path.clone();
                        p.push(r as i32 + 1);
                        p.push(i as i32 + 1);
                        rows.push((p, ser(&acc::make_point(g.srid, g.z, g.m, &acc::pa_point4(pa, i)))?));
                    }
                }
            }
            _ => {
                return Err(Box::new(
                    PgError::error(format!("Invalid Geometry type {} passed to ST_DumpPoints()", g.typ))
                        .with_sqlstate(types_error::ERRCODE_DATA_EXCEPTION),
                ))
            }
        }
        return Ok(());
    }
    for (i, child) in acc::coll_children(g).iter().enumerate() {
        if stacklen >= 32 {
            return pgerr("Unable dump overly nested collection");
        }
        path.push(i as i32 + 1);
        walk_points(child, path, stacklen + 1, rows)?;
        path.pop();
    }
    Ok(())
}

// --- ST_DumpSegments ---------------------------------------------------------

fn seg_geom(g: &Geom, pa: &crate::lw::PtArray, start: usize, stride: usize) -> Geom {
    let mut out = PtArray::new(g.z, g.m);
    for k in 0..=stride {
        let p = acc::pa_point4(pa, start + k);
        out.pts.push(p[0]);
        out.pts.push(p[1]);
        if g.z {
            out.pts.push(p[2]);
        }
        if g.m {
            out.pts.push(p[3]);
        }
    }
    let typ = if stride == 1 { LINETYPE } else { CIRCSTRINGTYPE };
    Geom { typ, srid: g.srid, z: g.z, m: g.m, body: Body::Pts(out) }
}

fn walk_segments(g: &Geom, path: &mut Vec<i32>, stacklen: usize, rows: &mut Vec<Row>) -> PgResult<()> {
    if !is_coll(g) {
        if g.is_empty() {
            return Ok(());
        }
        match (&g.body, g.typ) {
            (Body::Pts(pa), LINETYPE) => {
                let mut pt = 0;
                while pt + 1 < pa.npoints() {
                    let mut p = path.clone();
                    p.push(pt as i32 + 1);
                    rows.push((p, ser(&seg_geom(g, pa, pt, 1))?));
                    pt += 1;
                }
            }
            (Body::Pts(pa), CIRCSTRINGTYPE) => {
                let mut pt = 0;
                while pt + 2 < pa.npoints() {
                    let mut p = path.clone();
                    p.push((pt / 2) as i32 + 1);
                    rows.push((p, ser(&seg_geom(g, pa, pt, 2))?));
                    pt += 2;
                }
            }
            (Body::Pts(pa), TRIANGLETYPE) => {
                for pt in 0..3usize {
                    if pt + 1 >= pa.npoints() {
                        break;
                    }
                    let mut p = path.clone();
                    p.push(1);
                    p.push(pt as i32 + 1);
                    rows.push((p, ser(&seg_geom(g, pa, pt, 1))?));
                }
            }
            (Body::Rings(rings), POLYGONTYPE) => {
                for (r, pa) in rings.iter().enumerate() {
                    let mut pt = 0;
                    while pt + 1 < pa.npoints() {
                        let mut p = path.clone();
                        p.push(r as i32 + 1);
                        p.push(pt as i32 + 1);
                        rows.push((p, ser(&seg_geom(g, pa, pt, 1))?));
                        pt += 1;
                    }
                }
            }
            _ => {}
        }
        return Ok(());
    }
    for (i, child) in acc::coll_children(g).iter().enumerate() {
        if stacklen >= 32 {
            return pgerr("Unable dump overly nested collection");
        }
        path.push(i as i32 + 1);
        walk_segments(child, path, stacklen + 1, rows)?;
        path.pop();
    }
    Ok(())
}

// --- Entrega de filas --------------------------------------------------------

fn int_array_datum(mcx: mcx::Mcx<'_>, path: &[i32]) -> PgResult<Datum> {
    let img = if path.is_empty() {
        arrayfuncs::construct::construct_empty_array(mcx, types_core::INT4OID)?
    } else {
        let vals: Vec<Datum> = path.iter().map(|&v| Datum::from_i32(v)).collect();
        datum::array_build::construct_array_image(mcx, &vals, types_core::INT4OID, 4, true, b'i')?
    };
    let d = Datum::from_usize(img.as_ptr() as usize);
    core::mem::forget(img);
    Ok(d)
}

fn form_rows(flinfo: &FmgrInfo, fcinfo: &mut Fcinfo, rows: Vec<Row>) -> PgResult<Vec<Vec<u8>>> {
    let expected_desc = fcinfo.rsinfo_mut().and_then(|rsi| rsi.expectedDesc);
    // SAFETY: expectedDesc lo arma el ejecutor y vive durante la llamada.
    let expected = expected_desc.map(|p| unsafe { p.cast::<TupleDescData<'_>>().as_ref() });
    let mcx = fcinfo.result_mcx();
    let resolved = ::funcapi::get_call_result_type(mcx, flinfo, expected)?;
    if resolved.class != ::funcapi::TypeFuncClass::Composite {
        return pgerr("return type must be a row type");
    }
    let mut desc = resolved.result_tuple_desc.expect("composite result carries a tupdesc");
    if desc.tdtypeid == types_core::RECORDOID && desc.tdtypmod < 0 {
        ::typcache_seams::assign_record_type_typmod::call(&mut desc)?;
    }
    let mut out = ::mcx::std_vec_with_capacity("postgis", rows.len())?;
    for (path, payload) in &rows {
        let arr = int_array_datum(mcx, path)?;
        let mut img = Vec::with_capacity(4 + payload.len());
        img.extend_from_slice(&datum::varlena::set_varsize_4b(4 + payload.len()));
        img.extend_from_slice(payload);
        let g = byref_result(mcx, &img)?;
        let tuple = heaptuple::heap_form_tuple(mcx, &desc, &[arr, g], &[false, false])?;
        out.push(::mcx::std_vec_from_slice("postgis", &tuple.image())?);
    }
    Ok(out)
}

fn srf(
    flinfo: Option<&mut FmgrInfo>,
    fcinfo: &mut Fcinfo,
    name: &str,
    build: impl FnOnce(&mut Fcinfo) -> PgResult<Vec<Row>>,
) -> PgResult<Datum> {
    crate::lw::take_notices();
    let flinfo = flinfo.unwrap_or_else(|| panic!("{name}: resolved FmgrInfo required"));
    if !flinfo.has_fn_extra() {
        let rows = build(fcinfo)?;
        ::funcapi::init_MultiFuncCall(flinfo, fcinfo)?;
        let imgs = form_rows(flinfo, fcinfo, rows)?;
        ::funcapi::per_MultiFuncCall(flinfo).user_fctx = Some(Box::new(imgs));
    }
    let item = {
        let fctx = ::funcapi::per_MultiFuncCall(flinfo);
        let idx = fctx.call_cntr as usize;
        let rows = fctx
            .user_fctx
            .as_ref()
            .expect("rows set at first call")
            .downcast_ref::<Vec<Vec<u8>>>()
            .expect("user_fctx is the row list");
        match rows.get(idx) {
            Some(img) => Some(byref_result(fcinfo.result_mcx(), img)?),
            None => None,
        }
    };
    crate::flush_notices();
    Ok(match item {
        Some(d) => ::funcapi::srf_return_next(flinfo, fcinfo, d),
        None => ::funcapi::srf_return_done(flinfo, fcinfo),
    })
}

fn fc_dump(f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    srf(f, fcinfo, "LWGEOM_dump", |fc| dump_rows(&arg_geom(fc, 0)?))
}

fn fc_dump_rings(f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    srf(f, fcinfo, "LWGEOM_dump_rings", |fc| {
        let b = crate::arg_bytes(fc, 0)?;
        if gser::get_type(&b).map_err(lwe)? as u8 != POLYGONTYPE {
            return pgerr("Input is not a polygon");
        }
        dump_rings_rows(&gser::deserialize(&b).map_err(lwe)?)
    })
}

fn fc_dumppoints(f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    srf(f, fcinfo, "LWGEOM_dumppoints", |fc| {
        let g = arg_geom(fc, 0)?;
        let mut rows = Vec::new();
        if !g.is_empty() {
            walk_points(&g, &mut Vec::new(), 1, &mut rows)?;
        }
        Ok(rows)
    })
}

fn fc_dumpsegments(f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    srf(f, fcinfo, "LWGEOM_dumpsegments", |fc| {
        let g = arg_geom(fc, 0)?;
        let mut rows = Vec::new();
        if !g.is_empty() {
            walk_segments(&g, &mut Vec::new(), 1, &mut rows)?;
        }
        Ok(rows)
    })
}

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "LWGEOM_dump" => fc_dump,
        "LWGEOM_dump_rings" => fc_dump_rings,
        "LWGEOM_dumppoints" => fc_dumppoints,
        "LWGEOM_dumpsegments" => fc_dumpsegments,
        _ => return None,
    })
}
