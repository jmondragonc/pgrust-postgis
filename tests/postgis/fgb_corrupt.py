#!/usr/bin/env python3
"""FlatGeobuf corrupto contra pgrust (NUNCA contra el oráculo: C se cae).

Toma salidas válidas de ST_AsFlatGeobuf, las trunca y altera (semilla fija) y
comprueba que ST_FromFlatGeobuf devuelva filas o un error, sin perder la
conexión. Uso: fgb_corrupt.py URL_DE_PGRUST
"""
import random
import struct
import subprocess
import sys

R = random.Random(20261226)
URL = sys.argv[1]


def psql(script):
    return subprocess.run(["psql", "-X", "-A", "-t", "-q", URL], input=script.encode(),
                          capture_output=True, timeout=900)


SEEDS = [
    "SELECT 'SRID=4326;POINT Z (1 2 3)'::geometry AS geom, 1 AS a, 'x'::text AS b",
    "SELECT 'MULTIPOLYGON(((0 0,1 0,1 1,0 0)),((5 5,9 5,9 9,5 5),(6 6,7 6,7 7,6 6)))'::geometry AS geom, "
    "2.5::float8 AS a, 'y'::text AS b",
    "SELECT 'GEOMETRYCOLLECTION(POINT(1 2),MULTILINESTRING((0 0,1 1),(2 2,3 3)))'::geometry AS geom, 1 AS a, "
    "'z'::text AS b",
    "SELECT ST_MakePoint(i, i) AS geom, i AS a, 'n' || i AS b FROM generate_series(1, 40) i",
]
TARGET = "CREATE TEMP TABLE t (id int, geom geometry, a %s, b text);"
TYPES = ["int", "double precision", "int", "int"]

total = 0
for seed, typ in zip(SEEDS, TYPES):
    for index in ("false", "true"):
        r = psql("SELECT encode(ST_AsFlatGeobuf(q, %s), 'hex') FROM (%s) q;" % (index, seed))
        good = bytes.fromhex(r.stdout.decode().strip())
        inputs = [good[:n] for n in range(0, len(good), max(1, len(good) // 300))]
        for _ in range(1200):
            b = bytearray(good)
            kind = R.randrange(4)
            if kind == 0:
                for _ in range(R.randint(1, 4)):
                    b[R.randrange(len(b))] = R.randrange(256)
            elif kind == 1:
                p = R.randrange(len(b) - 4)
                b[p:p + 4] = struct.pack("<I", R.choice((0, 1, 2, 0x7FFFFFFF, 0x80000000, 0xFFFFFFFF, len(b),
                                                        R.randrange(1 << 32), R.randrange(200))))
            elif kind == 2:
                p = R.randrange(len(b) - 2)
                b[p:p + 2] = struct.pack("<H", R.choice((0, 1, 2, 0xFFFF, R.randrange(64))))
            else:
                b = b[:R.randrange(len(b))] + bytes(R.randrange(256) for _ in range(R.randrange(40)))
            inputs.append(bytes(b))
        script = [TARGET % typ]
        for data in inputs:
            lit = "'\\x%s'::bytea" % data.hex()
            script.append("SELECT count(*), sum(length(t::text)) FROM ST_FromFlatGeobuf(NULL::t, %s) t;" % lit)
            script.append("BEGIN; SELECT ST_FromFlatGeobufToTable('pg_temp', 'u', %s); ROLLBACK;" % lit)
        script.append("SELECT 'vivo';")
        r = psql("\n".join(script))
        err = r.stderr.decode("utf-8", "replace")
        out = r.stdout.decode("utf-8", "replace")
        total += len(inputs)
        if not out.rstrip().endswith("vivo") or "server closed" in err or "PANIC" in err or "panicked" in err:
            print("FALLO con la semilla %r índice %s:\n%s" % (seed, index, err[-2000:]))
            sys.exit(1)
        print("semilla %d entradas, %d errores controlados" % (len(inputs), err.count("ERROR:")))
# Entradas legítimas que tumban a C: partes vacías y archivos sin filas.
CRASH_C = [
    "SELECT 'GEOMETRYCOLLECTION(POINT EMPTY,POINT(3 3))'::geometry AS geom",
    "SELECT 'GEOMETRYCOLLECTION(POLYGON EMPTY)'::geometry AS geom",
    "SELECT 'MULTIPOLYGON(((0 0,1 0,1 1,0 0)),EMPTY)'::geometry AS geom",
    "SELECT 'MULTILINESTRING((0 0,1 1),EMPTY)'::geometry AS geom",
    "SELECT NULL::geometry AS geom WHERE false",
]
for seed in CRASH_C:
    for index in ("false", "true"):
        r = psql("CREATE TEMP TABLE t (id int, geom geometry); SELECT id, ST_AsEWKT(geom) FROM ST_FromFlatGeobuf("
                 "NULL::t, (SELECT ST_AsFlatGeobuf(q, %s) FROM (%s) q));" % (index, seed))
        print(seed, index, repr(r.stdout.decode()), r.stderr.decode().strip()[:200])
        if b"server closed" in r.stderr:
            sys.exit(1)
print("OK: %d entradas corruptas sin caídas" % total)
