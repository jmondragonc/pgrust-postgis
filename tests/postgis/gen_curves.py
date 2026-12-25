#!/usr/bin/env python3
"""Genera cases/curves.sql: geometrías curvas (linealización, ST_LineToCurve,
medidas sobre arcos, caja, rutas GEOS y formatos)."""
import os
import random

HERE = os.path.dirname(os.path.abspath(__file__))
rnd = random.Random(20260307)

CURVES = [
    "CIRCULARSTRING(0 0,1 1,2 0)",
    "CIRCULARSTRING(0 0,1 -1,2 0)",
    "CIRCULARSTRING(2 0,1 1,0 0)",
    "CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0)",
    "CIRCULARSTRING(0 0,2 0,0 0)",
    "CIRCULARSTRING(0 0,0 0,0 0)",
    "CIRCULARSTRING(0 0,1 1,1 1)",
    "CIRCULARSTRING(0 0,0 0,2 2)",
    "CIRCULARSTRING(0 0,1 1,2 2)",
    "CIRCULARSTRING(0 0,3 3,1 1)",
    "CIRCULARSTRING(0 0,1 1.000000001,2 2)",
    "CIRCULARSTRING(0 0,1 1,2 0,3 -1,4 0)",
    "CIRCULARSTRING(0 0,1 1,2 0,3 0,4 0)",
    "CIRCULARSTRING(1e6 1e6,1000001 1000001,1000002 1e6)",
    "CIRCULARSTRING(0 0,100 0.001,200 0)",
    "CIRCULARSTRING Z(0 0 1,1 1 5,2 0 9)",
    "CIRCULARSTRING M(0 0 1,1 -1 5,2 0 9)",
    "CIRCULARSTRING ZM(0 0 1 2,1 1 5 6,2 0 9 1)",
    "CIRCULARSTRING Z(0 0 1,2 0 7,0 0 1)",
    "SRID=4326;CIRCULARSTRING(-77 -12,-76.5 -11.5,-76 -12)",
    "CIRCULARSTRING EMPTY",
    "COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0))",
    "COMPOUNDCURVE((-1 0,0 0),CIRCULARSTRING(0 0,1 1,2 0))",
    "COMPOUNDCURVE(CIRCULARSTRING(0 0,2 2,4 0),(4 0,4 -2,0 -2,0 0))",
    "COMPOUNDCURVE Z(CIRCULARSTRING(0 0 1,1 1 2,2 0 3),(2 0 3,3 0 4))",
    "COMPOUNDCURVE EMPTY",
    "CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0))",
    "CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,3 3,3 1,1 1))",
    "CURVEPOLYGON(COMPOUNDCURVE(CIRCULARSTRING(0 0,2 2,4 0),(4 0,4 -2,0 -2,0 0)),CIRCULARSTRING(1 -1,2 0,3 -1,2 -1.5,1 -1))",
    "CURVEPOLYGON((0 0,10 0,10 10,0 10,0 0),CIRCULARSTRING(2 5,5 8,8 5,5 2,2 5))",
    "CURVEPOLYGON(CIRCULARSTRING(0 0,5 0,0 0))",
    "CURVEPOLYGON Z(CIRCULARSTRING(0 0 1,4 0 2,4 4 3,0 4 4,0 0 1))",
    "CURVEPOLYGON EMPTY",
    "MULTICURVE((5 5,6 6),CIRCULARSTRING(0 0,1 1,2 0))",
    "MULTICURVE(CIRCULARSTRING(0 0,1 1,2 0),COMPOUNDCURVE(CIRCULARSTRING(3 0,4 1,5 0),(5 0,6 0)))",
    "MULTICURVE EMPTY",
    "MULTISURFACE(CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0)),((10 10,12 10,12 12,10 10)))",
    "MULTISURFACE EMPTY",
    "MULTISURFACE Z EMPTY",
    "GEOMETRYCOLLECTION(CIRCULARSTRING(0 0,1 1,2 0),POINT(1 0),MULTICURVE(CIRCULARSTRING(5 0,6 1,7 0)))",
]

OTHERS = [
    "POINT(1 0)",
    "POINT(1 1)",
    "POINT(2 2)",
    "POINT(1 -1)",
    "POINT(10 10)",
    "LINESTRING(0 2,2 2)",
    "LINESTRING(0 1,2 1)",
    "LINESTRING(-1 0.5,3 0.5)",
    "LINESTRING(1 -3,1 3)",
    "POLYGON((0 0,4 0,4 4,0 4,0 0))",
    "POLYGON((20 20,21 20,21 21,20 20))",
    "TRIANGLE((0 0,5 0,0 5,0 0))",
    "MULTIPOINT(1 0,3 3)",
    "CIRCULARSTRING(0 3,1 2,2 3)",
    "CIRCULARSTRING(5 0,6 1,7 0)",
    "CURVEPOLYGON(CIRCULARSTRING(1 1,3 1,3 3,1 3,1 1))",
    "CURVEPOLYGON(CIRCULARSTRING(20 0,24 0,24 4,20 4,20 0))",
    "POINT EMPTY",
]

LINES = [
    "LINESTRING(0 0,1 1)",
    "LINESTRING(0 0,1 0,2 0,3 0,4 0)",
    "POLYGON((0 0,1 0,1 1,0 1,0 0))",
    "POLYGON((0 0,1 0,1 1,0 0))",
    "MULTILINESTRING((0 0,1 1),(2 2,3 3,4 3,5 2))",
    "POINT(1 1)",
    "GEOMETRYCOLLECTION(POINT(0 0),LINESTRING(0 0,1 1,2 0,3 -1,4 0))",
    "LINESTRING EMPTY",
    "POLYGON EMPTY",
]


def g(w):
    return "'%s'::geometry" % w


def main():
    q = []
    unary = [
        "ST_AsEWKT(ST_CurveToLine({g}), 8)",
        "ST_AsEWKT(ST_CurveToLine({g}, 2), 10)",
        "ST_AsEWKT(ST_CurveToLine({g}, 0.1, 1), 10)",
        "ST_AsEWKT(ST_CurveToLine({g}, 0.5, 2), 10)",
        "ST_AsEWKT(ST_CurveToLine({g}, 3, 0, 1), 10)",
        "ST_AsEWKT(ST_CurveToLine({g}, 0.7, 2, 1), 10)",
        "ST_AsEWKT(ST_CurveToLine({g}, 0.7, 2, 3), 10)",
        "md5(ST_AsEWKB(ST_CurveToLine({g}))::text)",
        "ST_AsEWKT(ST_LineToCurve(ST_CurveToLine({g}, 8)), 6)",
        "ST_Length({g}), ST_Perimeter({g}), ST_Area({g}), ST_Length2D({g}), ST_Perimeter2D({g}), ST_3DLength({g}), ST_3DPerimeter({g})",
        "Box2D({g}), Box3D({g}), ST_HasArc({g})",
        "ST_AsEWKT(ST_ForceSFS({g}), 8)",
        "ST_AsEWKT(ST_ForceSFS({g}, '1.2'), 8)",
        "ST_IsValid({g}), ST_IsSimple({g})",
        "ST_AsEWKT(ST_Centroid({g}), 8), ST_AsEWKT(ST_PointOnSurface({g}), 8)",
        "ST_AsEWKT(ST_Envelope({g}), 8), ST_AsEWKT(ST_ConvexHull({g}), 8)",
        "ST_AsEWKT(ST_MinimumBoundingCircle({g}, 4), 8)",
        "ST_AsGeoJSON({g})",
        "ST_AsText(ST_Buffer({g}, 0.5, 2), 6)",
        "ST_IsRing({g})",
        "ST_IsClosed({g}), ST_NPoints({g}), ST_Dimension({g})",
    ]
    for w in CURVES:
        for f in unary:
            q.append("SELECT %s;" % f.format(g=g(w)))
    binary = [
        "ST_Distance({a}, {b}), ST_Distance({b}, {a})",
        "ST_AsText(ST_ShortestLine({a}, {b}), 8), ST_AsText(ST_ShortestLine({b}, {a}), 8)",
        "ST_AsText(ST_ClosestPoint({a}, {b}), 8), ST_AsText(ST_ClosestPoint({b}, {a}), 8)",
        "ST_DWithin({a}, {b}, 0.5), ST_Intersects({a}, {b})",
        "ST_MaxDistance({a}, {b})",
        "ST_AsText(ST_LongestLine({b}, {a}), 8)",
    ]
    for a in CURVES:
        for b in OTHERS:
            sa, sb = g(a), g(b)
            if "SRID=" in a:
                sb = "ST_SetSRID(%s, 4326)" % sb
            for f in binary:
                q.append("SELECT %s;" % f.format(a=sa, b=sb))
    for w in LINES:
        q.append("SELECT ST_AsEWKT(ST_LineToCurve(%s), 8);" % g(w))
        q.append("SELECT ST_AsEWKT(ST_CurveToLine(%s), 8);" % g(w))
    # arcos linealizados a mano y recuperados
    for n in (1, 2, 3, 7, 32):
        for w in CURVES[:4] + CURVES[15:19]:
            q.append("SELECT ST_AsEWKT(ST_LineToCurve(ST_CurveToLine(%s, %d)), 6);" % (g(w), n))
    q.append("SELECT ST_AsText(ST_LineToCurve(ST_Buffer('POINT(1 2)'::geometry, 5)), 6);")
    q.append("SELECT ST_AsText(ST_LineToCurve(ST_Buffer('LINESTRING(0 0,10 0)'::geometry, 2)), 6);")
    # tolerancias límite y errores
    base = g(CURVES[0])
    for tol, tt in [("0", 0), ("-1", 0), ("1.5", 0), ("0", 1), ("-1", 1), ("0", 2), ("-1", 2), ("1", 3),
                    ("1e-9", 1), ("1e9", 1), ("'Infinity'", 1), ("'NaN'", 1), ("'NaN'", 2), ("1e-30", 2),
                    ("'Infinity'", 2), ("1e30", 0), ("'NaN'", 0), ("100", 2)]:
        q.append("SELECT ST_NPoints(ST_CurveToLine(%s, %s, %d)), ST_AsText(ST_CurveToLine(%s, %s, %d), 6);"
                 % (base, tol, tt, base, tol, tt))
    for n in (-1, 0, 1):
        q.append("SELECT ST_AsText(ST_CurveToLine(%s, %d), 6);" % (base, n))
    # arcos aleatorios: longitud, distancia y caja
    for _ in range(150):
        def c():
            return "%d %d" % (rnd.randint(-5, 5), rnd.randint(-5, 5))
        a = "CIRCULARSTRING(%s,%s,%s)" % (c(), c(), c())
        b = "CIRCULARSTRING(%s,%s,%s)" % (c(), c(), c())
        line = "LINESTRING(%s,%s)" % (c(), c())
        pt = "POINT(%s)" % c()
        q.append("SELECT ST_Length(%s), Box2D(%s), ST_Distance(%s, %s), ST_Distance(%s, %s), ST_Distance(%s, %s);"
                 % (g(a), g(a), g(a), g(b), g(a), g(line), g(a), g(pt)))
        ring = "CURVEPOLYGON(CIRCULARSTRING(%s,%s,%s,%s,%s))"
        p0 = c()
        ring = ring % (p0, c(), c(), c(), p0)
        q.append("SELECT ST_Area(%s), ST_Perimeter(%s), ST_Distance(%s, %s), ST_Intersects(%s, %s);"
                 % (g(ring), g(ring), g(ring), g(pt), g(ring), g(pt)))
    # ST_LocateBetween con desplazamiento
    for w in ["LINESTRING M(0 0 0,10 0 10)", "LINESTRING M(0 0 0,5 0 5,5 5 10)", "LINESTRING ZM(0 0 1 0,10 0 2 10)",
              "MULTILINESTRING M((0 0 0,10 0 10),(0 5 2,10 5 4))", "POINT M(1 1 3)", "MULTIPOINT M(1 1 3,2 2 4)"]:
        for off in (1, -1, 0.5):
            q.append("SELECT ST_AsEWKT(ST_LocateBetween(%s, 2, 8, %s), 8);" % (g(w), off))
            q.append("SELECT ST_AsEWKT(ST_LocateBetweenElevations(%s, 0, 8), 8), ST_AsEWKT(ST_LocateAlong(%s, 3, %s), 8);"
                     % (g(w), g(w), off))
    # sueltos
    q.append("SELECT ST_AsEWKT(ST_MinimumBoundingCircle('POINT(1 1)'), 6), ST_AsEWKT(ST_MinimumBoundingCircle('SRID=4326;LINESTRING EMPTY'));")
    q.append("SELECT ST_AsText(ST_MinimumBoundingCircle('LINESTRING(0 0,10 0)'), 8);")
    q.append("SELECT ST_MinimumBoundingCircle('LINESTRING(0 0,10 0)', 0);")
    q.append("CREATE TEMP TABLE s(g geometry); INSERT INTO s SELECT ST_Point(x%7, x%11) FROM generate_series(1,2000) x; "
             "CREATE INDEX ON s(g); SET enable_seqscan=off; SELECT ST_AsText(g), count(*) FROM s GROUP BY g ORDER BY g LIMIT 10;")
    for t in ("A", "Hi", "PostGIS 3.6", "ÑÁ", "gjpqy@&%", "a\nb", "", "0123456789"):
        lit = "E'%s'" % t.replace("\n", "\\n")
        q.append("SELECT md5(ST_AsEWKB(ST_Letters(%s))::text), ST_AsText(Box2D(ST_Letters(%s))::geometry, 6);" % (lit, lit))
    q.append("SELECT ST_AsText(ST_Letters('o', '{\"size\": 10}'), 6);")
    with open(os.path.join(HERE, "cases", "curves.sql"), "w") as fh:
        fh.write("-- Generado por gen_curves.py\n")
        for line in q:
            fh.write(line + "\n")
    print(len(q))


if __name__ == "__main__":
    main()
