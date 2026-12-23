//! Funciones que dependen de una biblioteca C opcional (GEOS o PROJ) cuando el
//! contrib se compila sin esa característica. `CREATE EXTENSION postgis` sigue
//! funcionando (el SQL de la extensión es el mismo), pero llamar a cualquiera
//! de estas funciones falla con `feature_not_supported` y un mensaje claro.
//!
//! Las listas de símbolos se mantienen a mano; la prueba `listas_al_dia`
//! (compilando con las características activas) comprueba que coinciden con
//! las tablas `lookup` reales.

use datum::Datum;
use types_error::{PgError, PgResult, ERRCODE_FEATURE_NOT_SUPPORTED};
use types_fmgr::{FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};

/// Símbolos C de `geos::predicates` y `geos::ops`.
pub const GEOS_SYMBOLS: &[&str] = &[
    "ST_Intersects",
    "disjoint",
    "touches",
    "crosses",
    "overlaps",
    "contains",
    "within",
    "covers",
    "coveredby",
    "containsproperly",
    "ST_Equals",
    "LWGEOM_dfullywithin",
    "relate_pattern",
    "relate_full",
    "ST_Intersection",
    "ST_Union",
    "ST_Difference",
    "ST_SymDifference",
    "ST_UnaryUnion",
    "centroid",
    "pointonsurface",
    "convexhull",
    "topologypreservesimplify",
    "buffer",
    "isvalid",
    "isvalidreason",
    "issimple",
    "ST_MakeValid",
    "isring",
    "pgis_union_geometry_array",
    // editing
    "ST_WrapX",
    "GEOSnoop",
    "postgis_geos_version",
    "postgis_geos_compiled_version",
];

/// Símbolos C de `transform`.
pub const PROJ_SYMBOLS: &[&str] = &[
    "transform",
    "transform_geom",
    "transform_pipeline_geom",
    "postgis_proj_version",
    "postgis_proj_compiled_version",
    "postgis_srs_entry",
    "postgis_srs_entry_all",
    "postgis_srs_codes",
    "postgis_srs_search",
];

fn unsupported(feature: &str, lib: &str) -> PgResult<Datum> {
    Err(Box::new(
        PgError::error(format!(
            "this function requires {lib}, which is not available in this build of pgrust-postgis \
             (compiled without the \"{feature}\" feature)"
        ))
        .with_sqlstate(ERRCODE_FEATURE_NOT_SUPPORTED)
        .with_hint(format!("Rebuild contrib_postgis with the \"{feature}\" feature enabled.")),
    ))
}

fn geos_missing(_f: Option<&mut FmgrInfo>, _fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    unsupported("geos", "GEOS")
}

fn proj_missing(_f: Option<&mut FmgrInfo>, _fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    unsupported("proj", "PROJ")
}

/// Los símbolos de una característica desactivada se registran como funciones
/// que fallan con `feature_not_supported`.
pub fn lookup_disabled(name: &str) -> Option<PGFunction> {
    #[cfg(not(feature = "geos"))]
    if GEOS_SYMBOLS.contains(&name) {
        return Some(geos_missing);
    }
    #[cfg(not(feature = "proj"))]
    if PROJ_SYMBOLS.contains(&name) {
        return Some(proj_missing);
    }
    let _ = name;
    None
}

#[cfg(all(test, feature = "geos", feature = "proj"))]
mod tests {
    use super::*;

    /// Símbolos `"x" =>` del bloque `fn lookup` de un archivo (como hace scripts/postgis-gen-sql.py).
    fn symbols(src: &str) -> Vec<String> {
        let i = src.find("fn lookup(").expect("fn lookup");
        let end = src[i..].find("_ =>").map(|j| i + j).unwrap_or(src.len());
        let mut out = Vec::new();
        let mut rest = &src[i..end];
        while let Some(a) = rest.find('"') {
            let b = rest[a + 1..].find('"').unwrap() + a + 1;
            let tail = rest[b + 1..].trim_start();
            if tail.starts_with("=>") {
                out.push(rest[a + 1..b].to_string());
            }
            rest = &rest[b + 1..];
        }
        out
    }

    #[test]
    fn listas_al_dia() {
        let mut geos = symbols(include_str!("geos/predicates.rs"));
        geos.extend(symbols(include_str!("geos/ops.rs")));
        geos.extend(symbols(include_str!("editing/wrapx.rs")));
        geos.extend(symbols(include_str!("version_geos.rs")));
        let mut proj = symbols(include_str!("transform/mod.rs"));
        proj.extend(symbols(include_str!("transform/srs.rs")));
        let mut a: Vec<_> = geos.iter().map(|s| s.as_str()).collect();
        let mut b: Vec<_> = GEOS_SYMBOLS.to_vec();
        a.sort();
        b.sort();
        assert_eq!(a, b, "GEOS_SYMBOLS desactualizada");
        let mut a: Vec<_> = proj.iter().map(|s| s.as_str()).collect();
        let mut b: Vec<_> = PROJ_SYMBOLS.to_vec();
        a.sort();
        b.sort();
        assert_eq!(a, b, "PROJ_SYMBOLS desactualizada");
        for s in GEOS_SYMBOLS {
            assert!(crate::geos::lookup(s).or_else(|| crate::editing::lookup(s)).or_else(|| crate::version_geos::lookup(s)).is_some(), "{s}");
        }
        for s in PROJ_SYMBOLS {
            assert!(crate::transform::lookup(s).is_some(), "{s}");
        }
    }
}
