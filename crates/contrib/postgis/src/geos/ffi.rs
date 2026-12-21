//! Declaraciones FFI mínimas de la API C de GEOS (`geos_c.h`, variante `_r`).
//! Escritas a mano: solo lo que usa el contrib. Se enlaza `libgeos_c.so.1` (build.rs).

#![allow(non_snake_case, non_camel_case_types, dead_code)]

use std::os::raw::{c_char, c_double, c_int, c_uint, c_void};

pub type Handle = *mut c_void;
pub type Geometry = c_void;
pub type CoordSeq = c_void;
pub type Prepared = c_void;
pub type BufferParams = c_void;
pub type MakeValidParams = c_void;

pub type MessageHandler = unsafe extern "C" fn(msg: *const c_char, userdata: *mut c_void);
/// `GEOSInterruptCallback` (GEOS >= 3.13): devuelve distinto de cero para interrumpir.
pub type InterruptCallback = unsafe extern "C" fn(userdata: *mut c_void) -> c_int;

pub const GEOS_POINT: c_int = 0;
pub const GEOS_LINESTRING: c_int = 1;
pub const GEOS_LINEARRING: c_int = 2;
pub const GEOS_POLYGON: c_int = 3;
pub const GEOS_MULTIPOINT: c_int = 4;
pub const GEOS_MULTILINESTRING: c_int = 5;
pub const GEOS_MULTIPOLYGON: c_int = 6;
pub const GEOS_GEOMETRYCOLLECTION: c_int = 7;

extern "C" {
    pub fn GEOS_init_r() -> Handle;
    pub fn GEOS_finish_r(h: Handle);
    pub fn GEOSContext_setNoticeMessageHandler_r(
        h: Handle,
        f: Option<MessageHandler>,
        ud: *mut c_void,
    ) -> Option<MessageHandler>;
    pub fn GEOSContext_setErrorMessageHandler_r(
        h: Handle,
        f: Option<MessageHandler>,
        ud: *mut c_void,
    ) -> Option<MessageHandler>;
    /// Callback de interrupción POR CONTEXTO (y por tanto por hilo), GEOS >= 3.13.
    pub fn GEOSContext_setInterruptCallback_r(
        h: Handle,
        cb: Option<InterruptCallback>,
        ud: *mut c_void,
    ) -> Option<InterruptCallback>;
    pub fn GEOSversion() -> *const c_char;

    pub fn GEOSFree_r(h: Handle, p: *mut c_void);

    // Secuencias de coordenadas
    pub fn GEOSCoordSeq_create_r(h: Handle, size: c_uint, dims: c_uint) -> *mut CoordSeq;
    pub fn GEOSCoordSeq_copyFromBuffer_r(
        h: Handle,
        buf: *const c_double,
        size: c_uint,
        has_z: c_int,
        has_m: c_int,
    ) -> *mut CoordSeq;
    pub fn GEOSCoordSeq_copyToBuffer_r(
        h: Handle,
        s: *const CoordSeq,
        buf: *mut c_double,
        has_z: c_int,
        has_m: c_int,
    ) -> c_int;
    pub fn GEOSCoordSeq_getSize_r(h: Handle, s: *const CoordSeq, size: *mut c_uint) -> c_int;
    pub fn GEOSCoordSeq_getDimensions_r(h: Handle, s: *const CoordSeq, d: *mut c_uint) -> c_int;
    pub fn GEOSCoordSeq_setXY_r(h: Handle, s: *mut CoordSeq, i: c_uint, x: c_double, y: c_double) -> c_int;
    pub fn GEOSCoordSeq_setXYZ_r(
        h: Handle,
        s: *mut CoordSeq,
        i: c_uint,
        x: c_double,
        y: c_double,
        z: c_double,
    ) -> c_int;
    pub fn GEOSCoordSeq_destroy_r(h: Handle, s: *mut CoordSeq);

    // Construcción
    pub fn GEOSGeom_createPoint_r(h: Handle, s: *mut CoordSeq) -> *mut Geometry;
    pub fn GEOSGeom_createPointFromXY_r(h: Handle, x: c_double, y: c_double) -> *mut Geometry;
    pub fn GEOSGeom_createEmptyPoint_r(h: Handle) -> *mut Geometry;
    pub fn GEOSGeom_createLinearRing_r(h: Handle, s: *mut CoordSeq) -> *mut Geometry;
    pub fn GEOSGeom_createLineString_r(h: Handle, s: *mut CoordSeq) -> *mut Geometry;
    pub fn GEOSGeom_createEmptyLineString_r(h: Handle) -> *mut Geometry;
    pub fn GEOSGeom_createPolygon_r(
        h: Handle,
        shell: *mut Geometry,
        holes: *mut *mut Geometry,
        nholes: c_uint,
    ) -> *mut Geometry;
    pub fn GEOSGeom_createEmptyPolygon_r(h: Handle) -> *mut Geometry;
    pub fn GEOSGeom_createCollection_r(
        h: Handle,
        ty: c_int,
        geoms: *mut *mut Geometry,
        n: c_uint,
    ) -> *mut Geometry;
    pub fn GEOSGeom_destroy_r(h: Handle, g: *mut Geometry);
    pub fn GEOSGeom_clone_r(h: Handle, g: *const Geometry) -> *mut Geometry;

    // Acceso
    pub fn GEOSisRing_r(h: Handle, g: *const Geometry) -> c_char;
    pub fn GEOSGeomTypeId_r(h: Handle, g: *const Geometry) -> c_int;
    pub fn GEOSGetSRID_r(h: Handle, g: *const Geometry) -> c_int;
    pub fn GEOSSetSRID_r(h: Handle, g: *mut Geometry, srid: c_int);
    pub fn GEOSHasZ_r(h: Handle, g: *const Geometry) -> c_char;
    pub fn GEOSisEmpty_r(h: Handle, g: *const Geometry) -> c_char;
    pub fn GEOSGeom_getCoordSeq_r(h: Handle, g: *const Geometry) -> *const CoordSeq;
    pub fn GEOSGetNumInteriorRings_r(h: Handle, g: *const Geometry) -> c_int;
    pub fn GEOSGetExteriorRing_r(h: Handle, g: *const Geometry) -> *const Geometry;
    pub fn GEOSGetInteriorRingN_r(h: Handle, g: *const Geometry, n: c_int) -> *const Geometry;
    pub fn GEOSGetNumGeometries_r(h: Handle, g: *const Geometry) -> c_int;
    pub fn GEOSGetGeometryN_r(h: Handle, g: *const Geometry, n: c_int) -> *const Geometry;

    // Predicados
    pub fn GEOSDisjoint_r(h: Handle, a: *const Geometry, b: *const Geometry) -> c_char;
    pub fn GEOSTouches_r(h: Handle, a: *const Geometry, b: *const Geometry) -> c_char;
    pub fn GEOSIntersects_r(h: Handle, a: *const Geometry, b: *const Geometry) -> c_char;
    pub fn GEOSCrosses_r(h: Handle, a: *const Geometry, b: *const Geometry) -> c_char;
    pub fn GEOSWithin_r(h: Handle, a: *const Geometry, b: *const Geometry) -> c_char;
    pub fn GEOSContains_r(h: Handle, a: *const Geometry, b: *const Geometry) -> c_char;
    pub fn GEOSOverlaps_r(h: Handle, a: *const Geometry, b: *const Geometry) -> c_char;
    pub fn GEOSEquals_r(h: Handle, a: *const Geometry, b: *const Geometry) -> c_char;
    pub fn GEOSCovers_r(h: Handle, a: *const Geometry, b: *const Geometry) -> c_char;
    pub fn GEOSCoveredBy_r(h: Handle, a: *const Geometry, b: *const Geometry) -> c_char;
    pub fn GEOSRelate_r(h: Handle, a: *const Geometry, b: *const Geometry) -> *mut c_char;
    pub fn GEOSRelatePattern_r(
        h: Handle,
        a: *const Geometry,
        b: *const Geometry,
        pat: *const c_char,
    ) -> c_char;
    pub fn GEOSRelateBoundaryNodeRule_r(
        h: Handle,
        a: *const Geometry,
        b: *const Geometry,
        bnr: c_int,
    ) -> *mut c_char;
    pub fn GEOSisValid_r(h: Handle, g: *const Geometry) -> c_char;
    pub fn GEOSisValidReason_r(h: Handle, g: *const Geometry) -> *mut c_char;
    pub fn GEOSisValidDetail_r(
        h: Handle,
        g: *const Geometry,
        flags: c_int,
        reason: *mut *mut c_char,
        location: *mut *mut Geometry,
    ) -> c_char;
    pub fn GEOSisSimple_r(h: Handle, g: *const Geometry) -> c_char;

    // Preparadas
    pub fn GEOSPrepare_r(h: Handle, g: *const Geometry) -> *const Prepared;
    pub fn GEOSPreparedGeom_destroy_r(h: Handle, g: *const Prepared);
    pub fn GEOSPreparedContains_r(h: Handle, p: *const Prepared, g: *const Geometry) -> c_char;
    pub fn GEOSPreparedContainsProperly_r(h: Handle, p: *const Prepared, g: *const Geometry) -> c_char;
    pub fn GEOSPreparedCoveredBy_r(h: Handle, p: *const Prepared, g: *const Geometry) -> c_char;
    pub fn GEOSPreparedCovers_r(h: Handle, p: *const Prepared, g: *const Geometry) -> c_char;
    pub fn GEOSPreparedCrosses_r(h: Handle, p: *const Prepared, g: *const Geometry) -> c_char;
    pub fn GEOSPreparedDisjoint_r(h: Handle, p: *const Prepared, g: *const Geometry) -> c_char;
    pub fn GEOSPreparedIntersects_r(h: Handle, p: *const Prepared, g: *const Geometry) -> c_char;
    pub fn GEOSPreparedOverlaps_r(h: Handle, p: *const Prepared, g: *const Geometry) -> c_char;
    pub fn GEOSPreparedTouches_r(h: Handle, p: *const Prepared, g: *const Geometry) -> c_char;
    pub fn GEOSPreparedWithin_r(h: Handle, p: *const Prepared, g: *const Geometry) -> c_char;

    // Operaciones
    pub fn GEOSBuffer_r(h: Handle, g: *const Geometry, width: c_double, quadsegs: c_int) -> *mut Geometry;
    pub fn GEOSBufferWithParams_r(
        h: Handle,
        g: *const Geometry,
        p: *const BufferParams,
        width: c_double,
    ) -> *mut Geometry;
    pub fn GEOSBufferParams_create_r(h: Handle) -> *mut BufferParams;
    pub fn GEOSBufferParams_destroy_r(h: Handle, p: *mut BufferParams);
    pub fn GEOSBufferParams_setEndCapStyle_r(h: Handle, p: *mut BufferParams, s: c_int) -> c_int;
    pub fn GEOSBufferParams_setJoinStyle_r(h: Handle, p: *mut BufferParams, s: c_int) -> c_int;
    pub fn GEOSBufferParams_setMitreLimit_r(h: Handle, p: *mut BufferParams, l: c_double) -> c_int;
    pub fn GEOSBufferParams_setQuadrantSegments_r(h: Handle, p: *mut BufferParams, q: c_int) -> c_int;
    pub fn GEOSBufferParams_setSingleSided_r(h: Handle, p: *mut BufferParams, s: c_int) -> c_int;
    pub fn GEOSIntersection_r(h: Handle, a: *const Geometry, b: *const Geometry) -> *mut Geometry;
    pub fn GEOSIntersectionPrec_r(h: Handle, a: *const Geometry, b: *const Geometry, g: c_double) -> *mut Geometry;
    pub fn GEOSUnion_r(h: Handle, a: *const Geometry, b: *const Geometry) -> *mut Geometry;
    pub fn GEOSUnionPrec_r(h: Handle, a: *const Geometry, b: *const Geometry, g: c_double) -> *mut Geometry;
    pub fn GEOSUnaryUnion_r(h: Handle, g: *const Geometry) -> *mut Geometry;
    pub fn GEOSUnaryUnionPrec_r(h: Handle, g: *const Geometry, gs: c_double) -> *mut Geometry;
    pub fn GEOSDifference_r(h: Handle, a: *const Geometry, b: *const Geometry) -> *mut Geometry;
    pub fn GEOSDifferencePrec_r(h: Handle, a: *const Geometry, b: *const Geometry, g: c_double) -> *mut Geometry;
    pub fn GEOSSymDifference_r(h: Handle, a: *const Geometry, b: *const Geometry) -> *mut Geometry;
    pub fn GEOSSymDifferencePrec_r(h: Handle, a: *const Geometry, b: *const Geometry, g: c_double) -> *mut Geometry;
    pub fn GEOSConvexHull_r(h: Handle, g: *const Geometry) -> *mut Geometry;
    pub fn GEOSGetCentroid_r(h: Handle, g: *const Geometry) -> *mut Geometry;
    pub fn GEOSPointOnSurface_r(h: Handle, g: *const Geometry) -> *mut Geometry;
    pub fn GEOSBoundary_r(h: Handle, g: *const Geometry) -> *mut Geometry;
    pub fn GEOSMakeValid_r(h: Handle, g: *const Geometry) -> *mut Geometry;
    pub fn GEOSMakeValidWithParams_r(h: Handle, g: *const Geometry, p: *const MakeValidParams) -> *mut Geometry;
    pub fn GEOSMakeValidParams_create_r(h: Handle) -> *mut MakeValidParams;
    pub fn GEOSMakeValidParams_destroy_r(h: Handle, p: *mut MakeValidParams);
    pub fn GEOSMakeValidParams_setMethod_r(h: Handle, p: *mut MakeValidParams, m: c_int) -> c_int;
    pub fn GEOSMakeValidParams_setKeepCollapsed_r(h: Handle, p: *mut MakeValidParams, k: c_int) -> c_int;
    pub fn GEOSTopologyPreserveSimplify_r(h: Handle, g: *const Geometry, tol: c_double) -> *mut Geometry;
    pub fn GEOSNormalize_r(h: Handle, g: *mut Geometry) -> c_int;
}
