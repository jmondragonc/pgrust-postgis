#!/usr/bin/env python3
"""Genera tests/postgis/cases/fmt_geobuf.sql: ST_AsGeobuf (semilla fija).

Las geometrías ZM no se generan: C deja sin escribir parte del arreglo de
coordenadas. Tampoco un nombre de columna que no sea geometría (lee basura).
"""
import os
import random

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "cases")
RND = random.Random(4242)

CATALOG = [
    "POINT EMPTY", "POINT(1 2)", "POINT(-1.5 0.25)", "POINT(1.0000009 2)", "POINT(1.000002 2)",
    "POINT(0.1234567891 -123456.000001)", "POINT Z (1 2 3.5)", "POINT M (1 2 3.25)",
    "LINESTRING EMPTY", "LINESTRING(0 0,1.5 1,2 0,-3.25 -4)", "LINESTRING Z (0 0 0.5,1 1 1,2 2 5)",
    "POLYGON EMPTY", "POLYGON((0 0,4 0,4 4,0 4,0 0))", "POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))",
    "POLYGON Z ((0 0 1,4 0 2,4 4 3,0 0 1))",
    "MULTIPOINT EMPTY", "MULTIPOINT((0 0),(1 1.5))", "MULTIPOINT((0 0),EMPTY)", "MULTIPOINT Z ((1 2 3),(4 5 6))",
    "MULTILINESTRING EMPTY", "MULTILINESTRING((0 0,1 1))", "MULTILINESTRING((0 0,1 1),(2 2,3 3,4 2))",
    "MULTILINESTRING((0 0,1 1),EMPTY)", "MULTILINESTRING Z ((0 0 1,1 1 2),(2 2 3,3 3 4))",
    "MULTIPOLYGON EMPTY", "MULTIPOLYGON(((0 0,1 0,1 1,0 0)))",
    "MULTIPOLYGON(((0 0,9 0,9 9,0 0),(1 1,2 1,2 2,1 1)),((15 5,16 5,16 6,15 5)))",
    "MULTIPOLYGON(EMPTY,((5 5,6 5,6 6,5 5)))",
    "GEOMETRYCOLLECTION EMPTY", "GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(2 2,3 3),POLYGON((0 0,1 0,1 1,0 0)))",
    "GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(MULTIPOINT((1 1),(2 2))),POINT EMPTY)",
    "GEOMETRYCOLLECTION(TRIANGLE((0 0,0 3,3 0,0 0)))",
    "TRIANGLE((0 0,0 3,3 0,0 0))", "TRIANGLE EMPTY", "TIN(((0 0,0 3,3 0,0 0)),((3 3,0 3,3 0,3 3)))", "TIN EMPTY",
    "CIRCULARSTRING(0 0,1 1,2 0)", "COMPOUNDCURVE((0 0,1 1))", "CURVEPOLYGON((0 0,4 0,4 4,0 0))",
    "POLYHEDRALSURFACE(((0 0,0 1,1 0,0 0)))",
]


def geom(w):
    return "'%s'::geometry" % w


def gen():
    out = []

    def row(sql, args=""):
        out.append("SELECT encode(ST_AsGeobuf(q%s), 'hex') FROM (%s) q;" % (args, sql))

    g = "'POINT(1.5 2)'::geometry AS geom"
    for w in CATALOG:
        row("SELECT %s AS geom" % geom(w))
        row("SELECT %s AS geom, 1 AS id" % geom(w))
    for val in ("1::int2", "-1::int2", "0", "-5", "2147483647", "-2147483648", "9223372036854775807::int8",
                "-9223372036854775808::int8", "1.5::float4", "-0.0::float8", "'NaN'::float8", "'Infinity'::float4",
                "true", "false", "'hola'::text", "''::text", "'ñ€'::varchar", "'ab'::char(4)", "1.50::numeric",
                "'2020-01-02'::date", "'2020-01-02 03:04:05'::timestamp", "ARRAY[1,2]", "'{\"a\":1}'::json",
                "'{\"a\":1}'::jsonb", "NULL::int", "NULL::text", "'\\x0102'::bytea", "ROW(1,'a')"):
        row("SELECT %s, %s AS v, %s AS w" % (g, val, val))
        row("SELECT %s AS v, %s, NULL::int AS n, 'z' AS s" % (val, g))
    for args in (", 'geom'", ", 'g2'", ", NULL", ", ''", ", 'nada'"):
        row("SELECT %s, 7 AS id, 'POINT(3.123456789 4)'::geometry AS g2" % g, args)
    row("SELECT 1 AS a, 2 AS b")
    row("SELECT %s, 1 AS a WHERE false" % g)
    row("SELECT NULL::geometry AS geom, 1 AS a")
    row("SELECT CASE WHEN i %% 2 = 0 THEN ST_MakePoint(i, i / 3.0) END AS geom, i FROM generate_series(1, 60) i")
    row("SELECT ST_MakePoint(i + i / 7.0, -i) AS geom, i, 'n' || (i %% 4) AS s FROM generate_series(1, 200) i")
    out.append("SELECT encode(ST_AsGeobuf(1), 'hex');")
    out.append("SELECT pgis_asgeobuf_finalfn(NULL);")
    out.append("SELECT pgis_asgeobuf_transfn(NULL, ROW(1));")

    def rnd(dim):
        def p():
            return " ".join(repr(round(RND.uniform(-1000, 1000), RND.choice((0, 1, 2, 5, 6, 9)))) for _ in range(dim))

        def ring():
            pts = [p() for _ in range(RND.randint(3, 5))]
            return "(%s)" % ",".join(pts + [pts[0]])

        tag = " Z " if dim == 3 else ""
        t = RND.randint(0, 5)
        if t == 0:
            return "POINT%s(%s)" % (tag, p())
        if t == 1:
            return "LINESTRING%s(%s)" % (tag, ",".join(p() for _ in range(RND.randint(2, 6))))
        if t == 2:
            return "POLYGON%s(%s)" % (tag, ",".join(ring() for _ in range(RND.randint(1, 3))))
        if t == 3:
            return "MULTILINESTRING%s((%s,%s),(%s,%s))" % (tag, p(), p(), p(), p())
        if t == 4:
            return "MULTIPOLYGON%s((%s),(%s,%s))" % (tag, ring(), ring(), ring())
        return "GEOMETRYCOLLECTION%s(POINT%s(%s),LINESTRING%s(%s,%s))" % (tag, tag, p(), tag, p(), p())

    for _ in range(400):
        dims = [RND.choice([2, 2, 3]) for _ in range(RND.randint(1, 4))]
        rows = " UNION ALL ".join("SELECT %s AS geom, %d AS i" % (geom(rnd(d)), n) for n, d in enumerate(dims))
        row(rows)
    return out


lines = gen()
with open(os.path.join(OUT, "fmt_geobuf.sql"), "w") as f:
    f.write("-- generado por gen_geobuf.py\n")
    for ln in lines:
        assert "\n" not in ln
        f.write(ln + "\n")
print("fmt_geobuf.sql", len(lines))
