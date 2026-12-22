#!/usr/bin/env python3
"""Genera tests/postgis/cases/rel_*.sql (una consulta por línea).

Cubre ST_3DIntersects, ST_3DDWithin, ST_3DDFullyWithin, ST_DFullyWithin,
ST_OrderingEquals y ST_LineCrossingDirection:
  * todos los pares ordenados de un catálogo de geometrías de cada tipo;
  * pares pseudoaleatorios (semilla fija) con coordenadas enteras (muchos
    contactos exactos) y decimales;
  * errores (SRID distinto, tolerancia negativa, tipo no admitido), NULL;
  * uso del índice por la función de soporte: mismo resultado con y sin índice.
"""
import os
import random
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "cases")

CUBE = ("(((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)),"
        "((0 0 0,1 0 0,1 0 1,0 0 1,0 0 0)),((1 1 0,1 1 1,1 0 1,1 0 0,1 1 0)),"
        "((0 1 0,0 1 1,1 1 1,1 1 0,0 1 0)),((0 0 1,1 0 1,1 1 1,0 1 1,0 0 1)))")

GEOMS = [
    "POINT EMPTY", "POINT(0 0)", "POINT(0.5 0.5)", "POINT Z (0 0 0)", "POINT Z (0.5 0.5 0.5)",
    "POINT Z (3 4 12)", "POINT M (1 1 5)", "POINT ZM (1 1 1 9)",
    "MULTIPOINT Z ((0 0 0),(5 5 5))", "MULTIPOINT((0 0),(2 2))",
    "LINESTRING EMPTY", "LINESTRING(0 0,2 2)", "LINESTRING Z (0 0 0,2 2 2)", "LINESTRING Z (0.5 0.5 -1,0.5 0.5 3)",
    "LINESTRING Z (0 2 1,2 0 1)", "LINESTRING Z (1 1 1,1 1 1)", "LINESTRING Z (-3 0 5,3 0 5,3 3 0)",
    "MULTILINESTRING Z ((0 0 5,1 1 5),(9 9 9,8 8 8))",
    "POLYGON EMPTY", "POLYGON((0 0,0 4,4 4,4 0,0 0))", "POLYGON Z ((0 0 0,0 4 0,4 4 0,4 0 0,0 0 0))",
    "POLYGON Z ((0 0 1,0 4 1,4 4 1,4 0 1,0 0 1),(1 1 1,1 2 1,2 2 1,2 1 1,1 1 1))",
    "POLYGON Z ((0 0 0,0 4 4,4 4 4,4 0 0,0 0 0))", "POLYGON Z ((1 1 -2,1 1 2,3 3 2,3 3 -2,1 1 -2))",
    "POLYGON Z ((1 1 1,1 1 1,1 1 1,1 1 1))", "MULTIPOLYGON Z (((0 0 9,0 1 9,1 1 9,0 0 9)),((5 5 0,5 6 0,6 6 0,5 5 0)))",
    "TRIANGLE Z ((0 0 0,0 3 0,3 0 3,0 0 0))", "TRIANGLE((0 0,0 3,3 0,0 0))",
    "TIN Z (((0 0 0,0 0 1,0 1 0,0 0 0)),((0 0 0,0 1 0,1 1 0,0 0 0)))",
    "POLYHEDRALSURFACE Z " + CUBE,
    "GEOMETRYCOLLECTION EMPTY", "GEOMETRYCOLLECTION Z (POINT Z (1 1 1),LINESTRING Z (0 0 7,7 0 0))",
    "GEOMETRYCOLLECTION(POINT EMPTY,POINT(1 1))",
    "CIRCULARSTRING(0 0,1 1,2 0)", "CIRCULARSTRING Z (0 0 0,1 1 1,2 0 2)", "COMPOUNDCURVE((0 0,1 1),(1 1,2 2))",
    "CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0))",
]


def lit(g):
    return "'%s'::geometry" % g


def write(name, lines):
    with open(os.path.join(OUT, name), "w") as f:
        f.write("-- generado por gen_relations3d.py\n")
        for l in lines:
            assert "\n" not in l
            f.write(l + "\n")
    print("%-28s %5d" % (name, len(lines)))


def errors(fns):
    out = []
    for fn, extra in fns:
        for a, b in (("'SRID=4326;POINT(0 0)'::geometry", "'POINT(0 0)'::geometry"),
                     ("'SRID=4326;LINESTRING(0 0,1 1)'::geometry", "'SRID=3857;LINESTRING(0 1,1 0)'::geometry"),
                     ("'SRID=4326;LINESTRING(0 0,1 1)'::geometry", "'SRID=4326;LINESTRING(0 1,1 0)'::geometry"),
                     ("NULL::geometry", "'POINT(0 0)'::geometry"), ("'POINT(0 0)'::geometry", "NULL::geometry")):
            for e in extra:
                out.append("SELECT %s(%s, %s%s)" % (fn, a, b, e))
    return out


def rnd_geom(r, z, integer):
    def c():
        return str(r.randint(0, 6)) if integer else repr(round(r.uniform(-5, 5), r.choice((1, 3, 15))))

    def p():
        return " ".join(c() for _ in range(3 if z else 2))
    tag = " Z " if z else " "
    k = r.randint(0, 4)
    if k == 0:
        return "POINT%s(%s)" % (tag, p())
    if k == 1:
        return "LINESTRING%s(%s)" % (tag, ",".join(p() for _ in range(r.randint(2, 6))))
    if k in (2, 3):
        a, b, d = p(), p(), p()
        return "%s%s((%s,%s,%s,%s))" % ("TRIANGLE" if k == 2 else "POLYGON", tag, a, b, d, a)
    # cuadrilátero plano: base + combinaciones de dos vectores
    n = 3 if z else 2
    o = [r.randint(0, 4) for _ in range(n)]
    u = [r.randint(-3, 3) for _ in range(n)]
    v = [r.randint(-3, 3) for _ in range(n)]
    pts = [o, [x + y for x, y in zip(o, u)], [x + y + w for x, y, w in zip(o, u, v)], [x + w for x, w in zip(o, v)], o]
    return "POLYGON%s((%s))" % (tag, ",".join(" ".join(map(str, q)) for q in pts))


def three_d():
    lines = []
    for a in GEOMS:
        for b in GEOMS:
            lines.append("SELECT ST_3DIntersects(%s, %s)" % (lit(a), lit(b)))
            checks = ["ST_3DDWithin(a,b,0)", "ST_3DDWithin(a,b,1)", "ST_3DDWithin(a,b,13)",
                      "ST_3DDFullyWithin(a,b,1)", "ST_3DDFullyWithin(a,b,5)", "ST_3DDFullyWithin(a,b,13)"]
            # Con curvas muchas llamadas dan error: una por consulta, para que no se tapen entre sí.
            groups = [[c] for c in checks] if "C" in a[:8] + b[:8] else [checks]
            for c in groups:
                lines.append("SELECT %s FROM (SELECT %s AS a, %s AS b) s" % (", ".join(c), lit(a), lit(b)))
    r = random.Random(20261221)
    for i in range(1500):
        integer = i % 3 != 0
        a, b = rnd_geom(r, r.random() < .9, integer), rnd_geom(r, r.random() < .9, integer)
        ds = [r.choice((0, 1, 2, 3, 5, 1.4142135623730951, 1.7320508075688772, round(r.uniform(0, 9), 2))) for _ in range(3)]
        lines.append("SELECT ST_3DIntersects(a,b), %s FROM (SELECT %s AS a, %s AS b) s" % (
            ", ".join("ST_3DDWithin(a,b,%r), ST_3DDFullyWithin(a,b,%r)" % (d, d) for d in ds), lit(a), lit(b)))
    lines += errors((("ST_3DIntersects", ("",)), ("_ST_3DIntersects", ("",)),
                     ("ST_3DDWithin", (", 1", ", -1", ", NULL", ", 'NaN'", ", 'Infinity'")), ("_ST_3DDWithin", (", 1",)),
                     ("ST_3DDFullyWithin", (", 1", ", -1", ", NULL", ", 'NaN'", ", 'Infinity'")), ("_ST_3DDFullyWithin", (", 1",))))
    return lines


def two_d():
    lines = []
    for a in GEOMS:
        for b in GEOMS:
            for d in (0, 1, 6):
                lines.append("SELECT ST_DFullyWithin(%s, %s, %d)" % (lit(a), lit(b), d))
            lines.append("SELECT ST_OrderingEquals(%s, %s)" % (lit(a), lit(b)))
            lines.append("SELECT ST_LineCrossingDirection(%s, %s)" % (lit(a), lit(b)))
    r = random.Random(71)
    for i in range(1200):
        a, b = rnd_geom(r, False, i % 3 != 0), rnd_geom(r, False, i % 3 != 0)
        lines.append("SELECT ST_DFullyWithin(%s, %s, %r)" % (lit(a), lit(b), r.choice((0, 1, 2, 3, 5, round(r.uniform(0, 9), 2)))))

    def line(n, integer):
        return "LINESTRING(%s)" % ",".join(
            "%s %s" % ((r.randint(0, 5), r.randint(0, 5)) if integer else (round(r.uniform(0, 5), 3), round(r.uniform(0, 5), 3)))
            for _ in range(n))
    for i in range(2500):
        a, b = line(r.randint(2, 7), i % 4 != 0), line(r.randint(2, 7), i % 4 != 0)
        lines.append("SELECT ST_LineCrossingDirection(%s, %s)" % (lit(a), lit(b)))
    # igualdad ordenada: inversión, vértice repetido, orden de partes, dimensiones, SRID
    for a, b in (("LINESTRING(0 0,1 1)", "LINESTRING(1 1,0 0)"), ("LINESTRING(0 0,1 1)", "LINESTRING(0 0,1 1,1 1)"),
                 ("LINESTRING(0 0,1 1)", "LINESTRING Z (0 0 0,1 1 0)"), ("POINT Z (1 1 1)", "POINT M (1 1 1)"),
                 ("POINT(0 0)", "POINT(-0 0)"), ("POINT(1 1)", "POINT(1.0000000000000002 1)"), ("POINT(NaN 1)", "POINT(NaN 1)"),
                 ("MULTIPOINT((0 0),(1 1))", "MULTIPOINT((1 1),(0 0))"), ("LINESTRING EMPTY", "LINESTRING Z EMPTY"),
                 ("POLYGON((0 0,0 1,1 1,0 0))", "POLYGON((0 1,1 1,0 0,0 1))"), ("POINT(1 1)", "MULTIPOINT((1 1))")):
        for x, y in ((a, b), (b, a), (a, a)):
            lines.append("SELECT ST_OrderingEquals(%s, %s), _ST_OrderingEquals(%s, %s)" % (lit(x), lit(y), lit(x), lit(y)))
    lines += errors((("ST_DFullyWithin", (", 1", ", -1", ", NULL", ", 'NaN'", ", 'Infinity'")), ("_ST_DFullyWithin", (", 1",)),
                     ("ST_OrderingEquals", ("",)), ("_ST_OrderingEquals", ("",)),
                     ("ST_LineCrossingDirection", ("",)), ("_ST_LineCrossingDirection", ("",))))
    return lines


def index():
    lines = []
    x, y, z = ("(mod(i*%d,%d)/%d.0*100.0)" % (m, p, p) for m, p in ((7919, 10007), (104729, 10009), (31337, 10037)))
    data = {
        "puntos": "ST_MakePoint(%s,%s,%s)" % (x, y, z),
        "lineas": "ST_MakeLine(ST_MakePoint(%s,%s,%s),ST_MakePoint(%s+4,%s+3,%s-5))" % (x, y, z, x, y, z),
    }
    q = "'LINESTRING Z (10 10 10,60 70 50)'::geometry"
    q2 = "'LINESTRING(10 10,60 70)'::geometry"
    preds = ["ST_3DIntersects(g,%s)" % q, "ST_3DDWithin(g,%s,6)" % q, "ST_3DDWithin(%s,g,6)" % q, "ST_3DDFullyWithin(g,%s,60)" % q,
             "ST_3DDFullyWithin(%s,g,60)" % q, "ST_DFullyWithin(g,%s,9)" % q2, "ST_DFullyWithin(%s,g,60)" % q2,
             "ST_OrderingEquals(g,(SELECT g FROM t WHERE id=77))", "ST_LineCrossingDirection(g,%s) <> 0" % q2]
    for kind, expr in sorted(data.items()):
        for opc in ("", " gist_geometry_ops_nd"):
            pre = ("CREATE TEMP TABLE t AS SELECT i AS id, %s AS g FROM generate_series(1,4000) i; "
                   "CREATE INDEX ON t USING gist(g%s); ANALYZE t; " % (expr, opc))
            for p in preds:
                if "Crossing" in p and kind == "puntos":
                    continue
                h = "SELECT count(*), md5(string_agg(id::text, ',' ORDER BY id)) FROM t WHERE " + p
                lines.append(pre + "SET enable_seqscan=off; " + h + "; SET enable_seqscan=on; SET enable_indexscan=off; SET enable_bitmapscan=off; " + h)
                lines.append(pre + "SET enable_seqscan=off; EXPLAIN (COSTS OFF) SELECT id FROM t WHERE " + p)
    return lines


if __name__ == "__main__":
    write("rel_3d.sql", three_d())
    write("rel_2d.sql", two_d())
    write("rel_index.sql", index())
