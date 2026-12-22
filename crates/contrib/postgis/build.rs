// Enlace con las bibliotecas C del sistema (GEOS y PROJ), sin pkg-config ni bindgen:
// las declaraciones FFI están escritas a mano en src/geos/ffi.rs y src/transform/ffi.rs.
//
// En Linux se enlazan por su soname exacto (libgeos_c.so.1, libproj.so.25), de modo que
// el binario use las mismas bibliotecas que PostGIS de referencia (GEOS 3.14, PROJ 9.8)
// aunque no estén instalados los paquetes -dev.
fn main() {
    println!("cargo:rerun-if-changed=build.rs");
    // Único trozo en C: aritmética `long double` de ST_Centroid(geography).
    println!("cargo:rerun-if-changed=csrc/centroid_ld.c");
    cc::Build::new().file("csrc/centroid_ld.c").opt_level(2).compile("pgrust_postgis_ld");
    let linux = std::env::var("CARGO_CFG_TARGET_OS").map(|o| o == "linux").unwrap_or(false);
    let geos = std::env::var("CARGO_FEATURE_GEOS").is_ok();
    let proj = std::env::var("CARGO_FEATURE_PROJ").is_ok();
    if linux {
        for dir in ["/usr/lib/x86_64-linux-gnu", "/usr/lib/aarch64-linux-gnu", "/usr/lib64", "/usr/lib"] {
            if std::path::Path::new(dir).exists() {
                println!("cargo:rustc-link-search=native={dir}");
            }
        }
        if geos {
            println!("cargo:rustc-link-lib=dylib:+verbatim=libgeos_c.so.1");
        }
        if proj {
            println!("cargo:rustc-link-lib=dylib:+verbatim=libproj.so.25");
        }
    } else {
        if geos {
            println!("cargo:rustc-link-lib=dylib=geos_c");
        }
        if proj {
            println!("cargo:rustc-link-lib=dylib=proj");
        }
    }
}
