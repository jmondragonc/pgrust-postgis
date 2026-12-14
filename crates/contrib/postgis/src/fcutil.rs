//! Ayudas comunes de las funciones SQL: NULL pedido por una rutina interna y
//! envoltorio que vacía los avisos pendientes.

use std::cell::Cell;

thread_local! {
    /// `PG_RETURN_NULL()` pedido desde una rutina que no tiene `fcinfo`.
    static NULL_RET: Cell<bool> = const { Cell::new(false) };
}

pub fn set_null() {
    NULL_RET.with(|n| n.set(true));
}

pub fn take_null() -> bool {
    NULL_RET.with(|n| n.replace(false))
}

/// Envoltorio de una función SQL: vacía avisos antes/después y aplica NULL.
macro_rules! gfn {
    ($name:ident, $imp:expr) => {
        fn $name(
            _f: Option<&mut types_fmgr::FmgrInfo>,
            fcinfo: &mut types_fmgr::FunctionCallInfoBaseData,
        ) -> types_error::PgResult<datum::Datum> {
            crate::lw::take_notices();
            let r = ($imp)(fcinfo);
            crate::flush_notices();
            if $crate::fcutil::take_null() {
                fcinfo.isnull = true;
            }
            r
        }
    };
}
pub(crate) use gfn;
