//! Edición, transformaciones afines e información (familia «edición»).

mod affine;
#[cfg(feature = "geos")]
mod wrapx;

use types_fmgr::PGFunction;

pub fn lookup(name: &str) -> Option<PGFunction> {
    if let Some(f) = affine::lookup(name) {
        return Some(f);
    }
    #[cfg(feature = "geos")]
    if let Some(f) = wrapx::lookup(name) {
        return Some(f);
    }
    None
}
