#!/usr/bin/env python3
"""Genera tests/postgis/cases/index_*.sql (un lote de sentencias por línea).

Cubre las "tareas cruzadas" de índices:
  * KNN de geometry con `<->` (y `<#>`), con y sin índice.
  * geography: `&&`, gist_geography_ops, `<->` y KNN.
  * postgis_index_supportfn: ST_Intersects, ST_DWithin, ST_Contains... usan el
    índice GiST sin escribir `&&` a mano (EXPLAIN y resultados).
  * ST_EstimatedExtent (3 firmas) con y sin índice.

Cada caso es autocontenido (tablas TEMP con datos deterministas).
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from gen_gist import data_sql

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "cases")

NOSEQ = "SET enable_seqscan=off; SET enable_bitmapscan=off; "
NOIDX = "SET enable_seqscan=on; SET enable_indexscan=off; SET enable_bitmapscan=off; "
HASH = "SELECT count(*), coalesce(md5(string_agg(id::text, ',' ORDER BY id)),'-') FROM t WHERE "


def write(name, lines):
    with open(os.path.join(OUT, name), "w") as f:
        f.write("-- generado por gen_index.py\n")
        for l in lines:
            assert "\n" not in l
            f.write(l + "\n")
    print("%-28s %5d" % (name, len(lines)))


def geog_data(n, kind):
    lon = "(mod(i*7919,10007)/10007.0*360.0 - 180.0)"
    lat = "(mod(i*104729,10009)/10009.0*160.0 - 80.0)"
    if kind == "points":
        g = "ST_MakePoint(%s,%s)::geography" % (lon, lat)
    elif kind == "lines":
        g = "ST_MakeLine(ST_MakePoint(%s,%s),ST_MakePoint(%s+2.5,%s+1.5))::geography" % (lon, lat, lon, lat)
    elif kind == "mixed":
        g = ("CASE mod(i,10) WHEN 0 THEN NULL WHEN 1 THEN 'POINT EMPTY'::geography "
             "WHEN 2 THEN ST_MakeEnvelope(%s,%s,%s+3,%s+2,4326)::geography "
             "ELSE ST_MakePoint(%s,%s)::geography END" % (lon, lat, lon, lat, lon, lat))
    else:
        raise ValueError(kind)
    return "SELECT i AS id, %s AS g FROM generate_series(1,%d) i" % (g, n)


# ---------------------------------------------------------------------------
# 1. geometry <-> y <#> (KNN)
# ---------------------------------------------------------------------------
def geom_knn():
    lines = []
    pts = ("ST_MakePoint(0,0)", "ST_MakePoint(100.5,-200.25)", "ST_MakePoint(5000,5000)", "ST_MakePoint(20,20)")
    for kind, n in (("points", 5000), ("boxes", 5000), ("mixed", 5000), ("clustered", 3000)):
        for pt in pts:
            for op in ("<->", "<#>"):
                for k in (1, 7, 100):
                    # con desempate por id: resultado determinista con y sin índice
                    base = "CREATE TEMP TABLE t AS %s; CREATE INDEX ON t USING gist(g); ANALYZE t; " % data_sql(n, kind)
                    q = "SELECT string_agg(id::text, ',' ORDER BY d, id) FROM (SELECT id, g %s %s AS d FROM t WHERE g IS NOT NULL ORDER BY g %s %s, id LIMIT %d) s" % (op, pt, op, pt, k)
                    lines.append(base + NOSEQ + q + "; " + NOIDX + q)
    # sin desempate: el orden de empates debe coincidir con el oráculo
    for kind, n in (("points", 3000), ("clustered", 3000)):
        for pt in pts[:2]:
            for op in ("<->", "<#>"):
                lines.append(
                    "CREATE TEMP TABLE t AS %s; CREATE INDEX ON t USING gist(g); ANALYZE t; " % data_sql(n, kind)
                    + NOSEQ + "SELECT string_agg(id::text, ',') FROM (SELECT id FROM t ORDER BY g %s %s LIMIT 25) s" % (op, pt)
                )
    # distancias con índice nd (<-> no está en la clase nd: el plan no usa índice)
    lines.append("CREATE TEMP TABLE t AS %s; CREATE INDEX ON t USING gist(g gist_geometry_ops_nd); ANALYZE t; " % data_sql(2000, "points")
                 + NOSEQ + "SELECT string_agg(id::text, ',') FROM (SELECT id FROM t ORDER BY g <-> ST_MakePoint(1,1), id LIMIT 10) s")
    # EXPLAIN con costos
    for op in ("<->", "<#>"):
        for kind in ("points", "boxes"):
            lines.append("CREATE TEMP TABLE t AS %s; CREATE INDEX ON t USING gist(g); ANALYZE t; " % data_sql(5000, kind)
                         + NOSEQ + "EXPLAIN SELECT id FROM t ORDER BY g %s ST_MakePoint(10,10) LIMIT 5" % op)
            lines.append("CREATE TEMP TABLE t AS %s; CREATE INDEX ON t USING gist(g); ANALYZE t; " % data_sql(5000, kind)
                         + "EXPLAIN SELECT id FROM t ORDER BY g %s ST_MakePoint(10,10) LIMIT 5" % op)
    # valores sueltos
    for a in ("POINT(0 0)", "POINT EMPTY", "LINESTRING(0 0,5 5)", "POLYGON((0 0,0 4,4 4,4 0,0 0))", "POINT Z (1 2 3)", "SRID=4326;POINT(1 1)"):
        for b in ("POINT(3 4)", "POINT EMPTY", "LINESTRING(10 0,10 10)", "SRID=4326;POINT(2 2)"):
            for op in ("<->", "<#>"):
                lines.append("SELECT '%s'::geometry %s '%s'::geometry" % (a, op, b))
    return lines


# ---------------------------------------------------------------------------
# 2. geography
# ---------------------------------------------------------------------------
def geog_index():
    lines = []
    wins = [
        "ST_MakeEnvelope(-10,-10,10,10,4326)::geography",
        "ST_MakeEnvelope(-180,-90,180,90,4326)::geography",
        "ST_MakePoint(10,10)::geography",
        "ST_MakeEnvelope(100,20,100.5,20.5,4326)::geography",
        "ST_MakeLine(ST_MakePoint(-30,-30),ST_MakePoint(30,30))::geography",
    ]
    for kind, n in (("points", 5000), ("lines", 3000), ("mixed", 3000)):
        for win in wins:
            lines.append(
                "CREATE TEMP TABLE t AS %s; CREATE INDEX ON t USING gist(g); ANALYZE t; " % geog_data(n, kind)
                + NOSEQ + HASH + "g && %s; " % win + NOIDX + HASH + "g && %s" % win)
    # valores sueltos de &&
    gs = ["POINT(0 0)", "POINT(10 10)", "LINESTRING(0 0,10 10)", "POLYGON((0 0,0 10,10 10,10 0,0 0))",
          "POINT EMPTY", "LINESTRING(170 0,-170 0)", "POINT(0 90)"]
    for a in gs:
        for b in gs:
            lines.append("SELECT '%s'::geography && '%s'::geography" % (a, b))
    # KNN
    pts = ("ST_MakePoint(0,0)::geography", "ST_MakePoint(-71.5,10.25)::geography", "ST_MakePoint(179.9,-60)::geography")
    for kind, n in (("points", 4000), ("lines", 2000), ("mixed", 2000)):
        for pt in pts:
            for k in (1, 10, 50):
                base = "CREATE TEMP TABLE t AS %s; CREATE INDEX ON t USING gist(g); ANALYZE t; " % geog_data(n, kind)
                q = ("SELECT string_agg(id::text || ':' || round(d::numeric,3)::text, ',' ORDER BY d, id) FROM "
                     "(SELECT id, g <-> %s AS d FROM t WHERE g IS NOT NULL AND NOT ST_IsEmpty(g::geometry) ORDER BY g <-> %s, id LIMIT %d) s" % (pt, pt, k))
                lines.append(base + NOSEQ + q + "; " + NOIDX + q)
    for pt in pts[:2]:
        lines.append("CREATE TEMP TABLE t AS %s; CREATE INDEX ON t USING gist(g); ANALYZE t; " % geog_data(3000, "points")
                     + NOSEQ + "SELECT string_agg(id::text, ',') FROM (SELECT id FROM t ORDER BY g <-> %s LIMIT 20) s" % pt)
    # EXPLAIN
    lines.append("CREATE TEMP TABLE t AS %s; CREATE INDEX ON t USING gist(g); ANALYZE t; " % geog_data(5000, "points")
                 + NOSEQ + "EXPLAIN SELECT id FROM t ORDER BY g <-> ST_MakePoint(1,1)::geography LIMIT 5")
    lines.append("CREATE TEMP TABLE t AS %s; CREATE INDEX ON t USING gist(g); ANALYZE t; " % geog_data(5000, "points")
                 + NOSEQ + "EXPLAIN SELECT id FROM t WHERE g && ST_MakeEnvelope(0,0,10,10,4326)::geography")
    lines.append("CREATE TEMP TABLE t AS %s; CREATE INDEX ON t USING gist(g); ANALYZE t; " % geog_data(5000, "points")
                 + "EXPLAIN SELECT id FROM t WHERE g && ST_MakeEnvelope(0,0,10,10,4326)::geography")
    # valores sueltos de <->
    for a in gs:
        for b in gs:
            lines.append("SELECT '%s'::geography <-> '%s'::geography" % (a, b))
    lines.append("SELECT 'SRID=4326;POINT(0 0)'::geography <-> 'SRID=4267;POINT(0 0)'::geography")
    return lines


# ---------------------------------------------------------------------------
# 3. postgis_index_supportfn
# ---------------------------------------------------------------------------
SUPPORT_FUNCS = [
    # (llamada con g del índice a la izquierda, llamada con g a la derecha, 3D)
    ("ST_Intersects(g, {w})", "ST_Intersects({w}, g)"),
    ("ST_Contains(g, {w})", "ST_Contains({w}, g)"),
    ("ST_Within(g, {w})", "ST_Within({w}, g)"),
    ("ST_Touches(g, {w})", "ST_Touches({w}, g)"),
    ("ST_ContainsProperly(g, {w})", "ST_ContainsProperly({w}, g)"),
    ("ST_CoveredBy(g, {w})", "ST_CoveredBy({w}, g)"),
    ("ST_Covers(g, {w})", "ST_Covers({w}, g)"),
    ("ST_Overlaps(g, {w})", "ST_Overlaps({w}, g)"),
    ("ST_Crosses(g, {w})", "ST_Crosses({w}, g)"),
    ("ST_Equals(g, {w})", "ST_Equals({w}, g)"),
    ("ST_DWithin(g, {w}, 5)", "ST_DWithin({w}, g, 5)"),
]
# ST_3DIntersects, ST_3DDWithin, ST_3DDFullyWithin, ST_DFullyWithin, ST_OrderingEquals y
# ST_LineCrossingDirection aún no existen en pgrust (ver deviations.md): sin casos.
SUPPORT_3D = []
SUPPORT_LINE = "ST_GeomFromText('LINESTRING(-30 -30,30 30)')"
SUPPORT_WIN = "ST_MakeEnvelope(-50,-50,50,50,0)"


def support():
    lines = []
    # resultados con y sin índice (con desempate hash) e igualdad con la forma sin soporte
    for opcls in ("gist_geometry_ops_2d", "gist_geometry_ops_nd"):
        for kind in ("points", "boxes"):
            for w in (SUPPORT_WIN, SUPPORT_LINE, "ST_MakePoint(10,10)"):
                for fn_l, fn_r in SUPPORT_FUNCS:
                    for tpl in (fn_l, fn_r):
                        cond = tpl.format(w=w)
                        lines.append(
                            "CREATE TEMP TABLE t AS %s; CREATE INDEX ON t USING gist(g %s); ANALYZE t; " % (data_sql(3000, kind), opcls)
                            + NOSEQ + HASH + cond + "; " + NOIDX + HASH + cond)
    # EXPLAIN (sin costos): el plan debe usar el índice en las dos formas
    for opcls in ("gist_geometry_ops_2d", "gist_geometry_ops_nd"):
        for fn_l, fn_r in SUPPORT_FUNCS:
            for tpl in (fn_l, fn_r):
                cond = tpl.format(w=SUPPORT_WIN)
                lines.append(
                    "CREATE TEMP TABLE t AS %s; CREATE INDEX ON t USING gist(g %s); ANALYZE t; " % (data_sql(3000, "boxes"), opcls)
                    + NOSEQ + "EXPLAIN (COSTS OFF) SELECT id FROM t WHERE " + cond)
    for tpl in SUPPORT_3D:
        cond = tpl.format(w="ST_MakePoint(0,0,0)")
        for opcls in ("gist_geometry_ops_2d", "gist_geometry_ops_nd"):
            lines.append(
                "CREATE TEMP TABLE t AS %s; CREATE INDEX ON t USING gist(g %s); ANALYZE t; " % (data_sql(3000, "points3d"), opcls)
                + NOSEQ + "EXPLAIN (COSTS OFF) SELECT id FROM t WHERE " + cond)
            lines.append(
                "CREATE TEMP TABLE t AS %s; CREATE INDEX ON t USING gist(g %s); ANALYZE t; " % (data_sql(3000, "points3d"), opcls)
                + NOSEQ + HASH + cond + "; " + NOIDX + HASH + cond)
    # EXPLAIN con costos y filas estimadas (selectividad vía SupportRequestSelectivity)
    for kind in ("points", "boxes", "mixed", "clustered"):
        for n in (500, 5000):
            for cond in ("ST_Intersects(g, ST_MakeEnvelope(-50,-50,50,50,0))",
                         "ST_Intersects(g, ST_MakeEnvelope(0,0,1,1,0))",
                         "ST_DWithin(g, ST_MakePoint(10,10), 20)",
                         "ST_Contains(ST_MakeEnvelope(-100,-100,100,100,0), g)",
                         "ST_Within(g, ST_MakeEnvelope(-100,-100,100,100,0))"):
                pre = "CREATE TEMP TABLE t AS %s; CREATE INDEX ON t USING gist(g); ANALYZE t; " % data_sql(n, kind)
                lines.append(pre + "EXPLAIN SELECT id FROM t WHERE " + cond)
                lines.append(pre + NOSEQ + "EXPLAIN SELECT id FROM t WHERE " + cond)
    # sin ANALYZE: estimaciones por defecto
    lines.append("CREATE TEMP TABLE t AS %s; CREATE INDEX ON t USING gist(g); EXPLAIN SELECT id FROM t WHERE ST_Intersects(g, ST_MakePoint(1,1))" % data_sql(2000, "points"))
    # sin índice espacial (btree): no hay reescritura
    lines.append("CREATE TEMP TABLE t AS %s; CREATE INDEX ON t(id); ANALYZE t; EXPLAIN (COSTS OFF) SELECT id FROM t WHERE ST_Intersects(g, ST_MakePoint(1,1))" % data_sql(2000, "points"))
    # un argumento volátil / que referencia la tabla del índice: no usa el índice
    lines.append("CREATE TEMP TABLE t AS %s; CREATE INDEX ON t USING gist(g); ANALYZE t; " % data_sql(2000, "boxes")
                 + NOSEQ + "EXPLAIN (COSTS OFF) SELECT id FROM t WHERE ST_Intersects(g, ST_MakePoint(random(),random()))")
    lines.append("CREATE TEMP TABLE t AS %s; CREATE INDEX ON t USING gist(g); ANALYZE t; " % data_sql(2000, "boxes")
                 + NOSEQ + "EXPLAIN (COSTS OFF) SELECT id FROM t WHERE ST_Intersects(g, g)")
    lines.append("CREATE TEMP TABLE t AS %s; CREATE INDEX ON t USING gist(g); ANALYZE t; " % data_sql(2000, "boxes")
                 + NOSEQ + "EXPLAIN (COSTS OFF) SELECT id FROM t WHERE ST_DWithin(g, ST_MakePoint(1,1), id)")
    # joins: el índice se usa en la parte interna de un nested loop
    for fn in ("ST_Intersects(a.g, b.g)", "ST_DWithin(a.g, b.g, 3)", "ST_Contains(a.g, b.g)", "ST_Within(a.g, b.g)", "ST_Intersects(b.g, a.g)"):
        pre = ("CREATE TEMP TABLE a AS %s; CREATE TEMP TABLE b AS %s; CREATE INDEX ON b USING gist(g); ANALYZE a; ANALYZE b; "
               % (data_sql(300, "boxes"), data_sql(3000, "boxes")))
        lines.append(pre + "SET enable_hashjoin=off; SET enable_mergejoin=off; SET enable_seqscan=off; EXPLAIN (COSTS OFF) SELECT count(*) FROM a JOIN b ON " + fn)
        lines.append(pre + "SET enable_hashjoin=off; SET enable_mergejoin=off; SET enable_seqscan=off; SELECT count(*) FROM a JOIN b ON " + fn
                     + "; RESET enable_seqscan; SET enable_indexscan=off; SET enable_bitmapscan=off; SELECT count(*) FROM a JOIN b ON " + fn)
        lines.append(pre + "EXPLAIN SELECT count(*) FROM a JOIN b ON " + fn)
    # geography
    for fn in ("ST_Intersects(g, {w})", "ST_Intersects({w}, g)", "ST_DWithin(g, {w}, 500000)", "ST_DWithin({w}, g, 500000)",
               "ST_Covers(g, {w})", "ST_CoveredBy(g, {w})", "ST_Covers({w}, g)", "ST_CoveredBy({w}, g)",
               "ST_Intersects(g, {w}, true)" if False else "ST_DWithin(g, {w}, 500000, false)"):
        for w in ("ST_MakePoint(10,10)::geography", "ST_MakeEnvelope(-30,-30,30,30,4326)::geography"):
            cond = fn.format(w=w)
            pre = "CREATE TEMP TABLE t AS %s; CREATE INDEX ON t USING gist(g); ANALYZE t; " % geog_data(2000, "points")
            lines.append(pre + NOSEQ + "EXPLAIN (COSTS OFF) SELECT id FROM t WHERE " + cond)
            lines.append(pre + NOSEQ + HASH + cond + "; " + NOIDX + HASH + cond)
    for fn in ("ST_Contains(g::geometry, ST_MakePoint(1,1))", "ST_Intersects(g, ST_MakePoint(1,1)::geography)"):
        lines.append("CREATE TEMP TABLE t AS %s; CREATE INDEX ON t USING gist(g); ANALYZE t; " % geog_data(2000, "points")
                     + NOSEQ + "EXPLAIN (COSTS OFF) SELECT id FROM t WHERE " + fn)
    lines.append("CREATE TEMP TABLE t AS %s; CREATE INDEX ON t USING gist(g); ANALYZE t; " % geog_data(5000, "points")
                 + "EXPLAIN SELECT id FROM t WHERE ST_Intersects(g, ST_MakeEnvelope(-30,-30,30,30,4326)::geography)")
    # catálogo: las funciones con soporte
    missing = "('st_3ddfullywithin','st_3ddwithin','st_3dintersects','st_dfullywithin','st_orderingequals','st_linecrossingdirection')"
    lines.append("SELECT p.proname, pg_get_function_arguments(p.oid) FROM pg_proc p WHERE p.prosupport <> 0 AND p.pronamespace = 'public'::regnamespace AND p.proname NOT IN %s ORDER BY 1, 2" % missing)
    lines.append("SELECT proname, prosupport::regproc FROM pg_proc WHERE prosupport <> 0 AND pronamespace = 'public'::regnamespace AND proname NOT IN %s GROUP BY 1, 2 ORDER BY 1" % missing)
    return lines


# ---------------------------------------------------------------------------
# 4. ST_EstimatedExtent
# ---------------------------------------------------------------------------
def extent():
    lines = []
    for kind, n in (("points", 5000), ("boxes", 5000), ("mixed", 3000), ("clustered", 2000), ("points3d", 2000)):
        base = "CREATE TABLE t AS %s; " % data_sql(n, kind)
        # sin índice, con y sin ANALYZE
        lines.append(base + "SELECT ST_EstimatedExtent('t','g'); SELECT ST_EstimatedExtent('public','t','g'); SELECT ST_EstimatedExtent('public','t','g',true)")
        lines.append(base + "ANALYZE t; SELECT ST_EstimatedExtent('t','g'); SELECT ST_EstimatedExtent('public','t','g'); SELECT ST_EstimatedExtent('public','t','g',true); SELECT ST_EstimatedExtent('public','t','g',false)")
        for opcls in ("gist_geometry_ops_2d", "gist_geometry_ops_nd"):
            lines.append(base + "CREATE INDEX ON t USING gist(g %s); SELECT ST_EstimatedExtent('t','g'); ANALYZE t; SELECT ST_EstimatedExtent('public','t','g'); SELECT ST_EstimatedExtent('public','t','g',true)" % opcls)
        # el índice se actualiza con los datos nuevos; las estadísticas no
        lines.append(base + "ANALYZE t; INSERT INTO t VALUES (-1, ST_MakePoint(5000,5000)); SELECT ST_EstimatedExtent('t','g'); CREATE INDEX ON t USING gist(g); SELECT ST_EstimatedExtent('t','g')")
    # índice vacío / sin filas / solo vacíos y nulos
    lines.append("CREATE TABLE t(id int, g geometry); SELECT ST_EstimatedExtent('t','g'); CREATE INDEX ON t USING gist(g); SELECT ST_EstimatedExtent('t','g')")
    lines.append("CREATE TABLE t(id int, g geometry); INSERT INTO t SELECT i, NULL FROM generate_series(1,100) i; CREATE INDEX ON t USING gist(g); SELECT ST_EstimatedExtent('t','g'); ANALYZE t; SELECT ST_EstimatedExtent('t','g')")
    lines.append("CREATE TABLE t(id int, g geometry); INSERT INTO t SELECT i, 'POINT EMPTY' FROM generate_series(1,100) i; CREATE INDEX ON t USING gist(g); SELECT ST_EstimatedExtent('t','g'); ANALYZE t; SELECT ST_EstimatedExtent('t','g')")
    lines.append("CREATE TABLE t(id int, g geometry(Point,4326)); INSERT INTO t SELECT i, ST_SetSRID(ST_MakePoint(i,i),4326) FROM generate_series(1,100) i; ANALYZE t; SELECT ST_EstimatedExtent('t','g')")
    # esquema con nombre, mayúsculas y comillas
    lines.append("CREATE SCHEMA s; CREATE TABLE s.t AS %s; ANALYZE s.t; SELECT ST_EstimatedExtent('s','t','g'); SELECT ST_EstimatedExtent('s.t','g')" % data_sql(1000, "points"))
    lines.append("CREATE TABLE \"T\" AS %s; ANALYZE \"T\"; SELECT ST_EstimatedExtent('T','g'); SELECT ST_EstimatedExtent('public','T','g')" % data_sql(1000, "points"))
    # herencia y particiones (only_parent)
    lines.append("CREATE TABLE p(id int, g geometry); CREATE TABLE c() INHERITS (p); INSERT INTO p SELECT id, g FROM (%s) s WHERE id <= 100; INSERT INTO c SELECT id, ST_MakePoint(ST_X(g)+1000, ST_Y(g)+1000) FROM (%s) s WHERE id <= 100; ANALYZE p; SELECT ST_EstimatedExtent('public','p','g'); SELECT ST_EstimatedExtent('public','p','g',true); SELECT ST_EstimatedExtent('public','p','g',false)" % (data_sql(200, "points"), data_sql(200, "points")))
    # geography
    for kind, n in (("points", 3000), ("lines", 2000), ("mixed", 2000)):
        base = "CREATE TABLE t AS %s; " % geog_data(n, kind)
        lines.append(base + "SELECT ST_EstimatedExtent('t','g')")
        lines.append(base + "ANALYZE t; SELECT ST_EstimatedExtent('t','g'); SELECT ST_EstimatedExtent('public','t','g'); SELECT ST_EstimatedExtent('public','t','g',true)")
        lines.append(base + "CREATE INDEX ON t USING gist(g); SELECT ST_EstimatedExtent('t','g'); ANALYZE t; SELECT ST_EstimatedExtent('public','t','g')")
    lines.append("CREATE TABLE t AS %s; ANALYZE t; SELECT ST_EstimatedExtent('t','g')" % geog_data(300, "points").replace("mod(i*7919,10007)/10007.0*360.0 - 180.0", "mod(i,5)*1.0"))
    # errores
    lines.append("SELECT ST_EstimatedExtent('nope','g')")
    lines.append("SELECT ST_EstimatedExtent('public','nope','g')")
    lines.append("CREATE TABLE t(id int, g geometry); SELECT ST_EstimatedExtent('t','nope')")
    lines.append("CREATE TABLE t(id int, g geometry); SELECT ST_EstimatedExtent('t','id')")
    lines.append("SELECT ST_EstimatedExtent(NULL,'g')")
    lines.append("SELECT ST_EstimatedExtent('t','g',NULL)")
    # Las tablas son reales (ST_EstimatedExtent las busca por nombre, no en pg_temp):
    # cada caso usa nombres propios y los borra al final; si falla, el lote se revierte.
    out = []
    for n, ln in enumerate(lines):
        if not re.search(r"\bCREATE (TABLE|SCHEMA)\b", ln):
            out.append(ln)
            continue
        tag = "%03d" % n
        ln = re.sub(r"\bt\b", "e" + tag, ln)
        ln = re.sub(r"\bp\b", "p" + tag, ln)
        ln = re.sub(r"\bc\b(?!\.)", "c" + tag, ln)
        ln = ln.replace('"T"', '"T%s"' % tag).replace("'T'", "'T%s'" % tag)
        ln = re.sub(r"\bs\.", "sc" + tag + ".", ln)
        ln = re.sub(r"CREATE SCHEMA s\b", "CREATE SCHEMA sc" + tag, ln)
        ln = ln.replace("('s','", "('sc%s','" % tag)
        ln = re.sub(r"\(SELECT id, g FROM \(%s\)" , "(SELECT id, g FROM (", ln) if False else ln
        names = re.findall(r"CREATE TABLE ((?:sc\d+\.)?\"?[A-Za-z]\w*\"?)", ln)
        drops = "; ".join("DROP TABLE IF EXISTS %s CASCADE" % nm for nm in reversed(names))
        if "CREATE SCHEMA" in ln:
            drops = "DROP SCHEMA sc%s CASCADE" % tag
        out.append(ln + "; " + drops)
    out.append("SELECT pg_typeof(ST_EstimatedExtent('spatial_ref_sys','srid'))")
    return out


def main():
    os.makedirs(OUT, exist_ok=True)
    write("index_knn_geometry.sql", geom_knn())
    write("index_geography.sql", geog_index())
    write("index_support.sql", support())
    write("index_extent.sql", extent())


if __name__ == "__main__":
    main()
