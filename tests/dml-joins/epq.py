"""Dos sesiones (EvalPlanQual): A cambia la fila destino y B, que espera en su UPDATE/DELETE con join, debe acabar como
en PostgreSQL 18: mismas filas afectadas y mismo estado final. En REPEATABLE READ, el error de serialización."""
import subprocess
import sys
import time

from common import FLAGS, OFF, ORACLE, PGRUST, Q, settings

U = "md5('{}')::uuid".format
SETUP = ("drop table if exists bc,m,k; create table bc(b uuid,c smallint,p boolean,primary key(b,c));"
         " create table m(b uuid, c smallint, pos int); create table k(id smallint primary key, pri int);"
         " insert into k select g,g from generate_series(0,9) g;")
DATA = ("truncate bc, m; insert into bc select md5(b::text)::uuid,0,b%2=0 from generate_series(1,{n}) b;"
        " insert into bc select md5(b::text)::uuid,1,false from generate_series(1,{n}) b;"
        " insert into m select md5(b::text)::uuid,1,b*10 from generate_series(1,{n}-2) b;{an}")


def scenarios(name):
    t = f"where b={U(1)} and c=1" if name == "Q3" else f"where b={U(2)} and c=0"
    leaves = f"update bc set c=5 {t}" if name == "Q3" else f"update bc set p=false {t}"
    out = [("misma", f"update bc set p=p {t}", "commit"), ("deja", leaves, "commit"), ("borrada", f"delete from bc {t}", "commit"),
           ("clave", f"update bc set b={U('x')} {t}", "commit"), ("rollback", f"delete from bc {t}", "rollback")]
    if name == "Q3":
        out.append(("ya_true", f"update bc set p=true {t}", "commit"))
    return out


def run(dest, script):
    return subprocess.run(dest + FLAGS, input=script, capture_output=True, text=True, timeout=60)


def two(dest, name, change, end, iso, off, n, an):
    run(dest, DATA.format(n=n, an="analyze bc; analyze m; analyze k;" if an else ""))
    a = subprocess.Popen(dest + FLAGS, stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    a.stdin.write(f"begin;\n{change};\n\\echo listo\n")
    a.stdin.flush()
    assert a.stdout.readline().strip() == "listo"
    b = subprocess.Popen(dest + FLAGS, stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    b.stdin.write(f"\\set VERBOSITY sqlstate\n{settings(off)}\nbegin isolation level {iso};\n{Q[name]};\n"
                  "\\echo filas :ROW_COUNT :SQLSTATE\ncommit;\n")
    b.stdin.close()
    # B debe quedar esperando el candado de A: si no, no hubo EvalPlanQual que comparar
    waited, limit = False, time.time() + 30
    while b.poll() is None and not waited and time.time() < limit:
        waited = run(dest, "select count(*) from pg_stat_activity where wait_event_type='Lock';").stdout.strip() != "0"
    a.stdin.write(f"{end};\n")
    a.stdin.close()
    a.wait(timeout=60)
    out, err = b.stdout.read(), b.stderr.read()
    b.wait(timeout=60)
    state = run(dest, "select b,c,p from bc order by b,c;").stdout
    return waited, out, err, state


def main():
    for d in (PGRUST, ORACLE):
        run(d, SETUP)
    bad = total = blocked = 0
    for name in Q:
        for n, an in ((6, 0), (600, 1)):
            for off in OFF:
                for sc, change, end in scenarios(name):
                    for iso in ("read committed", "repeatable read"):
                        total += 1
                        got = two(PGRUST, name, change, end, iso, off, n, an)
                        want = two(ORACLE, name, change, end, iso, off, n, an)
                        blocked += got[0]
                        if "0A000" in got[2] or got[:2] != want[:2] or got[3] != want[3]:
                            bad += 1
                            print("FALLO", name, n, an, off, sc, iso, "pgrust", got[:3], "pg", want[:3], flush=True)
                print(name, n, off, "hecho; fallos", bad, "de", total, flush=True)
    print("fallos:", bad, "de", total, "- B esperó el candado en", blocked)
    sys.exit(bool(bad))


main()
