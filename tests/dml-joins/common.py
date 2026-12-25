"""Destinos de las pruebas: pgrust (PGRUST) y el oráculo PostgreSQL 18 (ORACLE), cada uno un comando psql."""
import os
import shlex

PGRUST = shlex.split(os.environ.get("PGRUST", "docker exec -i pgrust-f3-dml psql -U postgres -h 127.0.0.1 -d rep"))
ORACLE = shlex.split(os.environ.get("ORACLE", 'docker exec -i pg18-c sh -c \'exec psql -U "$POSTGRES_USER" -d dmlrep "$@"\' sh'))
FLAGS = ["-qAt", "-v", "ON_ERROR_STOP=0"]

Q = {
    "Q2": "update bc set p=false where p and b in (select b from m) and not exists (select 1 from m where m.b=bc.b and m.c=bc.c)",
    "Q3": "update bc set p=true from (select distinct on (m.b) m.b,m.c from m join k on k.id=m.c order by m.b,k.pri,m.pos) t"
          " where bc.b=t.b and bc.c=t.c and not exists (select 1 from bc o where o.b=bc.b and o.p)",
    "D2": "delete from bc where p and b in (select b from m) and not exists (select 1 from m where m.b=bc.b and m.c=bc.c)",
}
# los ajustes del usuario bajo los que se prueba cada sentencia
OFF = [(), ("hashjoin",), ("mergejoin",), ("nestloop",), ("hashjoin", "mergejoin"), ("hashjoin", "nestloop"), ("mergejoin", "nestloop")]


def settings(off):
    return "set max_parallel_workers_per_gather=0;" + "".join(f"set enable_{o}=off;" for o in off)
