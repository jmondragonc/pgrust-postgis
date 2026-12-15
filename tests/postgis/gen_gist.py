#!/usr/bin/env python3
"""Genera tests/postgis/cases/gist_*.sql (una sentencia o lote por línea).

Cada caso es autocontenido: usa tablas TEMP con datos deterministas (sin
random()) para que oráculo y pgrust vean exactamente las mismas filas.
Los lotes (varias sentencias separadas por ';') imprimen cada resultado.
"""
import os

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "cases")


def q(s):
    return "'" + s.replace("'", "''") + "'"


def write(name, lines):
    with open(os.path.join(OUT, name), "w") as f:
        f.write("-- generado por gen_gist.py\n")
        for l in lines:
            assert "\n" not in l
            f.write(l + "\n")


# ---------------------------------------------------------------------------
# Geometrías de prueba para tablas de verdad
# ---------------------------------------------------------------------------
GEOMS = [
    "POINT(0 0)", "POINT(1 1)", "POINT(-1 2)", "POINT(1e10 -1e10)",
    "POINT(0.1 0.1)", "POINT(1.0000001 1)", "POINT EMPTY",
    "LINESTRING(0 0,1 1)", "LINESTRING(0 0,0 5)", "LINESTRING(-3 -3,3 3)",
    "LINESTRING EMPTY",
    "POLYGON((0 0,0 10,10 10,10 0,0 0))", "POLYGON((2 2,2 4,4 4,4 2,2 2))",
    "POLYGON((20 20,20 30,30 30,30 20,20 20))", "POLYGON EMPTY",
    "MULTIPOINT(0 0,5 5)", "POINT Z (1 2 3)", "POINT Z (1 2 -3)",
    "LINESTRING Z (0 0 0,1 1 1)", "POINT M (1 2 3)", "POINT ZM (1 2 3 4)",
    "SRID=4326;POINT(1 1)", "SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))",
    "GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))",
    "POINT(NaN 1)", "POINT(Infinity 1)",
]

OPS = ["&&", "&&&", "~", "@", "~=", "<<", ">>", "&<", "&>", "<<|", "|>>", "&<|", "|&>", "<#>"]
CMP = ["=", "<", "<=", ">", ">="]


def truth_tables():
    lines = []
    for op in OPS:
        for a in GEOMS:
            for b in GEOMS:
                lines.append(
                    "SELECT %s::geometry %s %s::geometry" % (q(a), op, q(b))
                )
    return lines


def cmp_tables():
    lines = []
    for op in CMP:
        for a in GEOMS:
            for b in GEOMS:
                lines.append(
                    "SELECT %s::geometry %s %s::geometry" % (q(a), op, q(b))
                )
    for a in GEOMS:
        for b in GEOMS:
            lines.append("SELECT geometry_cmp(%s::geometry,%s::geometry)" % (q(a), q(b)))
    return lines


def order_by():
    lines = []
    vals = ",".join("(%s)" % q(g) for g in GEOMS)
    lines.append(
        "SELECT ST_AsEWKT(g) FROM (VALUES %s) v(g) ORDER BY g::geometry, 1" % vals
    )
    lines.append(
        "SELECT ST_AsEWKT(g) FROM (VALUES %s) v(g) ORDER BY g::geometry DESC, 1" % vals
    )
    lines.append(
        "SELECT count(DISTINCT g::geometry) FROM (VALUES %s) v(g)" % vals
    )
    lines.append(
        "SELECT ST_AsEWKT(g::geometry), count(*) FROM (VALUES %s,%s) v(g) GROUP BY g::geometry ORDER BY 1"
        % (vals, vals)
    )
    lines.append("SELECT DISTINCT ST_AsEWKT(g::geometry) FROM (VALUES %s,%s) v(g) ORDER BY 1" % (vals, vals))
    lines.append("SELECT ST_AsEWKT(g::geometry), (g::geometry = g::geometry) FROM (VALUES %s) v(g) ORDER BY 1" % vals)
    return lines


# ---------------------------------------------------------------------------
# Datos de tabla deterministas
# ---------------------------------------------------------------------------
def data_sql(n, kind):
    """SELECT que produce (id, g) con n filas deterministas."""
    x = "(mod(i*7919,10007)/10007.0*1000.0 - 500.0)"
    y = "(mod(i*104729,10009)/10009.0*1000.0 - 500.0)"
    w = "(mod(i*31,17)/4.0 + 0.1)"
    h = "(mod(i*37,13)/3.0 + 0.1)"
    z = "(mod(i*13,101) - 50.0)"
    if kind == "points":
        g = "ST_MakePoint(%s,%s)" % (x, y)
    elif kind == "boxes":
        g = "ST_MakeEnvelope(%s,%s,%s+%s,%s+%s,0)" % (x, y, x, w, y, h)
    elif kind == "mixed":
        g = ("CASE mod(i,10) WHEN 0 THEN NULL WHEN 1 THEN ST_GeomFromText('POINT EMPTY') "
             "WHEN 2 THEN ST_MakeEnvelope(%s,%s,%s+%s,%s+%s,0) "
             "WHEN 3 THEN ST_MakePoint(%s,%s,%s) "
             "ELSE ST_MakePoint(%s,%s) END" % (x, y, x, w, y, h, x, y, z, x, y))
    elif kind == "clustered":
        # muchos duplicados y un cúmulo denso: ejercita picksplit y empates
        g = "ST_MakePoint((mod(i,40)*1.0), (mod(i/40,40)*1.0))"
    elif kind == "points3d":
        g = "ST_MakePoint(%s,%s,%s)" % (x, y, z)
    else:
        raise ValueError(kind)
    return "SELECT i AS id, %s AS g FROM generate_series(1,%d) i" % (g, n)


def idx_tests():
    """Mismo resultado con y sin índice; EXPLAIN debe mostrar Index Scan."""
    lines = []
    wins = [
        "ST_MakeEnvelope(-50,-50,50,50,0)",
        "ST_MakeEnvelope(-500,-500,500,500,0)",
        "ST_MakeEnvelope(100,100,100.5,100.5,0)",
        "ST_MakeEnvelope(1000,1000,2000,2000,0)",
        "ST_MakePoint(10,10)",
        "ST_MakeEnvelope(0,0,20,20,0)",
    ]
    ops = ["&&", "~", "@", "~=", "<<", ">>", "&<", "&>", "<<|", "|>>", "&<|", "|&>"]
    for kind, n in (("points", 10000), ("boxes", 10000), ("mixed", 10000), ("clustered", 10000)):
        for idxop in ("gist_geometry_ops_2d", "gist_geometry_ops_nd"):
            for op in ops + ["&&&"] if idxop.endswith("nd") else ops:
                for win in wins[:3] if op not in ("&&", "&&&") else wins:
                    sql = (
                        "CREATE TEMP TABLE t AS %s; "
                        "CREATE INDEX ON t USING gist(g %s); "
                        "ANALYZE t; "
                        "SET enable_seqscan=off; SET enable_bitmapscan=off; "
                        "SELECT count(*), coalesce(md5(string_agg(id::text, ',' ORDER BY id)),'-') FROM t WHERE g %s %s; "
                        "SET enable_seqscan=on; SET enable_indexscan=off; SET enable_bitmapscan=off; "
                        "SELECT count(*), coalesce(md5(string_agg(id::text, ',' ORDER BY id)),'-') FROM t WHERE g %s %s"
                        % (data_sql(n, kind), idxop, op, win, op, win)
                    )
                    lines.append(sql)
    return lines


def knn_tests():
    lines = []
    for kind, n in (("points", 10000), ("boxes", 10000), ("clustered", 5000)):
        for idxop in ("gist_geometry_ops_2d", "gist_geometry_ops_nd"):
            for pt in ("ST_MakePoint(0,0)", "ST_MakePoint(100.5,-200.25)", "ST_MakePoint(5000,5000)"):
                for k in (1, 10, 100):
                    sql = (
                        "CREATE TEMP TABLE t AS %s; "
                        "CREATE INDEX ON t USING gist(g %s); ANALYZE t; "
                        "SET enable_seqscan=off; SET enable_bitmapscan=off; "
                        "SELECT string_agg(id::text, ',' ORDER BY d, id) FROM "
                        "(SELECT id, g <#> %s AS d FROM t ORDER BY g <#> %s, id LIMIT %d) s"
                        % (data_sql(n, kind), idxop, pt, pt, k)
                    )
                    lines.append(sql)
    return lines


def explain_tests():
    lines = []
    for idxop in ("gist_geometry_ops_2d", "gist_geometry_ops_nd"):
        for op in ("&&", "~", "@", "~="):
            lines.append(
                "CREATE TEMP TABLE t AS %s; CREATE INDEX ON t USING gist(g %s); ANALYZE t; "
                "SET enable_seqscan=off; SET enable_bitmapscan=off; "
                "EXPLAIN (COSTS OFF) SELECT id FROM t WHERE g %s ST_MakeEnvelope(0,0,10,10,0)"
                % (data_sql(2000, "points"), idxop, op)
            )
        lines.append(
            "CREATE TEMP TABLE t AS %s; CREATE INDEX ON t USING gist(g %s); ANALYZE t; "
            "SET enable_seqscan=off; SET enable_bitmapscan=off; "
            "EXPLAIN (COSTS OFF) SELECT id FROM t ORDER BY g <#> ST_MakePoint(1,1) LIMIT 5"
            % (data_sql(2000, "points"), idxop)
        )
    return lines


def stats_tests():
    lines = []
    for kind, n in (("points", 10000), ("boxes", 10000), ("mixed", 5000), ("clustered", 3000),
                    ("points3d", 5000), ("points", 500)):
        for target in (100, 10):
            lines.append(
                "CREATE TEMP TABLE t AS %s; ALTER TABLE t ALTER COLUMN g SET STATISTICS %d; ANALYZE t; "
                "SELECT _postgis_stats('t'::regclass,'g'); "
                "SELECT _postgis_stats('t'::regclass,'g','N'); "
                "SELECT s.stakind3, s.stakind4, s.stanullfrac, s.stawidth, s.stadistinct "
                "FROM pg_statistic s WHERE s.starelid='t'::regclass ORDER BY 1,2"
                % (data_sql(n, kind), target)
            )
            for win in ("ST_MakeEnvelope(-50,-50,50,50,0)", "ST_MakeEnvelope(0,0,5,5,0)",
                        "ST_MakeEnvelope(-1000,-1000,1000,1000,0)", "ST_MakeEnvelope(900,900,1000,1000,0)"):
                lines.append(
                    "CREATE TEMP TABLE t AS %s; ALTER TABLE t ALTER COLUMN g SET STATISTICS %d; ANALYZE t; "
                    "SELECT _postgis_selectivity('t'::regclass,'g',%s); "
                    "SELECT _postgis_selectivity('t'::regclass,'g',%s,'N')"
                    % (data_sql(n, kind), target, win, win)
                )
    return lines


def main():
    os.makedirs(OUT, exist_ok=True)
    write("gist_truth.sql", truth_tables())
    write("gist_cmp.sql", cmp_tables())
    write("gist_orderby.sql", order_by())
    write("gist_index.sql", idx_tests())
    write("gist_knn.sql", knn_tests())
    write("gist_explain.sql", explain_tests())
    write("gist_stats.sql", stats_tests())


if __name__ == "__main__":
    main()
