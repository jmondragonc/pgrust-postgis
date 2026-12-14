#!/usr/bin/env python3
"""Arnés diferencial PostGIS (C) contra pgrust.

Cada línea de tests/postgis/cases/*.sql es una consulta (puede llevar varias
sentencias separadas por `;` para usar tablas temporales). Se ejecuta en ambos
servidores, una conexión nueva por caso, con el `psql` del sistema, y se
compara la salida exacta: filas (NULL visible), avisos y errores
(SQLSTATE + mensaje + HINT).

Uso:
  tests/postgis/diff.py [--setup] [--filter TEXTO] [--max-diffs N] [-j N]
                        [--oracle URL] [--pgrust URL] [-v]

--setup  ejecuta `CREATE EXTENSION IF NOT EXISTS postgis` en ambos servidores.
Salida: resumen por archivo y global (coinciden / difieren / error-vs-valor).
Código de salida 1 si hay diferencias.
"""
import argparse
import glob
import os
import re
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor

HERE = os.path.dirname(os.path.abspath(__file__))
ORACLE = "postgres://postgres:ref@127.0.0.1:55440/postgres"
PGRUST = "postgres://postgres@127.0.0.1:55441/postgres"


def psql(url, sql, timeout=60):
    cmd = [
        "psql", "-X", "-A", "-t", "-q",
        "--pset=null=<NULL>",
        "-v", "VERBOSITY=verbose",
        "-v", "ON_ERROR_STOP=0",
        url, "-c", sql,
    ]
    env = dict(os.environ, PGCONNECT_TIMEOUT="10")
    try:
        p = subprocess.run(cmd, capture_output=True, timeout=timeout, env=env)
    except subprocess.TimeoutExpired:
        return {"out": "", "err": ["TIMEOUT"], "code": -1}
    out = p.stdout.decode("utf-8", "replace")
    err = p.stderr.decode("utf-8", "replace")
    return {"out": out, "err": normalize_err(err), "code": p.returncode}


def normalize_err(err):
    """Quita LOCATION y la parte del prefijo del servidor que no es semántica."""
    lines = []
    for ln in err.splitlines():
        if ln.startswith("LOCATION:"):
            continue
        if re.match(r"^psql:.*(connection|could not)", ln):
            lines.append("CONNECTION: " + ln)
            continue
        ln = re.sub(r"^psql:\s*", "", ln)
        # direcciones de memoria (%p) en mensajes de C: no son semánticas
        ln = re.sub(r"0x[0-9a-f]+", "0xADDR", ln)
        ln = re.sub(r"^(?:<[^>]*>)?\s*", "", ln)
        # "error: file:1: ERROR:  22023: msg"  ->  "ERROR 22023: msg"
        m = re.match(r"^(?:.*?:\d+:\s*)?(ERROR|WARNING|NOTICE|FATAL):\s+([0-9A-Z]{5}):\s*(.*)$", ln)
        if m:
            lines.append("%s %s: %s" % (m.group(1), m.group(2), m.group(3)))
            continue
        lines.append(ln)
    return lines


def is_error(r):
    return any(l.startswith(("ERROR", "FATAL", "CONNECTION", "TIMEOUT")) for l in r["err"])


def load_cases(flt):
    cases = []
    for f in sorted(glob.glob(os.path.join(HERE, "cases", "*.sql"))):
        base = os.path.basename(f)
        with open(f) as fh:
            for no, line in enumerate(fh, 1):
                q = line.strip()
                if not q or q.startswith("--"):
                    continue
                if flt and flt not in q and flt not in base:
                    continue
                cases.append((base, no, q))
    return cases


def run_case(args, case):
    base, no, q = case
    a = psql(args.oracle, q)
    b = psql(args.pgrust, q)
    return case, a, b


def classify(a, b):
    ea, eb = is_error(a), is_error(b)
    if a["out"] == b["out"] and a["err"] == b["err"]:
        return "match"
    if ea != eb:
        return "error-vs-value"
    return "mismatch"


def show(case, a, b):
    base, no, q = case
    print("--- %s:%d" % (base, no))
    print("    SQL: %s" % (q if len(q) < 400 else q[:400] + "..."))
    for name, r in (("oracle", a), ("pgrust", b)):
        print("    %-6s out: %r" % (name, r["out"][:600]))
        if r["err"]:
            print("    %-6s err: %s" % (name, " | ".join(r["err"])[:600]))


def setup(args):
    for name, url in (("oracle", args.oracle), ("pgrust", args.pgrust)):
        r = psql(url, "CREATE EXTENSION IF NOT EXISTS postgis", timeout=600)
        if is_error(r):
            print("setup %s falló: %s" % (name, " | ".join(r["err"])), file=sys.stderr)
            sys.exit(2)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--oracle", default=ORACLE)
    ap.add_argument("--pgrust", default=PGRUST)
    ap.add_argument("--setup", action="store_true")
    ap.add_argument("--filter", default="")
    ap.add_argument("--max-diffs", type=int, default=40)
    ap.add_argument("-j", type=int, default=8)
    ap.add_argument("-v", action="store_true")
    ap.add_argument("--dump", default="", help="escribe los casos que difieren en este JSON")
    args = ap.parse_args()

    if args.setup:
        setup(args)
    cases = load_cases(args.filter)
    if not cases:
        print("sin casos")
        return 0

    counts = {"match": 0, "mismatch": 0, "error-vs-value": 0}
    per_file = {}
    shown = 0
    dump = []
    with ThreadPoolExecutor(max_workers=args.j) as ex:
        for case, a, b in ex.map(lambda c: run_case(args, c), cases):
            k = classify(a, b)
            counts[k] += 1
            pf = per_file.setdefault(case[0], {"match": 0, "mismatch": 0, "error-vs-value": 0})
            pf[k] += 1
            if k != "match":
                dump.append({"file": case[0], "line": case[1], "sql": case[2], "kind": k, "oracle": a, "pgrust": b})
            if k != "match" and shown < args.max_diffs:
                show(case, a, b)
                shown += 1
            elif k == "match" and args.v:
                print("ok  %s:%d" % (case[0], case[1]))

    if args.dump:
        import json
        with open(args.dump, "w") as fh:
            json.dump(dump, fh)
    print()
    for f, c in sorted(per_file.items()):
        tot = sum(c.values())
        print("%-28s %5d casos  coinciden %5d  difieren %3d  error-vs-valor %3d" % (f, tot, c["match"], c["mismatch"], c["error-vs-value"]))
    tot = sum(counts.values())
    print("TOTAL %d casos: coinciden %d, difieren %d, error-vs-valor %d" % (tot, counts["match"], counts["mismatch"], counts["error-vs-value"]))
    return 0 if counts["mismatch"] == 0 and counts["error-vs-value"] == 0 else 1


if __name__ == "__main__":
    sys.exit(main())
