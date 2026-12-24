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

/// `GEOSCoverageCleanParams` (opaco).
#[repr(C)]
pub struct CoverageCleanParams {
    _private: [u8; 0],
}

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

/// `GEOSQueryCallback` de STRtree.
pub type QueryCallback = unsafe extern "C" fn(item: *mut c_void, userdata: *mut c_void);
pub type STRtree = c_void;

// Operaciones de `rest.rs` y `cluster.rs`.
extern "C" {
    pub fn GEOSLineMerge_r(h: Handle, g: *const Geometry) -> *mut Geometry;
    pub fn GEOSLineMergeDirected_r(h: Handle, g: *const Geometry) -> *mut Geometry;
    pub fn GEOSPolygonize_r(h: Handle, geoms: *const *const Geometry, n: c_uint) -> *mut Geometry;
    pub fn GEOSBuildArea_r(h: Handle, g: *const Geometry) -> *mut Geometry;
    pub fn GEOSNode_r(h: Handle, g: *const Geometry) -> *mut Geometry;
    pub fn GEOSSnap_r(h: Handle, a: *const Geometry, b: *const Geometry, tol: c_double) -> *mut Geometry;
    pub fn GEOSSharedPaths_r(h: Handle, a: *const Geometry, b: *const Geometry) -> *mut Geometry;
    pub fn GEOSClipByRect_r(
        h: Handle,
        g: *const Geometry,
        xmin: c_double,
        ymin: c_double,
        xmax: c_double,
        ymax: c_double,
    ) -> *mut Geometry;
    pub fn GEOSOffsetCurve_r(
        h: Handle,
        g: *const Geometry,
        width: c_double,
        quadsegs: c_int,
        join: c_int,
        mitre: c_double,
    ) -> *mut Geometry;
    pub fn GEOSGeom_setPrecision_r(h: Handle, g: *const Geometry, grid: c_double, flags: c_int) -> *mut Geometry;
    pub fn GEOSRelatePatternMatch_r(h: Handle, mat: *const c_char, pat: *const c_char) -> c_char;
    pub fn GEOSConcaveHull_r(h: Handle, g: *const Geometry, ratio: c_double, holes: c_uint) -> *mut Geometry;
    pub fn GEOSConcaveHullOfPolygons_r(
        h: Handle,
        g: *const Geometry,
        ratio: c_double,
        tight: c_uint,
        holes: c_uint,
    ) -> *mut Geometry;
    pub fn GEOSPolygonHullSimplify_r(h: Handle, g: *const Geometry, outer: c_uint, param: c_double) -> *mut Geometry;
    pub fn GEOSDelaunayTriangulation_r(h: Handle, g: *const Geometry, tol: c_double, only_edges: c_int) -> *mut Geometry;
    pub fn GEOSConstrainedDelaunayTriangulation_r(h: Handle, g: *const Geometry) -> *mut Geometry;
    pub fn GEOSVoronoiDiagram_r(
        h: Handle,
        g: *const Geometry,
        env: *const Geometry,
        tol: c_double,
        only_edges: c_int,
    ) -> *mut Geometry;
    pub fn GEOSMinimumRotatedRectangle_r(h: Handle, g: *const Geometry) -> *mut Geometry;
    pub fn GEOSMaximumInscribedCircle_r(h: Handle, g: *const Geometry, tol: c_double) -> *mut Geometry;
    pub fn GEOSLargestEmptyCircle_r(
        h: Handle,
        g: *const Geometry,
        boundary: *const Geometry,
        tol: c_double,
    ) -> *mut Geometry;
    pub fn GEOSGeomGetStartPoint_r(h: Handle, g: *const Geometry) -> *mut Geometry;
    pub fn GEOSGeomGetEndPoint_r(h: Handle, g: *const Geometry) -> *mut Geometry;
    pub fn GEOSDistance_r(h: Handle, a: *const Geometry, b: *const Geometry, d: *mut c_double) -> c_int;
    pub fn GEOSMinimumClearance_r(h: Handle, g: *const Geometry, d: *mut c_double) -> c_int;
    pub fn GEOSMinimumClearanceLine_r(h: Handle, g: *const Geometry) -> *mut Geometry;
    pub fn GEOSHausdorffDistance_r(h: Handle, a: *const Geometry, b: *const Geometry, d: *mut c_double) -> c_int;
    pub fn GEOSHausdorffDistanceDensify_r(
        h: Handle,
        a: *const Geometry,
        b: *const Geometry,
        frac: c_double,
        d: *mut c_double,
    ) -> c_int;
    pub fn GEOSFrechetDistance_r(h: Handle, a: *const Geometry, b: *const Geometry, d: *mut c_double) -> c_int;
    pub fn GEOSFrechetDistanceDensify_r(
        h: Handle,
        a: *const Geometry,
        b: *const Geometry,
        frac: c_double,
        d: *mut c_double,
    ) -> c_int;
    pub fn GEOSPreparedIntersectsXY_r(h: Handle, p: *const Prepared, x: c_double, y: c_double) -> c_char;
    pub fn GEOSCoverageUnion_r(h: Handle, g: *const Geometry) -> *mut Geometry;
    pub fn GEOSCoverageIsValid_r(h: Handle, g: *const Geometry, gap: c_double, invalid: *mut *mut Geometry) -> c_int;
    pub fn GEOSCoverageSimplifyVW_r(h: Handle, g: *const Geometry, tolerance: c_double, preserve_boundary: c_int) -> *mut Geometry;
    pub fn GEOSCoverageCleanParams_create_r(h: Handle) -> *mut CoverageCleanParams;
    pub fn GEOSCoverageCleanParams_destroy_r(h: Handle, p: *mut CoverageCleanParams);
    pub fn GEOSCoverageCleanParams_setSnappingDistance_r(h: Handle, p: *mut CoverageCleanParams, d: c_double) -> c_int;
    pub fn GEOSCoverageCleanParams_setGapMaximumWidth_r(h: Handle, p: *mut CoverageCleanParams, w: c_double) -> c_int;
    pub fn GEOSCoverageCleanParams_setOverlapMergeStrategy_r(h: Handle, p: *mut CoverageCleanParams, s: c_int) -> c_int;
    pub fn GEOSCoverageCleanWithParams_r(h: Handle, g: *const Geometry, p: *const CoverageCleanParams) -> *mut Geometry;
    pub fn GEOSSTRtree_create_r(h: Handle, capacity: usize) -> *mut STRtree;
    pub fn GEOSSTRtree_insert_r(h: Handle, t: *mut STRtree, g: *const Geometry, item: *mut c_void);
    pub fn GEOSSTRtree_query_r(
        h: Handle,
        t: *mut STRtree,
        g: *const Geometry,
        cb: QueryCallback,
        userdata: *mut c_void,
    );
    pub fn GEOSSTRtree_destroy_r(h: Handle, t: *mut STRtree);
}
