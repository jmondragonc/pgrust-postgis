"""Subconsultas correlacionadas en un UPDATE sobre join y en un INSERT .. ON CONFLICT con join: se aceptan y dejan lo
mismo que PostgreSQL 18, con la tabla vacía, con filas, con ANALYZE, preparadas y con RETURNING. Y dos sesiones: el
UPDATE que espera una fila reevalúa sus subconsultas como PostgreSQL."""
import subprocess
import sys
import time

from common import FLAGS, OFF, ORACLE, PGRUST, settings

SETUP = (
    "drop table if exists w, o, n;"
    "create table w(term text primary key, al text[] not null);"
    "create table o(term text primary key, k int);"
    "create table n(id serial primary key, up int, tag text unique, ord int);"
)
DATA = (
    "truncate w, o, n restart identity;"
    "insert into w select 't'||i, array['a'||i, 'z'] from generate_series(1,{n}) i;"
    "insert into o select 't'||i, i from generate_series(1,{n}) i;"
    "insert into n(tag,ord) values ('root',1);"
    "insert into n(up,tag,ord) select 1,'k'||i,i from generate_series(1,{n}) i;{an}"
)
SIZES = ((0, ""), (3, ""), (60, ""), (60, "analyze w; analyze o; analyze n;"))
VALUES = "(values ('t1',array['x','q','x']),('t2',array['a2']),('t3',array['r','r']),('t9',array['s'])) v(term,al)"
NEW = "(select distinct x from unnest(v.al) x where x <> all(w.al) and x <> w.term)"
ANY = "exists(select 1 from unnest(v.al) x where x <> all(w.al) and x <> w.term)"
UPDATES = {
    "distinct": f"update w set al = w.al || array{NEW} from {VALUES} where w.term = v.term and {ANY}",
    "cuenta": f"update w set al = w.al || (select count(*)::text from unnest(v.al) x) from {VALUES} where w.term = v.term and {ANY}",
    "case": f"update w set al = case when {ANY} then w.al || array{NEW} else w.al end from {VALUES} where w.term = v.term",
}
# dos filas de VALUES para una misma fila destino: PostgreSQL usa una sola y cuál depende del plan, así que solo se exige
# que se acepte (el plan servido puede no ser el que PostgreSQL elige)
REPEATED = VALUES.replace("('t9'", "('t1',array['r']),('t9'")
UPDATES["repetida"] = UPDATES["distinct"].replace(VALUES, REPEATED)
ROWS = "(values ('n1',1),('n2',2),('k1',3),('n1',4),('n2',2)) v(tag,o)"
MAX = "(select coalesce(max(x.ord),0) from n x where x.up = p.id) + v.o"
INSERT = f"insert into n(up,tag,ord) select p.id, v.tag, {MAX} from {ROWS} join n p on p.tag = 'root' and p.up is null"
INSERTS = {
    "nada": INSERT + " on conflict (tag) do nothing",
    "sin_destino": INSERT + " on conflict do nothing",
}
STATE = {"w": "select term, al::text from w order by 1", "n": "select up, tag, ord from n order by 2"}


def run(dest, script):
    p = subprocess.run(dest + FLAGS, input=script, capture_output=True, text=True)
    return sorted(p.stdout.split()), "0A000" in p.stderr, [l for l in p.stderr.split("\n") if "ERROR" in l]


def script(q, table, n, an, off, prepared):
    stmt = f"{q} returning *"
    if table == "n":
        stmt = f"{q} returning up, tag, ord"
    if prepared:
        stmt = f"prepare s as {stmt}; execute s; rollback; begin; execute s"
    return f"set client_min_messages=warning;{DATA.format(n=n, an=an)}{settings(off)}begin; {stmt}; {STATE[table]}; rollback;"


def two(dest, q, change, iso, off, an):
    subprocess.run(dest + FLAGS, input=DATA.format(n=60, an=an), capture_output=True, text=True, check=True)
    a = subprocess.Popen(dest + FLAGS, stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    a.stdin.write(f"begin; {change}; select 'listo';\n")
    a.stdin.flush()
    a.stdout.readline()
    b = subprocess.Popen(dest + FLAGS, stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    b.stdin.write(f"{settings(off)}begin isolation level {iso}; {q} returning w.term, w.al; commit;\n")
    b.stdin.close()
    blocked = False
    for _ in range(100):
        waiting = run(dest, "select count(*) from pg_stat_activity where wait_event_type = 'Lock' and query like '%update w set%returning%';")[0]
        if waiting not in ([], ["0"]):
            blocked = True
            break
        if b.poll() is not None:
            break
        time.sleep(0.05)
    a.communicate("commit;\n")
    out, err = b.stdout.read(), b.stderr.read()
    b.wait()
    state = run(dest, STATE["w"])[0]
    return sorted(out.split()), [l.split("ERROR:")[1].strip() for l in err.split("\n") if "ERROR:" in l], state, blocked, "0A000" in err


def main():
    for dest in (PGRUST, ORACLE):
        run(dest, SETUP)
    bad = total = 0
    cases = [(k, q, "w") for k, q in UPDATES.items()] + [(k, q, "n") for k, q in INSERTS.items()]
    for name, q, table in cases:
        for n, an in SIZES:
            for off in OFF:
                for prepared in (False, True):
                    total += 1
                    s = script(q, table, n, an, off, prepared)
                    got, want = run(PGRUST, s), run(ORACLE, s)
                    if got[1] or (got[0] != want[0] and name != "repetida") or bool(got[2]) != bool(want[2]):
                        bad += 1
                        print("FALLO", name, n, bool(an), off, prepared, got[2][:1], want[2][:1], flush=True)
        print(name, "hecho; fallos", bad, "de", total, flush=True)
    blocked = sessions = 0
    changes = {
        "misma": "update w set al = al || 'x'::text where term = 't1'",
        "todo": "update w set al = al || array['x','q','r'] where term = 't1'",
        "sale": "update w set term = 't100' where term = 't1'",
        "borra": "delete from w where term = 't1'",
    }
    for name, q in UPDATES.items():
        if name == "repetida":
            continue
        for cname, change in changes.items():
            for iso in ("read committed", "repeatable read"):
                for off in OFF:
                    total += 1
                    sessions += 1
                    got = two(PGRUST, q, change, iso, off, "analyze w;")
                    want = two(ORACLE, q, change, iso, off, "analyze w;")
                    blocked += got[3]
                    if got[4] or got[:3] != want[:3]:
                        bad += 1
                        print("FALLO sesiones", name, cname, iso, off, got[1], want[1], flush=True)
        print(name, "sesiones hechas; fallos", bad, "de", total, flush=True)
    print("fallos:", bad, "de", total, "- B esperó el candado en", blocked, "de", sessions)
    sys.exit(bool(bad))


main()
