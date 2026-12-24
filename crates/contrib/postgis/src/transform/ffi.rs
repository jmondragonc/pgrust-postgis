//! Declaraciones FFI mínimas de la API C de PROJ (`proj.h`).
//! Escritas a mano: solo lo que usa el contrib. Se enlaza `libproj.so.25` (build.rs).

#![allow(non_snake_case, non_camel_case_types, dead_code)]

use std::os::raw::{c_char, c_double, c_int, c_void};

pub type Ctx = c_void;
pub type PJ = c_void;
pub type PjObj = c_void;

/// `PJ_COORD` es una unión de estructuras de cuatro `double`; se pasa y se
/// devuelve por valor (32 bytes, en memoria según el ABI de C).
#[repr(C)]
#[derive(Clone, Copy)]
pub struct PjCoord {
    pub v: [c_double; 4],
}

pub const PJ_FWD: c_int = 1;
pub const PJ_INV: c_int = -1;

// PJ_TYPE (enum en proj.h)
pub const PJ_TYPE_UNKNOWN: c_int = 0;
pub const PJ_TYPE_GEOGRAPHIC_2D_CRS: c_int = 12;
pub const PJ_TYPE_GEOGRAPHIC_3D_CRS: c_int = 13;

#[repr(C)]
pub struct PjInfo {
    pub major: c_int,
    pub minor: c_int,
    pub patch: c_int,
    pub release: *const c_char,
    pub version: *const c_char,
    pub searchpath: *const c_char,
    pub paths: *const *const c_char,
    pub path_count: usize,
}

extern "C" {
    pub fn proj_context_create() -> *mut Ctx;
    pub fn proj_context_destroy(ctx: *mut Ctx) -> *mut Ctx;
    pub fn proj_info() -> PjInfo;

    pub fn proj_create(ctx: *mut Ctx, definition: *const c_char) -> *mut PJ;
    pub fn proj_create_crs_to_crs(
        ctx: *mut Ctx,
        source_crs: *const c_char,
        target_crs: *const c_char,
        area: *mut c_void,
    ) -> *mut PJ;
    pub fn proj_destroy(p: *mut PJ) -> *mut PJ;
    pub fn proj_normalize_for_visualization(ctx: *mut Ctx, obj: *const PJ) -> *mut PJ;
    pub fn proj_is_crs(obj: *const PjObj) -> c_int;
    pub fn proj_get_type(obj: *const PjObj) -> c_int;
    pub fn proj_get_source_crs(ctx: *mut Ctx, obj: *const PjObj) -> *mut PjObj;
    pub fn proj_get_ellipsoid(ctx: *mut Ctx, obj: *const PjObj) -> *mut PjObj;
    pub fn proj_ellipsoid_get_parameters(
        ctx: *mut Ctx,
        ellipsoid: *const PjObj,
        semi_major_metre: *mut c_double,
        semi_minor_metre: *mut c_double,
        is_semi_minor_computed: *mut c_int,
        inv_flattening: *mut c_double,
    ) -> c_int;

    pub fn proj_angular_input(p: *mut PJ, dir: c_int) -> c_int;
    pub fn proj_angular_output(p: *mut PJ, dir: c_int) -> c_int;
    pub fn proj_trans(p: *mut PJ, dir: c_int, coord: PjCoord) -> PjCoord;
    pub fn proj_trans_generic(
        p: *mut PJ,
        dir: c_int,
        x: *mut c_double,
        sx: usize,
        nx: usize,
        y: *mut c_double,
        sy: usize,
        ny: usize,
        z: *mut c_double,
        sz: usize,
        nz: usize,
        t: *mut c_double,
        st: usize,
        nt: usize,
    ) -> usize;

    pub fn proj_errno_reset(p: *const PJ) -> c_int;
    pub fn proj_errno_string(err: c_int) -> *const c_char;

    pub fn proj_context_is_network_enabled(ctx: *mut Ctx) -> c_int;
    pub fn proj_context_get_url_endpoint(ctx: *mut Ctx) -> *const c_char;
    pub fn proj_context_get_user_writable_directory(ctx: *mut Ctx, create: c_int) -> *const c_char;
    pub fn proj_context_get_database_path(ctx: *mut Ctx) -> *const c_char;
}

// Consultas a la base de datos de PROJ (postgis_srs*).
pub const PJ_CATEGORY_CRS: c_int = 3;
pub const PJ_TYPE_GEOGRAPHIC_CRS: c_int = 11;
pub const PJ_TYPE_PROJECTED_CRS: c_int = 15;
pub const PJ_TYPE_COMPOUND_CRS: c_int = 16;
pub const PJ_WKT1_GDAL: c_int = 4;
pub const PJ_PROJ_4: c_int = 1;

#[repr(C)]
pub struct CrsInfo {
    pub auth_name: *const c_char,
    pub code: *const c_char,
    pub name: *const c_char,
    pub type_: c_int,
    pub deprecated: c_int,
    pub bbox_valid: c_int,
    pub west_lon_degree: c_double,
    pub south_lat_degree: c_double,
    pub east_lon_degree: c_double,
    pub north_lat_degree: c_double,
    pub area_name: *const c_char,
    pub projection_method_name: *const c_char,
    pub celestial_body_name: *const c_char,
}

#[repr(C)]
pub struct CrsListParameters {
    pub types: *const c_int,
    pub types_count: usize,
    pub crs_area_of_use_contains_bbox: c_int,
    pub bbox_valid: c_int,
    pub west_lon_degree: c_double,
    pub south_lat_degree: c_double,
    pub east_lon_degree: c_double,
    pub north_lat_degree: c_double,
    pub allow_deprecated: c_int,
    pub celestial_body_name: *const c_char,
}

extern "C" {
    pub fn proj_create_from_database(
        ctx: *mut Ctx,
        auth_name: *const c_char,
        code: *const c_char,
        category: c_int,
        use_alternative_grid_names: c_int,
        options: *const *const c_char,
    ) -> *mut PJ;
    pub fn proj_as_wkt(ctx: *mut Ctx, obj: *const PJ, type_: c_int, options: *const *const c_char) -> *const c_char;
    pub fn proj_as_proj_string(
        ctx: *mut Ctx,
        obj: *const PJ,
        type_: c_int,
        options: *const *const c_char,
    ) -> *const c_char;
    pub fn proj_get_name(obj: *const PJ) -> *const c_char;
    pub fn proj_get_area_of_use(
        ctx: *mut Ctx,
        obj: *const PJ,
        west: *mut c_double,
        south: *mut c_double,
        east: *mut c_double,
        north: *mut c_double,
        area_name: *mut *const c_char,
    ) -> c_int;
    pub fn proj_get_codes_from_database(
        ctx: *mut Ctx,
        auth_name: *const c_char,
        type_: c_int,
        allow_deprecated: c_int,
    ) -> *mut *mut c_char;
    pub fn proj_string_list_destroy(list: *mut *mut c_char);
    pub fn proj_get_crs_list_parameters_create() -> *mut CrsListParameters;
    pub fn proj_get_crs_list_parameters_destroy(params: *mut CrsListParameters);
    pub fn proj_get_crs_info_list_from_database(
        ctx: *mut Ctx,
        auth_name: *const c_char,
        params: *const CrsListParameters,
        count: *mut c_int,
    ) -> *mut *mut CrsInfo;
    pub fn proj_crs_info_list_destroy(list: *mut *mut CrsInfo);
}
