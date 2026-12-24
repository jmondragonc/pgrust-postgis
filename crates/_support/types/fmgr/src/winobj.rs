//! The window object of a window function outside windowfuncs.c (an extension's `LANGUAGE c WINDOW` function): the
//! slice of C's windowapi.h it calls. It rides `fcinfo->context` as C's `WindowObject` does (`PG_WINDOW_OBJECT`); the
//! function's arguments are NULL in `fcinfo` (as `eval_windowfunction` leaves them) and are read through the object.
//! Frame reads (`WinGetFuncArgInFrame`, mark positions) are not offered.
use core::any::Any;
use core::ptr::NonNull;

use alloc::boxed::Box;
use datum::NullableDatum;
use types_error::PgResult;

use crate::fcinfo::{FmNode, FmNodePtr, FunctionCallInfoBaseData};

// nodetags.h value, parity-asserted in fmgr_core tests.
pub const T_WINDOW_OBJECT_DATA: u32 = 479;

/// C's `WINDOW_SEEK_*`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum WindowSeek {
    Current,
    Head,
    Tail,
}

/// By-reference datums returned by the argument reads live until the function's call returns.
pub trait WindowApi {
    /// `WinGetCurrentPosition`: the current row's position in its partition.
    fn current_position(&self) -> i64;
    /// `WinGetPartitionRowCount`.
    fn partition_row_count(&mut self) -> PgResult<i64>;
    /// `WinGetFuncArgCurrent`.
    fn arg_current(&mut self, argno: usize) -> PgResult<NullableDatum>;
    /// `WinGetFuncArgInPartition`; `None` is C's `isout`.
    fn arg_in_partition(&mut self, argno: usize, relpos: i64, seek: WindowSeek) -> PgResult<Option<NullableDatum>>;
    /// `WinGetPartitionLocalMemory`: this window function's state of the current partition, `None` at the partition's
    /// first call; dropped with the partition (the next one's start, a rescan, or the execution's end, on error too).
    fn partition_memory(&mut self) -> &mut Option<Box<dyn Any>>;
}

/// The node `fcinfo->context` points at for the call.
#[repr(C)]
pub struct WindowObjectNode<'a> {
    node: FmNode,
    api: NonNull<dyn WindowApi + 'a>,
}

impl<'a> WindowObjectNode<'a> {
    pub fn new(api: &'a mut (dyn WindowApi + 'a)) -> Self {
        Self { node: FmNode { tag: T_WINDOW_OBJECT_DATA }, api: NonNull::from(api) }
    }

    pub fn fm_node_ptr(&mut self) -> FmNodePtr {
        Some(NonNull::from(&mut *self).cast::<FmNode>())
    }
}

impl FunctionCallInfoBaseData {
    /// C `PG_WINDOW_OBJECT()`; `None` outside a window call (`WindowObjectIsValid`).
    ///
    /// # Safety
    /// `context`, if set, points at a live FmNode-led node armed for this call, and no other reference to the window
    /// object is used while the returned one is.
    #[inline]
    pub unsafe fn window_object<'a>(&self) -> Option<&'a mut (dyn WindowApi + 'a)> {
        let p = self.context?;
        // SAFETY: caller contract; the tag check proves the concrete type.
        unsafe {
            if p.as_ref().tag != T_WINDOW_OBJECT_DATA {
                return None;
            }
            Some(&mut *p.cast::<WindowObjectNode<'a>>().as_ref().api.as_ptr())
        }
    }
}
