#!/usr/bin/env python3
"""Regenera tests/postgis/cases/geography_*.sql (una consulta por línea).

Cubre el tipo `geography`: E/S, typmod, casts y las medidas geodésicas
(distancia, dwithin, covers, área, longitud, azimut, proyección...).
"""
import itertools
import os

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "cases")


def q(s):
    return "'" + s.replace("'", "''") + "'"


def write(name, lines):
    seen = set()
    uniq = []
    for ln in lines:
        if ln not in seen:
            seen.add(ln)
            uniq.append(ln)
    with open(os.path.join(OUT, name), "w") as fh:
        fh.write("-- generado por gen_geography.py\n")
        fh.write("\n".join(uniq) + "\n")
    print("%-28s %5d" % (name, len(uniq)))


def g(w):
    return q(w) + "::geography"


# --------------------------------------------------------------------------
# Geografías de prueba
# --------------------------------------------------------------------------
POINTS = [
    "POINT(0 0)", "POINT(10 10)", "POINT(-73.9857 40.7484)", "POINT(2.3522 48.8566)",
    "POINT(151.2093 -33.8688)", "POINT(0 90)", "POINT(0 -90)", "POINT(180 0)", "POINT(-180 0)",
    "POINT(179.9 10)", "POINT(-179.9 10)", "POINT(5 5)", "POINT(0.5 0.5)", "POINT(7 3)",
]
LINES = [
    "LINESTRING(0 0,10 10)", "LINESTRING(-10 -10,10 -10,10 10)", "LINESTRING(170 0,-170 0)",
    "LINESTRING(0 89,90 89,180 89,-90 89)", "LINESTRING(-73.9857 40.7484,2.3522 48.8566)",
    "LINESTRING(0 0,0 80)", "LINESTRING(5 -5,5 15)", "LINESTRING(0 5,20 5)", "LINESTRING(1 1,2 2,3 1)",
]
POLYS = [
    "POLYGON((0 0,10 0,10 10,0 10,0 0))",
    "POLYGON((0 0,20 0,20 20,0 20,0 0),(5 5,15 5,15 15,5 15,5 5))",
    "POLYGON((170 0,-170 0,-170 10,170 10,170 0))",
    "POLYGON((0 80,90 80,180 80,-90 80,0 80))",
    "POLYGON((2 2,4 2,3 4,2 2))",
    "POLYGON((-80 35,-70 35,-70 45,-80 45,-80 35))",
]
MULTIS = [
    "MULTIPOINT((0 0),(10 10))", "MULTILINESTRING((0 0,1 1),(5 5,6 6))",
    "MULTIPOLYGON(((0 0,1 0,1 1,0 1,0 0)),((5 5,6 5,6 6,5 6,5 5)))",
    "GEOMETRYCOLLECTION(POINT(0 0),LINESTRING(1 1,2 2))",
    "GEOMETRYCOLLECTION(POLYGON((0 0,3 0,3 3,0 3,0 0)),POINT(20 20))",
]
EMPTIES = ["POINT EMPTY", "LINESTRING EMPTY", "POLYGON EMPTY", "GEOMETRYCOLLECTION EMPTY", "MULTIPOINT EMPTY"]
ALL = POINTS + LINES + POLYS + MULTIS + EMPTIES

# Entradas para E/S (incluye fuera de rango, Z/M, SRID y errores)
IO_WKT = ALL + [
    "POINT(181 0)", "POINT(-181 -91)", "POINT(0 91)", "POINT(720.5 45)", "POINT(1e-12 0)",
    "POINT(180.00000000001 90)", "POINT(-180.00000000001 -90.00000000001)", "POINT(179.99999999999 89.99999999999)",
    "POINT Z (1 2 3)", "POINT M (1 2 3)", "POINT ZM (1 2 3 4)", "LINESTRING Z (0 0 1,1 1 2)",
    "POLYGON Z ((0 0 1,1 0 1,1 1 1,0 1 1,0 0 1))", "MULTIPOINT((181 0),(0 -91))",
    "LINESTRING(0 0,200 100)", "POLYGON((0 0,400 0,400 10,0 10,0 0))",
    "LINESTRING(0 0,180 0)", "LINESTRING(0 0,0 0)", "LINESTRING(0 0,0 0,1 1)",
    "MULTIPOINT(0 0,1 1)", "MULTIPOINT((0 0),EMPTY)", "GEOMETRYCOLLECTION(POINT(1 1),GEOMETRYCOLLECTION(POINT(2 2)))",
    "CIRCULARSTRING(0 0,1 1,2 0)", "COMPOUNDCURVE((0 0,1 1))", "CURVEPOLYGON((0 0,1 0,1 1,0 0))",
    "TRIANGLE((0 0,1 0,0 1,0 0))", "TIN(((0 0,1 0,0 1,0 0)))", "POLYHEDRALSURFACE(((0 0,1 0,0 1,0 0)))",
    "MULTICURVE((0 0,1 1))", "MULTISURFACE(((0 0,1 0,1 1,0 0)))",
    "GEOMETRYCOLLECTION(CIRCULARSTRING(0 0,1 1,2 0))", "POINT(1 2", "POINT()", "FOO(1 2)", "POINT(a b)", "",
]
SRIDS = ["4326", "0", "4269", "4267", "4258", "4322", "3857", "32632", "99999", "4979", "4030", "104700", "-1", "900913"]

io = []
for w in IO_WKT:
    io += [
        "SELECT %s::geography" % q(w),
        "SELECT ST_AsText(%s::geography)" % q(w),
        "SELECT ST_AsEWKT(%s::geography)" % q(w),
        "SELECT ST_AsBinary(%s::geography)" % q(w),
        "SELECT ST_SRID(%s::geography)" % q(w),
        "SELECT GeometryType(%s::geography)" % q(w),
        "SELECT pg_column_size(%s::geography)" % q(w),
        "SELECT ST_AsEWKT(%s::geography::geometry)" % q(w),
        "SELECT ST_AsEWKT(ST_GeogFromText(%s))" % q(w),
        "SELECT ST_AsEWKT(ST_GeographyFromText(%s))" % q(w),
    ]
    io += [
        "SELECT ST_AsEWKT(ST_GeogFromWKB(ST_AsBinary(%s::geometry)))" % q(w),
        "SELECT ST_AsEWKT(ST_GeogFromWKB(ST_AsEWKB(%s::geometry)))" % q(w),
        "SELECT pg_column_size(%s::geometry::geography)" % q(w),
        "SELECT ST_AsEWKT(%s::geometry::geography)" % q(w),
        "SELECT ST_AsEWKT(geography(bytea(%s::geography)))" % q(w),
        "SELECT ST_AsEWKT(bytea(%s::geography)::geography)" % q(w),
        "SELECT ST_AsEWKT(%s::geography::text::geography)" % q(w),
        "SELECT ST_AsText(%s::geography, 3)" % q(w),
    ]
for s in SRIDS:
    for w in ["POINT(1 2)", "LINESTRING(0 0,1 1)", "POLYGON((0 0,1 0,1 1,0 0))", "POINT EMPTY"]:
        e = "SRID=%s;%s" % (s, w)
        io += [
            "SELECT %s::geography" % q(e),
            "SELECT ST_AsEWKT(%s::geography)" % q(e),
            "SELECT ST_SRID(%s::geography)" % q(e),
            "SELECT ST_AsEWKT(ST_GeogFromText(%s))" % q(e),
            "SELECT ST_AsEWKT(%s::geometry::geography)" % q(e),
            "SELECT ST_AsEWKT(ST_GeogFromWKB(ST_AsEWKB(%s::geometry)))" % q(e),
        ]
io += [
    "SELECT ST_SRID(ST_SetSRID(%s::geography, 4269))" % q("POINT(1 2)"),
    "SELECT ST_SRID(ST_SetSRID(%s::geography, 0))" % q("POINT(1 2)"),
    "SELECT ST_SRID(ST_SetSRID(%s::geography, 3857))" % q("POINT(1 2)"),
    "SELECT ST_AsEWKT(ST_SetSRID(%s::geography, 4269))" % q("POINT(1 2)"),
    "SELECT %s::geography" % q("0101000000000000000000F03F0000000000000040"),
    "SELECT %s::geography" % q("0101000020E6100000000000000000F03F0000000000000040"),
    "SELECT %s::geography" % q("0101000020110F0000000000000000F03F0000000000000040"),
    "SELECT %s::geography" % q("0101000000000000000000F0BF00000000000000C0"),
    "SELECT %s::geography" % q("01010000000000000000006640000000000000F03F"),
    "SELECT %s::geography" % q("0106000000"),
    "SELECT %s::geography" % q("0102000000020000000000000000000000000000000000000000000000000000000000000000000000"),
    "SELECT %s::geography" % q("0"),
    "SELECT %s::geography" % q("0101"),
    "SELECT %s::geography" % q("01Z1"),
    "SELECT geography(%s::bytea)" % q("\\x0101000000000000000000f03f0000000000000040"),
    "SELECT geography(%s::bytea)" % q("\\x01"),
    "SELECT geography(%s::bytea)" % q("\\x"),
    "SELECT ST_GeogFromWKB(%s::bytea)" % q("\\x0101000020e6100000000000000000f03f0000000000000040"),
    "SELECT ST_GeogFromWKB(%s::bytea)" % q("\\x0101000020110f0000000000000000f03f0000000000000040"),
    "SELECT ST_GeogFromWKB(%s::bytea)" % q("\\x0101000000000000000000f03f"),
    "SELECT ST_GeogFromWKB(%s::bytea)" % q("\\x0106000000000000000000000000"),
    "SELECT ST_GeogFromWKB(NULL::bytea)", "SELECT ST_GeogFromText(NULL)", "SELECT NULL::geography",
    "SELECT ST_AsText(NULL::geography)", "SELECT ST_GeogFromText('')",
]
write("geography_io.sql", io)

# --------------------------------------------------------------------------
# Typmod
# --------------------------------------------------------------------------
tm = []
TM_TYPES = ["", "Point", "LineString", "Polygon", "MultiPoint", "MultiLineString", "MultiPolygon", "GeometryCollection",
            "Geometry", "PointZ", "PointM", "PointZM", "PolygonZ", "Foo", "CircularString", "Curvepolygon", "Triangle"]
TM_SRIDS = ["", "4326", "0", "4269", "3857", "99999", "-5", "abc", "1000000", "4326x", "2147483648"]
SAMPLES = ["POINT(1 2)", "LINESTRING(0 0,1 1)", "POLYGON((0 0,1 0,1 1,0 0))", "MULTIPOINT((1 1))", "POINT EMPTY",
           "MULTIPOINT EMPTY", "POINT Z (1 2 3)", "SRID=4269;POINT(1 2)", "GEOMETRYCOLLECTION(POINT(1 1))"]
for t in TM_TYPES:
    for s in TM_SRIDS[:5] + ["abc", "2147483648"]:
        spec = t if s == "" else (t + "," + s if t else s)
        if t == "" and s != "":
            spec = s
        tm.append("SELECT %s::geography(%s)" % (q("POINT(1 2)"), spec))
for t in ["Point", "Polygon", "MultiPoint", "Geometry", "PointZ", ""]:
    for s in ["", "4326", "4269", "0", "3857"]:
        spec = ",".join(x for x in [t, s] if x) if (t or s) else ""
        for w in SAMPLES:
            tm.append("SELECT %s::geography(%s)" % (q(w), spec))
            tm.append("SELECT ST_AsEWKT(%s::geography(%s))" % (q(w), spec))
            tm.append("SELECT pg_column_size(%s::geography(%s))" % (q(w), spec))
for tt in ["Point,4326", "MultiPoint,4326", "Polygon,4269", "Geometry,4326", "PointZ,4326", "Point"]:
    tm += [
        "CREATE TEMP TABLE t(g geography(%s)); INSERT INTO t VALUES (%s); SELECT ST_AsEWKT(g), pg_column_size(g) FROM t" % (tt, q("POINT(1 2)")),
        "CREATE TEMP TABLE t(g geography(%s)); INSERT INTO t VALUES (%s); SELECT ST_AsEWKT(g) FROM t" % (tt, q("SRID=4269;POINT(1 2)")),
        "CREATE TEMP TABLE t(g geography(%s)); INSERT INTO t VALUES (%s); SELECT ST_AsEWKT(g) FROM t" % (tt, q("POLYGON((0 0,1 0,1 1,0 0))")),
        "CREATE TEMP TABLE t(g geography(%s)); INSERT INTO t VALUES (%s); SELECT ST_AsEWKT(g) FROM t" % (tt, q("MULTIPOINT((1 1))")),
        "CREATE TEMP TABLE t(g geography(%s)); INSERT INTO t VALUES (%s); SELECT ST_AsEWKT(g) FROM t" % (tt, q("POINT Z (1 2 3)")),
        "CREATE TEMP TABLE t(g geography(%s)); INSERT INTO t VALUES (%s); SELECT ST_AsEWKT(g) FROM t" % (tt, q("POINT EMPTY")),
        "CREATE TEMP TABLE t(g geography(%s)); INSERT INTO t VALUES (%s); SELECT ST_AsEWKT(g) FROM t" % (tt, q("MULTIPOINT EMPTY")),
        "CREATE TEMP TABLE t(g geography(%s)); INSERT INTO t VALUES (%s); SELECT f_geography_column, coord_dimension, srid, type FROM geography_columns WHERE f_table_name='t'" % (tt, q("POINT(1 2)")),
    ]
tm += [
    "SELECT postgis_typmod_type(%d), postgis_typmod_srid(%d), postgis_typmod_dims(%d)" % (n, n, n) for n in [-1, 0, 1, 4326 << 8, 1 << 2]
]
write("geography_typmod.sql", tm)

# --------------------------------------------------------------------------
# Medidas unarias
# --------------------------------------------------------------------------
un = []
for w in ALL + ["POINT Z (1 2 3)", "LINESTRING Z (0 0 1,1 1 2)", "POLYGON((0 0,0 10,10 10,10 0,0 0))",
                "POLYGON((0 0,20 0,20 20,0 20,0 0),(5 5,15 5,15 15,5 15,5 5))", "MULTILINESTRING((0 0,10 10),(0 0,0 80))",
                "POLYGON((-180 -90,180 -90,180 90,-180 90,-180 -90))", "POLYGON((0 0,0 60,120 60,120 0,0 0))",
                "POLYGON((0 10,90 10,180 10,-90 10,0 10))", "POLYGON((0 -10,0 10,180 10,180 -10,0 -10))"]:
    for ub in ["", ", true", ", false"]:
        un += [
            "SELECT ST_Area(%s%s)" % (g(w), ub),
            "SELECT ST_Length(%s%s)" % (g(w), ub),
            "SELECT ST_Perimeter(%s%s)" % (g(w), ub),
        ]
    un += [
        "SELECT ST_AsEWKT(ST_Segmentize(%s, 100000))" % g(w),
        "SELECT ST_AsEWKT(ST_Segmentize(%s, 1000000))" % g(w),
        "SELECT ST_AsEWKT(ST_Segmentize(%s, 5000000))" % g(w),
        "SELECT pg_column_size(ST_Segmentize(%s, 500000))" % g(w),
        "SELECT ST_Segmentize(%s, 700000)" % g(w),
        "SELECT ST_AsEWKT(_ST_PointOutside(%s))" % g(w),
        "SELECT ST_AsEWKT(ST_Project(%s, 100000))" % g(w),
        "SELECT ST_AsEWKT(ST_Project(%s, 100000, radians(45)))" % g(w),
        "SELECT ST_AsEWKT(ST_Project(%s, -100000, radians(45)))" % g(w),
    ]
un += [
    "SELECT ST_Segmentize(%s, 0)" % g("LINESTRING(0 0,1 1)"),
    "SELECT ST_Segmentize(%s, -1)" % g("LINESTRING(0 0,1 1)"),
    "SELECT ST_Segmentize(%s, 'NaN')" % g("LINESTRING(0 0,1 1)"),
    "SELECT ST_Segmentize(%s, 'Infinity')" % g("LINESTRING(0 0,1 1)"),
    "SELECT ST_AsText(ST_Segmentize(%s, 1))" % g("LINESTRING(0 0,0 0,1 1)"),
    "SELECT ST_AsText(ST_Segmentize(%s, 100000))" % g("LINESTRING(0 0,0 0)"),
    "SELECT ST_AsText(ST_Segmentize(%s, 100000))" % g("LINESTRING(0 0,0 0,0 0)"),
    "SELECT ST_AsText(ST_Segmentize(%s, 100000))" % g("LINESTRING Z (0 0 0,1 1 10)"),
    "SELECT ST_AsText(ST_Segmentize(%s, 100000))" % g("LINESTRING M (0 0 0,1 1 10)"),
    "SELECT ST_AsText(ST_Segmentize(%s, 100000))" % g("LINESTRING ZM (0 0 0 5,1 1 10 15)"),
    "SELECT ST_AsText(ST_Segmentize(%s, 100000))" % g("LINESTRING(0 0,180 0)"),
]
# Proyección y azimut
dist_list = ["0", "1", "-1", "1000", "100000", "1000000", "5000000", "10000000", "20000000", "20037508", "20037509", "30000000",
             "1e-13", "1e-11", "'NaN'", "'Infinity'", "-20037508"]
az_list = ["0", "0.5", "1", "pi()/2", "pi()", "3*pi()/2", "2*pi()", "-1", "7", "100", "'NaN'"]
for p in ["POINT(0 0)", "POINT(-73.9857 40.7484)", "POINT(0 90)", "POINT(0 -90)", "POINT(180 0)", "POINT(151.2093 -33.8688)", "POINT(10 80)",
          "POINT Z (1 2 3)", "POINT EMPTY", "LINESTRING(0 0,1 1)"]:
    for d in dist_list:
        for a in az_list:
            un.append("SELECT ST_AsText(ST_Project(%s, %s::float8, %s::float8), 15)" % (g(p), d, a))
        un.append("SELECT ST_AsText(ST_Project(%s, %s::float8), 15)" % (g(p), d))
un += [
    "SELECT ST_Project(NULL::geography, 1)", "SELECT ST_Project(%s, NULL)" % g("POINT(0 0)"),
    "SELECT ST_AsText(ST_Project(%s, 1000, NULL))" % g("POINT(0 0)"),
]
PA = ["POINT(0 0)", "POINT(10 10)", "POINT(-73.9857 40.7484)", "POINT(2.3522 48.8566)", "POINT(151.2093 -33.8688)", "POINT(0 90)",
      "POINT(0 -90)", "POINT(180 0)", "POINT(-180 0)", "POINT(179.5 0.5)", "POINT(0.5 0.5)", "POINT(0 0.0000000001)", "POINT EMPTY", "LINESTRING(0 0,1 1)"]
for a, b in itertools.product(PA, PA):
    un.append("SELECT ST_Azimuth(%s, %s)" % (g(a), g(b)))
    un.append("SELECT ST_AsText(ST_Project(%s, %s, 1000000), 15)" % (g(a), g(b)))
    un.append("SELECT ST_AsText(ST_Project(%s, %s, 0), 15)" % (g(a), g(b)))
    un.append("SELECT ST_AsText(ST_Project(%s, %s, 25000000), 15)" % (g(a), g(b)))
write("geography_unary.sql", un)

# --------------------------------------------------------------------------
# Medidas binarias
# --------------------------------------------------------------------------
bi = []
PAIRS = ["POINT(0 0)", "POINT(5 5)", "POINT(-73.9857 40.7484)", "POINT(151.2093 -33.8688)", "POINT(0 90)", "POINT(180 0)", "POINT(179.9 10)", "POINT(-179.9 10)",
         "LINESTRING(0 0,10 10)", "LINESTRING(-10 -10,10 -10,10 10)", "LINESTRING(170 0,-170 0)", "LINESTRING(0 89,90 89,180 89,-90 89)",
         "LINESTRING(-73.9857 40.7484,2.3522 48.8566)", "LINESTRING(5 -5,5 15)", "LINESTRING(0 5,20 5)", "LINESTRING(1 1,2 2,3 1)",
         "POLYGON((0 0,10 0,10 10,0 10,0 0))", "POLYGON((0 0,20 0,20 20,0 20,0 0),(5 5,15 5,15 15,5 15,5 5))",
         "POLYGON((170 0,-170 0,-170 10,170 10,170 0))", "POLYGON((0 80,90 80,180 80,-90 80,0 80))", "POLYGON((2 2,4 2,3 4,2 2))",
         "POLYGON((-80 35,-70 35,-70 45,-80 45,-80 35))", "POLYGON((6 6,8 6,8 8,6 8,6 6))",
         "MULTIPOINT((0 0),(10 10))", "MULTILINESTRING((0 0,1 1),(5 5,6 6))",
         "MULTIPOLYGON(((0 0,1 0,1 1,0 1,0 0)),((5 5,6 5,6 6,5 6,5 5)))",
         "GEOMETRYCOLLECTION(POINT(0 0),LINESTRING(1 1,2 2))", "GEOMETRYCOLLECTION(POLYGON((0 0,3 0,3 3,0 3,0 0)),POINT(20 20))",
         "POINT EMPTY", "POLYGON EMPTY"]
for a, b in itertools.product(PAIRS, PAIRS):
    ga, gb = g(a), g(b)
    bi += [
        "SELECT ST_Distance(%s, %s)" % (ga, gb),
        "SELECT ST_Distance(%s, %s, false)" % (ga, gb),
        "SELECT ST_DWithin(%s, %s, 100000)" % (ga, gb),
        "SELECT ST_DWithin(%s, %s, 1000000, false)" % (ga, gb),
        "SELECT ST_Intersects(%s, %s)" % (ga, gb),
        "SELECT ST_Covers(%s, %s)" % (ga, gb),
        "SELECT ST_CoveredBy(%s, %s)" % (ga, gb),
    ]
sub = PAIRS[::3]
for a, b in itertools.product(sub, sub):
    ga, gb = g(a), g(b)
    bi += [
        "SELECT _ST_DistanceUnCached(%s, %s)" % (ga, gb),
        "SELECT _ST_DistanceUnCached(%s, %s, 0.0, true)" % (ga, gb),
        "SELECT _ST_DistanceUnCached(%s, %s, 1000.0, false)" % (ga, gb),
        "SELECT _ST_DistanceTree(%s, %s)" % (ga, gb),
        "SELECT _ST_DistanceTree(%s, %s, 0.0, false)" % (ga, gb),
        "SELECT _ST_DWithinUnCached(%s, %s)" % (ga, gb),
        "SELECT _ST_DWithinUnCached(%s, %s, 500000.0, true)" % (ga, gb),
        "SELECT _ST_DWithin(%s, %s, 0.0)" % (ga, gb),
        "SELECT _ST_DWithin(%s, %s, 250000.0, false)" % (ga, gb),
        "SELECT _ST_Covers(%s, %s)" % (ga, gb),
        "SELECT _ST_CoveredBy(%s, %s)" % (ga, gb),
    ]
for tol in ["0", "-1", "1e-13", "'NaN'", "'Infinity'", "NULL"]:
    bi.append("SELECT ST_DWithin(%s, %s, %s)" % (g("POINT(0 0)"), g("POINT(0 0.0001)"), tol))
bi += [
    "SELECT ST_Distance(%s, %s)" % (q("SRID=4326;POINT(0 0)") + "::geography", q("SRID=4269;POINT(1 1)") + "::geography"),
    "SELECT ST_DWithin(%s, %s, 1)" % (q("SRID=4326;POINT(0 0)") + "::geography", q("SRID=4269;POINT(1 1)") + "::geography"),
    "SELECT ST_Covers(%s, %s)" % (q("SRID=4326;POINT(0 0)") + "::geography", q("SRID=4269;POINT(1 1)") + "::geography"),
    "SELECT ST_CoveredBy(%s, %s)" % (q("SRID=4326;POINT(0 0)") + "::geography", q("SRID=4269;POINT(1 1)") + "::geography"),
    "SELECT ST_Intersects(%s, %s)" % (q("SRID=4326;POINT(0 0)") + "::geography", q("SRID=4269;POINT(1 1)") + "::geography"),
    "SELECT ST_Distance(%s, %s)" % (q("SRID=4269;POINT(0 0)") + "::geography", q("SRID=4269;POINT(0 90)") + "::geography"),
    "SELECT ST_Distance(%s, %s)" % (q("SRID=4322;POINT(0 0)") + "::geography", q("SRID=4322;POINT(0 90)") + "::geography"),
    "SELECT ST_Distance(%s, %s)" % (q("SRID=4030;POINT(0 0)") + "::geography", q("SRID=4030;POINT(0 90)") + "::geography"),
    "SELECT ST_Distance(%s, %s)" % (q("SRID=4035;POINT(0 0)") + "::geography", q("SRID=4035;POINT(0 90)") + "::geography"),
    "SELECT ST_Distance(%s, %s)" % (q("SRID=4267;POINT(-100 30)") + "::geography", q("SRID=4267;POINT(-90 40)") + "::geography"),
    "SELECT ST_Area(%s)" % (q("SRID=4267;POLYGON((0 0,10 0,10 10,0 10,0 0))") + "::geography"),
    "SELECT ST_Length(%s)" % (q("SRID=4267;LINESTRING(0 0,10 10)") + "::geography"),
    "SELECT ST_Azimuth(%s, %s)" % (q("SRID=4267;POINT(-100 30)") + "::geography", q("SRID=4267;POINT(-90 40)") + "::geography"),
    "SELECT ST_AsText(ST_Project(%s, 100000, 1), 15)" % (q("SRID=4267;POINT(-100 30)") + "::geography"),
    "SELECT ST_Distance(%s, %s)" % (g("POINT(0 0)"), "NULL::geography"),
]
write("geography_binary.sql", bi)
