#!/usr/bin/env python3
"""Genera tests/postgis/cases/fmt_mvt*.sql: ST_AsMVTGeom y ST_AsMVT.

ST_AsMVTGeom: catálogo de todos los tipos (vacíos, Z/M, curvas, SRID) y
geometrías pseudoaleatorias (semilla fija): polígonos con autointersecciones,
huecos que se cruzan, multipolígonos solapados, líneas y puntos, con varias
cajas, extent, buffer y recorte. ST_AsMVT: tipos de columna, jsonb, id,
argumentos NULL y errores. La salida se compara byte a byte (hex).
"""
import math
import os
import random

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "cases")
RND = random.Random(20261222)

CATALOG = [
    "POINT EMPTY", "POINT(5 5)", "POINT(-3 200)", "POINT Z (5 5 5)", "POINT M (5 5 5)", "POINT ZM (5 5 5 5)",
    "MULTIPOINT EMPTY", "MULTIPOINT((1 1),(1 1),(2 2),(90 90),(500 500))", "MULTIPOINT((1 1),EMPTY,(2 2))",
    "LINESTRING EMPTY", "LINESTRING(0 0,100 100)", "LINESTRING(-50 -50,150 150)", "LINESTRING(1 1,1.001 1.001)",
    "LINESTRING(1 1,1.00001 1,50 50)", "LINESTRING(0 0,50 0,100 0)", "LINESTRING(-10 50,110 50,110 60,-10 60)",
    "LINESTRING Z (0 0 1,10 10 2)", "LINESTRING(200 200,300 300)", "LINESTRING(0 0,0 0)",
    "MULTILINESTRING((0 0,10 10),(-100 -100,200 200),EMPTY)", "MULTILINESTRING EMPTY",
    "MULTILINESTRING((500 500,600 600),(0 0,0.001 0.001))",
    "POLYGON EMPTY", "POLYGON((0 0,100 0,100 100,0 100,0 0))", "POLYGON((-50 -50,150 -50,150 150,-50 150,-50 -50))",
    "POLYGON((10 10,90 90,90 10,10 90,10 10))", "POLYGON((0 0,0.01 0,0.01 0.01,0 0))",
    "POLYGON((0 0,50 0,50 50,0 50,0 0),(10 10,40 10,40 40,10 40,10 10))",
    "POLYGON((0 0,50 0,50 50,0 50,0 0),(10 10,60 10,60 40,10 40,10 10))",
    "POLYGON((0 0,50 0,50 50,0 50,0 0),(10 10,30 10,30 30,10 30,10 10),(20 20,40 20,40 40,20 40,20 20))",
    "POLYGON((200 200,300 200,300 300,200 200))", "POLYGON Z ((0 0 1,30 0 2,30 30 3,0 0 1))",
    "POLYGON((0 0,100 0,0 0,0 0))", "POLYGON((0 0,10 0,10 10,10 0,20 0,20 20,0 0))",
    "MULTIPOLYGON EMPTY",
    "MULTIPOLYGON(((0 0,50 0,50 50,0 50,0 0)),((25 25,75 25,75 75,25 75,25 25)))",
    "MULTIPOLYGON(((0 0,50 0,50 50,0 50,0 0)),((50 50,100 50,100 100,50 100,50 50)))",
    "MULTIPOLYGON(((200 200,300 200,300 300,200 200)),((1 1,2 1,2 2,1 1)))",
    "TRIANGLE((0 0,0 30,30 0,0 0))", "TRIANGLE EMPTY",
    "TIN(((0 0,0 30,30 0,0 0)),((30 30,0 30,30 0,30 30)))",
    "POLYHEDRALSURFACE(((0 0,0 30,30 0,0 0)),((30 30,0 30,30 0,30 30)))",
    "GEOMETRYCOLLECTION EMPTY", "GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,30 30))",
    "GEOMETRYCOLLECTION(POINT(1 1),POLYGON((0 0,30 0,30 30,0 0)),LINESTRING(0 0,30 30))",
    "GEOMETRYCOLLECTION(POLYGON((0 0,30 0,30 30,0 0)),POLYGON((10 0,40 0,40 30,10 0)))",
    "GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(LINESTRING(0 0,30 30)),POINT(2 2))",
    "GEOMETRYCOLLECTION(MULTIPOINT((1 1),(2 2)),POINT(3 3))",
    "CIRCULARSTRING(0 0,1 1,2 0)", "CURVEPOLYGON(CIRCULARSTRING(0 0,40 0,40 40,0 40,0 0))",
]

BOUNDS = [(0, 0, 100, 100), (-10, -10, 10, 10), (0, 0, 4096, 4096), (0.5, 0.25, 33.3, 77.7)]


def box(b):
    return "ST_MakeEnvelope(%s,%s,%s,%s)::box2d" % b


def geom(w, srid=None):
    if srid:
        return "'SRID=%d;%s'::geometry" % (srid, w)
    return "'%s'::geometry" % w


def mvtgeom(g, b, *rest):
    return "SELECT ST_AsMVTGeom(%s);" % ", ".join([g, box(b)] + list(rest))


def pt(lo=-20, hi=120, dec=False):
    if dec:
        return "%.3f %.3f" % (RND.uniform(lo, hi), RND.uniform(lo, hi))
    return "%d %d" % (RND.randint(int(lo), int(hi)), RND.randint(int(lo), int(hi)))


def ring(n=None, lo=-20, hi=120, dec=False):
    n = n or RND.randint(3, 12)
    p = [pt(lo, hi, dec) for _ in range(n)]
    return "(%s,%s)" % (",".join(p), p[0])


def star(cx, cy, r, n):
    p = []
    for i in range(n):
        a = 2 * math.pi * i / n
        rr = r * RND.uniform(0.3, 1.0)
        p.append("%.2f %.2f" % (cx + rr * math.cos(a), cy + rr * math.sin(a)))
    return "(%s,%s)" % (",".join(p), p[0])


def rand_poly(lo, hi, dec):
    kind = RND.randint(0, 4)
    if kind == 0:
        return "POLYGON(%s)" % ring(lo=lo, hi=hi, dec=dec)
    if kind == 1:
        return "POLYGON(%s)" % ",".join(ring(lo=lo, hi=hi, dec=dec) for _ in range(RND.randint(2, 4)))
    if kind == 2:
        return "MULTIPOLYGON(%s)" % ",".join("(%s)" % ring(lo=lo, hi=hi, dec=dec) for _ in range(RND.randint(2, 4)))
    if kind == 3:
        cx, cy = RND.uniform(0, 100), RND.uniform(0, 100)
        return "POLYGON(%s,%s)" % (star(cx, cy, 80, RND.randint(5, 30)), star(cx, cy, 30, RND.randint(4, 12)))
    # rejilla pequeña: muchos vértices y aristas coincidentes
    return "MULTIPOLYGON(%s)" % ",".join("(%s)" % ring(lo=0, hi=6) for _ in range(RND.randint(1, 4)))


def gen_geom():
    out = []
    for w in CATALOG:
        for b in BOUNDS[:2]:
            out.append(mvtgeom(geom(w), b))
            out.append(mvtgeom(geom(w), b, "4096", "0", "false"))
        out.append(mvtgeom(geom(w), BOUNDS[0], "256", "10", "true"))
        out.append(mvtgeom(geom(w), BOUNDS[2], "4096", "256", "true"))
        out.append("SELECT ST_AsText(ST_AsMVTGeom(%s, %s, 100, 0));" % (geom(w, 4326), box(BOUNDS[0])))
        out.append("SELECT ST_AsMVTGeom(%s, %s)::box2d;" % (geom(w), box(BOUNDS[3])))
    g = geom("LINESTRING(0 0,10 10)")
    for extent in ("1", "2", "7", "0", "-1", "NULL", "2147483647"):
        out.append(mvtgeom(g, BOUNDS[0], extent))
    for buf in ("0", "-10", "-5000", "NULL", "100000"):
        out.append(mvtgeom(g, BOUNDS[0], "4096", buf))
        out.append(mvtgeom(geom("POLYGON((0 0,100 0,100 100,0 0))"), BOUNDS[0], "64", buf))
    out.append(mvtgeom(g, BOUNDS[0], "4096", "256", "NULL"))
    out.append(mvtgeom("NULL::geometry", BOUNDS[0]))
    out.append("SELECT ST_AsMVTGeom(%s, NULL);" % g)
    out.append(mvtgeom(g, (0, 0, 0, 10)))
    out.append(mvtgeom(g, (0, 0, 10, 0)))
    for t in ("POINT", "LINESTRING", "POLYGON"):
        out.append("SELECT ST_AsMVTGeom('%s EMPTY'::geometry, ST_MakeEnvelope(0,0,1,1)::box2d);" % t)
    return out


def gen_random(n, seed_kind):
    out = []
    for _ in range(n):
        b = RND.choice(BOUNDS)
        extent = RND.choice(["4096", "256", "64", "100", "512"])
        buf = RND.choice(["0", "256", "16", "0"])
        clip = RND.choice(["true", "true", "true", "false"])
        dec = RND.random() < 0.5
        if seed_kind == "poly":
            w = rand_poly(-20, 120, dec)
        elif seed_kind == "line":
            lines = ["(%s)" % ",".join(pt(dec=dec) for _ in range(RND.randint(2, 10))) for _ in range(RND.randint(1, 3))]
            w = ("LINESTRING" + lines[0]) if len(lines) == 1 else "MULTILINESTRING(%s)" % ",".join(lines)
        else:
            w = "GEOMETRYCOLLECTION(%s,LINESTRING(%s,%s),MULTIPOINT((%s),(%s)))" % (
                rand_poly(-20, 120, dec), pt(), pt(), pt(), pt())
        out.append(mvtgeom(geom(w), b, extent, buf, clip))
    return out


def gen_agg():
    out = []
    q = "SELECT encode(ST_AsMVT(q%s), 'hex') FROM (%s) q;"

    def add(sql, args=""):
        out.append(q % (args, sql))

    g = "'POINT(1 2)'::geometry AS geom"
    for w in CATALOG:
        add("SELECT ST_AsMVTGeom(%s, %s) AS geom, 1 AS id" % (geom(w), box(BOUNDS[0])))
        add("SELECT %s AS geom" % geom(w))
    add("SELECT %s" % g)
    for extra in ("", ", 'capa'", ", NULL", ", 'capa', 512", ", 'capa', NULL", ", 'capa', 0", ", 'capa', -1",
                  ", 'capa', 4096, 'geom'", ", 'capa', 4096, NULL", ", 'capa', 4096, 'nada'",
                  ", 'capa', 4096, 'geom', 'id'", ", 'capa', 4096, 'geom', NULL", ", 'capa', 4096, NULL, 'id'",
                  ", 'capa', 4096, 'geom', 'nada'", ", ''", ", 'ñandú'"):
        add("SELECT %s, 7 AS id, 'x' AS s" % g, extra)
    for val in ("1::int2", "-1::int2", "0", "-5", "2147483647", "-2147483648", "9223372036854775807::int8",
                "-9223372036854775808::int8", "1.5::float4", "-0.0::float4", "'NaN'::float4", "1.5::float8",
                "'Infinity'::float8", "-0.0::float8", "true", "false", "'hola'::text", "''::text", "'a b'::varchar",
                "'ab'::char(4)", "1.50::numeric", "'2020-01-02'::date", "'2020-01-02 03:04:05'::timestamp",
                "ARRAY[1,2]", "'x'::cstring", "'{\"a\":1}'::json", "'12:00'::interval", "NULL::int", "NULL::text",
                "'\\x0102'::bytea", "ROW(1,'a')", "'c0a80101-0000-0000-0000-000000000000'::uuid"):
        add("SELECT %s, %s AS v, %s AS w" % (g, val, val))
        add("SELECT %s, %s AS id" % (g, val), ", 'c', 4096, 'geom', 'id'")
    for j in ('{}', '[]', '1', '"a"', 'null', '{"a":1}', '{"a":"x","b":true,"c":false,"d":null}',
              '{"a":1.5,"b":-3,"c":0,"d":1e3,"e":123456789012345678901234567890,"f":-1e400,"g":1.0000001}',
              '{"a":[1,2],"b":{"c":1},"z":2}', '{"geom":5,"id":9}', '{"a":1.0}', '{"ñ":"ü"}', '{"a":""}',
              '{"a":0.00000001}', '{"a":-0.0}', '{"a":99999999999999999999.5}'):
        add("SELECT %s, '%s'::jsonb AS j" % (g, j))
        add("SELECT %s, 1 AS a, '%s'::jsonb AS j, 2 AS id" % (g, j), ", 'c', 4096, 'geom', 'id'")
    add("SELECT %s, NULL::jsonb AS j" % g)
    add("SELECT '{\"a\":1}'::jsonb AS j, %s, '{\"a\":2,\"b\":\"a\"}'::jsonb AS k" % g)
    add("SELECT 1 AS a, %s, 'POINT(3 3)'::geometry AS geom2" % g)
    add("SELECT 1 AS a, %s, 'POINT(3 3)'::geometry AS geom2" % g, ", 'c', 4096, 'geom2'")
    add("SELECT 1 AS a, %s, 1 AS a" % g)
    add("SELECT 1 AS a, 2 AS b")
    add("SELECT 'POINT(1 1)'::text AS geom")
    add("SELECT NULL::geometry AS geom, 1 AS a")
    add("SELECT %s WHERE false" % g)
    add("SELECT 'POINT EMPTY'::geometry AS geom")
    add("SELECT 'LINESTRING EMPTY'::geometry AS geom")
    add("SELECT 'POLYGON EMPTY'::geometry AS geom")
    add("SELECT 'GEOMETRYCOLLECTION(POINT(1 1))'::geometry AS geom")
    add("SELECT ST_GeomFromText('POINT(' || i || ' ' || (i*3) %% 7 || ')') AS geom, i AS id, i %% 3 AS m, "
        "'n' || (i %% 4) AS s, (i %% 2 = 0) AS b, -(i %% 5) AS neg, i / 7.0::float8 AS d, "
        "jsonb_build_object('k' || (i %% 3), i %% 5) AS j FROM generate_series(1, 120) i",
        ", 'muchas', 4096, 'geom', 'id'")
    add("SELECT CASE WHEN i %% 3 = 0 THEN NULL ELSE ST_MakePoint(i, i) END AS geom, i AS a "
        "FROM generate_series(1, 20) i")
    out.append("SELECT encode(ST_AsMVT(q.*, 'x'), 'hex') FROM (SELECT %s, 1 AS a) q;" % g)
    out.append("SELECT encode(ST_AsMVT(ROW('POINT(1 1)'::geometry, 1)), 'hex');")
    out.append("SELECT encode(ST_AsMVT(1), 'hex');")
    out.append("SELECT encode(ST_AsMVT(q), 'hex') FROM (SELECT 1 AS g, 'a' AS s) q;")
    out.append("SELECT k, encode(ST_AsMVT(q, 'g' ORDER BY i), 'hex') FROM (SELECT i %% 3 AS k, %s, i FROM "
               "generate_series(1, 9) i) q GROUP BY k ORDER BY k;" % g)
    out.append("SELECT pgis_asmvt_finalfn(NULL);")
    out.append("SELECT pgis_asmvt_transfn(NULL, ROW(1));")
    return out


def write(name, lines):
    with open(os.path.join(OUT, name), "w") as f:
        f.write("-- generado por gen_mvt.py\n")
        for ln in lines:
            assert "\n" not in ln
            f.write(ln + "\n")
    print("%-28s %5d" % (name, len(lines)))


write("fmt_mvtgeom.sql", gen_geom())
write("fmt_mvtgeom_poly.sql", gen_random(2500, "poly"))
write("fmt_mvtgeom_mix.sql", gen_random(500, "line") + gen_random(300, "coll"))
write("fmt_mvt_agg.sql", gen_agg())
