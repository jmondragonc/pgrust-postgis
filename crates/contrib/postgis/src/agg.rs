//! Agregados de geometrías (`lwgeom_accum.c`, `lwgeom_union.c`): ST_Collect,
//! ST_MakeLine y ST_Union(geometry [, gridSize]) con su ruta paralela
//! (transición, combinación, serialización, deserialización y final).
//!
//! El estado `internal` es un búfer de elementos con prefijo de longitud que
//! vive en el contexto de memoria del agregado (como la lista de C).

use core::alloc::Layout;
use core::ptr::NonNull;

use datum::Datum;
use mcx::{Allocator, Mcx};
use types_error::{PgError, PgResult};
use types_fmgr::{FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};

use crate::acc_fc;
use crate::{arg_bytes, ret_null};

const NULL_ITEM: u32 = u32::MAX;

#[repr(C)]
pub struct AggBuf {
    data: *mut u8,
    len: usize,
    cap: usize,
    grid: f64,
    count: usize,
}

const _: () = assert!(!core::mem::needs_drop::<AggBuf>());

fn pgerr<T>(msg: impl Into<String>) -> PgResult<T> {
    Err(Box::new(PgError::error(msg.into())))
}

fn new_state(mcx: Mcx<'_>) -> PgResult<*mut AggBuf> {
    let layout = Layout::new::<AggBuf>();
    let raw = Allocator::allocate(&mcx, layout).map_err(|_| mcx.oom(layout.size()))?;
    let p = raw.cast::<AggBuf>().as_ptr();
    // SAFETY: asignación recién hecha con el diseño exacto.
    unsafe { p.write(AggBuf { data: core::ptr::null_mut(), len: 0, cap: 0, grid: -1.0, count: 0 }) };
    Ok(p)
}

impl AggBuf {
    fn reserve(&mut self, mcx: Mcx<'_>, extra: usize) -> PgResult<()> {
        let need = self.len + extra;
        if need <= self.cap {
            return Ok(());
        }
        let newcap = need.max(self.cap * 2).max(256);
        let new_layout = Layout::from_size_align(newcap, 1).unwrap();
        let ptr = if self.cap == 0 {
            Allocator::allocate(&mcx, new_layout).map_err(|_| mcx.oom(newcap))?.cast::<u8>().as_ptr()
        } else {
            let old = Layout::from_size_align(self.cap, 1).unwrap();
            // SAFETY: `data` es el búfer propio de este estado con el diseño `old`.
            unsafe { Allocator::grow(&mcx, NonNull::new_unchecked(self.data), old, new_layout) }
                .map_err(|_| mcx.oom(newcap))?
                .cast::<u8>()
                .as_ptr()
        };
        self.data = ptr;
        self.cap = newcap;
        Ok(())
    }

    fn write(&mut self, bytes: &[u8]) {
        // SAFETY: `reserve` dejó espacio para `bytes.len()` más.
        unsafe { core::ptr::copy_nonoverlapping(bytes.as_ptr(), self.data.add(self.len), bytes.len()) };
        self.len += bytes.len();
    }

    fn push(&mut self, mcx: Mcx<'_>, item: Option<&[u8]>) -> PgResult<()> {
        let n = item.map(|b| b.len()).unwrap_or(0);
        self.reserve(mcx, 4 + n)?;
        let tag = match item {
            Some(b) => b.len() as u32,
            None => NULL_ITEM,
        };
        self.write(&tag.to_le_bytes());
        if let Some(b) = item {
            self.write(b);
        }
        self.count += 1;
        Ok(())
    }

    fn bytes(&self) -> &[u8] {
        if self.len == 0 {
            return &[];
        }
        // SAFETY: data..data+len está inicializado por `write`.
        unsafe { core::slice::from_raw_parts(self.data, self.len) }
    }

    pub(crate) fn items(&self) -> Vec<Option<Vec<u8>>> {
        let b = self.bytes();
        let mut out = Vec::with_capacity(self.count);
        let mut pos = 0;
        while pos + 4 <= b.len() {
            let tag = u32::from_le_bytes(b[pos..pos + 4].try_into().unwrap());
            pos += 4;
            if tag == NULL_ITEM {
                out.push(None);
            } else {
                out.push(Some(b[pos..pos + tag as usize].to_vec()));
                pos += tag as usize;
            }
        }
        out
    }
}

pub(crate) fn agg_mcx<'a>(fcinfo: &Fcinfo, name: &str) -> PgResult<Mcx<'a>> {
    // SAFETY: el contexto de agregado dura toda la llamada.
    match unsafe { fcinfo.agg_context() } {
        Some(m) => Ok(m),
        None => pgerr(format!("{} called in non-aggregate context", name)),
    }
}

pub(crate) fn state_arg(fcinfo: &Fcinfo, i: usize) -> Option<*mut AggBuf> {
    if fcinfo.argisnull(i) {
        None
    } else {
        Some(fcinfo.arg(i).as_usize() as *mut AggBuf)
    }
}

impl AggBuf {
    /// Primer argumento extra del agregado.
    pub(crate) fn extra(&self) -> f64 {
        self.grid
    }
}

fn ret_state(p: *mut AggBuf) -> Datum {
    Datum::from_usize(p as usize)
}

// --- ST_Collect / ST_MakeLine ------------------------------------------------

fn accum_transfn(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    crate::lw::take_notices();
    let mcx = agg_mcx(fcinfo, "pgis_geometry_accum_transfn")?;
    let st = match state_arg(fcinfo, 0) {
        Some(p) => p,
        None => {
            let p = new_state(mcx)?;
            // Argumento extra del primer valor (`state->data[0]` en C; NULL = 0).
            if fcinfo.nargs > 2 {
                // SAFETY: estado recién creado.
                unsafe { (*p).grid = if fcinfo.argisnull(2) { 0.0 } else { fcinfo.arg_f64(2) } };
            }
            p
        }
    };
    // SAFETY: estado vivo en el contexto del agregado.
    let s = unsafe { &mut *st };
    if fcinfo.argisnull(1) {
        s.push(mcx, None)?;
    } else {
        let b = arg_bytes(fcinfo, 1)?;
        s.push(mcx, Some(&b))?;
    }
    Ok(ret_state(st))
}

fn collect_finalfn(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    crate::lw::take_notices();
    let st = match state_arg(fcinfo, 0) {
        Some(p) => p,
        None => return Ok(ret_null(fcinfo)),
    };
    // SAFETY: estado vivo.
    let s = unsafe { &*st };
    let items = s.items();
    let r = acc_fc::collect_garray_impl(&items, items.len())?;
    crate::flush_notices();
    match r {
        Some(g) => acc_fc::ret_g(fcinfo, &g),
        None => Ok(ret_null(fcinfo)),
    }
}

fn makeline_finalfn(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    crate::lw::take_notices();
    let st = match state_arg(fcinfo, 0) {
        Some(p) => p,
        None => return Ok(ret_null(fcinfo)),
    };
    // SAFETY: estado vivo.
    let s = unsafe { &*st };
    let items = s.items();
    let r = acc_fc::makeline_garray_impl(&items, items.len());
    crate::flush_notices();
    match r? {
        Some(g) => acc_fc::ret_g(fcinfo, &g),
        None => Ok(ret_null(fcinfo)),
    }
}

// --- ST_Union ----------------------------------------------------------------

#[cfg(feature = "geos")]
mod uni {
    use super::*;
    use crate::lw::*;
    use crate::{gser, lwe};

    pub fn transfn(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
        let mcx = agg_mcx(fcinfo, "pgis_geometry_union_parallel_transfn")?;
        let st = match state_arg(fcinfo, 0) {
            Some(p) => p,
            None => new_state(mcx)?,
        };
        // SAFETY: estado vivo en el contexto del agregado.
        let s = unsafe { &mut *st };
        let gser_arg = if fcinfo.argisnull(1) { None } else { Some(arg_bytes(fcinfo, 1)?) };
        if fcinfo.nargs > 2 && !fcinfo.argisnull(2) {
            let grid = fcinfo.arg_f64(2);
            if grid > 0.0 {
                s.grid = grid;
            }
        }
        if let Some(b) = gser_arg {
            s.push(mcx, Some(&b))?;
        }
        Ok(ret_state(st))
    }

    pub fn combinefn(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
        let mcx = agg_mcx(fcinfo, "pgis_geometry_union_parallel_combinefn")?;
        let s1 = state_arg(fcinfo, 0);
        let s2 = state_arg(fcinfo, 1);
        match (s1, s2) {
            (Some(a), Some(b)) => {
                // SAFETY: dos estados vivos distintos.
                let (a_ref, b_ref) = unsafe { (&mut *a, &*b) };
                if a_ref.count > 0 && b_ref.count > 0 {
                    a_ref.reserve(mcx, b_ref.len)?;
                    a_ref.write(b_ref.bytes());
                    a_ref.count += b_ref.count;
                } else if b_ref.count > 0 {
                    a_ref.grid = b_ref.grid;
                    a_ref.reserve(mcx, b_ref.len)?;
                    a_ref.write(b_ref.bytes());
                    a_ref.count = b_ref.count;
                }
                Ok(ret_state(a))
            }
            (None, Some(b)) => Ok(ret_state(b)),
            (Some(a), None) => Ok(ret_state(a)),
            (None, None) => Ok(ret_null(fcinfo)),
        }
    }

    pub fn serialfn(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
        let _ = agg_mcx(fcinfo, "pgis_geometry_union_parallel_serialfn")?;
        let st = fcinfo.arg(0).as_usize() as *const AggBuf;
        // SAFETY: estado vivo (función estricta).
        let s = unsafe { &*st };
        let mut payload = Vec::with_capacity(8 + s.len + 4 * s.count);
        payload.extend_from_slice(&s.grid.to_ne_bytes());
        for it in s.items().into_iter().flatten() {
            payload.extend_from_slice(&datum::varlena::set_varsize_4b(4 + it.len()));
            payload.extend_from_slice(&it);
        }
        crate::ret_varlena(fcinfo, &payload)
    }

    pub fn deserialfn(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
        let mcx = agg_mcx(fcinfo, "pgis_geometry_union_parallel_deserialfn")?;
        let b = arg_bytes(fcinfo, 0)?;
        let st = new_state(mcx)?;
        // SAFETY: estado recién creado.
        let s = unsafe { &mut *st };
        if b.len() < 8 {
            return pgerr("pgis_geometry_union_parallel_deserialfn: invalid serialized state");
        }
        s.grid = f64::from_ne_bytes(b[0..8].try_into().unwrap());
        let mut pos = 8;
        while pos < b.len() {
            if pos + 4 > b.len() {
                return pgerr("pgis_geometry_union_parallel_deserialfn: invalid serialized state");
            }
            let hdr = u32::from_ne_bytes(b[pos..pos + 4].try_into().unwrap());
            let size = (hdr >> 2) as usize;
            if size < 4 || pos + size > b.len() {
                return pgerr("pgis_geometry_union_parallel_deserialfn: invalid serialized state");
            }
            s.push(mcx, Some(&b[pos + 4..pos + size]))?;
            pos += size;
        }
        Ok(ret_state(st))
    }

    pub fn finalfn(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
        crate::lw::take_notices();
        let _ = agg_mcx(fcinfo, "pgis_geometry_union_parallel_finalfn")?;
        let st = fcinfo.arg(0).as_usize() as *const AggBuf;
        // SAFETY: estado vivo (función estricta).
        let s = unsafe { &*st };
        let items = s.items();
        let r = list_union(&items, s.grid);
        crate::flush_notices();
        match r? {
            Some(g) => acc_fc::ret_g(fcinfo, &g),
            None => Ok(ret_null(fcinfo)),
        }
    }

    /// `gserialized_list_union`.
    fn list_union(items: &[Option<Vec<u8>>], grid: f64) -> PgResult<Option<Geom>> {
        if items.is_empty() {
            return Ok(None);
        }
        let mut geoms = Vec::new();
        let mut srid = SRID_UNKNOWN;
        let mut first = true;
        let mut empty_type = 0u8;
        let mut has_z = false;
        for it in items.iter().flatten() {
            let g = gser::deserialize(it).map_err(lwe)?;
            if !g.is_empty() {
                if first {
                    srid = g.srid;
                    has_z = g.z;
                    first = false;
                }
                geoms.push(g);
            } else {
                if g.typ > empty_type {
                    empty_type = g.typ;
                }
                if srid == SRID_UNKNOWN {
                    srid = g.srid;
                }
            }
        }
        if !geoms.is_empty() {
            crate::acc::check_zm(&geoms).map_err(lwe)?;
            let (z, m) = (geoms[0].z, geoms[0].m);
            let col = Geom { typ: COLLECTIONTYPE, srid, z, m, body: Body::Coll(geoms) };
            let r = crate::geos::ops::lw_unaryunion(&col, grid).map_err(lwe)?;
            return Ok(Some(r));
        }
        if empty_type > 0 {
            return Ok(Some(Geom::empty(empty_type, srid, has_z, false)));
        }
        Ok(None)
    }
}

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "pgis_geometry_accum_transfn" => accum_transfn,
        "pgis_geometry_collect_finalfn" => collect_finalfn,
        "pgis_geometry_makeline_finalfn" => makeline_finalfn,
        #[cfg(feature = "geos")]
        "pgis_geometry_union_parallel_transfn" => uni::transfn,
        #[cfg(feature = "geos")]
        "pgis_geometry_union_parallel_combinefn" => uni::combinefn,
        #[cfg(feature = "geos")]
        "pgis_geometry_union_parallel_serialfn" => uni::serialfn,
        #[cfg(feature = "geos")]
        "pgis_geometry_union_parallel_deserialfn" => uni::deserialfn,
        #[cfg(feature = "geos")]
        "pgis_geometry_union_parallel_finalfn" => uni::finalfn,
        _ => return None,
    })
}
