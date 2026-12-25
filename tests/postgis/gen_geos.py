#!/usr/bin/env python3
"""Regenera tests/postgis/cases/{geos,measures,geojson,transform}_*.sql.

Una consulta por línea (formato de diff.py). Geometrías de una app de lugares (puntos en
Lima ~(-77.03,-12.04), polígonos de distrito, multipolígonos, huecos, bowties
inválidos, vacíos, colecciones) combinadas en pares. Las salidas geométricas se
comparan en HEXEWKB (bit a bit) y en EWKT en las pruebas de aspecto.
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
        fh.write("-- generado por gen_geos.py\n")
        fh.write("\n".join(uniq) + "\n")
    print("%-26s %5d" % (name, len(uniq)))


def hexo(expr):
    return "SELECT ST_AsHEXEWKB(%s)" % expr


# --------------------------------------------------------------------------
# Batería de geometrías
# --------------------------------------------------------------------------
PTS = [
    "POINT(0 0)", "POINT(5 5)", "POINT(10 10)", "POINT(10 5)", "POINT(-77.03 -12.04)",
    "POINT(-77.0428 -12.0464)", "POINT Z (1 2 3)", "POINT EMPTY", "POINT(15 15)",
]
LINES = [
    "LINESTRING(0 0,10 10)", "LINESTRING(0 10,10 0)", "LINESTRING(-77.1 -12.1,-77.0 -12.0,-76.9 -12.05)",
    "LINESTRING(0 0,5 5,10 0)", "LINESTRING EMPTY", "LINESTRING Z (0 0 0,5 5 5)",
    "LINESTRING(0 0,10 0,10 10,0 0)", "LINESTRING(0 5,20 5)", "LINESTRING(0 0,10 10,0 10,10 0)",
]
POLYS = [
    "POLYGON((0 0,10 0,10 10,0 10,0 0))",
    "POLYGON((0 0,10 0,10 10,0 10,0 0),(2 2,2 8,8 8,8 2,2 2))",
    "POLYGON((-77.06 -12.08,-77.0 -12.08,-77.0 -12.02,-77.06 -12.02,-77.06 -12.08))",
    "POLYGON((10 0,20 0,20 10,10 10,10 0))",
    "POLYGON((5 5,15 5,15 15,5 15,5 5))",
    "POLYGON((0 0,10 10,10 0,0 10,0 0))",
    "POLYGON((2 2,4 2,3 4,2 2))",
    "POLYGON EMPTY",
    "POLYGON Z ((0 0 1,10 0 1,10 10 1,0 10 1,0 0 1))",
]
MULTI = [
    "MULTIPOINT((0 0),(5 5),(20 20))",
    "MULTILINESTRING((0 0,10 10),(0 10,10 0))",
    "MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)),((20 20,30 20,30 30,20 30,20 20)))",
    "MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(2 2,2 8,8 8,8 2,2 2)),((3 3,5 3,5 5,3 5,3 3)))",
    "GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5),POLYGON((0 0,4 0,4 4,0 4,0 0)))",
    "GEOMETRYCOLLECTION EMPTY",
    "MULTIPOINT EMPTY",
]
ALL = PTS + LINES + POLYS + MULTI
# subconjunto para pares (evita explosión combinatoria)
PAIR = [
    "POINT(0 0)", "POINT(5 5)", "POINT(15 15)", "POINT(-77.03 -12.04)", "POINT EMPTY",
    "LINESTRING(0 0,10 10)", "LINESTRING(0 10,10 0)", "LINESTRING(0 5,20 5)", "LINESTRING(0 0,10 0,10 10,0 0)",
    "LINESTRING EMPTY",
    "POLYGON((0 0,10 0,10 10,0 10,0 0))",
    "POLYGON((0 0,10 0,10 10,0 10,0 0),(2 2,2 8,8 8,8 2,2 2))",
    "POLYGON((-77.06 -12.08,-77.0 -12.08,-77.0 -12.02,-77.06 -12.02,-77.06 -12.08))",
    "POLYGON((10 0,20 0,20 10,10 10,10 0))",
    "POLYGON((5 5,15 5,15 15,5 15,5 5))",
    "POLYGON((0 0,10 10,10 0,0 10,0 0))",
    "POLYGON EMPTY",
    "MULTIPOINT((0 0),(5 5),(20 20))",
    "MULTILINESTRING((0 0,10 10),(0 10,10 0))",
    "MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0)),((20 20,30 20,30 30,20 30,20 20)))",
    "MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(2 2,2 8,8 8,8 2,2 2)),((3 3,5 3,5 5,3 5,3 3)))",
    "GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5),POLYGON((0 0,4 0,4 4,0 4,0 0)))",
    "GEOMETRYCOLLECTION EMPTY",
]

# --------------------------------------------------------------------------
# Medidas
# --------------------------------------------------------------------------
meas = []
for w in ALL:
    for f in ["ST_Area", "ST_Length", "ST_Perimeter", "ST_3DLength", "ST_3DPerimeter"]:
        meas.append("SELECT %s(%s)" % (f, g(w)))
for a, b in itertools.product(PAIR, PAIR):
    A, B = g(a), g(b)
    meas.append("SELECT ST_Distance(%s,%s)" % (A, B))
    meas.append("SELECT ST_DWithin(%s,%s,3)" % (A, B))
    meas.append("SELECT ST_DWithin(%s,%s,0)" % (A, B))
    meas.append("SELECT _ST_MaxDistance(%s,%s)" % (A, B))
    meas.append(hexo("ST_ClosestPoint(%s,%s)" % (A, B)))
    meas.append(hexo("ST_ShortestLine(%s,%s)" % (A, B)))
    meas.append(hexo("_ST_LongestLine(%s,%s)" % (A, B)))
# casos propios
for a, b in [("POINT(1 1)", "POINT(1 1)"), ("POINT(0 0)", "POINT(3 4)")]:
    meas.append("SELECT ST_Azimuth(%s,%s)" % (g(a), g(b)))
for a in PTS[:6]:
    for b in PTS[:6]:
        meas.append("SELECT ST_Azimuth(%s,%s)" % (g(a), g(b)))
meas.append("SELECT ST_Azimuth(%s,%s)" % (g("LINESTRING(0 0,1 1)"), g("POINT(1 1)")))
meas.append("SELECT ST_Azimuth(%s,%s)" % (g("POINT(0 0)", 4326), g("POINT(1 1)", 3857)))
meas.append("SELECT ST_Distance(%s,%s)" % (g("POINT(0 0)", 4326), g("POINT(1 1)", 3857)))
meas.append("SELECT ST_DWithin(%s,%s,-1)" % (g("POINT(0 0)"), g("POINT(1 1)")))
meas.append("SELECT ST_DWithin(%s,%s,1)" % (g("POINT(0 0)", 1), g("POINT(1 1)", 2)))
# Lima: distritos y puntos
LIMA_D = "POLYGON((-77.06 -12.08,-77.0 -12.08,-77.0 -12.02,-77.06 -12.02,-77.06 -12.08))"
for x in ["-77.03 -12.04", "-77.07 -12.04", "-77.0 -12.05", "-77.06 -12.08", "-77.03 -12.08"]:
    P = g("POINT(%s)" % x, 4326)
    D = g(LIMA_D, 4326)
    meas.append("SELECT ST_Distance(%s,%s)" % (P, D))
    meas.append("SELECT ST_DWithin(%s,%s,0.01)" % (P, D))
write("measures_basic.sql", meas)

# --------------------------------------------------------------------------
# Predicados
# --------------------------------------------------------------------------
pred = []
PREDS = ["ST_Contains", "ST_Within", "ST_Covers", "ST_CoveredBy", "ST_Intersects", "ST_Disjoint", "ST_Touches",
         "ST_Crosses", "ST_Overlaps", "ST_Equals", "ST_ContainsProperly"]
for a, b in itertools.product(PAIR, PAIR):
    A, B = g(a), g(b)
    for f in PREDS:
        pred.append("SELECT %s(%s,%s)" % (f, A, B))
    pred.append("SELECT ST_Relate(%s,%s)" % (A, B))
    pred.append("SELECT ST_Relate(%s,%s,2)" % (A, B))
    pred.append("SELECT ST_Relate(%s,%s,'T*F**F***')" % (A, B))
    pred.append("SELECT ST_Relate(%s,%s,'****T****')" % (A, B))
# punto en polígono (atajos de C): bordes, huecos, multipuntos, Lima
HOLE = "POLYGON((0 0,10 0,10 10,0 10,0 0),(2 2,2 8,8 8,8 2,2 2))"
for px in ["0 0", "5 0", "5 5", "3 3", "2 5", "9 9", "10 10", "-1 5", "5 10", "2 2", "8 2.0000000000001"]:
    for poly in [HOLE, "MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(2 2,2 8,8 8,8 2,2 2)),((3 3,5 3,5 5,3 5,3 3)))"]:
        for f in ["ST_Contains", "ST_Covers", "ST_Intersects", "ST_ContainsProperly", "ST_Touches", "ST_Disjoint"]:
            pred.append("SELECT %s(%s,%s)" % (f, g(poly), g("POINT(%s)" % px)))
        for f in ["ST_Within", "ST_CoveredBy", "ST_Intersects"]:
            pred.append("SELECT %s(%s,%s)" % (f, g("POINT(%s)" % px), g(poly)))
for mp in ["MULTIPOINT((5 5),(1 1))", "MULTIPOINT((5 5),(15 15))", "MULTIPOINT((0 0),(5 0))", "MULTIPOINT((5 0),(10 10))",
           "MULTIPOINT((3 3),(5 5),(4 4))", "MULTIPOINT EMPTY"]:
    for f in ["ST_Contains", "ST_Covers", "ST_Intersects"]:
        pred.append("SELECT %s(%s,%s)" % (f, g(HOLE), g(mp)))
    for f in ["ST_Within", "ST_CoveredBy", "ST_Intersects"]:
        pred.append("SELECT %s(%s,%s)" % (f, g(mp), g(HOLE)))
# SRID distinto y errores
for f in PREDS:
    pred.append("SELECT %s(%s,%s)" % (f, g("POINT(0 0)", 4326), g("POINT(0 0)", 3857)))
    pred.append("SELECT %s(%s,%s)" % (f, g("POLYGON((0 0,1 0,1 1,0 0))", 4326), g("POINT(0 0)", 0)))
# Lima
for x in ["-77.03 -12.04", "-77.07 -12.04", "-77.0 -12.05", "-77.06 -12.08"]:
    for f in ["ST_Contains", "ST_Covers", "ST_Intersects", "ST_Touches"]:
        pred.append("SELECT %s(%s,%s)" % (f, g(LIMA_D, 4326), g("POINT(%s)" % x, 4326)))
# relate con patrón inválido
pred.append("SELECT ST_Relate(%s,%s,'xyz')" % (g("POINT(0 0)"), g("POINT(0 0)")))
pred.append("SELECT ST_Relate(%s,%s,'T*F**F***XYZ12345')" % (g("POINT(0 0)"), g("POINT(0 0)")))
pred.append("SELECT ST_Relate(%s,%s,5)" % (g("POINT(0 0)"), g("POINT(0 0)")))
write("geos_predicates.sql", pred)

# --------------------------------------------------------------------------
# Operaciones
# --------------------------------------------------------------------------
ops = []
for a, b in itertools.product(PAIR, PAIR):
    A, B = g(a), g(b)
    for f in ["ST_Intersection", "ST_Union", "ST_Difference", "ST_SymDifference"]:
        ops.append(hexo("%s(%s,%s)" % (f, A, B)))
for a, b in [("POLYGON((0 0,10 0,10 10,0 10,0 0))", "POLYGON((5 5,15 5,15 15,5 15,5 5))"),
             ("POLYGON((0 0,10 0,10 10,0 10,0 0))", "POLYGON((10 0,20 0,20 10,10 10,10 0))")]:
    for f in ["ST_Intersection", "ST_Union", "ST_Difference", "ST_SymDifference"]:
        ops.append(hexo("%s(%s,%s,1)" % (f, g(a), g(b))))
        ops.append(hexo("%s(%s,%s,0.5)" % (f, g(a), g(b))))
ops.append(hexo("ST_Union(%s,%s)" % (g("POINT(0 0)", 4326), g("POINT(1 1)", 3857))))
ops.append(hexo("ST_Intersection(%s,%s)" % (g("POINT(0 0)", 4326), g("POINT(1 1)", 3857))))
ops.append(hexo("ST_Union(%s,%s)" % (g("POLYGON((0 0,10 0,10 10,0 10,0 0))", 4326), g("POLYGON((5 5,15 5,15 15,5 15,5 5))", 4326))))
for w in ALL:
    G = g(w)
    ops.append("SELECT ST_IsValid(%s)" % G)
    ops.append("SELECT ST_IsValidReason(%s)" % G)
    ops.append("SELECT ST_IsSimple(%s)" % G)
    ops.append(hexo("ST_ConvexHull(%s)" % G))
    ops.append(hexo("ST_Centroid(%s)" % G))
    ops.append(hexo("ST_PointOnSurface(%s)" % G))
    ops.append(hexo("ST_MakeValid(%s)" % G))
    ops.append(hexo("ST_SimplifyPreserveTopology(%s,1)" % G))
    ops.append(hexo("ST_SimplifyPreserveTopology(%s,0.5)" % G))
    ops.append(hexo("ST_UnaryUnion(%s)" % G))
    for r in ["1", "-1", "0", "2.5"]:
        ops.append(hexo("ST_Buffer(%s,%s)" % (G, r)))
    ops.append(hexo("ST_Buffer(%s,1,2)" % G))
    ops.append(hexo("ST_Buffer(%s,1,'quad_segs=3 endcap=flat join=bevel')" % G))
    ops.append(hexo("ST_Buffer(%s,1,'endcap=square join=mitre mitre_limit=2')" % G))
    ops.append(hexo("ST_Buffer(%s,1,'side=left')" % G))
    ops.append(hexo("ST_Buffer(%s,1,'side=right')" % G))
for w in ["POLYGON((0 0,10 10,10 0,0 10,0 0))", "POLYGON((0 0,10 0,10 10,0 10,0 0),(5 5,15 5,15 15,5 15,5 5))",
          "POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,3 1,3 3,1 3,1 1),(2 2,5 2,5 5,2 5,2 2))", "LINESTRING(0 0,0 0)",
          "LINESTRING(1 1)", "POLYGON((0 0,1 1))", "POLYGON((0 0,1 0,1 1,0 0))", "MULTIPOLYGON(((0 0,2 0,2 2,0 2,0 0)),((1 1,3 1,3 3,1 3,1 1)))",
          "POLYGON((0 0,5 0,5 5,0 5,0 0),(0 0,2 0,2 2,0 2,0 0))", "POLYGON((0 0,1 0,0 0,1 0,0 0))"]:
    G = g(w)
    ops.append(hexo("ST_MakeValid(%s)" % G))
    ops.append(hexo("ST_MakeValid(%s,'method=structure')" % G))
    ops.append(hexo("ST_MakeValid(%s,'method=linework keepcollapsed=true')" % G))
    ops.append("SELECT ST_IsValid(%s)" % G)
    ops.append("SELECT ST_IsValidReason(%s)" % G)
ops.append(hexo("ST_MakeValid(%s,'method=foo')" % g("POINT(0 0)")))
ops.append(hexo("ST_MakeValid(%s,'keepcollapsed=maybe')" % g("POINT(0 0)")))
ops.append(hexo("ST_MakeValid(%s,'foo')" % g("POINT(0 0)")))
ops.append("SELECT ST_Buffer(%s,1,'foo=bar')" % g("POINT(0 0)"))
ops.append("SELECT ST_Buffer(%s,1,'endcap=bad')" % g("POINT(0 0)"))
ops.append("SELECT ST_Buffer(%s,1,'join=bad')" % g("POINT(0 0)"))
ops.append("SELECT ST_Buffer(%s,1,'side=bad')" % g("POINT(0 0)"))
ops.append("SELECT ST_Buffer(%s,1,'quad_segs')" % g("POINT(0 0)"))
ops.append(hexo("ST_Buffer(%s,10)" % g("POINT(-77.03 -12.04)", 4326)))
ops.append(hexo("ST_Buffer(%s,0.01,4)" % g("POINT(-77.03 -12.04)", 4326)))
ops.append(hexo("ST_Buffer(%s,0.002,8)" % g("LINESTRING(-77.1 -12.1,-77.0 -12.0,-76.9 -12.05)", 4326)))
ops.append(hexo("ST_Union(%s,%s)" % (g(LIMA_D, 4326), g("POLYGON((-77.0 -12.08,-76.94 -12.08,-76.94 -12.02,-77.0 -12.02,-77.0 -12.08))", 4326))))
ops.append("SELECT ST_IsValidReason(%s)" % g("POLYGON((0 0,1 0,1 1))"))
write("geos_ops.sql", ops)

if __name__ == "__main__":
    pass
