//! The window object of an extension's `LANGUAGE c WINDOW` function: lowering admits it (the object calls it through
//! fmgr) and keeps the refusal of a window function in another language (a PL one has no window object).
use gravity_lowerv4_it as common;

const USER_FN: u32 = 16482;

/// window-011 (a `lag`, 3106) with the function replaced by user function `USER_FN` of pg_language `lang`.
fn user_window(lang: u32) -> String {
    let p = common::plans_dir().join("window-011.plan");
    let text = std::fs::read_to_string(&p).unwrap_or_else(|e| panic!("{}: {e}", p.display()));
    assert!(text.contains(":winfnoid 3106 "), "window-011 holds a lag");
    let text = text.replace(":winfnoid 3106 ", &format!(":winfnoid {USER_FN} "));
    let line = format!("-- func {USER_FN} vol=i strict=t leakproof=f parallel=s retset=f nargs=1 lang={lang} nodearg=f\n");
    let at = text.find("\n-- shape:").expect("a header") + 1;
    format!("{}{line}{}", &text[..at], &text[at..])
}

fn outcome(lang: u32) -> Result<(), String> {
    common::lower_fixture(&user_window(lang)).expect("window-011 decomposes").map(|_| ()).map_err(|e| format!("{e:?}"))
}

#[test]
fn a_c_window_function_lowers() {
    outcome(13).unwrap_or_else(|e| panic!("refused: {e}"));
}

#[test]
fn a_window_function_of_another_language_is_refused_by_name() {
    let e = outcome(13629).expect_err("a PL window function lowered");
    assert!(e.contains("neither internal nor LANGUAGE c"), "{e}");
}
