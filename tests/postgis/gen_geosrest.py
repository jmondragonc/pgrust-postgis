#!/usr/bin/env python3
"""Casos de la familia "GEOS restante y clustering": escribe tests/postgis/cases/geosrest_*.sql.

Semilla fija: la salida es determinista."""

import math
import os
import random

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "cases")
R = random.Random(20261222)


def write(name, lines):
    uniq = list(dict.fromkeys(lines))
    with open(os.path.join(OUT, "geosrest_%s.sql" % name), "w") as fh:
        fh.write("-- generado por gen_geosrest.py\n")
        fh.write("\n".join(uniq) + "\n")
    print("%-14s %5d" % (name, len(uniq)))


def g(wkt, srid=None):
    if wkt is None:
        return "NULL::geometry"
    if srid:
        return "'SRID=%d;%s'::geometry" % (srid, wkt)
    return "'%s'::geometry" % wkt


def hx(expr):
    return "SELECT ST_AsHEXEWKB(%s)" % expr


def num(v):
    return ("%.6f" % v).rstrip("0").rstrip(".")


def pt(scale=10.0, grid=False):
    if grid:
        return "%d %d" % (R.randint(0, int(scale)), R.randint(0, int(scale)))
    return "%s %s" % (num(R.uniform(0, scale)), num(R.uniform(0, scale)))


def rline(n=6, grid=True, scale=10):
    return "LINESTRING(%s)" % ",".join(pt(scale, grid) for _ in range(n))


def star(n, cx=0.0, cy=0.0, r=10.0, jitter=0.6):
    pts = []
    for i in range(n):
        a = 2 * math.pi * i / n
        rr = r * (1 - jitter * R.random())
        pts.append("%s %s" % (num(cx + rr * math.cos(a)), num(cy + rr * math.sin(a))))
    pts.append(pts[0])
    return "(%s)" % ",".join(pts)


def rpoly(n=10, cx=0.0, cy=0.0, r=10.0):
    return "POLYGON(%s)" % star(n, cx, cy, r)


def rmpoint(n, grid=False, scale=10):
    return "MULTIPOINT(%s)" % ",".join(pt(scale, grid) for _ in range(n))


EMPTY = ["POINT EMPTY", "LINESTRING EMPTY", "POLYGON EMPTY", "MULTIPOINT EMPTY",
         "MULTILINESTRING EMPTY", "MULTIPOLYGON EMPTY", "GEOMETRYCOLLECTION EMPTY",
         "POINT Z EMPTY", "POLYGON M EMPTY"]
PTS = ["POINT(1 2)", "POINT Z (1 2 3)", "POINT M (1 2 3)", "POINT ZM (1 2 3 4)",
       "MULTIPOINT(0 0,10 0,10 10,0 10,5 5)", "MULTIPOINT Z (0 0 1,10 0 2,10 10 3,0 10 4,5 5 9)",
       "MULTIPOINT(0 0,0 0,1 1)", "MULTIPOINT(0 0,5 5,10 10)", "MULTIPOINT(1 1)", "MULTIPOINT(0 0,1 0)",
       "MULTIPOINT(-77.03 -12.04,-77.05 -12.07,-77.01 -12.09,-76.99 -12.02,-77.02 -12.06)"]
LINES = ["LINESTRING(0 0,10 10)", "LINESTRING(0 10,10 0)", "LINESTRING(0 0,5 5,10 0)",
         "LINESTRING(0 0,10 0,10 10,0 0)", "LINESTRING(0 0,10 10,0 10,10 0)",
         "LINESTRING Z (0 0 0,5 5 5,10 0 2)", "LINESTRING M (0 0 1,5 5 2,10 0 3)",
         "LINESTRING ZM (0 0 0 1,5 5 5 2,10 0 2 3)", "LINESTRING(0 0,0 0)", "LINESTRING(0 0,1 1,1 1,2 2)",
         "LINESTRING(0 0,10 0,5 0)", "LINESTRING(0 5,20 5)",
         "MULTILINESTRING((0 0,5 5),(5 5,10 0))", "MULTILINESTRING((0 0,5 5),(10 0,5 5),(5 5,5 10))",
         "MULTILINESTRING((0 0,1 1),(2 2,3 3))", "MULTILINESTRING((0 0,10 10),(0 10,10 0))",
         "MULTILINESTRING Z ((0 0 1,5 5 2),(5 5 2,10 0 3))", "MULTILINESTRING((0 0,1 1),EMPTY)"]
POLYS = ["POLYGON((0 0,10 0,10 10,0 10,0 0))", "POLYGON((0 0,10 0,10 10,0 10,0 0),(2 2,2 8,8 8,8 2,2 2))",
         "POLYGON((0 0,10 10,10 0,0 10,0 0))", "POLYGON((0 0,4 0,4 4,2 1,0 4,0 0))",
         "POLYGON Z ((0 0 1,10 0 2,10 10 3,0 10 4,0 0 1))", "POLYGON M ((0 0 1,10 0 2,10 10 3,0 0 1))",
         "POLYGON((0 0,10 0,10 0.001,0 0.001,0 0))", "POLYGON((0 0,1 1,2 2,0 0))",
         "POLYGON((-77.06 -12.08,-77.0 -12.08,-77.0 -12.02,-77.06 -12.02,-77.06 -12.08))",
         "MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)),((10 0,20 0,20 10,10 10,10 0)))",
         "MULTIPOLYGON(((0 0,5 0,5 5,0 5,0 0)),((3 3,8 3,8 8,3 8,3 3)))",
         "TRIANGLE((0 0,10 0,0 10,0 0))"]
OTHER = ["GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5),POLYGON((0 0,3 0,3 3,0 0)))",
         "GEOMETRYCOLLECTION(LINESTRING(0 0,10 10),LINESTRING(0 10,10 0))",
         "GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 2)),MULTIPOINT(3 4,5 6))",
         "GEOMETRYCOLLECTION(POLYGON((0 0,10 0,10 10,0 10,0 0)),POINT EMPTY)",
         "CIRCULARSTRING(0 0,1 1,2 0)", "CURVEPOLYGON(CIRCULARSTRING(0 0,4 4,8 0,4 -4,0 0))",
         "TIN(((0 0,1 0,0 1,0 0)))", "POLYHEDRALSURFACE(((0 0,0 1,1 1,0 0)))"]
RANDOM_POLYS = [rpoly(n) for n in (4, 5, 7, 10, 14, 25, 60)]
RANDOM_POLYS += ["POLYGON(%s,%s)" % (star(12, 0, 0, 20, 0.2), star(8, 1, 1, 5, 0.3)) for _ in range(3)]
RANDOM_POLYS += ["MULTIPOLYGON((%s),(%s))" % (star(9, 0, 0, 8), star(11, 25, 3, 8)) for _ in range(2)]
RANDOM_LINES = [rline(n) for n in (3, 4, 6, 9, 15, 30)] + [rline(8, False) for _ in range(3)]
RANDOM_POINTS = [rmpoint(n) for n in (3, 4, 6, 10, 20, 50)] + [rmpoint(12, True, 4)]

ALL = EMPTY + PTS + LINES + POLYS + OTHER + RANDOM_POLYS + RANDOM_LINES + RANDOM_POINTS
AREAL = EMPTY + POLYS + RANDOM_POLYS + OTHER[:4]
LINEAL = EMPTY + LINES + RANDOM_LINES + OTHER

# ---------------------------------------------------------------- unarias
L = []
UNARY = ["ST_Normalize", "ST_BuildArea", "ST_Node", "ST_LineMerge", "ST_CleanGeometry",
         "ST_OrientedEnvelope", "ST_TriangulatePolygon", "ST_MinimumClearanceLine", "ST_DelaunayTriangles"]
for f in UNARY:
    for w in ALL:
        # ST_Node con una parte vacía tumba el backend del oráculo (segfault).
        if f == "ST_Node" and w == "MULTILINESTRING((0 0,1 1),EMPTY)":
            continue
        L.append(hx("%s(%s)" % (f, g(w))))
    L.append(hx("%s(NULL::geometry)" % f))
    for w in (POLYS[0], LINES[5], POLYS[4]):
        L.append(hx("%s(%s)" % (f, g(w, 4326))))
for w in ALL:
    L.append("SELECT ST_MinimumClearance(%s)" % g(w))
    L.append(hx("ST_LineMerge(%s,true)" % g(w)))
    L.append(hx("ST_LineMerge(%s,false)" % g(w)))
write("unarias", L)

# ---------------------------------------------------------------- parámetros
L = []
for w in EMPTY + PTS + LINES + POLYS + RANDOM_POINTS + RANDOM_POLYS[:4]:
    for a in ("0", "0.001", "1", "100"):
        L.append(hx("ST_ReducePrecision(%s,%s)" % (g(w), a)))
    L.append(hx("ST_ReducePrecision(%s,-1)" % g(w, 3857)))
    for t in ("0", "0.5", "1"):
        L.append(hx("ST_ConcaveHull(%s,%s)" % (g(w), t)))
        L.append(hx("ST_ConcaveHull(%s,%s,true)" % (g(w), t)))
    for flags in ("0", "1", "2"):
        L.append(hx("ST_DelaunayTriangles(%s,0.0,%s)" % (g(w), flags)))
    L.append(hx("ST_DelaunayTriangles(%s,2.0)" % g(w)))
for w in (PTS[4], PTS[5], RANDOM_POLYS[1], PTS[7]):
    for e in ("ST_DelaunayTriangles(%s,0.0,3)", "ST_DelaunayTriangles(%s,0.0,-1)", "ST_DelaunayTriangles(%s,-1.0)",
              "ST_ConcaveHull(%s,2)", "ST_ConcaveHull(%s,-0.5)", "ST_ReducePrecision(%s,NULL)"):
        L.append(hx(e % g(w, 4326)))
for w in AREAL + PTS[:5] + LINES[:4]:
    for f in ("0.1", "0.5", "1", "0"):
        L.append(hx("ST_SimplifyPolygonHull(%s,%s)" % (g(w), f)))
    L.append(hx("ST_SimplifyPolygonHull(%s,0.4,false)" % g(w)))
L.append(hx("ST_SimplifyPolygonHull(%s,2)" % g(POLYS[0])))
L.append(hx("ST_SimplifyPolygonHull(%s,-1,true)" % g(POLYS[0])))
write("parametros", L)

# ---------------------------------------------------------------- voronoi
L = []
CLIPS = ["NULL", g("POLYGON((-5 -5,30 -5,30 30,-5 30,-5 -5))"), g("LINESTRING(0 0,2 2)"), g("POINT(1 1)"),
         g("POLYGON EMPTY")]
for w in EMPTY + PTS + LINES[:6] + POLYS[:6] + OTHER + RANDOM_POINTS + RANDOM_POLYS[:3]:
    for f in ("ST_VoronoiPolygons", "ST_VoronoiLines"):
        L.append(hx("%s(%s)" % (f, g(w))))
        L.append(hx("%s(%s,0.5)" % (f, g(w, 4326))))
for w in (PTS[4], PTS[5], RANDOM_POINTS[3], POLYS[0]):
    for c in CLIPS:
        L.append(hx("ST_VoronoiPolygons(%s,0,%s)" % (g(w), c)))
        L.append(hx("ST_VoronoiLines(%s,0,%s)" % (g(w), c)))
    L.append(hx("ST_VoronoiPolygons(%s,-1)" % g(w)))
    L.append(hx("ST_VoronoiPolygons(%s,NULL::float8)" % g(w)))
    L.append(hx("_ST_Voronoi(%s,NULL,0,NULL)" % g(w)))
    L.append(hx("_ST_Voronoi(NULL,NULL,0,true)"))
write("voronoi", L)

# ---------------------------------------------------------------- binarias
L = []
PAIR = ["POINT(5 5)", "POINT(0 0)", "POINT Z (5 5 1)", "LINESTRING(0 0,10 10)", "LINESTRING(0 10,10 0)",
        "LINESTRING(0 0,5 5,10 0)", "LINESTRING Z (0 0 0,10 10 10)", "LINESTRING(2 2,8 8)",
        "MULTILINESTRING((0 0,10 10),(0 10,10 0))", "MULTIPOINT(2 2,5 5,7 7,20 20)",
        "POLYGON((0 0,10 0,10 10,0 10,0 0))", "POLYGON((5 5,15 5,15 15,5 15,5 5))",
        "POLYGON((0 0,10 0,10 10,0 10,0 0),(2 2,2 8,8 8,8 2,2 2))", "MULTIPOLYGON(((0 0,4 0,4 4,0 0)),((6 6,9 6,9 9,6 6)))",
        "GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))", "LINESTRING EMPTY", "POINT EMPTY",
        RANDOM_LINES[2], RANDOM_POLYS[2], RANDOM_POINTS[2]]
for a in PAIR:
    for b in PAIR:
        A, B = g(a), g(b)
        for f in ("ST_SharedPaths", "ST_Split"):
            L.append(hx("%s(%s,%s)" % (f, A, B)))
        for t in ("0", "1.5"):
            L.append(hx("ST_Snap(%s,%s,%s)" % (A, B, t)))
        L.append("SELECT ST_HausdorffDistance(%s,%s)" % (A, B))
        L.append("SELECT ST_FrechetDistance(%s,%s)" % (A, B))
    L.append("SELECT ST_HausdorffDistance(%s,%s,0.25)" % (g(a), g(PAIR[5])))
    L.append("SELECT ST_FrechetDistance(%s,%s,0.25)" % (g(a), g(PAIR[5])))
for d in ("0", "-1", "1", "2", "NULL"):
    L.append("SELECT ST_HausdorffDistance(%s,%s,%s)" % (g(PAIR[3]), g(PAIR[5]), d))
    L.append("SELECT ST_FrechetDistance(%s,%s,%s)" % (g(PAIR[3]), g(PAIR[5]), d))
for f in ("ST_SharedPaths(%s,%s)", "ST_Split(%s,%s)", "ST_Snap(%s,%s,1)"):
    L.append(hx(f % (g(PAIR[3], 4326), g(PAIR[4], 3857))))
    L.append(hx(f % (g(PAIR[3], 4326), g(PAIR[4], 4326))))
    L.append(hx(f % ("NULL", g(PAIR[4]))))
L.append("SELECT ST_HausdorffDistance(%s,%s)" % (g(PAIR[3], 4326), g(PAIR[4], 3857)))
# división de líneas y polígonos
BLADES = ["POINT(5 5)", "POINT(0 0)", "POINT(10 0)", "POINT(2.5 2.5)", "POINT(7 3)", "POINT EMPTY",
          "MULTIPOINT(2 2,5 5,7 3)", "MULTIPOINT(5 5,5 5,2 2)", "MULTIPOINT EMPTY",
          "LINESTRING(5 -5,5 15)", "LINESTRING(-5 5,15 5)", "LINESTRING(0 0,5 5)",
          "MULTILINESTRING((3 -5,3 15),(7 -5,7 15))", "POLYGON((3 -1,7 -1,7 11,3 11,3 -1))",
          "LINESTRING(1 1,4 4,4 1,1 1)", "LINESTRING Z (5 -5 1,5 15 9)", "CIRCULARSTRING(0 0,1 1,2 0)"]
TARGETS = ["LINESTRING(0 0,10 10)", "LINESTRING(0 0,5 5,10 0)", "LINESTRING Z (0 0 0,10 10 10)",
           "LINESTRING M (0 0 1,5 5 2,10 0 3)", "LINESTRING ZM (0 0 0 1,10 10 10 5)",
           "MULTILINESTRING((0 0,10 10),(0 5,10 5))", "POLYGON((0 0,10 0,10 10,0 10,0 0))",
           "POLYGON((0 0,10 0,10 10,0 10,0 0),(2 2,2 8,8 8,8 2,2 2))", "POLYGON Z ((0 0 1,10 0 2,10 10 3,0 10 4,0 0 1))",
           "MULTIPOLYGON(((0 0,4 0,4 4,0 0)),((6 6,9 6,9 9,6 6)))",
           "GEOMETRYCOLLECTION(LINESTRING(0 0,10 10),POLYGON((0 0,10 0,10 10,0 0)))", "POINT(1 1)",
           "LINESTRING EMPTY", "POLYGON EMPTY", "LINESTRING(0 0,0 0)"]
for t in TARGETS:
    for b in BLADES:
        L.append(hx("ST_Split(%s,%s)" % (g(t), g(b))))
    L.append(hx("ST_Split(%s,%s)" % (g(t, 4326), g("LINESTRING(5 -5,5 15)", 4326))))
L.append(hx("ST_Split(%s,%s)" % (g("LINESTRING(0 0,1e400 1)"), g("POINT(0 0)"))))
L.append(hx("ST_Split(%s,%s)" % (g("LINESTRING(0 0,1 1)"), g("POINT(NaN 0)"))))
write("binarias", L)

# ---------------------------------------------------------------- recorte, offset, relate, validez
L = []
BOXES = ["box2d(%s)" % g("LINESTRING(2 2,8 8)"), "'BOX(0 0,10 10)'::box2d", "'BOX(-1 -1,11 11)'::box2d",
         "'BOX(100 100,200 200)'::box2d", "'BOX(5 5,5 5)'::box2d", "'BOX(0 0,5 0)'::box2d", "'BOX(8 8,2 2)'::box2d"]
for w in EMPTY + PTS[:6] + LINES[:8] + LINES[12:] + POLYS + OTHER + RANDOM_POLYS[:4] + RANDOM_LINES[:4]:
    for b in BOXES:
        L.append(hx("ST_ClipByBox2D(%s,%s)" % (g(w), b)))
    L.append(hx("ST_ClipByBox2D(%s,'BOX(1 1,7 7)'::box2d)" % g(w, 4326)))
L.append(hx("ST_ClipByBox2D(%s,NULL)" % g(POLYS[0])))
PARAMS = ["", "join=round", "join=mitre", "join=miter mitre_limit=1.5", "join=bevel", "quad_segs=2",
          "quad_segs=0 join=mitre miter_limit=0", "join=foo", "quad_segs", "foo=1", "  quad_segs=3   ", "endcap=flat"]
for w in LINEAL + PTS[:2] + POLYS[:2]:
    for d in ("1", "-1", "0"):
        L.append(hx("ST_OffsetCurve(%s,%s)" % (g(w), d)))
    L.append(hx("ST_OffsetCurve(%s,5,'join=mitre quad_segs=2')" % g(w, 4326)))
for w in (LINES[2], LINES[4], RANDOM_LINES[3], LINES[13]):
    for p in PARAMS:
        L.append(hx("ST_OffsetCurve(%s,2,'%s')" % (g(w), p)))
    L.append(hx("ST_OffsetCurve(%s,100,'quad_segs=4')" % g(w)))
    L.append(hx("ST_OffsetCurve(%s,NULL)" % g(w)))
MATS = ["FF1FF0102", "212101212", "0FFFFFFF2", "TTTTTTTTT", "FFFFFFFFF", "212", ""]
PATS = ["T*T***T**", "T********", "212101212", "FF*FF****", "*********", "012TF*012", "T", ""]
for m in MATS:
    for p in PATS:
        L.append("SELECT ST_RelateMatch('%s','%s')" % (m, p))
L.append("SELECT ST_RelateMatch(NULL,'T********')")
for w in ALL + ["LINESTRING(0 0,NaN 1)", "POLYGON((0 0,10 0,10 10,0 10,0 0),(20 20,21 20,21 21,20 20))",
                "POLYGON((0 0,10 0,10 10,0 10,0 0),(0 0,5 5,0 0))", "POLYGON((0 0,1 0))"]:
    L.append("SELECT ST_IsValid(%s)" % g(w))
    L.append("SELECT ST_IsValid(%s,1)" % g(w))
    L.append("SELECT ST_IsValidReason(%s)" % g(w))
    L.append("SELECT ST_IsValidReason(%s,1)" % g(w))
    L.append("SELECT ST_IsValidDetail(%s)" % g(w))
    L.append("SELECT (ST_IsValidDetail(%s,1)).*" % g(w, 4326))
L.append("SELECT ST_IsValidDetail(NULL::geometry)")
L.append("SELECT valid, reason, ST_AsEWKT(location) FROM ST_IsValidDetail(%s)" % g(POLYS[2], 4326))
write("varias", L)

# ---------------------------------------------------------------- círculo inscrito
L = []
for w in EMPTY + PTS + LINES + POLYS + OTHER + RANDOM_POLYS + RANDOM_POINTS + ["POINT(NaN 1)"]:
    L.append("SELECT ST_AsEWKT(center), ST_AsEWKT(nearest), radius FROM ST_MaximumInscribedCircle(%s)" % g(w))
    L.append("SELECT ST_MaximumInscribedCircle(%s)" % g(w, 4326))
L.append("SELECT ST_MaximumInscribedCircle(NULL::geometry)")
write("circulo", L)

# LargestEmptyCircle. Sin tolerancias minúsculas, NaN ni infinitas: GEOS puede no terminar.
L = []
LEC = "SELECT ST_AsEWKT(center), ST_AsEWKT(nearest), radius FROM ST_LargestEmptyCircle(%s)"
BOUNDS = ["POINT EMPTY", "POLYGON((-5 -5,15 -5,15 15,-5 15,-5 -5))", "POLYGON((0 0,4 0,2 3,0 0))",
          "MULTIPOLYGON(((0 0,5 0,5 5,0 5,0 0)),((6 6,9 6,9 9,6 6)))", "LINESTRING(0 0,10 10,10 0)", "POINT(3 3)"]
for w in EMPTY + PTS + LINES + POLYS + OTHER + RANDOM_POLYS + RANDOM_POINTS + ["POINT(NaN 1)"]:
    L.append(LEC % g(w))
    L.append("SELECT ST_LargestEmptyCircle(%s)" % g(w, 4326))
    for tol in ("0.5", "-1"):
        L.append(LEC % ("%s,%s" % (g(w), tol)))
for w in PTS + LINES[:4] + POLYS[:4] + RANDOM_POINTS:
    for b in BOUNDS:
        L.append(LEC % ("%s,0,%s" % (g(w), g(b))))
    L.append(LEC % ("%s,0.25,%s" % (g(w, 4326), g(BOUNDS[1], 3857))))
L.append("SELECT ST_LargestEmptyCircle(NULL::geometry)")
L.append(LEC % "'MULTIPOINT(0 0,4 0,0 4)'::geometry, NULL")
L.append(LEC % "'MULTIPOINT(0 0,4 0,0 4)'::geometry, 0, NULL")
L.append(LEC % "'MULTIPOINT Z (0 0 1,4 0 2,0 4 3,4 4 4)'::geometry, boundary => 'POLYGON Z ((0 0 0,4 0 0,4 4 0,0 0 0))'")
L.append(LEC % "'MULTIPOINT M (0 0 1,4 0 2,0 4 3)'::geometry")
write("lec", L)

# ---------------------------------------------------------------- subdivide
L = []
BIG = [rpoly(n, 0, 0, 100) for n in (9, 20, 80, 300)]
BIG += ["POLYGON(%s,%s,%s)" % (star(30, 0, 0, 100, 0.2), star(40, 15, 10, 20, 0.3), star(25, -30, -20, 15, 0.3))
        for _ in range(2)]
BIG += [rline(100, False, 50), rmpoint(100), "MULTIPOLYGON((%s),(%s))" % (star(40, 0, 0, 10), star(30, 30, 0, 10))]
for w in BIG + POLYS + LINES + PTS + EMPTY + OTHER:
    for args in ("", ",5", ",8", ",30", ",10,0.5", ",256,-1.0"):
        L.append("SELECT ST_AsHEXEWKB(ST_Subdivide(%s%s))" % (g(w), args))
    L.append("SELECT count(*), sum(ST_NPoints(d)) FROM ST_Subdivide(%s,6) d" % g(w, 4326))
for a in ("4", "0", "-1", "NULL"):
    L.append("SELECT ST_AsHEXEWKB(ST_Subdivide(%s,%s))" % (g(BIG[1]), a))
L.append("SELECT ST_AsHEXEWKB(ST_Subdivide(%s,5))" % g("LINESTRING(0 0,0 1,0 2,0 3,0 4,0 5,0 6,0 7)"))
L.append("SELECT ST_AsHEXEWKB(ST_Subdivide(%s,5))" % g("MULTIPOINT(1 1,1 1,1 1,1 1,1 1,1 1,1 1)"))
write("subdivide", L)

# ---------------------------------------------------------------- generate points
L = []
for w in POLYS + RANDOM_POLYS + EMPTY + PTS[:3] + LINES[:2] + OTHER[:4]:
    for n, seed in ((1, 1), (10, 7), (100, 12345)):
        L.append(hx("ST_GeneratePoints(%s,%d,%d)" % (g(w), n, seed)))
    L.append(hx("ST_GeneratePoints(%s,5,2147483647)" % g(w, 4326)))
for n, seed in (("0", "1"), ("-1", "1"), ("5", "0"), ("5", "-3"), ("NULL", "1"), ("5", "NULL")):
    L.append(hx("ST_GeneratePoints(%s,%s,%s)" % (g(POLYS[0]), n, seed)))
L.append("SELECT ST_NPoints(ST_GeneratePoints(%s,50))" % g(POLYS[1]))
L.append("SELECT ST_Covers(%s, ST_GeneratePoints(%s,50))" % (g(RANDOM_POLYS[2]), g(RANDOM_POLYS[2])))
write("puntos", L)

# ---------------------------------------------------------------- arreglos y agregados
L = []
POOL = ["POINT(0 0)", "POINT(1 0)", "POINT(10 10)", "LINESTRING(0 0,1 1)", "LINESTRING(1 1,2 0)",
        "LINESTRING(20 20,21 21)", "POLYGON((0 0,2 0,2 2,0 2,0 0))", "POLYGON((2 0,4 0,4 2,2 2,2 0))",
        "POLYGON((8 8,12 8,12 12,8 12,8 8))", "POLYGON((30 30,31 30,31 31,30 30))", "POINT EMPTY",
        "LINESTRING EMPTY", "POLYGON EMPTY", "MULTIPOINT(0.5 0.5,20 20)", "POINT(2 0)",
        "GEOMETRYCOLLECTION(POINT(0 0),POINT(10 10))"]


def arr(items):
    return "ARRAY[%s]::geometry[]" % ",".join(items)


def values(items):
    return "(VALUES %s) t(i,g)" % ",".join("(%d,%s)" % (i, x) for i, x in enumerate(items))


sets = [[], ["NULL::geometry"], ["NULL::geometry", "NULL::geometry"], [g("POINT(1 1)")], [g("POINT EMPTY")],
        [g("POINT EMPTY"), g("POINT EMPTY")]]
for _ in range(60):
    k = R.randint(2, 9)
    srid = R.choice([None, None, None, 4326])
    items = [g(R.choice(POOL), srid) for _ in range(k)]
    if R.random() < 0.2:
        items.insert(R.randrange(len(items)), "NULL::geometry")
    sets.append(items)
# nubes grandes (orden del STRtree y uniones por tamaño)
for _ in range(6):
    sets.append([g("POINT(%s)" % pt(30)) for _ in range(R.randint(20, 60))])
    sets.append([g("LINESTRING(%s,%s)" % (pt(20, True), pt(20, True))) for _ in range(R.randint(12, 40))])
    sets.append([g(rpoly(5, R.uniform(0, 40), R.uniform(0, 40), 4)) for _ in range(R.randint(12, 30))])
sets.append([g("POINT(0 0)", 4326), g("POINT(1 1)", 3857)])
sets.append([g("LINESTRING Z (0 0 1,1 1 2)"), g("LINESTRING(1 1,2 2)")])
sets.append([g("CIRCULARSTRING(0 0,1 1,2 0)"), g("POINT(0 0)")])
for items in sets:
    a = arr(items) if items else "ARRAY[]::geometry[]"
    exprs = ["ST_Polygonize(%s)" % a, "ST_ClusterIntersecting(%s)" % a, "ST_ClusterWithin(%s,0)" % a,
             "ST_ClusterWithin(%s,1.5)" % a, "ST_ClusterWithin(%s,10)" % a, "ST_CoverageUnion(%s)" % a]
    L.append(hx(exprs[0]))
    L.append(hx(exprs[5]))
    for e in exprs[1:5]:
        L.append("SELECT ST_AsEWKT(x) FROM unnest(%s) x" % e)
    if items:
        v = values(items)
        L.append("SELECT ST_AsHEXEWKB(ST_Polygonize(g ORDER BY i)) FROM %s" % v)
        L.append("SELECT ST_AsHEXEWKB(ST_CoverageUnion(g ORDER BY i)) FROM %s" % v)
        L.append("SELECT ST_AsEWKT(x) FROM (SELECT unnest(ST_ClusterIntersecting(g ORDER BY i)) x FROM %s) s" % v)
        for t in ("1.5", "0.0", "8"):
            L.append("SELECT ST_AsEWKT(x) FROM (SELECT unnest(ST_ClusterWithin(g,%s ORDER BY i)) x FROM %s) s" % (t, v))
# rejillas para polygonize / coverage
for n in (2, 3, 5):
    lines, cells = [], []
    for i in range(n + 1):
        lines.append(g("LINESTRING(0 %d,%d %d)" % (i, n, i)))
        lines.append(g("LINESTRING(%d 0,%d %d)" % (i, i, n)))
    for i in range(n):
        for j in range(n):
            cells.append(g("POLYGON((%d %d,%d %d,%d %d,%d %d,%d %d))" % (i, j, i + 1, j, i + 1, j + 1, i, j + 1, i, j), 4326))
    noded = "(SELECT (ST_Dump(ST_Node(ST_Collect(%s)))).geom g) t" % arr(lines)
    L.append("SELECT ST_AsEWKT(ST_Polygonize(g)) FROM %s" % noded)
    L.append(hx("ST_Polygonize(%s)" % arr(lines)))
    L.append(hx("ST_CoverageUnion(%s)" % arr(cells)))
L.append("SELECT ST_AsEWKT(ST_Polygonize(g)) FROM (SELECT NULL::geometry g WHERE false) t")
L.append("SELECT ST_ClusterIntersecting(g) FROM (SELECT NULL::geometry g WHERE false) t")
L.append("SELECT ST_ClusterWithin(g,1) FROM (SELECT NULL::geometry g WHERE false) t")
L.append("SELECT ST_ClusterWithin(g,-1) FROM %s" % values([g("POINT(0 0)")]))
L.append("SELECT ST_ClusterWithin(g,NULL) FROM %s" % values([g("POINT(0 0)")]))
L.append("SELECT ST_AsEWKT(x) FROM unnest(ST_ClusterWithin(%s,-1)) x" % arr([g("POINT(0 0)")]))
L.append("SELECT ST_ClusterWithin(%s,1)" % "NULL::geometry[]")
L.append("SELECT i %% 2, ST_AsEWKT(ST_Polygonize(g ORDER BY i)) FROM %s GROUP BY 1 ORDER BY 1"
         % values([g("LINESTRING(0 0,1 0,1 1,0 0)")] * 4))
write("conjuntos", L)

# ---------------------------------------------------------------- BdPoly
L = []
TEXTS = ["MULTILINESTRING((0 0,10 0,10 10,0 10,0 0))",
         "MULTILINESTRING((0 0,10 0,10 10,0 10,0 0),(2 2,2 8,8 8,8 2,2 2))",
         "MULTILINESTRING((0 0,10 0),(10 0,10 10),(10 10,0 0))",
         "MULTILINESTRING((0 0,1 0,1 1,0 0),(5 5,6 5,6 6,5 5))",
         "MULTILINESTRING((0 0,1 1))", "LINESTRING(0 0,1 0,1 1,0 0)", "POINT(1 1)", "MULTILINESTRING EMPTY", "basura"]
for t in TEXTS:
    for f in ("ST_BdPolyFromText", "ST_BdMPolyFromText"):
        L.append("SELECT ST_AsEWKT(%s('%s',4326))" % (f, t))
        L.append("SELECT ST_AsEWKT(%s('%s',0))" % (f, t))
    L.append("SELECT ST_BdPolyFromText(NULL,4326)")
write("bdpoly", L)

# ---------------------------------------------------------------- geography y firmas
L = []
GEOG = ["POINT(-77.03 -12.04)", "MULTIPOINT(-77 -12,-76 -13,-78 -11)", "LINESTRING(-77 -12,-76 -13,-75 -11)",
        "MULTILINESTRING((-77 -12,-76 -13),(10 10,20 20,30 5))", "POLYGON((-77 -12,-76 -12,-76 -13,-77 -13,-77 -12))",
        "POLYGON((0 0,10 0,10 10,0 10,0 0),(2 2,2 8,8 8,8 2,2 2))",
        "MULTIPOLYGON(((-10 40,10 40,10 50,-10 50,-10 40)),((100 -40,110 -40,110 -30,100 -40)))",
        "POLYGON((179 10,-179 10,-179 12,179 12,179 10))", "LINESTRING(179 0,-179 1)",
        "POLYGON((0 80,90 80,180 80,-90 80,0 80))", "POINT(0 89)", "POINT(30 -85)", "LINESTRING(0 0,0.5 0.5)",
        "LINESTRING(0 0,5 0)", "LINESTRING(0 0,50 0)", "LINESTRING(0 0,100 40)", "LINESTRING(0 40,40 45)",
        "LINESTRING(0 70,80 75)", "LINESTRING(-179 -20,179 -20)", "POLYGON((0 0,1 0,1 1,0 0))",
        "GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,1 1))", "POINT Z (1 2 3)", "LINESTRING Z (0 0 0,10 10 10)",
        "POINT EMPTY", "POLYGON EMPTY", "LINESTRING EMPTY", "GEOMETRYCOLLECTION EMPTY"]
for _ in range(40):
    cx, cy = R.uniform(-175, 175), R.uniform(-85, 85)
    w = R.choice([0.01, 1, 4, 8, 20, 35, 60])
    h = R.choice([0.01, 1, 4, 20, 30])
    pts = ["%s %s" % (num(cx + R.uniform(-w, w) / 2), num(max(-89, min(89, cy + R.uniform(-h, h) / 2))))
           for _ in range(4)]
    GEOG.append(R.choice(["LINESTRING(%s)" % ",".join(pts), "MULTIPOINT(%s)" % ",".join(pts),
                          "POLYGON((%s,%s))" % (",".join(pts[:3]), pts[0])]))


def gg(w):
    return "'%s'::geography" % w


for w in GEOG:
    L.append("SELECT _ST_BestSRID(%s)" % gg(w))
    L.append("SELECT ST_AsEWKT(ST_Centroid(%s))" % gg(w))
    L.append("SELECT encode(ST_AsEWKB(ST_Centroid(%s,false)::geometry),'hex')" % gg(w))
    L.append("SELECT encode(ST_AsEWKB(ST_Centroid(%s)::geometry),'hex')" % gg(w))
    L.append("SELECT ST_AsEWKT(ST_Buffer(%s,1000),6)" % gg(w))
    L.append("SELECT ST_AsEWKT(ST_Intersection(%s,%s),6)" % (gg(w), gg("POLYGON((-80 -15,-70 -15,-70 0,-80 0,-80 -15))")))
for a, b in zip(GEOG, GEOG[1:] + GEOG[:1]):
    L.append("SELECT _ST_BestSRID(%s,%s)" % (gg(a), gg(b)))
for w in GEOG[:8]:
    L.append("SELECT ST_AsEWKT(ST_Buffer(%s,5000,'quad_segs=2'),6)" % gg(w))
    L.append("SELECT ST_AsEWKT(ST_Buffer(%s,5000,3),6)" % gg(w))
    L.append("SELECT ST_AsEWKT(ST_Intersection(%s,%s),6)" % (gg(w), gg(w)))
L.append("SELECT ST_AsEWKT(ST_Centroid('POINT(1 2)'),6)")
L.append("SELECT ST_AsEWKT(ST_Centroid('LINESTRING(0 0,4 4)'),6)")
L.append("SELECT ST_AsEWKT(ST_Buffer('POINT(1 2)',1,2),6)")
L.append("SELECT ST_AsEWKT(ST_Buffer('POINT(-77 -12)'::text,1,'quad_segs=2'),6)")
L.append("SELECT ST_AsEWKT(ST_Intersection('LINESTRING(0 0,4 4)','LINESTRING(0 4,4 0)'),6)")
for w in ("POINT(1 2)", "LINESTRING(0 0,4 4)", "POLYGON((0 0,1 0,1 1,0 0))"):
    for a in ("1,2", "1,8", "0.5,'join=mitre'", "-0.1,'endcap=flat'"):
        L.append("SELECT ST_AsEWKT(ST_Buffer(%s,%s),8)" % (g(w), a))
write("geografia", L)
