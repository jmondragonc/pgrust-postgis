//! The planner's question for an UPDATE / DELETE over a join (planner `served_alternative`, docs/design/dml-sobre-joins.md):
//! whether this plan is served. The admission alone runs, the lowering every start makes, and its program is dropped:
//! no row is read, no permission checked (each start's own prologue checks them).

use types_error::PgResult;
use types_nodes::plannodes::PlannedStmt;
use types_portal::ParamListHandle;

/// `false` when the admission refuses the plan (0A000). Any other error is the statement's, as its start would raise it.
pub fn plan_served(pstmt: &PlannedStmt<'_>, params: ParamListHandle) -> PgResult<bool> {
    // the admission (and every borrow of the plan it holds) is dropped inside the closure below, before this returns, and
    // it is filed under no key (`unfiled`, no plan key)
    let pstmt = crate::runner::lent_stmt(pstmt);
    let answer = crate::admit::reentry::enter(Some(crate::admit::reentry::built), None, false, |b, _| {
        match gravity_lowerv4::quietly(|| crate::admit::unfiled(|| crate::runner::admit_unkeyed(b, pstmt, params, false, true))) {
            Ok(admitted) => Ok(admitted.is_some()),
            Err(e) if crate::runner::refusal_of(&e).is_some() => Ok(false),
            Err(e) => Err(e),
        }
    });
    answer.unwrap_or(None).unwrap_or(Ok(true))
}
