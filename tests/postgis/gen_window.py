#!/usr/bin/env python3
"""Casos de las funciones de ventana (lwgeom_window.c): escribe tests/postgis/cases/window_*.sql.

Semilla fija: la salida es determinista. Nada de NaN ni infinitos: en C hay asserts en k-means.
Dentro de OVER siempre hay ORDER BY i (el orden dentro de la partición decide los ids)."""

import math
import os
import random

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "cases")
R = random.Random(20261223)


def write(name, lines):
    uniq = list(dict.fromkeys(lines))
    with open(os.path.join(OUT, "window_%s.sql" % name), "w") as fh:
        fh.write("-- generado por gen_window.py\n")
        fh.write("\n".join(uniq) + "\n")
    print("%-14s %5d" % (name, len(uniq)))


def num(v):
    s = ("%.4f" % v).rstrip("0").rstrip(".")
    return "0" if s == "-0" else s


def g(wkt, srid=None):
    if wkt is None:
        return "NULL::geometry"
    if srid:
        return "'SRID=%d;%s'::geometry" % (srid, wkt)
    return "'%s'::geometry" % wkt


def values(geoms, srid=None, parts=None):
    rows = []
    for i, w in enumerate(geoms):
        p = "" if parts is None else ",%s" % parts[i]
        rows.append("(%d,%s%s)" % (i, g(w, srid), p))
    cols = "i,g" if parts is None else "i,g,p"
    return "(VALUES %s) v(%s)" % (",".join(rows), cols)


def q(fn, geoms, srid=None, parts=None, out="%s", tail=""):
    over = "OVER (ORDER BY i)" if parts is None else "OVER (PARTITION BY p ORDER BY i)"
    order = "ORDER BY i" if parts is None else "ORDER BY p,i"
    return "SELECT i, %s FROM %s %s%s" % (out % ("%s %s" % (fn, over)), values(geoms, srid, parts), order, tail)


def pt(scale=10, grid=True):
    if grid:
        return "%d %d" % (R.randint(0, scale), R.randint(0, scale))
    return "%s %s" % (num(R.uniform(0, scale)), num(R.uniform(0, scale)))


def point(scale=10, grid=True, dims=""):
    x = pt(scale, grid)
    if dims == "Z":
        return "POINT Z (%s %d)" % (x, R.randint(0, scale))
    if dims == "M":
        return "POINT M (%s %d)" % (x, R.randint(1, 9))
    if dims == "ZM":
        return "POINT ZM (%s %d %d)" % (x, R.randint(0, scale), R.randint(1, 9))
    return "POINT(%s)" % x


def box(x, y, w, h):
    return "POLYGON((%s %s,%s %s,%s %s,%s %s,%s %s))" % tuple(
        num(v) for v in (x, y, x + w, y, x + w, y + h, x, y + h, x, y))


def anygeom(scale=20):
    k = R.randrange(8)
    if k == 0:
        return point(scale)
    if k == 1:
        return point(scale, False)
    if k == 2:
        return "LINESTRING(%s)" % ",".join(pt(scale) for _ in range(R.randint(2, 4)))
    if k == 3:
        x, y = R.randint(0, scale), R.randint(0, scale)
        return box(x, y, R.randint(1, 4), R.randint(1, 4))
    if k == 4:
        return "MULTIPOINT(%s,%s)" % (pt(scale), pt(scale))
    if k == 5:
        return "GEOMETRYCOLLECTION(%s,LINESTRING(%s,%s))" % (point(scale), pt(scale), pt(scale))
    if k == 6:
        x, y = R.randint(0, scale), R.randint(0, scale)
        return "MULTIPOLYGON((%s),(%s))" % (box(x, y, 2, 2)[9:-2], box(x + 5, y, 1, 1)[9:-2])
    return point(scale, True, "Z")


EMPTIES = ["POINT EMPTY", "LINESTRING EMPTY", "POLYGON EMPTY", "GEOMETRYCOLLECTION EMPTY", "MULTIPOINT EMPTY"]


def sample(n, maker, nulls=0.08, empties=0.07):
    out = []
    for _ in range(n):
        u = R.random()
        if u < nulls:
            out.append(None)
        elif u < nulls + empties:
            out.append(R.choice(EMPTIES))
        else:
            out.append(maker())
    return out


def parts_of(n, k=3):
    return [R.choice([str(j) for j in range(k)] + (["NULL::int"] if R.random() < 0.3 else [])) for _ in range(n)]


def makers():
    return [lambda: point(10), lambda: point(10, False), anygeom, lambda: anygeom(8),
            lambda: point(6, True, "Z"), lambda: point(6, True, "M"), lambda: point(6, True, "ZM")]


# ---------------------------------------------------------------- clustering
def dbscan():
    out = []
    for c in range(260):
        n = R.choice([1, 2, 3, 5, 8, 12, 20, 40])
        geoms = sample(n, R.choice(makers()))
        eps = R.choice(["0", "0.5", "1", "1.5", "2", "3", "5", "100"])
        mp = R.choice([0, 1, 2, 2, 3, 3, 4, 5, 100])
        parts = parts_of(n) if c % 4 == 0 else None
        out.append(q("ST_ClusterDBSCAN(g,%s,%d)" % (eps, mp), geoms, srid=R.choice([None, None, 4326]), parts=parts))
    base = ["POINT(0 0)", "POINT(1 0)", "POINT(2 0)", "POINT(10 0)", None, "POINT EMPTY", "POINT(11 0)"]
    for eps in ["NULL", "-1", "-0.000001", "0", "1e300", "NULL::float8"]:
        out.append(q("ST_ClusterDBSCAN(g,%s,2)" % eps, base))
    for mp in ["NULL", "-1", "-2147483648", "0", "2147483647", "NULL::int"]:
        out.append(q("ST_ClusterDBSCAN(g,1,%s)" % mp, base))
    for geoms in ([None], [None, None, None], EMPTIES, ["POINT(1 1)"], ["POINT EMPTY"], [None, "POINT(1 1)"]):
        for mp in (1, 2):
            out.append(q("ST_ClusterDBSCAN(g,1,%d)" % mp, geoms))
    out.append("SELECT ST_ClusterDBSCAN(g,1,1) OVER () FROM (SELECT 'POINT(0 0)'::geometry g WHERE false) v")
    out.append("SELECT ST_ClusterDBSCAN(g,-1,1) OVER () FROM (SELECT 'POINT(0 0)'::geometry g WHERE false) v")
    out.append("SELECT ST_ClusterDBSCAN(g,1,1) OVER () FROM (VALUES ('POINT(0 0)'::geometry),('SRID=4326;POINT(0 1)')) v(g)")
    out.append(q("ST_ClusterDBSCAN(g,1,1)", ["CIRCULARSTRING(0 0,1 1,2 0)", "POINT(0 0)"]))
    return out


def within():
    out = []
    for c in range(160):
        n = R.choice([1, 2, 3, 6, 10, 25])
        geoms = sample(n, R.choice(makers()))
        d = R.choice(["0", "0.5", "1", "2", "4", "100"])
        parts = parts_of(n) if c % 3 == 0 else None
        out.append(q("ST_ClusterWithinWin(g,%s)" % d, geoms, srid=R.choice([None, 4326]), parts=parts))
    base = ["POINT(0 0)", None, "POINT EMPTY", "POINT(3 0)"]
    for d in ["NULL", "-1", "0", "NULL::float8", "-1e-300"]:
        out.append(q("ST_ClusterWithinWin(g,%s)" % d, base))
    for geoms in ([None], [None, None], EMPTIES, ["POINT(1 1)"]):
        out.append(q("ST_ClusterWithinWin(g,1)", geoms))
    return out


def intersecting():
    out = []
    for c in range(200):
        n = R.choice([1, 2, 3, 6, 10, 25, 40])
        geoms = sample(n, R.choice([anygeom, lambda: anygeom(10), lambda: point(3),
                                    lambda: "LINESTRING(%s,%s)" % (pt(10), pt(10))]))
        parts = parts_of(n) if c % 3 == 0 else None
        out.append(q("ST_ClusterIntersectingWin(g)", geoms, srid=R.choice([None, 4326]), parts=parts))
    for geoms in ([None], [None, None], EMPTIES, ["POINT(1 1)"], ["POINT(1 1)", "POINT(1 1)"],
                  ["POLYGON((0 0,10 10,10 0,0 10,0 0))", "POINT(5 5)"], ["LINESTRING(0 0,0 0)", "POINT(0 0)"]):
        out.append(q("ST_ClusterIntersectingWin(g)", geoms))
    out.append("SELECT ST_ClusterIntersectingWin(g) OVER () FROM (VALUES ('POINT(0 0)'::geometry),('SRID=4326;POINT(0 0)')) v(g)")
    return out


# ---------------------------------------------------------------- k-means
def kmeans():
    out = []
    for c in range(420):
        n = R.choice([1, 2, 3, 5, 8, 12, 20, 50])
        kind = R.randrange(9)
        maker = [lambda: point(10), lambda: point(100, False), lambda: point(10, True, "Z"),
                 lambda: point(10, True, "M"), lambda: point(10, True, "ZM"), lambda: anygeom(20),
                 lambda: point(2), lambda: "LINESTRING Z (%s 1,%s %d)" % (pt(10), pt(10), R.randint(0, 9)),
                 lambda: "POLYGON Z ((0 0 %d,%d 0 1,%d %d 2,0 0 %d))" % (
                     (R.randint(0, 9),) + (R.randint(1, 9),) * 3 + (R.randint(0, 9),))][kind]
        geoms = sample(n, maker, nulls=R.choice([0, 0.1]), empties=R.choice([0, 0.1]))
        k = R.choice([1, 1, 2, 2, 3, 4, 5, n, max(1, n - 1)])
        k = min(k, n)
        radius = R.choice([None, None, "0", "1", "2.5", "5", "20", "-3", "NULL"])
        args = "g,%d" % k if radius is None else "g,%d,%s" % (k, radius)
        parts = None
        if c % 5 == 0:
            parts = parts_of(n, 2)
            args = "g,1" if radius is None else "g,1,%s" % radius
        out.append(q("ST_ClusterKMeans(%s)" % args, geoms, srid=R.choice([None, None, 4326]), parts=parts))
    base = ["POINT(0 0)", "POINT(1 0)", "POINT(10 0)", "POINT(11 0)", None, "POINT EMPTY"]
    for k in ["NULL", "0", "-1", "1", "4", "5", "6", "7", "2147483647", "-2147483648", "NULL::int"]:
        out.append(q("ST_ClusterKMeans(g,%s)" % k, base))
    for r in ["NULL", "0", "0.25", "1", "4.9", "5", "1e300", "-1"]:
        for k in (1, 2):
            out.append(q("ST_ClusterKMeans(g,%d,%s)" % (k, r), base))
    out.append(q("ST_ClusterKMeans(geom => g, k => 2)", base))
    out.append(q("ST_ClusterKMeans(g, k => 1, max_radius => 1)", base))
    for geoms in ([None], [None, None, None], EMPTIES, ["POINT(1 1)"] * 6, ["POINT EMPTY", "POINT(1 1)"]):
        for k in (1, 2, 3):
            out.append(q("ST_ClusterKMeans(g,%d)" % k, geoms))
        out.append(q("ST_ClusterKMeans(g,1,0.5)", geoms))
    for m in ["0", "-1"]:
        out.append(q("ST_ClusterKMeans(g,1)", ["POINT M (1 1 1)", "POINT M (2 2 %s)" % m]))
    big = [point(1000, False) for _ in range(300)]
    for k, r in ((7, "NULL"), (2, "50"), (20, "NULL"), (3, "200")):
        out.append(q("ST_ClusterKMeans(g,%d,%s)" % (k, r), big))
    return out


# ---------------------------------------------------------------- coberturas
def grid(nx, ny, jitter=0.0, gap=0.0, z=False):
    """Celdas con bordes compartidos; `jitter` mueve vértices por celda (solapes y huecos), `gap` encoge."""
    xs = {(i, j): (i * 10 + (R.uniform(-2, 2) if 0 < i < nx else 0), j * 10 + (R.uniform(-2, 2) if 0 < j < ny else 0))
          for i in range(nx + 1) for j in range(ny + 1)}
    mids = {}

    def mid(a, b):
        key = tuple(sorted([a, b]))
        if key not in mids:
            (x1, y1), (x2, y2) = xs[key[0]], xs[key[1]]
            mids[key] = [((x1 + x2) / 2 + R.uniform(-1, 1), (y1 + y2) / 2 + R.uniform(-1, 1))]
        return mids[key]

    cells = []
    for i in range(nx):
        for j in range(ny):
            corners = [(i, j), (i + 1, j), (i + 1, j + 1), (i, j + 1)]
            ring = []
            for a, b in zip(corners, corners[1:] + corners[:1]):
                ring.append(xs[a])
                ring.extend(mid(a, b))
            cx = sum(p[0] for p in ring) / len(ring)
            cy = sum(p[1] for p in ring) / len(ring)
            moved = []
            for x, y in ring:
                x += (cx - x) * gap + (R.uniform(-jitter, jitter) if jitter else 0)
                y += (cy - y) * gap + (R.uniform(-jitter, jitter) if jitter else 0)
                moved.append((x, y))
            moved.append(moved[0])
            if z:
                cells.append("POLYGON Z ((%s))" % ",".join("%s %s %d" % (num(x), num(y), int(abs(x + y)) % 7) for x, y in moved))
            else:
                cells.append("POLYGON((%s))" % ",".join("%s %s" % (num(x), num(y)) for x, y in moved))
    return cells


def coverage_sample(c):
    nx, ny = R.choice([(1, 2), (2, 2), (3, 2), (3, 3)])
    jitter = R.choice([0, 0, 0.05, 0.4])
    gap = R.choice([0, 0, 0.02, 0.1])
    geoms = grid(nx, ny, jitter, gap, z=c % 11 == 10)
    if R.random() < 0.3:
        geoms.insert(R.randrange(len(geoms) + 1), None)
    if R.random() < 0.3:
        geoms.insert(R.randrange(len(geoms) + 1), R.choice(["POLYGON EMPTY", "POINT(1 1)", "LINESTRING(0 0,5 5)",
                                                            "MULTIPOLYGON EMPTY", "GEOMETRYCOLLECTION EMPTY"]))
    if R.random() < 0.15:
        geoms.append("MULTIPOLYGON(((100 0,110 0,110 10,100 10,100 0)),((120 0,130 0,130 10,120 0)))")
    if R.random() < 0.15:
        geoms.append(box(R.randint(0, 15), R.randint(0, 15), 8, 8))
    return geoms


HEX = "ST_AsEWKT(%s)"
ODD = (["POINT(1 1)"], [None], [None, None], ["POLYGON EMPTY"], ["POLYGON EMPTY", box(0, 0, 1, 1), None],
       [box(0, 0, 10, 10)], [box(0, 0, 10, 10), box(0, 0, 10, 10)], [box(0, 0, 10, 10), box(2, 2, 3, 3)],
       ["POLYGON((0 0,10 10,10 0,0 10,0 0))", box(20, 0, 5, 5)],
       ["POLYGON((0 0,10 0,10 10,0 10,0 0),(2 2,4 2,4 4,2 4,2 2))", box(2, 2, 2, 2)])


def coverage(fn, argsets, n):
    out = []
    for c in range(n):
        geoms = coverage_sample(c)
        parts = None
        if c % 6 == 0:
            other = coverage_sample(c)
            parts = ["0"] * len(geoms) + ["1"] * len(other)
            geoms = geoms + other
        args = R.choice(argsets)
        out.append(q("%s(g%s)" % (fn, args), geoms, srid=R.choice([None, None, 32718]), parts=parts, out=HEX))
    for geoms in ODD:
        for args in argsets[:4]:
            out.append(q("%s(g%s)" % (fn, args), geoms, out=HEX))
    return out


def simplify():
    return coverage("ST_CoverageSimplify", [",1", ",0", ",3", ",10", ",3,false", ",3,true", ",NULL", ",2,NULL::boolean", ",100", ",-1"], 130)


def invalid():
    return coverage("ST_CoverageInvalidEdges", ["", ",0", ",0.5", ",2", ",NULL", ",100", ",-1"], 130)


def clean():
    args = ["", ",0", ",1", ",5,0.1", ",0,0", ",0,1", ",NULL,NULL,NULL", ",2,-1,'MERGE_MAX_AREA'",
            ",2,-1,'merge_min_area'", ",0,-1,'Merge_Min_Index'", ",0,-1,'MERGE_LONGEST_BORDER'", ",100,0.5"]
    out = coverage("ST_CoverageClean", args, 150)
    for bad in [",0,-1,'x'", ",0,-1,''", ",0,-1,'MERGE_MAX_AREA '"]:
        out.append(q("ST_CoverageClean(g%s)" % bad, grid(2, 2), out=HEX))
        out.append(q("ST_CoverageClean(g%s)" % bad, [None], out=HEX))
    return out


# ---------------------------------------------------------------- forma de la consulta
def shapes():
    pts = ",".join("(%d,%d,'POINT(%d %d)'::geometry)" % (i, i % 3, i % 7, i % 5) for i in range(30))
    base = "(VALUES %s) v(i,p,g)" % pts
    table = ("CREATE TEMP TABLE w(i int, p int, g geometry); INSERT INTO w SELECT i, i%%4, "
             "ST_MakePoint(i%%11, i%%7) FROM generate_series(1,%d) i; ")
    # geometrías grandes: se guardan comprimidas o fuera de línea (TOAST)
    big = ("CREATE TEMP TABLE w(i int, p int, g geometry); INSERT INTO w SELECT i, i%%2, "
           "ST_GeomFromText('LINESTRING(' || (SELECT string_agg(i || ' ' || s || '.' || (s*7919%%1009), ',' ORDER BY s) "
           "FROM generate_series(0,2000) s) || ')') FROM generate_series(1,%d) i; ")
    out = [
        "SELECT i, ST_ClusterDBSCAN(g,1,2) OVER a, ST_ClusterKMeans(g,2) OVER a, ST_ClusterWithinWin(g,1) OVER b, "
        "ST_ClusterIntersectingWin(g) OVER (), row_number() OVER a, count(*) OVER b FROM %s "
        "WINDOW a AS (PARTITION BY p ORDER BY i), b AS (ORDER BY i) ORDER BY i" % base,
        "SELECT i, ST_ClusterKMeans(g,3) OVER w, ST_ClusterKMeans(g,2) OVER w, lag(i) OVER w FROM %s "
        "WINDOW w AS (PARTITION BY p ORDER BY i DESC) ORDER BY i" % base,
        "SELECT i, ST_ClusterDBSCAN(g,i*0+1,2) OVER (PARTITION BY p ORDER BY i) FROM %s ORDER BY i" % base,
        "SELECT i, ST_ClusterDBSCAN(g,CASE WHEN i>0 THEN 1.0 END,(2+p*0)) OVER (PARTITION BY p ORDER BY i) FROM %s ORDER BY i" % base,
        "SELECT i, ST_ClusterWithinWin(CASE WHEN i>p THEN g END,1) OVER (ORDER BY i) FROM %s ORDER BY i" % base,
        "SELECT i, ST_AsEWKT(ST_CoverageSimplify(ST_Expand(g,0.5),1) OVER (PARTITION BY i ORDER BY i)) FROM %s ORDER BY i" % base,
        "SELECT i, ST_ClusterIntersectingWin(g) OVER (ORDER BY i) FROM %s ORDER BY i LIMIT 4" % base,
        "SELECT i, c FROM (SELECT i, ST_ClusterDBSCAN(g,1,2) OVER (ORDER BY i) c FROM %s) s WHERE c IS NOT NULL ORDER BY i" % base,
        "SELECT c, count(*) FROM (SELECT ST_ClusterKMeans(g,4) OVER () c FROM %s) s GROUP BY c ORDER BY c" % base,
        "SELECT i, (SELECT max(c) FROM (SELECT ST_ClusterWithinWin(g,i) OVER () c FROM %s) s) FROM generate_series(0,3) i ORDER BY i" % base,
        table % 2000 + "SELECT p, c, count(*) FROM (SELECT p, ST_ClusterDBSCAN(g,1,3) OVER (PARTITION BY p ORDER BY i) c FROM w) s GROUP BY 1,2 ORDER BY 1,2",
        table % 2000 + "SELECT p, c, count(*), sum(i) FROM (SELECT p, i, ST_ClusterKMeans(g,5) OVER (PARTITION BY p ORDER BY i) c FROM w) s GROUP BY 1,2 ORDER BY 1,2",
        big % 40 + "SELECT i, ST_ClusterWithinWin(g,1) OVER (PARTITION BY p ORDER BY i), ST_ClusterIntersectingWin(g) OVER (ORDER BY i) FROM w ORDER BY i",
        big % 6 + "SELECT i, ST_ClusterDBSCAN(g,1,2) OVER (ORDER BY i), ST_ClusterKMeans(g,3) OVER (ORDER BY i) FROM w ORDER BY i",
        big % 40 + "SELECT i, ST_NPoints(ST_CoverageSimplify(ST_Envelope(g),1) OVER (ORDER BY i)) FROM w ORDER BY i",
        "CREATE TEMP TABLE w(i int, g geometry); SELECT ST_ClusterKMeans(g,3) OVER () FROM w",
        "PREPARE s(int) AS SELECT i, ST_ClusterKMeans(g,$1) OVER (ORDER BY i) FROM %s ORDER BY i; EXECUTE s(2); EXECUTE s(3); EXECUTE s(2)" % base,
        "SELECT ST_ClusterKMeans(g,2) FROM (VALUES ('POINT(0 0)'::geometry)) v(g)",
        "SELECT ST_CoverageSimplify(g,1) FROM (VALUES ('POINT(0 0)'::geometry)) v(g)",
        # cursor, función SQL y bucle plpgsql (la ventana se reabre)
        "CREATE TEMP TABLE w(i int, p int, g geometry); INSERT INTO w SELECT i, i%3, ST_MakePoint(i%7,i%5) FROM generate_series(1,50) i; "
        "BEGIN; DECLARE c CURSOR FOR SELECT i, ST_ClusterDBSCAN(g,1,2) OVER (PARTITION BY p ORDER BY i) FROM w ORDER BY p,i; FETCH 3 FROM c; FETCH 20 FROM c; FETCH ALL FROM c; COMMIT",
        "CREATE TEMP TABLE w(i int, g geometry); INSERT INTO w SELECT i, ST_MakePoint(i%7,i%5) FROM generate_series(1,50) i; "
        "CREATE FUNCTION pg_temp.f(int) RETURNS bigint LANGUAGE sql AS 'SELECT sum(c) FROM (SELECT ST_ClusterKMeans(g,$1) OVER (ORDER BY i) c FROM w) s'; "
        "SELECT pg_temp.f(k), k FROM generate_series(1,6) k ORDER BY k",
        "CREATE TEMP TABLE w(i int, g geometry); INSERT INTO w SELECT i, ST_MakePoint(i%7,i%5) FROM generate_series(1,50) i; "
        "CREATE TEMP TABLE o(k int, c bigint); DO $$ BEGIN FOR k IN 1..20 LOOP INSERT INTO o SELECT k, count(DISTINCT c) FROM "
        "(SELECT ST_ClusterWithinWin(g,k%3) OVER (PARTITION BY i%2 ORDER BY i) c FROM w) s; END LOOP; END $$; SELECT * FROM o ORDER BY k",
        # argumentos volátiles, subconsultas y LIMIT sobre una tabla
        "CREATE TEMP TABLE w(i int, g geometry); INSERT INTO w SELECT i, ST_MakePoint(i%70,i%50) FROM generate_series(1,5000) i; "
        "SELECT i, ST_ClusterDBSCAN(g,(random()*0+1)::float8,2) OVER (ORDER BY i) FROM w ORDER BY i LIMIT 5",
        "CREATE TEMP TABLE w(i int, g geometry); INSERT INTO w SELECT i, ST_MakePoint(i%70,i%50) FROM generate_series(1,5000) i; "
        "SELECT ST_ClusterDBSCAN(g,(SELECT 1),(SELECT 2)) OVER (ORDER BY i) FROM w LIMIT 5",
        "CREATE TEMP TABLE w(i int, p int, g geometry); INSERT INTO w SELECT i, i%97, ST_MakePoint(i%211,i%199) FROM generate_series(1,100000) i; "
        "SELECT p%5, c, count(*), sum(i) FROM (SELECT i, p, ST_ClusterDBSCAN(g,3,2) OVER (PARTITION BY p ORDER BY i) c FROM w) s GROUP BY 1,2 ORDER BY 3 DESC,1,2 LIMIT 20",
        "CREATE TEMP TABLE w(i int, g geometry); INSERT INTO w SELECT i, ST_MakePoint(i%7,i%5) FROM generate_series(1,50) i; "
        "SELECT a.i, ST_ClusterIntersectingWin(a.g) OVER (ORDER BY a.i), sum(a.i) OVER (ORDER BY a.i) FROM w a JOIN w b USING (i) ORDER BY a.i",
        "CREATE ROLE ventana_sin_permiso; REVOKE EXECUTE ON FUNCTION st_clusterwithinwin(geometry,float8) FROM public; "
        "SET ROLE ventana_sin_permiso; SELECT ST_ClusterWithinWin(g,1) OVER () FROM (SELECT NULL::geometry g) v; RESET ROLE; "
        "GRANT EXECUTE ON FUNCTION st_clusterwithinwin(geometry,float8) TO public; DROP ROLE ventana_sin_permiso",
    ]
    return out


if __name__ == "__main__":
    write("dbscan", dbscan())
    write("within", within())
    write("intersecting", intersecting())
    write("kmeans", kmeans())
    write("simplify", simplify())
    write("invalid", invalid())
    write("clean", clean())
    write("shapes", shapes())
