"""RETURNING, triggers de fila, tablas particionadas, sentencias preparadas y PL/pgSQL (la forma de reclassify_by_name):
lo mismo que PostgreSQL 18, o un rechazo claro (RECHAZO, que no cuenta como fallo)."""
import subprocess
import sys

from common import FLAGS, OFF, ORACLE, PGRUST, Q, settings

PLAIN = "create table bc(b uuid,c smallint,p boolean,primary key(b,c));"
PART = ("create table bc(b uuid,c smallint,p boolean,primary key(b,c)) partition by list (c);"
        " create table bc0 partition of bc for values in (0); create table bc1 partition of bc for values in (1);"
        " create table bc2 partition of bc default;")
BASE = ("drop table if exists bc,m,k,log cascade; {ddl} create table m(b uuid, c smallint, pos int);"
        " create table k(id smallint primary key, pri int); create table log(t text);"
        " insert into k select g,g from generate_series(0,9) g;"
        " insert into bc select md5((i/2)::text)::uuid,i%2,i%2=0 from generate_series(1,200) i;"
        " insert into m select md5((i/3)::text)::uuid,i%3,i from generate_series(1,200) i;")
TRIGGERS = """
create or replace function tg() returns trigger language plpgsql as $$
begin insert into log values (tg_when||' '||tg_op||' '||coalesce(old::text,'')||' '||coalesce(new::text,''));
  if tg_op='DELETE' then return old; end if; return new; end $$;
create trigger b before update or delete on bc for each row execute function tg();
create trigger a after update or delete on bc for each row execute function tg();
"""
DUMP = "select 'bc',b,c,p from bc order by b,c; select t from log order by t;"


def run(dest, script):
    return subprocess.run(dest + FLAGS, input=script, capture_output=True, text=True, timeout=120)


def case(name, ddl, extra, body):
    for d in (PGRUST, ORACLE):
        r = run(d, BASE.format(ddl=ddl) + extra)
        assert "ERROR" not in r.stderr, r.stderr
    got, want = run(PGRUST, body + DUMP), run(ORACLE, body + DUMP)
    if "0A000" in got.stderr or "gravity: refused" in got.stderr:
        return "RECHAZO"
    # el orden de las filas de RETURNING es el del plan
    same = sorted(got.stdout.split("\n")) == sorted(want.stdout.split("\n")) and "ERROR" not in got.stderr
    if not same:
        print(name, got.stderr[:300], file=sys.stderr)
    return "ok" if same else "FALLO"


bad = 0
for name, q in Q.items():
    for label, ddl, extra, ret in (
        ("returning", PLAIN, "", " returning bc.b,bc.c,bc.p"),
        ("returning old/new", PLAIN, "", " returning old.p,new.p,bc.c"),
        ("triggers", PLAIN, TRIGGERS, ""),
        ("particionada", PART, "", " returning bc.b,bc.c,bc.p"),
    ):
        res = [case(f"{name} {label} {off}", ddl, extra, settings(off) + f"\n{q}{ret};\n") for off in OFF]
        bad += res.count("FALLO")
        print(name, label, *res, flush=True)
    for label, body in (
        ("preparada x7", f"prepare s as {q};\n" + "".join("begin; execute s; rollback;\n" for _ in range(6)) + "execute s;\n"),
        ("preparada generica", f"set plan_cache_mode=force_generic_plan; prepare s as {q};\nbegin; execute s; rollback;\nexecute s;\n"),
    ):
        res = case(f"{name} {label}", PLAIN, "", body)
        bad += res == "FALLO"
        print(name, label, res, flush=True)

FUNC = """
create function reclasificar() returns integer language plpgsql as $$
declare changed integer;
begin
  update bc set p=false where bc.p and bc.b in (select b from m)
    and not exists (select 1 from m where m.b=bc.b and m.c=bc.c);
  update bc set p=true from (select distinct on (m.b) m.b,m.c from m join k on k.id=m.c order by m.b,k.pri,m.pos) best
    where bc.b=best.b and bc.c=best.c and not exists (select 1 from bc x where x.b=bc.b and x.p);
  get diagnostics changed = row_count;
  delete from bc where not bc.p and bc.b in (select b from m) and not exists (select 1 from m where m.b=bc.b and m.c=bc.c);
  return changed;
end $$;
"""
for label, ddl in (("funcion plpgsql", PLAIN), ("funcion plpgsql particionada", PART)):
    res = case(label, ddl, "drop function if exists reclasificar();" + FUNC,
               "".join("begin; select reclasificar(); rollback;\n" for _ in range(6)) + "select reclasificar();\n")
    bad += res == "FALLO"
    print(label, res, flush=True)
print("fallos:", bad)
sys.exit(bool(bad))
