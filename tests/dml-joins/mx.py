"""Planes x datos x estadísticas: cada caso se acepta y deja el mismo estado que PostgreSQL 18."""
import subprocess
import sys

from common import FLAGS, OFF, ORACLE, PGRUST, Q, settings

Q = dict(Q, I="insert into bc select b,c,false from m on conflict (b,c) do nothing")
SETUP = ("drop table if exists bc,m,k; create table bc(b uuid,c smallint,p boolean,primary key(b,c));"
         " create table k(id smallint primary key, pri int); insert into k select g,g from generate_series(0,9) g;")
CASE = """create temp table m(b uuid, c smallint, pos int);
begin; truncate bc; insert into bc select md5((i/2)::text)::uuid,i%2,i%2=0 from generate_series(1,{n}) i;
insert into m select md5((i/3)::text)::uuid,i%3,i from generate_series(1,{n}) i;{an}
{sets}
{q};
select count(*),count(*) filter(where p),md5(coalesce(string_agg(bc::text,',' order by b,c),'')) from bc;
rollback;
"""


def run(dest, script):
    return subprocess.run(dest + FLAGS, input=script, capture_output=True, text=True)


for d in (PGRUST, ORACLE):
    run(d, SETUP)
bad = 0
for name, q in Q.items():
    for n in (0, 1000):
        for an in (0, 1):
            line = []
            for off in OFF:
                script = CASE.format(n=n, an="analyze bc;analyze m;" if an else "", sets=settings(off), q=q)
                got, want = run(PGRUST, script), run(ORACLE, script)
                tag = "+".join(o[:2] for o in off) or "def"
                if "ERROR" in got.stderr:
                    line.append(tag + "=NO")
                    bad += 1
                    if "refused" not in got.stderr:
                        print(got.stderr[:300])
                elif got.stdout != want.stdout:
                    line.append(tag + "=DIFF")
                    bad += 1
                else:
                    line.append(tag + "=ok")
            print(name, n, "analyze" if an else "-", *line, flush=True)
print("fallos:", bad)
sys.exit(bool(bad))
