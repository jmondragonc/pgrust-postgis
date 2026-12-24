//! Edición, transformaciones afines e información (familia «edición»).

mod affine;
mod casts;
mod edit;
mod grid;
mod simplify;
#[cfg(feature = "geos")]
mod wrapx;

use types_fmgr::PGFunction;

pub fn lookup(name: &str) -> Option<PGFunction> {
    if let Some(f) = affine::lookup(name) {
        return Some(f);
    }
    if let Some(f) = edit::lookup(name) {
        return Some(f);
    }
    if let Some(f) = simplify::lookup(name) {
        return Some(f);
    }
    if let Some(f) = grid::lookup(name) {
        return Some(f);
    }
    if let Some(f) = casts::lookup(name) {
        return Some(f);
    }
    #[cfg(feature = "geos")]
    if let Some(f) = wrapx::lookup(name) {
        return Some(f);
    }
    None
}
