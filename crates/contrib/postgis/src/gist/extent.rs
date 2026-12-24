//! `ST_EstimatedExtent` (`gserialized_estimated_extent` y `geometry_estimated_extent`).
//!
//! Con un índice GiST espacial sobre la columna lee la página raíz del índice y
//! une sus llaves; sin índice usa el extent de las estadísticas de ANALYZE
//! (`gserialized_analyze_nd`). Para geography convierte la caja geocéntrica a
//! una caja plana lon/lat.

use datum::Datum;
use types_core::Oid;
use types_error::PgResult;
use types_fmgr::{FmgrInfo, FunctionCallInfoBaseData as Fcinfo};

use super::bbox::{gidx_from_bytes, gidx_is_unknown, gidx_merge, Box2df, Gidx};
use super::elog_error;
use super::estimate::get_nd_stats_by_name;
use crate::boxes::Box2d;
use crate::geography::geodetic::{gbox_geocentric_get_gbox_cartesian, GB};

const GIST_AM_OID: Oid = 783;
const FLAG_Z: u16 = 0x01;
const FLAG_M: u16 = 0x02;
/// `TUPLE_IS_INVALID`: posid de un `t_tid` de tupla GiST inválida.
const TUPLE_IS_INVALID: u16 = 0xfffe;
const BLCKSZ: usize = 8192;

enum Keys {
    D2(Box2df),
    Nd(Gidx),
}

/// Clave de índice (1-based) de `attnum` en el índice, si es un índice GiST con
/// llaves `box2df` o `gidx`. Devuelve (índice, columna del índice, es 2D).
fn table_get_spatial_index(
    fcinfo: &Fcinfo,
    table_oid: Oid,
    attnum: i16,
) -> PgResult<Option<(Oid, i16, bool)>> {
    let mcx = fcinfo.result_mcx();
    let list = relcache_seams::relation_get_index_list::call(mcx, table_oid)?;
    for index_oid in list.iter().copied() {
        let rel = relation::relation_open(mcx, index_oid, types_rel::AccessShareLock)?;
        let (idx_attnum, is_gist, keytype) = {
            let mut idx_attnum = 0i16;
            if let Some(ix) = rel.rd_index.as_ref() {
                for (i, k) in ix.indkey.iter().enumerate() {
                    if *k == attnum {
                        idx_attnum = (i + 1) as i16;
                        break;
                    }
                }
            }
            let is_gist = rel.rd_rel.relam == GIST_AM_OID;
            let keytype = if idx_attnum > 0 && is_gist {
                rel.rd_att.attr((idx_attnum - 1) as usize).atttypid
            } else {
                0
            };
            (idx_attnum, is_gist, keytype)
        };
        rel.close(types_rel::AccessShareLock)?;
        if idx_attnum == 0 || !is_gist {
            continue;
        }
        let Some(nsp) = syscache_seams::pg_type_typnamespace::call(keytype)? else {
            continue;
        };
        let b2d = syscache_seams::lookup_pg_type_oid_by_name::call("box2df", nsp)?;
        let gdx = syscache_seams::lookup_pg_type_oid_by_name::call("gidx", nsp)?;
        if b2d != 0 && keytype == b2d {
            return Ok(Some((index_oid, idx_attnum, true)));
        }
        if gdx != 0 && keytype == gdx {
            return Ok(Some((index_oid, idx_attnum, false)));
        }
    }
    Ok(None)
}

/// Une las llaves de la página raíz del índice (`spatial_index_read_extent`).
fn spatial_index_read_extent(
    fcinfo: &Fcinfo,
    idx_oid: Oid,
    idx_attnum: i16,
    is_2d: bool,
) -> PgResult<Option<Box2d>> {
    let mcx = fcinfo.result_mcx();
    let rel = relation::relation_open(mcx, idx_oid, types_rel::AccessShareLock)?;
    let buf = bufmgr::ReadBufferExtended(
        &rel,
        types_core::ForkNumber::MAIN_FORKNUM,
        0,
        types_storage::storage::ReadBufferMode::Normal,
        None,
    )?;
    bufmgr::LockBuffer(buf, bufmgr::BUFFER_LOCK_SHARE)?;
    let ptr = bufmgr::BufferGetPagePtr(buf);
    let mut page = vec![0u8; BLCKSZ];
    // SAFETY: página fijada y bloqueada, BLCKSZ bytes legibles.
    unsafe {
        core::ptr::copy_nonoverlapping(ptr.as_ptr(), page.as_mut_ptr(), BLCKSZ);
    }
    bufmgr::UnlockReleaseBuffer(buf)?;

    let lower = u16::from_le_bytes([page[12], page[13]]) as usize;
    let max_off = if lower <= 24 { 0 } else { (lower - 24) / 4 };
    let mut bounds: Option<Keys> = None;
    for off in 1..=max_off {
        let ip = 24 + (off - 1) * 4;
        let w = u32::from_le_bytes(page[ip..ip + 4].try_into().unwrap());
        let lp_off = (w & 0x7fff) as usize;
        let itup = &page[lp_off..];
        // t_tid.ip_posid está en los bytes 4..6.
        let posid = u16::from_le_bytes([itup[4], itup[5]]);
        if posid == TUPLE_IS_INVALID {
            continue;
        }
        let mut isnull = false;
        // SAFETY: la tupla está dentro de la copia de la página.
        let d = unsafe {
            nbtree::itup::index_getattr(itup.as_ptr(), idx_attnum, rel.rd_att.as_ref(), &mut isnull)
        };
        if isnull {
            continue;
        }
        if is_2d {
            // SAFETY: llave box2df de 16 bytes.
            let raw = unsafe { core::slice::from_raw_parts(d.as_usize() as *const u8, 16) };
            let b = Box2df::from_bytes(raw);
            match &mut bounds {
                Some(Keys::D2(u)) => u.merge(&b),
                _ => bounds = Some(Keys::D2(b)),
            }
        } else {
            let raw = crate::gist::datum_payload(fcinfo, d)?;
            let b = gidx_from_bytes(&raw);
            match &mut bounds {
                Some(Keys::Nd(u)) => gidx_merge(u, &b),
                _ => bounds = Some(Keys::Nd(b)),
            }
        }
    }
    rel.close(types_rel::AccessShareLock)?;

    Ok(match bounds {
        Some(Keys::D2(b)) => {
            if b.is_empty() {
                None
            } else {
                Some(Box2d {
                    xmin: b.xmin as f64,
                    xmax: b.xmax as f64,
                    ymin: b.ymin as f64,
                    ymax: b.ymax as f64,
                    ..Default::default()
                })
            }
        }
        Some(Keys::Nd(g)) => {
            if gidx_is_unknown(&g) {
                None
            } else {
                let ndims = super::bbox::gidx_ndims(&g);
                let mut flags = 0u16;
                if ndims > 2 {
                    flags |= FLAG_Z;
                }
                if ndims > 3 {
                    flags |= FLAG_M;
                }
                let mut b = Box2d {
                    flags,
                    xmin: g[0] as f64,
                    xmax: g[1] as f64,
                    ymin: g[2] as f64,
                    ymax: g[3] as f64,
                    ..Default::default()
                };
                if flags & FLAG_Z != 0 {
                    b.zmin = g[4] as f64;
                    b.zmax = g[5] as f64;
                }
                if flags & FLAG_M != 0 {
                    b.mmin = g[6] as f64;
                    b.mmax = g[7] as f64;
                }
                Some(b)
            }
        }
        None => None,
    })
}

/// `_postgis_gserialized_index_extent`: la caja de la raíz del índice espacial.
pub(super) fn fc_index_extent(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let table = fcinfo.arg_oid(0);
    if table == 0 {
        return Ok(crate::ret_null(fcinfo));
    }
    let col = text_arg(fcinfo, 1)?;
    let attnum = lsyscache::get_attnum(table, &col)?;
    if attnum == 0 {
        return Ok(crate::ret_null(fcinfo));
    }
    let Some((idx, idx_attnum, is_2d)) = table_get_spatial_index(fcinfo, table, attnum)? else {
        return Ok(crate::ret_null(fcinfo));
    };
    match spatial_index_read_extent(fcinfo, idx, idx_attnum, is_2d)? {
        Some(b) => types_fmgr::byref_result(fcinfo.result_mcx(), &b.to_bytes()),
        None => Ok(crate::ret_null(fcinfo)),
    }
}

fn text_arg(fcinfo: &Fcinfo, i: usize) -> PgResult<String> {
    Ok(String::from_utf8_lossy(&crate::arg_bytes(fcinfo, i)?).into_owned())
}

pub(super) fn fc_estimated_extent(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let nargs = fcinfo.nargs();
    if !(2..=4).contains(&nargs) {
        return Err(elog_error("ST_EstimatedExtent() called with wrong number of arguments"));
    }
    let only_parent = nargs == 4 && fcinfo.arg_bool(3);
    let (tbl, nsp_tbl, col) = if nargs >= 3 {
        let nsp = text_arg(fcinfo, 0)?;
        let tbl = text_arg(fcinfo, 1)?;
        let col = text_arg(fcinfo, 2)?;
        let nsp_tbl = format!("\"{nsp}\".\"{tbl}\"");
        (tbl, nsp_tbl, col)
    } else {
        let tbl = text_arg(fcinfo, 0)?;
        let col = text_arg(fcinfo, 1)?;
        let nsp_tbl = format!("\"{tbl}\"");
        (tbl, nsp_tbl, col)
    };

    let mcx = fcinfo.result_mcx();
    let tbl_oid = adt_regproc::regclassin(mcx, &nsp_tbl, None)?.unwrap_or(0);
    if tbl_oid == 0 {
        return Err(elog_error(format!("cannot lookup table {nsp_tbl}")));
    }
    let attnum = lsyscache::get_attnum(tbl_oid, &col)?;
    if attnum == 0 {
        return Err(elog_error(format!("column {nsp_tbl}.\"{col}\" does not exist")));
    }
    let atttypid = lsyscache::get_atttype(tbl_oid, attnum)?;
    let typ_nsp = syscache_seams::pg_type_typnamespace::call(atttypid)?.unwrap_or(0);
    let geography_oid = syscache_seams::lookup_pg_type_oid_by_name::call("geography", typ_nsp)?;
    let geometry_oid = syscache_seams::lookup_pg_type_oid_by_name::call("geometry", typ_nsp)?;
    if atttypid != geography_oid && atttypid != geometry_oid {
        return Err(elog_error(format!(
            "column {nsp_tbl}.\"{col}\" must be a geometry or geography"
        )));
    }
    let is_geog = atttypid == geography_oid;

    let gbox: Box2d = if let Some((idx_oid, idx_attnum, is_2d)) =
        table_get_spatial_index(fcinfo, tbl_oid, attnum)?
    {
        match spatial_index_read_extent(fcinfo, idx_oid, idx_attnum, is_2d)? {
            Some(b) => b,
            None => return Ok(crate::ret_null(fcinfo)),
        }
    } else {
        let stats_mode = if is_geog { 3 } else { 2 };
        let st = get_nd_stats_by_name(fcinfo, tbl_oid, &col, stats_mode, only_parent)?;
        let Some(st) = st else {
            crate::warning(&format!("stats for \"{tbl}.{col}\" do not exist"), "gserialized_estimated_extent");
            return Ok(crate::ret_null(fcinfo));
        };
        let e = st.extent_pub();
        let mut b = Box2d {
            xmin: e.min[0] as f64,
            xmax: e.max[0] as f64,
            ymin: e.min[1] as f64,
            ymax: e.max[1] as f64,
            ..Default::default()
        };
        if stats_mode != 2 {
            b.flags |= FLAG_Z;
            b.zmin = e.min[2] as f64;
            b.zmax = e.max[2] as f64;
        }
        b
    };

    let out = if is_geog {
        let (xmin, ymin, xmax, ymax) = gbox_geocentric_get_gbox_cartesian(&GB {
            xmin: gbox.xmin,
            xmax: gbox.xmax,
            ymin: gbox.ymin,
            ymax: gbox.ymax,
            zmin: gbox.zmin,
            zmax: gbox.zmax,
        });
        Box2d { xmin, xmax, ymin, ymax, ..Default::default() }
    } else {
        gbox
    };
    types_fmgr::byref_result(fcinfo.result_mcx(), &out.to_bytes())
}
