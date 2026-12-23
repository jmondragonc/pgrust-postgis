//! Índices y estimadores de PostGIS: cajas (`box2d`/`box3d`/`box2df`/`gidx`),
//! operadores de caja, clases de operadores GiST 2D y ND, ordenación btree
//! con curva de Hilbert, hash y estimación de selectividad.

pub mod bbox;
pub mod btree;
pub mod estimate;
pub mod extent;
pub mod gist2d;
pub mod gistnd;
pub mod ops;

use datum::Datum;
use types_error::{PgError, PgResult};
use types_fmgr::{byref_result, FunctionCallInfoBaseData as Fcinfo, PGFunction};
use types_gist::GISTENTRY;

/// Busca un símbolo implementado por este módulo.
pub fn lookup(name: &str) -> Option<PGFunction> {
    match name {
        "_postgis_gserialized_index_extent" => return Some(extent::fc_index_extent),
        _ => {}
    }
    if let Some(f) = crate::boxes::lookup(name) {
        return Some(f);
    }
    if let Some(f) = ops::lookup(name) {
        return Some(f);
    }
    if let Some(f) = btree::lookup(name) {
        return Some(f);
    }
    if let Some(f) = gist2d::lookup(name) {
        return Some(f);
    }
    if let Some(f) = gistnd::lookup(name) {
        return Some(f);
    }
    estimate::lookup(name)
}

/// Registra los estimadores de selectividad en el planificador.
pub fn register_estimators() {
    estimate::register();
}

// ---------------------------------------------------------------------------
// Utilidades comunes del protocolo GiST
// ---------------------------------------------------------------------------

/// SAFETY: protocolo GiST: el argumento `i` es un `GISTENTRY *` vivo.
pub(crate) unsafe fn entry_arg<'a>(fcinfo: &Fcinfo, i: usize) -> &'a GISTENTRY {
    unsafe { &*(fcinfo.arg(i).as_usize() as *const GISTENTRY) }
}

pub(crate) fn entry_result(fcinfo: &Fcinfo, e: &GISTENTRY) -> PgResult<Datum> {
    // SAFETY: copia de bytes de un struct POD al contexto del resultado.
    let bytes = unsafe {
        core::slice::from_raw_parts((e as *const GISTENTRY).cast::<u8>(), core::mem::size_of::<GISTENTRY>())
    };
    byref_result(fcinfo.result_mcx(), bytes)
}

/// Carga útil (sin cabecera varlena) de un datum `geometry`/`gidx`.
pub(crate) fn datum_payload(fcinfo: &Fcinfo, d: Datum) -> PgResult<Vec<u8>> {
    // SAFETY: el datum es un varlena vivo no nulo (clave de índice o argumento).
    let v = unsafe { types_fmgr::datum_varlena_packed(d, fcinfo.result_mcx())? };
    Ok(v.data().to_vec())
}

/// Bytes de una clave de longitud fija apuntada por el datum.
pub(crate) fn datum_fixed(d: Datum, n: usize) -> Vec<u8> {
    // SAFETY: tipo de longitud fija por catálogo; puntero no nulo.
    unsafe { core::slice::from_raw_parts(d.as_usize() as *const u8, n).to_vec() }
}

/// Imagen varlena (cabecera de 4 bytes) como datum en el contexto del resultado.
pub(crate) fn varlena_datum(fcinfo: &Fcinfo, payload: &[u8]) -> PgResult<Datum> {
    let mut img = Vec::with_capacity(4 + payload.len());
    img.extend_from_slice(&datum::varlena::set_varsize_4b(4 + payload.len()));
    img.extend_from_slice(payload);
    byref_result(fcinfo.result_mcx(), &img)
}

pub(crate) fn elog_error(msg: impl Into<String>) -> Box<PgError> {
    Box::new(PgError::error(msg.into()))
}

/// `pack_float`: empaqueta un indicador de "reino" en el exponente de un float
/// positivo.
pub(crate) fn pack_float(value: f32, realm: u8) -> f32 {
    let bits = value.to_bits();
    let v = bits & 0x7fff_ffff;
    let nv = (v >> 1) & 0x3fff_ffff;
    f32::from_bits((bits & 0x8000_0000) | ((realm as u32 & 1) << 30) | nv)
}

// Números de estrategia (access/stratnum.h).
pub(crate) const RT_LEFT: u16 = 1;
pub(crate) const RT_OVER_LEFT: u16 = 2;
pub(crate) const RT_OVERLAP: u16 = 3;
pub(crate) const RT_OVER_RIGHT: u16 = 4;
pub(crate) const RT_RIGHT: u16 = 5;
pub(crate) const RT_SAME: u16 = 6;
pub(crate) const RT_CONTAINS: u16 = 7;
pub(crate) const RT_CONTAINED_BY: u16 = 8;
pub(crate) const RT_OVER_BELOW: u16 = 9;
pub(crate) const RT_BELOW: u16 = 10;
pub(crate) const RT_ABOVE: u16 = 11;
pub(crate) const RT_OVER_ABOVE: u16 = 12;
pub(crate) const RT_OLD_CONTAINS: u16 = 13;
pub(crate) const RT_OLD_CONTAINED_BY: u16 = 14;
