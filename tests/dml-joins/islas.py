"""Una SubPlan como primer argumento de COALESCE dentro de una expresión que el intérprete evalúa entera (un cast de
arreglo): se acepta y da las filas o el error de PostgreSQL 18, con la tabla vacía, con filas y preparada."""
import subprocess
import sys

from common import FLAGS, ORACLE, PGRUST

SETUP = (
    "drop table if exists p, c, d;"
    "create table p(id int primary key, k text);"
    "create table c(p int, u int);"
    "create table d(u int primary key, n text);"
)
DATA = (
    "truncate p, c, d;"
    "insert into p select g, case when g % 2 = 0 then 'a' else 'b' end from generate_series(1,{n}) g;"
    "insert into d select g, 'n'||g from generate_series(1,{n}) g;"
    "insert into c select g, g from generate_series(1,{n}, 2) g;"
    "insert into c select g, g + 1 from generate_series(1,{n}, 4) g;{an}"
)
SIZES = ((0, ""), (5, ""), (500, "analyze p; analyze c; analyze d;"))
ARR = "coalesce((select array_agg(d.n order by d.n) from c join d using (u) where c.p = p.id), '{}')::text[]"
QUERIES = {
    "solo": f"select p.id, {ARR} from p order by 1",
    "tres": f"select p.id, {ARR}, {ARR.replace('d.n order', 'd.u order')}, {ARR} from p order by 1",
    "lateral": f"select p.id, {ARR}, l.n from p left join lateral (select count(*) n from c where c.p = p.id) l on true order by 1",
    "join": f"select p.id, {ARR} from p join d x on x.u = p.id where p.k in ('a','b') order by p.id",
    "anidado": "select p.id, coalesce(coalesce((select array_agg(c.u order by c.u) from c where c.p = p.id), null), '{}')::text[] from p order by 1",
    # dos filas en la SubPlan: el error de PostgreSQL
    "dos_filas": "select p.id, coalesce((select array[c.u] from c where c.p = p.id or c.p = 1), '{}')::text[] from p order by 1",
}


def run(dest, script):
    p = subprocess.run(dest + FLAGS, input=script, capture_output=True, text=True)
    return p.stdout, [l.split("ERROR:")[1].strip() for l in p.stderr.split("\n") if "ERROR:" in l]


def main():
    for dest in (PGRUST, ORACLE):
        run(dest, SETUP)
    bad = total = 0
    for name, q in QUERIES.items():
        for n, an in SIZES:
            for prepared in (False, True):
                total += 1
                stmt = f"prepare s as {q}; execute s; execute s" if prepared else q
                script = f"set client_min_messages=warning;{DATA.format(n=n, an=an)}{stmt};"
                got, want = run(PGRUST, script), run(ORACLE, script)
                if got != want:
                    bad += 1
                    print("FALLO", name, n, prepared, got[1][:1], want[1][:1])
    print("fallos:", bad, "de", total)
    sys.exit(bool(bad))


main()
