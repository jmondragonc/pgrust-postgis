#!/usr/bin/env python3
"""BRIN y SP-GiST: borrados con VACUUM, inserciones y recuperación tras caída.

Trabaja en el esquema `idx_rec` con tablas permanentes, una por índice.

  brin_spgist_recovery.py load URL    crea, carga, borra, VACUUM e inserta
  brin_spgist_recovery.py query URL   imprime (seq e índice deben coincidir)
  brin_spgist_recovery.py open URL    deja una transacción abierta insertando
                                      (para matar el servidor a la mitad)

El oráculo y pgrust reciben `load` y `query`; después de `kill -9` y rearranque,
`query` debe imprimir lo mismo.
"""
import subprocess
import sys

X = "(mod(i*7919,10007)/10007.0*1000.0 - 500.0)"
Y = "(mod(i*104729,10009)/10009.0*1000.0 - 500.0)"
Z = "(mod(i*13,101) - 50.0)"
LON = "(mod(i*7919,3607)/10.0 - 180.0)"
LAT = "(mod(i*104729,1801)/10.0 - 90.0)"
DUP = "mod(i,7)=0"

G2 = ("CASE WHEN %s THEN ST_MakePoint(1,1) WHEN mod(i,101)=0 THEN 'POINT EMPTY'::geometry "
      "WHEN mod(i,103)=0 THEN NULL ELSE ST_MakePoint(%s,%s) END" % (DUP, X, Y))
G3 = "CASE WHEN %s THEN ST_MakePoint(1,1,1) ELSE ST_MakePoint(%s,%s,%s) END" % (DUP, X, Y, Z)
GG = ("CASE WHEN %s THEN ST_MakePoint(180,0)::geography ELSE ST_MakePoint(%s,%s)::geography END"
      % (DUP, LON, LAT))

Q2 = ["g && ST_MakeEnvelope(0,0,100,100)", "g && ST_MakeEnvelope(-500,-500,500,500)",
      "g @ ST_MakeEnvelope(-50,-50,50,50)", "g ~ ST_MakePoint(1,1)"]
Q3 = ["g &/& ST_MakeEnvelope(-50,-50,50,50)", "g @>> ST_MakePoint(1,1,1)",
      "g <<@ ST_3DMakeBox(ST_MakePoint(-100,-100,-20), ST_MakePoint(100,100,20))::box3d::geometry"]
QN = ["g &&& ST_MakeEnvelope(-50,-50,50,50)", "g ~~ ST_MakePoint(1,1,1)",
      "g @@ ST_3DMakeBox(ST_MakePoint(-100,-100,-20), ST_MakePoint(100,100,20))::box3d::geometry"]
QB = ["g &&& ST_MakeEnvelope(-50,-50,50,50)", "g &&& ST_MakePoint(1,1,1)",
      "g &&& ST_3DMakeBox(ST_MakePoint(-100,-100,-20), ST_MakePoint(100,100,20))::box3d::geometry"]
QG = ["g && ST_MakeEnvelope(-10,-10,10,10,4326)::geography", "g && 'SRID=4326;POINT(180 0)'::geography",
      "ST_DWithin(g, 'SRID=4326;POINT(0 90)'::geography, 500000)"]

# tabla, tipo, expresión, definición del índice, consultas
TABLES = [
    ("s2", "geometry", G2, "USING spgist(g)", Q2),
    ("s3", "geometry", G3, "USING spgist(g spgist_geometry_ops_3d)", Q3),
    ("sn", "geometry", G3, "USING spgist(g spgist_geometry_ops_nd)", QN),
    ("sg", "geography", GG, "USING spgist(g)", QG),
    ("b2", "geometry", G2, "USING brin(g) WITH (pages_per_range=2)", Q2),
    ("b3", "geometry", G3, "USING brin(g brin_geometry_inclusion_ops_3d) WITH (pages_per_range=2)", QB),
    ("b4", "geometry", G3, "USING brin(g brin_geometry_inclusion_ops_4d) WITH (pages_per_range=2)", QB),
    ("bg", "geography", GG, "USING brin(g) WITH (pages_per_range=2)", QG),
]


def run(url, sql):
    p = subprocess.run(["psql", "-X", "-A", "-t", "-q", "-v", "ON_ERROR_STOP=1", url],
                       input=sql.encode(), capture_output=True, timeout=600)
    out, err = p.stdout.decode(), p.stderr.decode()
    if p.returncode:
        sys.exit("psql falló: " + err[-2000:])
    return out


def insert(t, expr, a, b):
    return "INSERT INTO %s SELECT i, %s FROM generate_series(%d,%d) i;" % (t, expr, a, b)


def load(url):
    s = ["DROP SCHEMA IF EXISTS idx_rec CASCADE;", "CREATE SCHEMA idx_rec;",
         "SET search_path = idx_rec, public;"]
    for t, ty, expr, using, _ in TABLES:
        s.append("CREATE TABLE %s(id int, g %s) WITH (autovacuum_enabled=off);" % (t, ty))
        s.append(insert(t, expr, 1, 8000))
        s.append("CREATE INDEX %s_i ON %s %s;" % (t, t, using))
    s.append("CHECKPOINT;")
    for t, ty, expr, using, _ in TABLES:
        s.append(insert(t, expr, 8001, 12000))
        s.append("DELETE FROM %s WHERE mod(id,3)=0;" % t)
        s.append("VACUUM %s;" % t)
        s.append(insert(t, expr, 12001, 16000))
        s.append("DELETE FROM %s WHERE id BETWEEN 2000 AND 5000;" % t)
        s.append("VACUUM %s;" % t)
        s.append(insert(t, expr, 16001, 18000))
        s.append("UPDATE %s SET g = g WHERE mod(id,11)=0;" % t)
        if t.startswith("b"):
            s.append("SELECT brin_summarize_new_values('%s_i') >= 0;" % t)
            s.append(insert(t, expr, 18001, 19000))
        s.append("ANALYZE %s;" % t)
    run(url, "\n".join(s))


def query(url):
    s = ["SET search_path = idx_rec, public;"]
    for t, _, _, _, conds in TABLES:
        for c in conds:
            sel = ("SELECT '%s', count(*), md5(coalesce(string_agg(id::text, ',' ORDER BY id), '')) "
                   "FROM %s WHERE %s;" % (t, t, c))
            s.append("SET enable_seqscan=on; SET enable_indexscan=off; SET enable_bitmapscan=off;")
            s.append(sel)
            s.append("SET enable_seqscan=off; SET enable_indexscan=on; SET enable_bitmapscan=on;")
            s.append(sel)
            s.append("EXPLAIN (COSTS OFF) " + sel)
    out = run(url, "\n".join(s)).splitlines()
    rows = [l for l in out if l.split("|")[0] in [t[0] for t in TABLES]]
    used = sum(1 for l in out if "Index Scan" in l)
    total = len(rows) // 2
    print("\n".join(rows))
    bad = [i for i in range(total) if rows[2 * i] != rows[2 * i + 1]]
    print("consultas %d, con índice %d, seq distinto de índice %d" % (total, used, len(bad)), file=sys.stderr)
    for i in bad:
        print("  %s / %s" % (rows[2 * i], rows[2 * i + 1]), file=sys.stderr)


def open_tx(url):
    s = "SET search_path = idx_rec, public; BEGIN;"
    for t, _, expr, _, _ in TABLES:
        s += insert(t, expr, 19001, 20400)
    s += "SELECT pg_sleep(600);"
    subprocess.run(["psql", "-X", "-q", url], input=s.encode(), capture_output=True)


if __name__ == "__main__":
    {"load": load, "query": query, "open": open_tx}[sys.argv[1]](sys.argv[2])
