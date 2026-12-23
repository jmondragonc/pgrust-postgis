#!/usr/bin/env python3
"""Genera tests/postgis/cases/fmt_{svg,kml,gml,x3d,geojson}*.sql (semilla fija).

Cuidado: algunas entradas tumban el backend de C (SVG relativo y X3D con una
línea vacía dentro de otra geometría; ST_AsGeoJson(record) con una columna de
geometría que no lo es). No se generan.
"""
import os
import random

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "cases")
RND = random.Random(314159)

# Sin líneas vacías anidadas.
SAFE = [
    "POINT EMPTY", "POINT(1 2)", "POINT(-1.5 0)", "POINT Z (1 2 3)", "POINT M (1 2 3)", "POINT ZM (1 2 3 4)",
    "POINT(0.000000000001 123456789012345.5)", "POINT(1e300 -1e-300)", "POINT(-0.0000000001 1234567.123456789)",
    "LINESTRING EMPTY", "LINESTRING(0 0,1 1,2 0)", "LINESTRING(0 0,4 0,4 4,0 0)", "LINESTRING Z (0 0 0,1 1 1,2 2 5)",
    "LINESTRING Z (0 0 1,1 0 1,1 1 1,0 0 2)", "LINESTRING M (1 1 1,2 2 2)", "LINESTRING(0.1234567 1.7654321,-3.5 -4.25)",
    "POLYGON EMPTY", "POLYGON((0 0,4 0,4 4,0 4,0 0))", "POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))",
    "POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1),(2.5 2.5,2.5 3,3 3,2.5 2.5))",
    "POLYGON Z ((0 0 1,4 0 2,4 4 3,0 0 1))",
    "MULTIPOINT EMPTY", "MULTIPOINT((0 0),(1 1))", "MULTIPOINT((0 0),EMPTY,(1 1))", "MULTIPOINT(EMPTY)",
    "MULTIPOINT Z ((1 2 3),(4 5 6))",
    "MULTILINESTRING EMPTY", "MULTILINESTRING((0 0,1 1),(2 2,3 3,4 2))", "MULTILINESTRING((0 0,1 0,1 1,0 0),(5 5,6 6))",
    "MULTILINESTRING Z ((0 0 0,1 1 1),(2 2 2,3 3 3,2 2 2))",
    "MULTIPOLYGON EMPTY", "MULTIPOLYGON(((0 0,1 0,1 1,0 0)),((5 5,6 5,6 6,5 5)))",
    "MULTIPOLYGON(((0 0,9 0,9 9,0 0),(1 1,2 1,2 2,1 1)),((15 5,16 5,16 6,15 5)))",
    "MULTIPOLYGON Z (((0 0 0,1 0 1,1 1 2,0 0 0)),((5 5 5,6 5 5,6 6 5,5 5 5)))",
    "MULTIPOLYGON(EMPTY,((5 5,6 5,6 6,5 5)))",
    "GEOMETRYCOLLECTION EMPTY", "GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(2 2,3 3),POLYGON((0 0,1 0,1 1,0 0)))",
    "GEOMETRYCOLLECTION(POINT EMPTY,POINT(1 1))",
    "GEOMETRYCOLLECTION(MULTIPOINT((1 1),(2 2)),MULTILINESTRING((0 0,1 1)),MULTIPOLYGON(((0 0,1 0,1 1,0 0))))",
    "GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(5 5)),POINT(6 6))",
    "GEOMETRYCOLLECTION Z (POINT Z (1 1 1),LINESTRING Z (0 0 0,1 1 1))",
    "GEOMETRYCOLLECTION(TRIANGLE((0 0,0 3,3 0,0 0)))", "GEOMETRYCOLLECTION(TIN(((0 0,0 3,3 0,0 0))))",
    "GEOMETRYCOLLECTION(CIRCULARSTRING(0 0,1 1,2 0))",
    "TRIANGLE((0 0,0 3,3 0,0 0))", "TRIANGLE Z ((0 0 1,0 3 2,3 0 3,0 0 1))", "TRIANGLE EMPTY",
    "TIN(((0 0,0 3,3 0,0 0)),((3 3,0 3,3 0,3 3)))", "TIN Z (((0 0 0,0 3 0,3 0 0,0 0 0)))", "TIN EMPTY",
    "POLYHEDRALSURFACE(((0 0,0 1,1 0,0 0)))",
    "POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))",
    "CIRCULARSTRING(0 0,1 1,2 0)", "CIRCULARSTRING(0 0,1 1,2 0,3 -1,4 0)", "CIRCULARSTRING(0 0,2 0,0 0)",
    "CIRCULARSTRING(0 0,4 4,8 0)", "CIRCULARSTRING(0 0,1 -1,2 0,2 2,0 2)", "CIRCULARSTRING(0 0,1 1,2 2)",
    "CIRCULARSTRING Z (0 0 1,1 1 2,2 0 3)",
    "COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,1 0),(1 0,0 1))",
    "COMPOUNDCURVE((0 0,1 1,2 2),CIRCULARSTRING(2 2,3 3,4 2),(4 2,5 5,6 6))",
    "COMPOUNDCURVE((0 0,1 1))",
    "CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,3 3,3 1,1 1))",
    "CURVEPOLYGON(COMPOUNDCURVE(CIRCULARSTRING(0 0,2 0,2 1,2 3,4 3),(4 3,4 5,1 4,0 0)),CIRCULARSTRING(1.7 1,1.4 0.4,1.6 0.4,1.6 0.5,1.7 1))",
    "CURVEPOLYGON((0 0,4 0,4 4,0 0))",
    "MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4),COMPOUNDCURVE((1 1,2 2),(2 2,3 1)))",
    "MULTISURFACE(CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0)),((10 10,14 12,11 10,10 10)))",
]
# Con líneas vacías anidadas: solo donde C las recorre sin leer fuera.
NESTED_EMPTY = [
    "MULTILINESTRING((0 0,1 1),EMPTY)", "MULTILINESTRING(EMPTY,(0 0,1 1))",
    "GEOMETRYCOLLECTION(LINESTRING EMPTY,POINT(1 1))", "GEOMETRYCOLLECTION(POINT EMPTY,LINESTRING EMPTY)",
    "GEOMETRYCOLLECTION(POLYGON EMPTY,POINT(2 2))", "GEOMETRYCOLLECTION(MULTIPOINT EMPTY,POINT(2 2))",
    "GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY,POINT(2 2))",
]
SRIDS = [None, 4326, 3857, 32718, 4269, 999999]
PRECS = ["0", "1", "3", "6", "15", "-1", "17", "20", "NULL"]


def q(s):
    return "'%s'" % s.replace("'", "''")


def geom(w, srid=None):
    return "%s::geometry" % q(("SRID=%d;" % srid if srid else "") + w)


def geog(w):
    return "%s::geography" % q(w)


def num():
    k = RND.randint(0, 4)
    if k == 0:
        return str(RND.randint(-180, 180))
    if k == 1:
        return repr(RND.uniform(-1e-9, 1e-9))
    if k == 2:
        return repr(RND.uniform(-1e18, 1e18))
    return repr(round(RND.uniform(-180, 90), RND.choice((1, 4, 8, 12, 15))))


def rnd_wkt():
    dims = RND.choice(["", "", "Z", "M", "ZM"])
    n = 2 + len(dims)
    tag = " %s " % dims if dims else ""

    def p():
        return " ".join(num() for _ in range(n))

    def seq(k):
        return ",".join(p() for _ in range(k))

    def ring():
        pts = [p() for _ in range(3)]
        return "(%s)" % ",".join(pts + [pts[0]])

    t = RND.randint(0, 5)
    if t == 0:
        return "POINT%s(%s)" % (tag, p())
    if t == 1:
        return "LINESTRING%s(%s)" % (tag, seq(RND.randint(2, 8)))
    if t == 2:
        return "POLYGON%s(%s)" % (tag, ",".join(ring() for _ in range(RND.randint(1, 3))))
    if t == 3:
        return "MULTILINESTRING%s((%s),(%s))" % (tag, seq(3), seq(2))
    if t == 4:
        return "MULTIPOLYGON%s((%s),(%s,%s))" % (tag, ring(), ring(), ring())
    return "CIRCULARSTRING%s(%s)" % (tag, seq(2 * RND.randint(1, 3) + 1))


def gen_svg():
    out = []
    for w in SAFE:
        for a in ("", ", 1", ", 0, 3", ", 1, 0", ", 1, 4", ", 0, -1", ", 1, -2", ", 2, 20"):
            out.append("SELECT ST_AsSVG(%s%s);" % (geom(w), a))
    for w in NESTED_EMPTY:
        out.append("SELECT ST_AsSVG(%s);" % geom(w))
        out.append("SELECT ST_AsSVG(%s, 0, 3);" % geom(w))
    g = geom("LINESTRING(0 0,1.5 2)")
    for a in ("NULL", "NULL, NULL", "1, NULL", "NULL, 2"):
        out.append("SELECT ST_AsSVG(%s, %s);" % (g, a))
    out.append("SELECT ST_AsSVG(NULL::geometry);")
    for _ in range(500):
        out.append("SELECT ST_AsSVG(%s, %d, %s);" % (geom(rnd_wkt()), RND.randint(0, 1), RND.choice(PRECS[:-1])))
    for w in SAFE[:40]:
        out.append("SELECT ST_AsSVG(%s);" % geog(w))
        out.append("SELECT ST_AsSVG(%s, 1, 3);" % geog(w))
        out.append("SELECT ST_AsSVG(%s, 0, -4);" % geog(w))
    out.append("SELECT ST_AsSVG('POINT(1 1)');")
    out.append("SELECT ST_AsSVG('LINESTRING(1 1,2 3)'::text);")
    return out


def gen_kml():
    out = []
    for w in SAFE + NESTED_EMPTY:
        for a in ("", ", 3", ", 0, 'kml'", ", -1, ''"):
            out.append("SELECT ST_AsKML(%s%s);" % (geom(w, 4326), a))
    g = "LINESTRING(500000 8600000,500100.5 8600200.25)"
    for srid in SRIDS:
        out.append("SELECT ST_AsKML(%s);" % geom(g, srid))
        out.append("SELECT ST_AsKML(%s, 6);" % geom("POINT(-77.03 -12.04)", srid))
    for _ in range(300):
        out.append("SELECT ST_AsKML(%s, %s, %s);" % (geom(rnd_wkt(), 4326), RND.choice(PRECS[:-1]),
                                                   q(RND.choice(["", "k", "kml", "ñ"]))))
    for a in ("NULL", "3, NULL"):
        out.append("SELECT ST_AsKML(%s, %s);" % (geom("POINT(1 1)", 4326), a))
    for w in SAFE[:45]:
        out.append("SELECT ST_AsKML(%s);" % geog(w))
        out.append("SELECT ST_AsKML(%s, 2, 'kml');" % geog(w))
    out.append("SELECT ST_AsKML(%s::geometry);" % q("POINT(1 1)"))
    out.append("SELECT ST_AsKML('SRID=4326;POINT(1 1)'::text);")
    return out


def gen_gml():
    out = []
    for w in SAFE + NESTED_EMPTY:
        g = geom(w, 4326)
        out.append("SELECT ST_AsGML(%s);" % geom(w))
        out.append("SELECT ST_AsGML(%s);" % g)
        out.append("SELECT ST_AsGML(3, %s);" % g)
        out.append("SELECT ST_AsGML(3, %s, 4, %d);" % (g, RND.choice([1, 2, 4, 6, 16, 17, 23])))
        out.append("SELECT ST_AsGML(2, %s, 15, 32);" % g)
        out.append("SELECT ST_AsGML(3, %s, 15, %d);" % (geom(w, 3857), RND.choice([32, 33, 34, 48, 50])))
        out.append("SELECT ST_AsGML(3, %s, 3, 0, 'x', 'abc');" % g)
        out.append("SELECT ST_AsGML(3, %s, 3, 1, '', '');" % geom(w))
        out.append("SELECT ST_AsGML(2, %s, 2, 1, 'foo', 'i');" % g)
    g = geom("LINESTRING(1 2,3.123456789 4)", 4326)
    for srid in SRIDS:
        for v in (2, 3):
            out.append("SELECT ST_AsGML(%d, %s);" % (v, geom("POINT(1 2)", srid)))
            out.append("SELECT ST_AsGML(%d, %s, 15, 1);" % (v, geom("POINT(1 2)", srid)))
            out.append("SELECT ST_AsGML(%d, %s, 15, 32);" % (v, geom("POINT EMPTY", srid)))
            out.append("SELECT ST_AsGML(%d, %s, 15, 32);" % (v, geom("LINESTRING(0.1 0.2,3.3 4.4)", srid)))
    for opt in ("0", "1", "2", "3", "4", "5", "8", "9", "16", "32", "64", "-1", "NULL"):
        out.append("SELECT ST_AsGML(%s, 5, %s);" % (g, opt))
        out.append("SELECT ST_AsGML(3, %s, 5, %s);" % (g, opt))
        out.append("SELECT ST_AsGML(2, %s, 5, %s);" % (g, opt))
    for v in ("1", "4", "0", "-3", "NULL"):
        out.append("SELECT ST_AsGML(%s, %s);" % (v, g))
        out.append("SELECT _ST_AsGML(%s, %s, 3, 0, NULL, NULL);" % (v, g))
    for p in PRECS:
        out.append("SELECT ST_AsGML(%s, %s);" % (g, p))
        out.append("SELECT ST_AsGML(3, %s, %s);" % (g, p))
    for a in ("NULL, NULL", "3, 0, NULL, NULL", "3, 0, '', NULL", "3, 0, NULL, ''"):
        out.append("SELECT ST_AsGML(3, %s, %s);" % (g, a))
    out.append("SELECT ST_AsGML(3, NULL::geometry);")
    out.append("SELECT ST_AsGML(NULL::geometry);")
    for _ in range(300):
        w = rnd_wkt()
        out.append("SELECT ST_AsGML(%d, %s, %s, %d);" % (RND.choice([2, 3]), geom(w, RND.choice(SRIDS)),
                                                       RND.choice(PRECS[:-1]), RND.choice([0, 1, 2, 4, 16, 32, 33])))
    for w in SAFE[:50]:
        gg = geog(w)
        out.append("SELECT ST_AsGML(%s);" % gg)
        out.append("SELECT ST_AsGML(3, %s);" % gg)
        out.append("SELECT ST_AsGML(2, %s, 3, 1, 'p');" % gg)
        out.append("SELECT ST_AsGML(%s, 4, 2, '');" % gg)
        out.append("SELECT ST_AsGML(3, %s, 4, 3, 'gml', '');" % gg)
    for opt in ("4", "8", "12", "16", "32", "64"):
        out.append("SELECT ST_AsGML(%s, 5, %s);" % (geog("POINT(1 2)"), opt))
        out.append("SELECT ST_AsGML(3, %s, 5, %s);" % (geog("POINT(1 2)"), opt))
    out.append("SELECT ST_AsGML(1, %s);" % geog("POINT(1 2)"))
    out.append("SELECT ST_AsGML(%s, NULL);" % geog("POINT(1 2)"))
    out.append("SELECT ST_AsGML('POINT(1 2)');")
    out.append("SELECT ST_AsGML('SRID=4326;LINESTRING(1 2,3 4)'::text);")
    return out


def gen_x3d():
    out = []
    for w in SAFE:
        out.append("SELECT ST_AsX3D(%s);" % geom(w))
        out.append("SELECT ST_AsX3D(%s, 3, 1);" % geom(w, 3857))
        out.append("SELECT ST_AsX3D(%s, 4, 2);" % geom(w, 4326))
        out.append("SELECT ST_AsX3D(%s, 0, 3);" % geom(w, 4326))
        out.append("SELECT _ST_AsX3D(3, %s, 6, 0, 'd');" % geom(w))
    g = geom("POINT(1.5 2)", 4326)
    for p in PRECS:
        out.append("SELECT ST_AsX3D(%s, %s);" % (g, p))
    for opt in ("0", "1", "2", "3", "4", "-1", "NULL"):
        out.append("SELECT ST_AsX3D(%s, 3, %s);" % (g, opt))
        out.append("SELECT ST_AsX3D(%s, 3, %s);" % (geom("POINT(1 2)", 3857), opt))
    for v in ("2", "4", "NULL"):
        out.append("SELECT _ST_AsX3D(%s, %s, 3, 0, '');" % (v, g))
    out.append("SELECT _ST_AsX3D(3, NULL, 3, 0, '');")
    out.append("SELECT _ST_AsX3D(3, %s, NULL, NULL, NULL);" % g)
    out.append("SELECT ST_AsX3D(NULL::geometry);")
    for _ in range(300):
        w = rnd_wkt()
        if w.startswith("CIRC"):
            continue
        out.append("SELECT ST_AsX3D(%s, %s, %d);" % (geom(w, 4326), RND.choice(PRECS[:-1]), RND.randint(0, 3)))
    return out


def gen_geojson():
    out = []
    for w in SAFE + NESTED_EMPTY:
        out.append("SELECT ST_AsGeoJSON(%s);" % geog(w))
    for opt in (0, 1, 2, 3, 4, 5, 6, 7, 8):
        out.append("SELECT ST_AsGeoJSON(%s, 3, %d);" % (geog("LINESTRING(1 2,3.123456789 4)"), opt))
        out.append("SELECT ST_AsGeoJSON(%s, -2, %d);" % (geog("POINT EMPTY"), opt))
    out.append("SELECT ST_AsGeoJSON(NULL::geography);")
    out.append("SELECT ST_AsGeoJSON('POINT(1 2)');")
    out.append("SELECT ST_AsGeoJSON('LINESTRING(1 2,3 4)'::text);")

    def row(sql, args=""):
        out.append("SELECT ST_AsGeoJSON(t.*%s) FROM (%s) t;" % (args, sql))

    g = "'POINT(1 2)'::geometry AS geom"
    for w in SAFE:
        row("SELECT %s, 1 AS id" % geom(w, 4326))
    for srid in SRIDS:
        row("SELECT %s, 'a' AS s" % geom("LINESTRING(1 2,3 4)", srid))
    for args in ("", ", ''", ", 'geom'", ", 'geom', 3", ", '', 9, true", ", 'geom', 9, true, 'id'", ", '', 0, false, 's'",
                 ", '', 9, false, ''", ", 'g2'", ", 'g2', 2, true, 'g2'", ", 'nada'", ", '', 9, false, 'nada'",
                 ", '', 9, false, 'geom'", ", '', -1, false, 'id'", ", NULL", ", '', NULL", ", '', 9, NULL",
                 ", '', 9, false, NULL"):
        row("SELECT %s, 7 AS id, 'x\"y\\z' AS s, 'POINT(3.123456789 4)'::geometry AS g2" % g, args)
    for val in ("1::int2", "9223372036854775807::int8", "1.5::float4", "'NaN'::float8", "'-Infinity'::float8",
                "-0.0::float8", "true", "false", "'hola'::text", "''::text", "E'a\\nb\\tc\\u0001'", "'ñ€'::varchar",
                "'ab'::char(4)", "1.50::numeric", "'NaN'::numeric", "'2020-01-02'::date", "'infinity'::date",
                "'2020-01-02 03:04:05.5'::timestamp", "'2020-01-02 03:04:05+00'::timestamptz", "'12:00'::time",
                "'12:00+05'::timetz", "'1 day'::interval", "ARRAY[1,2,NULL]", "ARRAY[[1,2],[3,4]]",
                "ARRAY['a','b\"']", "ARRAY[]::int[]", "'{\"a\": 1,  \"b\":[2]}'::json", "'{\"a\": 1,  \"b\":[2]}'::jsonb",
                "ROW(1,'a', NULL)", "ARRAY[ROW(1,2)]", "'\\x0102'::bytea", "NULL::int", "NULL::text",
                "'c0a80101-0000-0000-0000-000000000000'::uuid", "box2d('LINESTRING(1 2,3 4)'::geometry)",
                "'POINT(1 1)'::geography", "ARRAY['POINT(1 1)'::geometry]"):
        row("SELECT %s, %s AS v, %s AS id" % (g, val, val))
        row("SELECT %s, %s AS v, 2 AS z" % (g, val), ", '', 9, true, 'v'")
    row("SELECT 1 AS a, 2 AS b")
    row("SELECT 1 AS a, %s, 2 AS b" % g)
    row("SELECT NULL::geometry AS geom, 1 AS a")
    row("SELECT 'POINT(1 2)'::geography AS gg, 1 AS a")
    row("SELECT %s" % g)
    row("SELECT %s, 1 AS a, 2 AS a" % g, ", '', 9, false, 'a'")
    row("SELECT %s, 1 AS \"a b\", 2 AS \"ñ\\\"\"" % g)
    out.append("SELECT ST_AsGeoJSON(ROW(%s, 1));" % "'POINT(1 2)'::geometry")
    out.append("SELECT ST_AsGeoJSON(NULL::record);")
    out.append("SELECT ST_AsGeoJSON(q) FROM (SELECT ST_MakePoint(i, -i) AS geom, i FROM generate_series(1, 30) i) q;")
    return out


def write(name, lines):
    with open(os.path.join(OUT, name), "w") as f:
        f.write("-- generado por gen_xmlout.py\n")
        for ln in lines:
            assert "\n" not in ln
            f.write(ln + "\n")
    print("%-28s %5d" % (name, len(lines)))


write("fmt_svg.sql", gen_svg())
write("fmt_kml.sql", gen_kml())
write("fmt_gml.sql", gen_gml())
write("fmt_x3d.sql", gen_x3d())
write("fmt_geojson.sql", gen_geojson())
