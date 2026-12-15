#!/usr/bin/env python3
"""Regenera tests/postgis/cases/accessors_*.sql.

Accesores, constructores, transformaciones simples, agregados y funciones
generadoras de filas (ST_Dump*). Una consulta por línea. Las salidas
geométricas se comparan en HEXEWKB (bit a bit).
"""
import itertools
import os

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "cases")


def q(s):
    return "'" + s.replace("'", "''") + "'"


def g(w, srid=None):
    return "ST_GeomFromEWKT(%s)" % q(("SRID=%d;" % srid if srid else "") + w)


def write(name, lines):
    seen, uniq = set(), []
    for ln in lines:
        if ln not in seen:
            seen.add(ln)
            uniq.append(ln)
    with open(os.path.join(OUT, name), "w") as fh:
        fh.write("-- generado por gen_accessors.py\n")
        fh.write("\n".join(uniq) + "\n")
    print("%-26s %5d" % (name, len(uniq)))


def hexo(expr):
    return "SELECT ST_AsHEXEWKB(%s)" % expr


def both(expr):
    return [hexo(expr), "SELECT ST_AsEWKT(%s)" % expr]


GEOMS = [
    # puntos
    "POINT(1 2)", "POINT Z (1 2 3)", "POINT M (1 2 3)", "POINT ZM (1 2 3 4)", "POINT EMPTY",
    "POINT Z EMPTY", "POINT(-77.03 -12.04)",
    # líneas
    "LINESTRING(0 0,10 10)", "LINESTRING(0 0,5 5,10 0)", "LINESTRING(0 0,10 0,10 10,0 0)",
    "LINESTRING Z (0 0 0,5 5 5,10 0 1)", "LINESTRING M (0 0 1,5 5 2,10 0 3)",
    "LINESTRING ZM (0 0 1 2,5 5 2 3,10 0 3 4)", "LINESTRING EMPTY", "LINESTRING Z EMPTY",
    "LINESTRING(0 0,0 0,5 5,5 5,10 10)", "LINESTRING(0 0,1 1,2 2,3 3,4 4)",
    "LINESTRING(0 0,10 0.1,20 0,30 0.2,40 0)", "LINESTRING Z (0 0 0,0 0 1)",
    "LINESTRING(0 0,0 0)",
    # polígonos
    "POLYGON((0 0,10 0,10 10,0 10,0 0))",
    "POLYGON((0 0,10 0,10 10,0 10,0 0),(2 2,2 8,8 8,8 2,2 2))",
    "POLYGON((0 0,10 0,10 10,0 10,0 0),(2 2,2 4,4 4,4 2,2 2),(6 6,6 8,8 8,8 6,6 6))",
    "POLYGON Z ((0 0 1,10 0 1,10 10 1,0 10 1,0 0 1))", "POLYGON M ((0 0 1,10 0 2,10 10 3,0 10 4,0 0 1))",
    "POLYGON ZM ((0 0 1 5,10 0 1 5,10 10 1 5,0 10 1 5,0 0 1 5))", "POLYGON EMPTY",
    "POLYGON((0 0,1 0,1 1,0 1,0 0))", "POLYGON((0 0,10 0,10 0.1,0 0.1,0 0))",
    "POLYGON((0 0,10 0,10 10,0 0))", "POLYGON((0 0,5 0.01,10 0,10 10,0 10,0 0))",
    # multi
    "MULTIPOINT(1 2,3 4)", "MULTIPOINT((1 2))", "MULTIPOINT(1 2,1 2,3 4)", "MULTIPOINT Z (1 2 3,4 5 6)",
    "MULTIPOINT EMPTY", "MULTIPOINT(EMPTY,(1 1))", "MULTIPOINT(1 1,2 2,3 3,1.0000001 1)",
    "MULTILINESTRING((0 0,10 10),(20 20,30 30))", "MULTILINESTRING((0 0,10 10))",
    "MULTILINESTRING((0 0,5 5),(5 5,10 0))", "MULTILINESTRING((0 0,10 0,10 10,0 0),(0 0,1 1))",
    "MULTILINESTRING Z ((0 0 0,5 5 5),(1 1 1,2 2 2))", "MULTILINESTRING EMPTY",
    "MULTILINESTRING((0 0,10 10),EMPTY)",
    "MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)),((20 20,30 20,30 30,20 30,20 20)))",
    "MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)))",
    "MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(2 2,2 8,8 8,8 2,2 2)),((20 20,30 20,30 30,20 30,20 20)))",
    "MULTIPOLYGON Z (((0 0 1,10 0 1,10 10 1,0 10 1,0 0 1)))", "MULTIPOLYGON EMPTY",
    # colecciones
    "GEOMETRYCOLLECTION(POINT(1 2),LINESTRING(0 0,1 1),POLYGON((0 0,1 0,1 1,0 1,0 0)))",
    "GEOMETRYCOLLECTION(POINT(1 2))", "GEOMETRYCOLLECTION(MULTIPOINT(1 2,3 4))",
    "GEOMETRYCOLLECTION(POINT(1 2),POINT(3 4))", "GEOMETRYCOLLECTION EMPTY",
    "GEOMETRYCOLLECTION(POINT EMPTY)", "GEOMETRYCOLLECTION(POINT EMPTY,POINT(1 1))",
    "GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 2),LINESTRING(0 0,1 1)),POINT(5 5))",
    "GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 1))),MULTILINESTRING((0 0,1 1),(2 2,3 3)))",
    "GEOMETRYCOLLECTION(MULTIPOINT(1 2,3 4),MULTIPOINT(5 6),LINESTRING(0 0,1 1),MULTILINESTRING((2 2,3 3)))",
    "GEOMETRYCOLLECTION Z (POINT Z (1 2 3),LINESTRING Z (0 0 0,1 1 1))",
    "GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY,POINT(1 1))",
    "GEOMETRYCOLLECTION(POLYGON((0 0,1 0,1 1,0 1,0 0)),MULTIPOLYGON(((5 5,6 5,6 6,5 6,5 5))))",
    # curvas y superficies
    "CIRCULARSTRING(0 0,1 1,2 0)", "CIRCULARSTRING(0 0,1 1,2 0,3 -1,4 0)", "CIRCULARSTRING EMPTY",
    "CIRCULARSTRING(0 0,1 1,0 0)", "CIRCULARSTRING Z (0 0 0,1 1 1,2 0 2)",
    "COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0))", "COMPOUNDCURVE((0 0,1 1),(1 1,2 0))",
    "COMPOUNDCURVE((0 0,1 1,0 0))", "COMPOUNDCURVE EMPTY", "COMPOUNDCURVE((0 0,1 1),(5 5,6 6))",
    "COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),CIRCULARSTRING(2 0,3 -1,4 0))",
    "CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0))",
    "CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,3 3,3 1,1 1))",
    "CURVEPOLYGON(COMPOUNDCURVE(CIRCULARSTRING(0 0,2 0,2 2),(2 2,0 2,0 0)))", "CURVEPOLYGON EMPTY",
    "MULTICURVE((0 0,1 1),CIRCULARSTRING(0 0,1 1,2 0))", "MULTICURVE EMPTY",
    "MULTISURFACE(((0 0,1 0,1 1,0 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0)))",
    "MULTISURFACE EMPTY",
    "POLYHEDRALSURFACE Z (((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)),((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,1 0 0,1 0 1,0 0 1,0 0 0)),((1 1 0,1 1 1,1 0 1,1 0 0,1 1 0)),((0 1 0,0 1 1,1 1 1,1 1 0,0 1 0)),((0 0 1,1 0 1,1 1 1,0 1 1,0 0 1)))",
    "POLYHEDRALSURFACE Z (((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)),((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)))",
    "POLYHEDRALSURFACE EMPTY",
    "TIN Z (((0 0 0,0 0 1,0 1 0,0 0 0)),((0 0 0,0 1 0,1 1 0,0 0 0)))",
    "TIN Z (((0 0 0,0 0 1,0 1 0,0 0 0)),((0 0 1,0 1 0,1 1 0,0 0 1)),((0 0 0,1 1 0,0 0 1,0 0 0)),((0 1 0,0 0 1,1 1 0,0 1 0)))",
    "TIN EMPTY",
    "TRIANGLE((0 0,1 0,0 1,0 0))", "TRIANGLE Z ((0 0 0,1 0 0,0 1 0,0 0 0))", "TRIANGLE EMPTY",
]

SRIDS = [None, 4326]


def sample(extra_srid=True):
    out = []
    for w in GEOMS:
        out.append(g(w))
    if extra_srid:
        for w in GEOMS[::5]:
            out.append(g(w, 4326))
    return out


ALL = sample()

# ----------------------------------------------------------------------------
# Escalares y accesores
# ----------------------------------------------------------------------------
sc = []
scalar_fns = [
    "ST_NumGeometries", "ST_NumInteriorRings", "ST_NumInteriorRing", "ST_NumPoints", "ST_NRings",
    "ST_Dimension", "ST_CoordDim", "ST_NDims", "ST_Zmflag", "ST_HasZ", "ST_HasM", "ST_IsClosed",
    "ST_IsRing", "ST_NPoints", "ST_IsEmpty", "ST_GeometryType", "ST_IsCollection",
]
for f in scalar_fns:
    for e in ALL:
        sc.append("SELECT %s(%s)" % (f, e))
for e in ALL:
    sc.append("SELECT ST_AsEWKT(ST_StartPoint(%s))" % e)
    sc.append("SELECT ST_AsEWKT(ST_EndPoint(%s))" % e)
    sc.append(hexo("ST_StartPoint(%s)" % e))
    sc.append(hexo("ST_EndPoint(%s)" % e))
    sc.append(hexo("ST_ExteriorRing(%s)" % e))
    sc.append("SELECT ST_AsEWKT(ST_ExteriorRing(%s))" % e)
IDX = [-5, -3, -2, -1, 0, 1, 2, 3, 4, 5, 6, 100]
for e in ALL:
    for i in IDX:
        sc.append(hexo("ST_PointN(%s,%d)" % (e, i)))
        sc.append(hexo("ST_GeometryN(%s,%d)" % (e, i)))
        sc.append(hexo("ST_InteriorRingN(%s,%d)" % (e, i)))
write("accessors_scalars.sql", sc)

# ----------------------------------------------------------------------------
# Transformaciones geométricas
# ----------------------------------------------------------------------------
tr = []
for e in ALL:
    for f in ["ST_Multi", "ST_Force2D", "ST_Force3D", "ST_Force3DZ", "ST_Force3DM", "ST_Force4D",
              "ST_ForceCollection", "ST_Reverse", "ST_FlipCoordinates", "ST_Boundary",
              "ST_CollectionHomogenize", "ST_CollectionExtract", "ST_RemoveRepeatedPoints"]:
        tr += both("%s(%s)" % (f, e))
    for z in ["7.5", "-1"]:
        for f in ["ST_Force3D", "ST_Force3DZ", "ST_Force3DM"]:
            tr.append(hexo("%s(%s,%s)" % (f, e, z)))
        tr.append(hexo("ST_Force4D(%s,%s,9)" % (e, z)))
    for t in [0, 1, 2, 3, 4]:
        tr.append(hexo("ST_CollectionExtract(%s,%d)" % (e, t)))
    for tol in ["0", "0.5", "1.5", "NULL"]:
        tr.append(hexo("ST_RemoveRepeatedPoints(%s,%s)" % (e, tol)))
    tr.append("SELECT ST_AsEWKT(ST_Force3D(%s))" % e)
write("accessors_transforms.sql", tr)

# ----------------------------------------------------------------------------
# Simplify y SnapToGrid
# ----------------------------------------------------------------------------
sp = []
for e in ALL:
    for tol in ["0", "0.05", "0.5", "1", "2", "100"]:
        sp.append(hexo("ST_Simplify(%s,%s)" % (e, tol)))
        sp.append(hexo("ST_Simplify(%s,%s,true)" % (e, tol)))
        sp.append(hexo("ST_Simplify(%s,%s,false)" % (e, tol)))
    for args in ["1", "0.5", "0.1", "0.3", "10", "0", "5, 5", "0, 0, 1, 1", "0.5, 0.5, 2, 2",
                 "0, 0, 0.001, 0.001"]:
        sp.append(hexo("ST_SnapToGrid(%s,%s)" % (e, args)) if "," not in args or args.count(",") == 0
                  else hexo("ST_SnapToGrid(%s,%s)" % (e, args)))
    sp.append(hexo("ST_SnapToGrid(%s,1,1,1,1)" % e))
    sp.append(hexo("ST_SnapToGrid(%s,0,0,0.5,0.5)" % e))
    sp.append(hexo("ST_SnapToGrid(%s,'POINT(0.5 0.5)'::geometry,1,1,0,0)" % e))
    sp.append(hexo("ST_SnapToGrid(%s,'POINT Z (0.5 0.5 0.5)'::geometry,1,1,1,1)" % e))
    sp.append(hexo("ST_SnapToGrid(%s,'POINT M (0.5 0.5 0.5)'::geometry,0,0,0,0.5)" % e))
    sp.append(hexo("ST_SnapToGrid(%s,'LINESTRING(0 0,1 1)'::geometry,1,1,0,0)" % e))
write("accessors_simplify.sql", sp)

# ----------------------------------------------------------------------------
# Constructores: collect, makeline, makepolygon, polygon
# ----------------------------------------------------------------------------
cs = []
pair_pool = [g(w) for w in GEOMS[::3]] + [g("POINT(1 2)", 4326), g("LINESTRING(0 0,1 1)", 4326)]
for a, b in itertools.product(pair_pool, repeat=2):
    cs += both("ST_Collect(%s,%s)" % (a, b))
cs.append(hexo("ST_Collect(NULL::geometry,%s)" % g("POINT(1 2)")))
cs.append(hexo("ST_Collect(%s,NULL::geometry)" % g("POINT(1 2)")))
cs.append("SELECT ST_Collect(NULL::geometry,NULL::geometry) IS NULL")
for a, b in itertools.product(PTS := [g(w) for w in ["POINT(0 0)", "POINT(1 1)", "POINT Z (1 2 3)", "POINT M (1 2 3)",
                                                    "POINT EMPTY", "LINESTRING(0 0,1 1)", "LINESTRING(1 1,2 2)",
                                                    "LINESTRING(5 5,6 6)", "LINESTRING Z (0 0 0,1 1 1)",
                                                    "LINESTRING EMPTY", "MULTIPOINT(1 1,2 2)", "POLYGON((0 0,1 0,1 1,0 0))",
                                                    "POINT ZM (1 2 3 4)"]], repeat=2):
    cs.append(hexo("ST_MakeLine(%s,%s)" % (a, b)))
cs.append(hexo("ST_MakeLine(%s,%s)" % (g("POINT(1 1)", 4326), g("POINT(2 2)"))))
cs.append(hexo("ST_MakeLine(%s,%s)" % (g("POINT(1 1)", 4326), g("POINT(2 2)", 4326))))
for combo in [[0, 1], [0, 1, 5], [2, 3], [0, 4], [4], [5, 6], [5, 7], [10], [11], [0, 10, 5], [5, 7, 8], []]:
    arr = "ARRAY[%s]::geometry[]" % ",".join(PTS[i] for i in combo) if combo else "ARRAY[]::geometry[]"
    cs.append(hexo("ST_MakeLine(%s)" % arr))
    cs.append(hexo("ST_Collect(%s)" % arr))
    cs.append(hexo("ST_Union(%s)" % arr))
cs.append("SELECT ST_MakeLine(ARRAY[NULL,NULL]::geometry[]) IS NULL")
cs.append(hexo("ST_MakeLine(ARRAY[%s,NULL,%s]::geometry[])" % (PTS[0], PTS[1])))
cs.append(hexo("ST_Collect(ARRAY[%s,NULL,%s]::geometry[])" % (PTS[0], PTS[1])))
cs.append(hexo("ST_Collect(ARRAY[%s,%s]::geometry[])" % (g("POINT(1 1)", 4326), g("POINT(2 2)"))))
cs.append(hexo("ST_MakeLine(ARRAY[%s,%s]::geometry[])" % (g("POINT(1 1)", 4326), g("POINT(2 2)"))))
cs.append(hexo("ST_Collect(ARRAY[%s,%s]::geometry[])" % (g("POINT Z (1 1 1)"), g("POINT(2 2)"))))
cs.append(hexo("ST_Union(ARRAY[%s,%s]::geometry[])" % (g("POINT(1 1)", 4326), g("POINT(2 2)"))))
cs.append(hexo("ST_Union(ARRAY[%s]::geometry[])" % g("POLYGON((0 0,1 0,1 1,0 1,0 0))")))
cs.append(hexo("ST_Union(ARRAY[%s,%s]::geometry[])" % (g("POLYGON((0 0,1 0,1 1,0 1,0 0))"), g("POLYGON((1 0,2 0,2 1,1 1,1 0))"))))
cs.append(hexo("ST_Union(ARRAY[%s,%s,%s]::geometry[])" % (g("POLYGON EMPTY"), g("POINT EMPTY"), g("LINESTRING EMPTY"))))
cs.append(hexo("ST_Union(ARRAY[%s,%s]::geometry[])" % (g("POLYGON Z ((0 0 1,1 0 1,1 1 1,0 1 1,0 0 1))"), g("POLYGON Z ((1 0 2,2 0 2,2 1 2,1 1 2,1 0 2))"))))
cs.append("SELECT ST_Union(ARRAY[NULL,NULL]::geometry[]) IS NULL")
cs.append("SELECT ST_Union(ARRAY[]::geometry[]) IS NULL")

shells = ["LINESTRING(0 0,10 0,10 10,0 10,0 0)", "LINESTRING(0 0,10 0,10 10,0 0)", "LINESTRING(0 0,10 0,10 10)",
          "LINESTRING(0 0,10 0,0 0)", "LINESTRING Z (0 0 1,10 0 1,10 10 1,0 0 1)", "LINESTRING M (0 0 1,10 0 1,10 10 1,0 0 1)",
          "POINT(1 1)", "LINESTRING EMPTY", "LINESTRING(0 0,10 0,10 10,0 0.0000001)"]
holes = ["LINESTRING(2 2,2 4,4 4,4 2,2 2)", "LINESTRING(2 2,2 4,4 4)", "LINESTRING Z (2 2 1,2 4 1,4 4 1,2 2 1)",
         "POINT(1 1)", "LINESTRING(2 2,2 4,4 4,4 2,2 3)"]
for s in shells:
    cs.append(hexo("ST_MakePolygon(%s)" % g(s)))
    cs.append(hexo("ST_MakePolygon(%s)" % g(s, 4326)))
    cs.append(hexo("ST_Polygon(%s,4326)" % g(s)))
    cs.append("SELECT ST_AsEWKT(ST_Polygon(%s,3857))" % g(s))
    for h in holes:
        cs.append(hexo("ST_MakePolygon(%s,ARRAY[%s]::geometry[])" % (g(s), g(h))))
    cs.append(hexo("ST_MakePolygon(%s,ARRAY[%s,%s]::geometry[])" % (g(s), g(holes[0]), g("LINESTRING(5 5,5 6,6 6,5 5)"))))
    cs.append(hexo("ST_MakePolygon(%s,ARRAY[%s]::geometry[])" % (g(s), g(holes[0], 4326))))
    cs.append(hexo("ST_MakePolygon(%s,ARRAY[]::geometry[])" % g(s)))
cs.append(hexo("ST_MakePolygon(%s,ARRAY[NULL]::geometry[])" % g(shells[0])))
write("accessors_constructors.sql", cs)

# ----------------------------------------------------------------------------
# Generadoras de filas y agregados
# ----------------------------------------------------------------------------
dp = []
for e in ALL:
    dp.append("SELECT path, ST_AsHEXEWKB(geom) FROM ST_Dump(%s)" % e)
    dp.append("SELECT path, ST_AsEWKT(geom) FROM ST_DumpPoints(%s)" % e)
    dp.append("SELECT path, ST_AsHEXEWKB(geom) FROM ST_DumpPoints(%s)" % e)
    dp.append("SELECT path, ST_AsHEXEWKB(geom) FROM ST_DumpSegments(%s)" % e)
    dp.append("SELECT path, ST_AsEWKT(geom) FROM ST_DumpRings(%s)" % e)
    dp.append("SELECT path, ST_AsHEXEWKB(geom) FROM ST_DumpRings(%s)" % e)
    dp.append("SELECT count(*) FROM ST_Dump(%s)" % e)
    dp.append("SELECT (ST_Dump(%s)).path" % e)
    dp.append("SELECT (ST_Dump(%s)).geom::text" % e)
write("accessors_dump.sql", dp)

ag = []
rows_sets = [
    ["POINT(1 2)", "POINT(3 4)", "POINT(5 6)"],
    ["POINT(1 2)", "POINT(3 4)", "POINT(1 2)"],
    ["LINESTRING(0 0,1 1)", "LINESTRING(1 1,2 2)", "LINESTRING(5 5,6 6)"],
    ["POINT(1 2)", "LINESTRING(0 0,1 1)", "POLYGON((0 0,1 0,1 1,0 0))"],
    ["POLYGON((0 0,1 0,1 1,0 1,0 0))", "POLYGON((1 0,2 0,2 1,1 1,1 0))", "POLYGON((0.5 0.5,1.5 0.5,1.5 1.5,0.5 1.5,0.5 0.5))"],
    ["POLYGON((0 0,1 0,1 1,0 1,0 0))"],
    ["POLYGON EMPTY", "POLYGON((0 0,1 0,1 1,0 1,0 0))", "POINT EMPTY"],
    ["POLYGON EMPTY", "POINT EMPTY"],
    ["LINESTRING EMPTY"],
    ["MULTIPOINT(1 2,3 4)", "POINT(5 6)"],
    ["POINT Z (1 2 3)", "POINT Z (4 5 6)"],
    ["POINT Z (1 2 3)", "POINT(4 5)"],
    ["POLYGON Z ((0 0 1,1 0 1,1 1 1,0 1 1,0 0 1))", "POLYGON Z ((1 0 2,2 0 2,2 1 2,1 1 2,1 0 2))"],
    ["GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))", "POINT(3 3)"],
    ["MULTIPOLYGON(((0 0,1 0,1 1,0 1,0 0)),((3 3,4 3,4 4,3 4,3 3)))", "POLYGON((1 0,2 0,2 1,1 1,1 0))"],
    ["POINT(1 1)", "POINT M (1 1 1)"],
]
for rs in rows_sets:
    for srid in [None, 4326]:
        vals = ",".join("(%s)" % g(w, srid) for w in rs)
        src = "(VALUES %s) AS t(g)" % vals
        for f in ["ST_Collect", "ST_MakeLine", "ST_Union", "ST_MemCollect", "ST_MemUnion", "ST_Extent"][:5]:
            ag.append(hexo("%s(g)" % f) + " FROM " + src)
        ag.append("SELECT ST_AsEWKT(ST_Union(g)) FROM " + src)
        ag.append("SELECT ST_AsEWKT(ST_Collect(g)) FROM " + src)
        ag.append(hexo("ST_Union(g,0.5)") + " FROM " + src)
        ag.append(hexo("ST_Union(g,0.01)") + " FROM " + src)
        ag.append(hexo("ST_Union(g,-1)") + " FROM " + src)
    vals = ",".join("(%s)" % g(w) for w in rs)
    vals_n = vals + ",(NULL::geometry)"
    src_n = "(VALUES %s) AS t(g)" % vals_n
    for f in ["ST_Collect", "ST_MakeLine", "ST_Union"]:
        ag.append(hexo("%s(g)" % f) + " FROM " + src_n)
ag.append("SELECT ST_Collect(g) IS NULL FROM (SELECT NULL::geometry) t(g)")
ag.append("SELECT ST_Union(g) IS NULL FROM (SELECT NULL::geometry) t(g)")
ag.append("SELECT ST_MakeLine(g) IS NULL FROM (SELECT NULL::geometry) t(g)")
ag.append("SELECT ST_Collect(g) IS NULL FROM (SELECT g FROM (SELECT NULL::geometry) t(g) WHERE false) t2")
ag.append("SELECT ST_Union(g) IS NULL FROM (SELECT g FROM (SELECT NULL::geometry) t(g) WHERE false) t2")
ag.append("SELECT ST_Union(g,0) IS NULL FROM (SELECT g FROM (SELECT NULL::geometry) t(g) WHERE false) t2")
ag.append(hexo("ST_Union(g)") + " FROM (SELECT ST_Buffer(ST_MakePoint(i,0),0.7) FROM generate_series(1,40) i) t(g)")
ag.append(hexo("ST_Collect(g)") + " FROM (SELECT ST_MakePoint(i,i) FROM generate_series(1,1000) i) t(g)")
ag.append(hexo("ST_MakeLine(g)") + " FROM (SELECT ST_MakePoint(i,i*2) FROM generate_series(1,500) i) t(g)")
ag.append("SELECT ST_NPoints(ST_Union(g)) FROM (SELECT ST_Buffer(ST_MakePoint(i,0),0.7) FROM generate_series(1,200) i) t(g)")
ag.append("SELECT ST_MakeLine(a.g) FROM (SELECT 1) x, LATERAL (SELECT ST_MakePoint(1,1) g) a WHERE false")
write("accessors_aggregates.sql", ag)
