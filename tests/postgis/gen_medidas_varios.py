#!/usr/bin/env python3
"""Genera tests/postgis/cases/medidas_varios.sql: ST_Angle,
ST_PointInsideCircle, ST_Project (geometry), ST_LineExtend,
ST_MinimumBoundingRadius, ST_GeometricMedian y ST_BoundingDiagonal.
"""
import os
import random
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gen_medidas_lrs import TAGS, coord, g, q, qt, rgeom, rline, write  # noqa: E402

R = random.Random(20261224)


def pt(tag=None, integer=None, srid=""):
    tag = R.choice(list(TAGS)) if tag is None else tag
    integer = R.random() < .5 if integer is None else integer
    return "%sPOINT%s(%s)" % (srid, tag, coord(TAGS[tag], integer))


ODD = [
    "POINT EMPTY", "POINT ZM EMPTY", "LINESTRING EMPTY", "POLYGON EMPTY", "MULTIPOINT EMPTY",
    "GEOMETRYCOLLECTION EMPTY", "GEOMETRYCOLLECTION(POINT EMPTY)", "POINT(1 1)", "LINESTRING(0 0,1 1)",
    "LINESTRING(1 1,1 1)", "POLYGON((0 0,1 0,1 1,0 0))", "MULTIPOINT((0 0),(1 1))", "SRID=4326;POINT(1 2)",
    "SRID=3857;LINESTRING Z (1 2 3,4 5 6)", "TRIANGLE((0 0,1 0,0 1,0 0))", "CIRCULARSTRING(0 0,1 1,2 0)",
]
NUMS = ["0", "1", "-1", "2.5", "0.001", "1000000", "3.141592653589793", "'NaN'", "'Infinity'", "1e300"]


def angle_cases():
    out = []
    for i in range(900):
        integer = i % 2 == 0
        p = [g(pt(integer=integer)) for _ in range(4)]
        out.append(q("ST_Angle(%s, %s, %s)" % tuple(p[:3])))
        out.append(q("ST_Angle(%s, %s, %s, %s)" % tuple(p)))
        a, b = g(rline(R.choice(list(TAGS)), integer)), g(rline(R.choice(list(TAGS)), integer))
        out.append(q("ST_Angle(%s, %s)" % (a, b)))
    base = ["POINT(0 0)", "POINT(1 0)", "POINT(1 1)", "POINT(0 1)"]
    for w in ODD + ["SRID=4326;POINT(1 1)"]:
        for pos in range(4):
            args = [g(x) for x in base]
            args[pos] = g(w)
            out.append(q("ST_Angle(%s, %s, %s, %s)" % tuple(args)))
            out.append(q("ST_Angle(%s, %s, %s)" % tuple(args[:3])))
        out.append(q("ST_Angle(%s, %s)" % (g(w), g("LINESTRING(0 0,1 1)"))))
    out += [q("ST_Angle(%s, %s, %s)" % (g("POINT(0 0)"), g("POINT(0 0)"), g("POINT(1 1)"))),
            q("ST_Angle(NULL::geometry, %s, %s)" % (g("POINT(0 0)"), g("POINT(1 1)")))]
    return out


def circle_and_project():
    out = []
    for i in range(500):
        w = g(pt())
        out.append(q("ST_PointInsideCircle(%s, %s, %s, %s)" % (w, R.randint(-4, 6), R.randint(-4, 6),
                                                              R.choice(("0", "1", "5", "8.5", "20")))))
        d = R.choice((R.randint(-9, 9), round(R.uniform(-1000, 1000), 4), 0))
        az = R.choice((round(R.uniform(-20, 20), 6), 0, 1.5707963267948966, 3.141592653589793, -6.283185307179586))
        out.append(qt("ST_Project(%s, %s, %s)" % (w, d, az)))
        out.append(qt("ST_Project(%s, %s, %s)" % (w, g(pt()), d)))
    w, o = g("SRID=3857;POINT ZM (1 2 3 4)"), g("POINT ZM (4 6 8 10)")
    for x in NUMS:
        out.append(q("ST_PointInsideCircle(%s, 0, 0, %s)" % (w, x)))
        out.append(qt("ST_Project(%s, %s, 1)" % (w, x)))
        out.append(qt("ST_Project(%s, 1, %s)" % (w, x)))
        if x not in ("'NaN'", "'Infinity'"):  # Z/M quedan sin inicializar en C
            out.append(qt("ST_Project(%s, %s, %s)" % (w, o, x)))
    for x in ODD:
        out.append(q("ST_PointInsideCircle(%s, 1, 1, 5)" % g(x)))
        out.append(qt("ST_Project(%s, 1, 1)" % g(x)))
        out.append(qt("ST_Project(%s, %s, 1)" % (g(x), g("POINT(3 3)"))))
        out.append(qt("ST_Project(%s, %s, 1)" % (g("POINT(3 3)"), g(x))))
    out += [qt("ST_Project(%s, %s, 5)" % (g("POINT Z (1 1 1)"), g("POINT Z (1 1 9)"))),
            qt("ST_Project(%s, %s, 5)" % (g("POINT(1 1)"), g("POINT Z (1 1 9)"))),
            qt("ST_Project(%s, NULL, 1)" % w)]
    return out


def line_extend():
    out = []
    for i in range(600):
        a = g(rline(R.choice(list(TAGS)), i % 3 != 0))
        out.append(qt("ST_LineExtend(%s, %s, %s)" % (a, R.randint(0, 9), R.choice((0, 1, 2.5)))))
        if i % 5 == 0:
            out.append(qt("ST_LineExtend(%s, %s)" % (a, round(R.uniform(0, 100), 5))))
    for x in ["LINESTRING(1 1,1 1,2 2,3 3,3 3)", "LINESTRING Z (0 0 0,0 0 0,1 1 1)", "LINESTRING Z (0 0 0,1 1 1,1 1 1)",
              "LINESTRING(1 1,1 1,1 1)", "LINESTRING(1 1)", "LINESTRING M (0 0 0,3 4 5)"] + ODD:
        for f, b in (("1", "1"), ("0", "0"), ("-1", "0"), ("0", "-1"), ("5", "0"), ("1e-30", "1e-30")):
            out.append(qt("ST_LineExtend(%s, %s, %s)" % (g(x), f, b)))
    return out


def cloud(tag, n, integer):
    return "MULTIPOINT%s(%s)" % (tag, ",".join("(%s)" % coord(TAGS[tag], integer) for _ in range(n)))


def radius_and_diagonal():
    out = []
    shapes = []
    for i in range(700):
        tag = R.choice(list(TAGS))
        if i % 2:
            shapes.append(cloud(tag, R.randint(1, 30), i % 4 == 1))
        else:
            shapes.append(rgeom(tag, i % 3 != 0))
    shapes += ODD + ["POINT(1.000000001 2.0000000003)", "LINESTRING(1.1 2.2,3.3 4.4)", "SRID=4326;POINT Z (1.1 2.2 3.3)",
                     "LINESTRING(1e39 1,2 3)", "MULTIPOINT((0 0),(1 0),(2 0),(3 0))", "MULTIPOINT((1 1),(1 1),(1 1))",
                     "POINT M (1.1 2.2 3.3)", "COMPOUNDCURVE((0 0,1 1))", "CURVEPOLYGON((0 0,1 0,1 1,0 0))",
                     "TIN Z (((0 0 0,1 0 1,0 1 2,0 0 0)))", "MULTIPOINT((1 1),EMPTY,(5 5))"]
    for w in shapes:
        a = g(w)
        out.append("SELECT ST_AsEWKT(center, 17), radius FROM ST_MinimumBoundingRadius(%s)" % a)
        out.append(qt("ST_BoundingDiagonal(%s)" % a))
        out.append(qt("ST_BoundingDiagonal(%s, true)" % a))
    out += ["SELECT ST_MinimumBoundingRadius('LINESTRING(0 0,2 0)'::geometry)",
            q("ST_MinimumBoundingRadius(NULL::geometry)")]
    return out


def median():
    out = []
    shapes = []
    for i in range(600):
        tag = R.choice(list(TAGS))
        w = cloud(tag, R.randint(1, 12), i % 3 != 0)
        if "M" in tag and R.random() < .9:  # pesos no negativos
            w = "MULTIPOINT%s(%s)" % (tag, ",".join(
                "(%s %s)" % (coord(TAGS[tag] - 1, i % 3 != 0), R.choice((0, 1, 2, 5, 0.25)))
                for _ in range(R.randint(1, 8))))
        shapes.append(w)
    shapes += ["MULTIPOINT((0 0),(10 0),(5 0))", "MULTIPOINT((0 0),(0 0),(10 10))", "MULTIPOINT M (0 0 0,1 1 0)",
               "MULTIPOINT M (0 0 1,1 1 -1)", "MULTIPOINT((1 1),EMPTY,(5 5))", "MULTIPOINT(EMPTY,EMPTY)",
               "MULTIPOINT Z (EMPTY)", "SRID=4326;MULTIPOINT((1 1),(2 3),(5 2))", "POINT M (1 2 3)"] + ODD
    for n, w in enumerate(shapes):
        a = g(w)
        out.append(qt("ST_GeometricMedian(%s)" % a))
        if n % 4 == 0:
            out.append(qt("ST_GeometricMedian(%s, 0.001)" % a))
            out.append(qt("ST_GeometricMedian(%s, NULL, 3)" % a))
            out.append(qt("ST_GeometricMedian(%s, 1e-10, 2, true)" % a))
    a = g("MULTIPOINT((0 0),(1 0),(0 3))")
    for args in ("-1", "0", "'NaN'", "1e-3, -1", "1e-3, 0", "1e-3, 0, true", "1e-3, NULL", "1e-3, 10, NULL"):
        out.append(qt("ST_GeometricMedian(%s, %s)" % (a, args)))
    out.append(q("ST_GeometricMedian(NULL::geometry)"))
    return out


write("medidas_varios.sql",
      angle_cases() + circle_and_project() + line_extend() + radius_and_diagonal() + median())
