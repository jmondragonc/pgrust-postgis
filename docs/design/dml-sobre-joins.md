# UPDATE y DELETE sobre un join

## Problema

gravity no tiene ejecutor de respaldo: si el plan elegido tiene una forma sin lowering, la sentencia falla con
`0A000 gravity: refused (...)`. Con UPDATE/DELETE sobre joins pasa en muchos planes, aunque el SELECT equivalente sí
funciona y otros planes de la misma sentencia también.

## Causa raíz

Una escritura necesita dos cosas que un SELECT no: la posición (ctid) de la fila destino al llegar al operador de
escritura y, en READ COMMITTED, reevaluar el plan (EvalPlanQual) cuando otra sesión cambió esa fila. gravity implementa
la reevaluación forma por forma:

- el recheck del ejecutor vuelve a correr los pipelines productores con las filas marcadas sustituidas
  (`rerun/epq/marks.rs`), o la escritura la rehace en su propio IR (`ops/modifytable/rowop_epq.rs`);
- `a write target without a single producer chain` (`merge/admit.rs` `unbuilt`): las filas que escribe no salen del
  barrido del destino ni de ninguna de las formas "destino en el build" conocidas, así que no hay de dónde tomar la
  posición ni qué volver a correr;
- `a rechecking write that reads another pipeline's product (D652)` (`marks.rs`): el recheck tendría que volver a correr
  un producto (Sort, Unique, InitPlan, subconsulta copiada...) que no sabe reconstruir;
- `a drain under an end with no partial form` (`hashjoin/drain/lower.rs`): el destino está en el build de un Hash
  Right Join/Anti Join y el drain no tiene forma para terminar en esa escritura.

Cada rechazo protege la corrección: sin la forma, o no hay ctid o el recheck podría escribir con datos equivocados.

## Alternativa descartada: escritura desde un spool completo

Materializar el join y escribir desde el spool exige una EvalPlanQual genérica nueva (volver a correr el plan entero con
la versión nueva de una fila y los ctid registrados del resto, sobre spools propios). Es un segundo camino de ejecución
para la parte más delicada del motor, y un error ahí escribe filas equivocadas. No se hace.

## Diseño: pedir otro plan al planificador

Los rechazos dependen de la forma del plan, no de la sentencia. PostgreSQL mismo puede ejecutar la sentencia con
cualquiera de sus planes. Por eso (`planner/src/served_alternative.rs`):

1. Solo para UPDATE/DELETE con una segunda relación (join, subconsulta en FROM o SubLink). El resto no paga nada.
2. Se planifica como siempre y se pregunta al ejecutor si sirve ese plan (seam `plan_served`: solo la admisión, sin
   ejecutar). Si lo sirve, es el plan. Ningún plan que hoy funciona cambia.
3. Si lo rechaza, se generan los otros planes: con métodos desactivados (`enable_*`, restaurados al salir) y, además,
   con cada subconsulta de FROM que PostgreSQL nunca aplana (DISTINCT, GROUP BY, agregados, ventanas, LIMIT, conjuntos,
   ORDER BY) escrita como CTE `MATERIALIZED`.
4. Se toma el plan más barato que la admisión acepte. Si ninguno, queda el original y su mensaje de rechazo.

### Por qué es seguro

No se quita ni se afloja ningún rechazo: solo se ejecutan formas que la admisión ya aceptaba. La semántica es la de un
plan de PostgreSQL. La CTE materializada corre la misma consulta una vez y, como la subconsulta, lleva ROW_MARK_COPY: la
reevaluación usa la fila ya leída. No se reescribe una subconsulta LATERAL, con barrera de seguridad, de una vista ni
con FOR UPDATE.

### Costes y límites

- Una sentencia rechazada se planifica hasta 18 veces (con el plan en caché, una vez por planificación).
- El plan tomado puede ser más lento que el que habría elegido PostgreSQL.
- Se ve en EXPLAIN.
- Sigue rechazado lo que ningún plan resuelve, con el mismo error. No cubre MERGE, INSERT ... SELECT ni UPDATE/DELETE
  dentro de una CTE de otra sentencia.
- Los rechazos que aparecen al ejecutar (no en la admisión) no se reintentan.

### RETURNING, triggers y particiones

No hay código propio: cada uno depende de que la admisión acepte la forma. Si ningún plan la acepta, el rechazo es el de
siempre.

## Pruebas

`tests/dml-joins/`: `mx.py` (planes x datos x estadísticas, contra PostgreSQL 18) y `epq.py` (dos sesiones).
