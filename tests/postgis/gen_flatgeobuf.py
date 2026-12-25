#!/usr/bin/env python3
"""Casos de FlatGeobuf (semilla fija): flatgeobuf_out.sql, flatgeobuf_in.sql.

Ojo con el oráculo: C no verifica la entrada y lee fuera del búfer; también cae
con datos NULL y con una parte vacía dentro de una colección. Aquí solo
se decodifica lo que C mismo produce de forma legible: sin columnas varchar,
date, time, timestamp, jsonb ni bytea (C escribe el índice sin valor) y sin
NULL que desalineen columnas de tipos distintos (C no avanza el índice). Los
datos corruptos se prueban solo contra pgrust, con fgb_corrupt.py.
"""
import os
import random

HERE = os.path.dirname(os.path.abspath(__file__))
R = random.Random(20261224)


def write(name, lines):
    with open(os.path.join(HERE, "cases", name + ".sql"), "w") as fh:
        fh.write("\n".join(lines) + "\n")
    print(name, len(lines))


CATALOG = [
    "POINT EMPTY", "POINT(1 2)", "POINT Z (1 2 3)", "POINT M (1 2 4)", "POINT ZM (1 2 3 4)",
    "POINT(-0.5 1e300)", "LINESTRING EMPTY", "LINESTRING(0 0,1.5 1,2 0)",
    "LINESTRING ZM (0 0 1 2,3 3 4 5)", "POLYGON EMPTY", "POLYGON((0 0,4 0,4 4,0 4,0 0))",
    "POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))",
    "POLYGON M ((0 0 1,4 0 2,4 4 3,0 0 1))", "MULTIPOINT EMPTY", "MULTIPOINT((0 0),(1 1.5))",
    "MULTIPOINT((0 0),EMPTY)", "MULTIPOINT ZM ((1 2 3 4),(5 6 7 8))", "MULTILINESTRING EMPTY",
    "MULTILINESTRING((0 0,1 1))", "MULTILINESTRING((0 0,1 1),(2 2,3 3,4 2))",
    "MULTILINESTRING((0 0,1 1),EMPTY)", "MULTILINESTRING Z ((0 0 1,1 1 2),(2 2 3,3 3 4))",
    "MULTIPOLYGON EMPTY", "MULTIPOLYGON(((0 0,1 0,1 1,0 0)))",
    "MULTIPOLYGON(((0 0,1 0,1 1,0 0)),((5 5,9 5,9 9,5 5),(6 6,7 6,7 7,6 6)))",
    "MULTIPOLYGON(((0 0,1 0,1 1,0 0)),EMPTY)", "GEOMETRYCOLLECTION EMPTY",
    "GEOMETRYCOLLECTION(POINT(1 2),LINESTRING(0 0,1 1))",
    "GEOMETRYCOLLECTION(MULTIPOINT((0 0),(1 1)),MULTILINESTRING((0 0,1 1),(2 2,3 3)))",
    "GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 2)),MULTIPOLYGON(((0 0,1 0,1 1,0 0))))",
    "GEOMETRYCOLLECTION(POINT EMPTY,POINT(3 3))", "GEOMETRYCOLLECTION(POLYGON EMPTY)",
    "GEOMETRYCOLLECTION Z (POINT Z (1 2 3))", "TRIANGLE((0 0,1 0,1 1,0 0))",
    "GEOMETRYCOLLECTION(TRIANGLE((0 0,1 0,1 1,0 0)))", "TIN(((0 0,1 0,1 1,0 0)))",
    "POLYHEDRALSURFACE(((0 0,1 0,1 1,0 0)))", "CIRCULARSTRING(0 0,1 1,2 0)",
]


def g(wkt, srid=0):
    return "'%s%s'::geometry" % ("SRID=%d;" % srid if srid else "", wkt)


def agg(sub, args=""):
    return "SELECT encode(ST_AsFlatGeobuf(q%s), 'hex') FROM (%s) q;" % (args, sub)


def rnd_wkt(kind, dim):
    def p():
        return " ".join(repr(round(R.uniform(-1000, 1000), R.choice((0, 1, 3, 9)))) for _ in range(dim))

    def line():
        return "(%s)" % ",".join(p() for _ in range(R.randint(2, 5)))

    def ring():
        pts = [p() for _ in range(R.randint(3, 5))]
        return "(%s)" % ",".join(pts + [pts[0]])

    def poly():
        return "(%s)" % ",".join(ring() for _ in range(R.randint(1, 3)))

    tag = {2: "", 3: " Z ", 4: " ZM "}[dim]
    n = R.randint(1, 4)
    body = {
        "POINT": lambda: "(%s)" % p(),
        "LINESTRING": line,
        "POLYGON": poly,
        "MULTIPOINT": lambda: "(%s)" % ",".join("(%s)" % p() for _ in range(n)),
        "MULTILINESTRING": lambda: "(%s)" % ",".join(line() for _ in range(n)),
        "MULTIPOLYGON": lambda: "(%s)" % ",".join(poly() for _ in range(n)),
    }[kind]()
    return kind + tag + body


KINDS = ["POINT", "LINESTRING", "POLYGON", "MULTIPOINT", "MULTILINESTRING", "MULTIPOLYGON"]


def values(wkts, srid=0):
    rows = ",".join(
        "(%d, %s)" % (i, "NULL::geometry" if w is None else g(w, srid)) for i, w in enumerate(wkts)
    )
    return "SELECT geom, id FROM (VALUES %s) v(id, geom)" % rows


out = []
for w in CATALOG:
    for args in ("", ", false", ", true"):
        out.append(agg("SELECT %s AS geom" % g(w), args))
    out.append(agg("SELECT %s AS geom, 7 AS id" % g(w, 4326), ", true"))
    out.append(agg(values([w, w]), ", true"))
    out.append(agg(values([w, None])))
    out.append(agg(values([None, w])))
for _ in range(250):
    kind, dim = R.choice(KINDS), R.choice((2, 2, 3, 4))
    n = R.choice((1, 2, 3, 5, 16, 17, 33, 60))
    out.append(agg(values([rnd_wkt(kind, dim) for _ in range(n)], R.choice((0, 4326, 3857))),
                   R.choice(("", ", true"))))
# Índice grande, empates de Hilbert y extensiones degeneradas.
for n in (16, 17, 255, 256, 257, 1000, 4097):
    for expr in ("ST_MakePoint((i * 7919) % 101, (i * 104729) % 97)", "ST_MakePoint(i % 3, i % 2)",
                 "ST_MakePoint(1, 1)", "ST_MakePoint(i, 0)", "ST_MakePoint(0, -i)",
                 "CASE WHEN i % 7 = 3 THEN NULL ELSE ST_MakePoint(i % 13 + 0.1, i % 11 + 0.3) END",
                 "ST_MakeEnvelope(i % 50 + 0.1, i % 40 + 0.7, i % 50 + 1.3, i % 40 + 2.9, 4326)"):
        sub = "SELECT %s AS geom, i AS id FROM generate_series(1, %d) i" % (expr, n)
        out.append("SELECT md5(ST_AsFlatGeobuf(q, true)), length(ST_AsFlatGeobuf(q, true)) FROM (%s) q;" % sub)
for special in ("'infinity'", "'-infinity'", "'NaN'", "1e308"):
    sub = "SELECT ST_MakePoint(x, x) AS geom FROM (VALUES (1::float8), (%s::float8), (2)) v(x)" % special
    out.append(agg(sub, ", true"))
# Propiedades.
PROPS = [
    "true AS a", "false AS a", "1::int2 AS a", "(-32768)::int2 AS a", "2147483647 AS a",
    "9223372036854775807 AS a", "1.5::float4 AS a", "'NaN'::float4 AS a", "-0.1::float8 AS a",
    "'hola'::text AS a", "''::text AS a", "'ñandú 😀'::text AS a", "'x'::varchar AS a",
    "'2024-03-01'::date AS a", "'12:34:56'::time AS a", "'2024-03-01 12:00'::timestamp AS a",
    "'2024-03-01 12:00:00.123456+00'::timestamptz AS a", "'1850-01-01 00:00+05:30'::timestamptz AS a",
    "'0044-03-15 12:00 BC'::timestamptz AS a", "'{\"k\":1}'::jsonb AS a", "'\\x0102'::bytea AS a",
    "1.5::numeric AS a", "'{1}'::int[] AS a", "'1'::json AS a", "NULL::int AS a",
    "1 AS a, NULL::text AS b, 'z'::text AS c", "NULL::int AS a, 2 AS b", "1 AS \"A b\", 2 AS \"ü\"",
]
for p in PROPS:
    out.append(agg("SELECT %s AS geom, %s" % (g("POINT(1 2)"), p)))
    out.append(agg("SELECT %s, %s AS geom" % (p, g("POINT(1 2)"))))
# Propiedades que se arrastran de la fila anterior.
out.append(agg("SELECT %s AS geom, v AS a FROM (VALUES (1), (NULL), (3), (NULL)) t(v)" % g("POINT(1 2)")))
out.append(agg("SELECT %s AS geom, v AS a, w AS b FROM (VALUES (1, 'a'), (NULL, NULL), (NULL, 'c'), (4, NULL)) t(v, w)"
               % g("POINT(1 2)"), ", true"))
# Columna de geometría.
# (Dos columnas geométricas dan un error con el OID del tipo, que cambia de una
# base a otra: no se compara.)
one_geom = "SELECT 1 AS id, %s AS a, 'x'::text AS b" % g("POINT(1 2)")
for args in (", false, 'a'", ", true, 'a'", ", false, NULL", ", NULL, NULL"):
    out.append(agg(one_geom, args))
for args in (", false, 'nada'", ", false, ''"):
    out.append(agg("SELECT 1 AS id, 'x'::text AS b", args))
out.append(agg("SELECT 1 AS a, 2 AS b"))
out.append(agg("SELECT %s AS geom WHERE false" % g("POINT(1 2)")))
out.append(agg("SELECT %s AS geom WHERE false" % g("POINT(1 2)"), ", true"))
out.append(agg("SELECT NULL::geometry AS geom, 1 AS a", ", true"))
out.append(agg("SELECT * FROM (VALUES (%s), (%s)) v(geom)" % (g("POINT(1 2)"), g("LINESTRING(0 0,1 1)"))))
out.append("SELECT encode(ST_AsFlatGeobuf(1), 'hex');")
out.append("SELECT encode(ST_AsFlatGeobuf(q.*), 'hex') FROM (SELECT %s AS geom) q;" % g("POINT(1 2)"))
out.append("SELECT pgis_asflatgeobuf_finalfn(NULL);")
out.append("SELECT pgis_asflatgeobuf_transfn(NULL, ROW(1));")
write("flatgeobuf_out", out)

# --- Entrada ----------------------------------------------------------------
inp = []


def decode(cols, sub, args=""):
    """cols: [(nombre, tipo de destino)]."""
    decl = "".join(", %s %s" % c for c in cols)
    sel = "".join(", " + c[0] for c in cols)
    return ("CREATE TEMP TABLE t (id int, geom geometry%s); SELECT id, ST_AsEWKT(geom)%s FROM "
            "ST_FromFlatGeobuf(NULL::t, (SELECT ST_AsFlatGeobuf(q%s) FROM (%s) q));" % (decl, sel, args, sub))


for w in CATALOG:
    # Una parte vacía dentro de una colección tumba a C (`xy()` nulo): no se
    # decodifica ninguna, aunque algunas no lleguen a caer. Las prueba
    # fgb_corrupt.py solo contra pgrust.
    if "TRIANGLE" in w or "POLYHEDRAL" in w or "CIRCULAR" in w or (" EMPTY" in w and "(" in w):
        continue
    for args in ("", ", true"):
        inp.append(decode([], "SELECT %s AS geom" % g(w), args))
    inp.append(decode([], "SELECT %s AS geom" % g(w, 4326)))
for _ in range(250):
    kind, dim = R.choice(KINDS), R.choice((2, 2, 3, 4))
    n = R.choice((1, 2, 5, 17, 40))
    sub = "SELECT geom FROM (%s) s" % values([rnd_wkt(kind, dim) for _ in range(n)], R.choice((0, 4326)))
    inp.append(decode([], sub, R.choice(("", ", true"))))
TYPES = [
    ("v::bool", ["boolean"], "(true), (false)"),
    ("v::int2", ["smallint", "integer", "bigint", "text", "real"], "(1), (-32768)"),
    ("v::int4", ["integer", "bigint", "smallint"], "(1), (-2147483648)"),
    ("v::int8", ["bigint", "integer"], "(1), (-9223372036854775808)"),
    ("v::float4", ["real", "double precision", "integer"], "(1.5), ('NaN'), (-0.1)"),
    ("v::float8", ["double precision", "real"], "(1.5), ('-Infinity'), (-0.1)"),
    ("v::text", ["text", "varchar", "varchar(2)", "bytea"], "('abc'), (''), ('ñ😀')"),
    ("v::timestamptz", ["timestamptz", "timestamp", "date", "time", "text"],
     "('2024-03-01 12:00:00.5+00'), ('1850-01-01 00:00+05:30'), ('0044-03-15 12:00 BC'), ('12024-01-01')"),
]
for expr, targets, vals in TYPES:
    sub = "SELECT %s AS geom, %s AS a FROM (VALUES %s) t(v)" % (g("POINT(1 2)"), expr, vals)
    for t in targets:
        for args in ("", ", true"):
            inp.append(decode([("a", t)], sub, args))
every = ("SELECT ST_MakePoint(i, -i) AS geom, i %% 2 = 0 AS a, i::int2 AS b, i AS c, i::int8 * 100000000000 AS d, "
         "(i / 3.0)::float4 AS e, i / 7.0::float8 AS f, repeat('x', i %% 5) AS g, "
         "'2024-01-01+00'::timestamptz + i * interval '1 hour 1 second' AS h FROM generate_series(1, %d) i")
cols = list(zip("abcdefgh", ["boolean", "smallint", "integer", "bigint", "real", "double precision", "text",
                             "timestamptz"]))
for n in (1, 3, 20, 100):
    for args in ("", ", true"):
        inp.append(decode(cols, every % n, args))
# NULL en la última columna (no desalinea) y en columnas del mismo tipo.
inp.append(decode([("a", "int"), ("b", "text")],
                  "SELECT %s AS geom, v AS a, w AS b FROM (VALUES (1, 'a'), (2, NULL), (3, 'c')) t(v, w)"
                  % g("POINT(1 2)")))
inp.append(decode([("a", "int"), ("b", "int")],
                  "SELECT %s AS geom, v AS a, w AS b FROM (VALUES (1, 2), (NULL, 3), (NULL, NULL), (4, NULL)) t(v, w)"
                  % g("POINT(1 2)")))
one = "SELECT %s AS geom, 1 AS a, 'x'::text AS b" % g("POINT(1 2)")
for c in ([], [("a", "int")], [("a", "int"), ("b", "text"), ("c", "int")], [("a", "text"), ("b", "text")],
          [("a", "int"), ("b", "int")], [("z", "int"), ("y", "text")]):
    inp.append(decode(c, one))
for data in ("''", "'\\x'", "'\\x0000000000000000'", "'abcdefghij'", "'\\x666762ff66676201'"):
    inp.append("CREATE TEMP TABLE t (id int, geom geometry); SELECT * FROM ST_FromFlatGeobuf(NULL::t, %s);" % data)
inp.append("SELECT * FROM ST_FromFlatGeobuf(1, '\\x00');")
inp.append("SELECT ST_FromFlatGeobuf(NULL::int, '');")


def totable(sub, args="", table="'t'"):
    return ("SELECT ST_FromFlatGeobufToTable('pg_temp', %s, (SELECT ST_AsFlatGeobuf(q%s) FROM (%s) q)); "
            "SELECT c.relname, a.attname, format_type(a.atttypid, a.atttypmod) FROM pg_class c JOIN pg_attribute a "
            "ON a.attrelid = c.oid WHERE c.relnamespace = pg_my_temp_schema() AND c.relkind = 'r' AND a.attnum > 0 "
            "ORDER BY a.attnum;" % (table, args, sub))


inp.append(totable(every % 2))
inp.append(totable("SELECT %s AS geom" % g("POINT(1 2)"), ", true"))
for p in PROPS:
    if "numeric" in p or "int[]" in p or "::json " in p:
        continue
    inp.append(totable("SELECT %s AS geom, %s" % (g("POINT(1 2)"), p)))
for t in ("'Mi Tabla'", "'a\"b'", "'select'", "''", "NULL"):
    inp.append(totable(one, "", t))
inp.append("SELECT ST_FromFlatGeobufToTable('pg_temp', 't', NULL);")
inp.append("SELECT ST_FromFlatGeobufToTable(NULL, 't', '');")
inp.append("SELECT ST_FromFlatGeobufToTable('pg_temp', 't', 'abcdefghij');")
write("flatgeobuf_in", inp)
