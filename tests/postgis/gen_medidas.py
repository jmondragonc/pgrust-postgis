#!/usr/bin/env python3
"""Genera tests/postgis/cases/medidas_*.sql (una consulta por línea).

Cubre ST_3DDistance, ST_3DMaxDistance, ST_3DClosestPoint, ST_3DShortestLine,
ST_3DLongestLine, ST_ClosestPoint y ST_ShortestLine (geometry, geography y
text): todos los pares ordenados de un catálogo, pares pseudoaleatorios
(semilla fija), errores, NULL y SRID distintos.

Nunca se manda al oráculo una llamada 3D que mezcle una geometría con Z y otra
sin Z cuando alguna está vacía: el PostGIS en C se cae o devuelve memoria sin
inicializar (ver docs/postgis/deviations.md).
"""
import os
import random
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gen_relations3d import CUBE, GEOMS, OUT, lit  # noqa: E402

EMPTIES = {
    "POINT EMPTY", "LINESTRING EMPTY", "POLYGON EMPTY", "GEOMETRYCOLLECTION EMPTY",
    "POINT Z EMPTY", "LINESTRING Z EMPTY", "POLYGON Z EMPTY", "GEOMETRYCOLLECTION Z EMPTY",
}

MORE = [
    "POINT Z EMPTY", "LINESTRING Z EMPTY", "POLYGON Z EMPTY", "GEOMETRYCOLLECTION Z EMPTY",
    "POINT Z (5 -3 2)", "LINESTRING(3 3,3 -3,0 -3)", "LINESTRING M (0 1 2,4 1 8)",
    "LINESTRING ZM (0 0 1 2,3 0 4 5,3 3 2 1)", "MULTILINESTRING((0 3,3 0),(5 5,6 6))",
    "POLYGON((1 1,1 3,3 3,3 1,1 1))", "MULTIPOLYGON(((5 0,5 1,6 1,5 0)),((0 5,0 6,1 6,0 5)))",
    "GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(7 7)),LINESTRING(7 0,7 5))",
]

ALL = GEOMS + MORE


def write(name, lines):
    with open(os.path.join(OUT, name), "w") as f:
        f.write("-- generado por gen_medidas.py\n")
        for line in lines:
            assert "\n" not in line
            f.write(line + "\n")
    print("%-28s %5d" % (name, len(lines)))


def has_z(wkt):
    head = wkt.split("(")[0].split()
    return "Z" in head or "ZM" in head


def crashes_c(a, b):
    """Llamadas 3D de línea/punto que no se pueden mandar al oráculo."""
    return has_z(a) != has_z(b) and (a in EMPTIES or b in EMPTIES)


def rnd_coord(r, integer):
    return str(r.randint(0, 6)) if integer else repr(round(r.uniform(-5, 5), r.choice((1, 3, 15))))


def rnd_geom(r, z, integer, depth=0):
    def p():
        return " ".join(rnd_coord(r, integer) for _ in range(3 if z else 2))

    def line():
        pts = [p() for _ in range(r.randint(2, 5))]
        if r.random() < .15:
            pts.insert(r.randrange(len(pts)), r.choice(pts))
        return "(%s)" % ",".join(pts)

    def poly():
        n = 3 if z else 2
        o = [r.randint(0, 4) for _ in range(n)]
        u = [r.randint(-3, 3) for _ in range(n)]
        v = [r.randint(-3, 3) for _ in range(n)]

        def ring(o, u, v):
            pts = [o, [a + b for a, b in zip(o, u)], [a + b + c for a, b, c in zip(o, u, v)],
                   [a + c for a, c in zip(o, v)], o]
            return "(%s)" % ",".join(" ".join(map(str, q)) for q in pts)
        rings = [ring(o, u, v)]
        if r.random() < .25:
            rings.append(ring([a + (b + c) / 4 for a, b, c in zip(o, u, v)],
                              [b / 2 for b in u], [c / 2 for c in v]))
        return "(%s)" % ",".join(rings)

    def tri():
        a, b, c = p(), p(), p()
        return "((%s,%s,%s,%s))" % (a, b, c, a)

    tag = " Z " if z else " "
    k = r.randint(0, 9 if depth == 0 else 6)
    if k == 0:
        return "POINT%s(%s)" % (tag, p())
    if k == 1:
        return "LINESTRING%s%s" % (tag, line())
    if k == 2:
        return "TRIANGLE%s%s" % (tag, tri())
    if k in (3, 4):
        return "POLYGON%s%s" % (tag, poly())
    if k == 5:
        return "MULTIPOINT%s(%s)" % (tag, ",".join("(%s)" % p() for _ in range(r.randint(1, 4))))
    if k == 6:
        return "MULTILINESTRING%s(%s)" % (tag, ",".join(line() for _ in range(r.randint(1, 3))))
    if k == 7:
        return "MULTIPOLYGON%s(%s)" % (tag, ",".join(poly() for _ in range(r.randint(1, 3))))
    if k == 8:
        return "TIN%s(%s)" % (tag, ",".join(tri() for _ in range(r.randint(1, 3))))
    return "GEOMETRYCOLLECTION%s(%s)" % (
        tag, ",".join(rnd_geom(r, z, integer, 1) for _ in range(r.randint(1, 3))))


def pair_queries(a, b):
    """Las siete funciones sobre un par geometry."""
    s = "FROM (SELECT %s AS a, %s AS b) s" % (lit(a), lit(b))
    fns = ["ST_3DDistance", "ST_3DMaxDistance"]
    if not crashes_c(a, b):
        fns += ["ST_3DClosestPoint", "ST_3DShortestLine", "ST_3DLongestLine"]
    out = ["SELECT %s(a, b) %s" % (f, s) for f in fns]
    out += ["SELECT ST_ClosestPoint(a, b) " + s, "SELECT ST_ShortestLine(a, b) " + s]
    return out


def closest_geometry():
    lines = []
    for a in ALL:
        for b in ALL:
            lines += pair_queries(a, b)
    r = random.Random(20261222)
    for i in range(1600):
        integer = i % 3 != 0
        za = r.random() < .85
        zb = za if r.random() < .85 else not za
        lines += pair_queries(rnd_geom(r, za, integer), rnd_geom(r, zb, integer))
    # sólidos (bandera que solo pone box3d::geometry)
    box = "'BOX3D(0 0 0,4 4 4)'::box3d::geometry"
    for g in ("POINT Z (1 1 1)", "POINT Z (9 1 1)", "LINESTRING Z (1 1 1,2 2 2)", "LINESTRING Z (1 1 1,9 9 9)",
              "POINT(1 1)", "LINESTRING(1 1,9 9)", "POLYGON Z ((1 1 1,1 2 1,2 2 1,1 1 1))"):
        for a, b in ((box, lit(g)), (lit(g), box)):
            for f in ("ST_3DDistance", "ST_3DMaxDistance", "ST_3DClosestPoint", "ST_3DShortestLine", "ST_3DLongestLine"):
                lines.append("SELECT %s(%s, %s)" % (f, a, b))
    fns = ("ST_3DDistance", "ST_3DMaxDistance", "ST_3DClosestPoint", "ST_3DShortestLine", "ST_3DLongestLine",
           "ST_ClosestPoint", "ST_ShortestLine")
    for f in fns:
        for a, b in (("'SRID=4326;POINT(0 0)'::geometry", "'POINT(0 0)'::geometry"),
                     ("'SRID=4326;LINESTRING Z (0 0 0,1 1 1)'::geometry", "'SRID=3857;POINT Z (0 1 0)'::geometry"),
                     ("'SRID=4326;LINESTRING Z (0 0 0,1 1 1)'::geometry", "'SRID=4326;POINT Z (0 1 0)'::geometry"),
                     ("'SRID=3857;LINESTRING(0 0,1 1)'::geometry", "'SRID=3857;POINT Z (0 1 0)'::geometry"),
                     ("NULL::geometry", "'POINT(0 0)'::geometry"), ("'POINT(0 0)'::geometry", "NULL::geometry")):
            lines.append("SELECT %s(%s, %s)" % (f, a, b))
    for f in ("ST_ClosestPoint", "ST_ShortestLine"):
        lines.append("SELECT %s('LINESTRING(0 0,4 4)', 'POINT(3 0)')" % f)
        lines.append("SELECT %s('LINESTRING(0 0,4 4)'::text, 'SRID=4326;POINT(3 0)'::text)" % f)
    return lines


def geog_lit(g, srid=4326):
    return "'SRID=%d;%s'::geography" % (srid, g)


GEOG = [
    "POINT EMPTY", "LINESTRING EMPTY", "POLYGON EMPTY", "GEOMETRYCOLLECTION EMPTY",
    "POINT(0 0)", "POINT(-77.03 -12.05)", "POINT(179.9 10)", "POINT(-179.9 10)", "POINT(0 90)", "POINT(10 -90)",
    "POINT Z (1 1 500)", "MULTIPOINT((0 0),(20 20),(-30 5))", "MULTIPOINT((1 1),EMPTY)",
    "LINESTRING(0 0,10 10)", "LINESTRING(-10 5,10 5,10 -5)", "LINESTRING(179 0,-179 1)", "LINESTRING(0 0,0 0)",
    "LINESTRING(-100 40,100 40)", "MULTILINESTRING((0 0,5 0),(0 20,5 20))",
    "POLYGON((-5 -5,-5 5,5 5,5 -5,-5 -5))",
    "POLYGON((-20 -20,-20 20,20 20,20 -20,-20 -20),(-2 -2,2 -2,2 2,-2 2,-2 -2))",
    "POLYGON((170 -5,-170 -5,-170 5,170 5,170 -5))", "POLYGON((0 80,90 80,180 80,-90 80,0 80))",
    "MULTIPOLYGON(((30 30,30 40,40 40,30 30)),((-30 -30,-30 -40,-40 -40,-30 -30)))",
    "GEOMETRYCOLLECTION(POINT(50 50),LINESTRING(0 30,30 0))",
    "GEOMETRYCOLLECTION(POINT EMPTY,POLYGON((8 8,8 12,12 12,12 8,8 8)))",
]


def rnd_geog(r):
    base = (r.uniform(-175, 175), r.uniform(-80, 80))
    spread = r.choice((0.001, 0.5, 5, 40))

    def p():
        x = max(-179.9, min(179.9, base[0] + r.uniform(-spread, spread)))
        y = max(-89.9, min(89.9, base[1] + r.uniform(-spread, spread)))
        return "%r %r" % (round(x, 6), round(y, 6))

    def ring():
        x, y = base[0] + r.uniform(-spread, spread), max(-70, min(70, base[1]))
        x = max(-170, min(170, x))
        w, h = r.uniform(spread / 10, spread), r.uniform(spread / 10, min(spread, 8))
        pts = [(x, y), (x + w, y), (x + w, y + h), (x, y + h), (x, y)]
        return "((%s))" % ",".join("%r %r" % (round(a, 6), round(b, 6)) for a, b in pts)

    k = r.randint(0, 4)
    if k == 0:
        return "POINT(%s)" % p()
    if k == 1:
        return "LINESTRING(%s)" % ",".join(p() for _ in range(r.randint(2, 9)))
    if k == 2:
        return "POLYGON" + ring()
    if k == 3:
        return "MULTIPOINT(%s)" % ",".join("(%s)" % p() for _ in range(r.randint(1, 5)))
    return "GEOMETRYCOLLECTION(POINT(%s),LINESTRING(%s,%s,%s),POLYGON%s)" % (p(), p(), p(), p(), ring())


def geog_queries(a, b):
    s = "FROM (SELECT %s AS a, %s AS b) s" % (a, b)
    return ["SELECT ST_AsEWKT(ST_ClosestPoint(a, b), 17) " + s, "SELECT ST_ShortestLine(a, b) " + s,
            "SELECT ST_ShortestLine(a, b, false) " + s]


def closest_geography():
    lines = []
    for a in GEOG:
        for b in GEOG:
            lines += geog_queries(geog_lit(a), geog_lit(b))
    r = random.Random(3)
    for _ in range(900):
        a = rnd_geog(r)
        b = rnd_geog(r) if r.random() < .5 else r.choice(GEOG[4:])
        lines += geog_queries(geog_lit(a), geog_lit(b))
    for f in ("ST_ClosestPoint", "ST_ShortestLine"):
        p, q = geog_lit("POINT(1 2)"), geog_lit("LINESTRING(0 0,5 5)")
        lines.append("SELECT %s(%s, %s, true)" % (f, p, q))
        lines.append("SELECT %s(%s, %s, false)" % (f, q, p))
        lines.append("SELECT %s(%s, %s, NULL)" % (f, p, q))
        lines.append("SELECT %s(%s, NULL::geography)" % (f, p))
        lines.append("SELECT %s(NULL::geography, %s)" % (f, p))
        lines.append("SELECT %s(%s, %s)" % (f, p, geog_lit("POINT(1 2)", 4269)))
        lines.append("SELECT %s(%s, %s)" % (f, geog_lit("POINT(1 2)", 4269), geog_lit("LINESTRING(0 0,5 5)", 4269)))
    return lines


if __name__ == "__main__":
    write("medidas_cercanos.sql", closest_geometry())
    write("medidas_geography.sql", closest_geography())
