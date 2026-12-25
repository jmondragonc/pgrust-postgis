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

- Una sentencia rechazada se planifica hasta unas 40 veces (con el plan en caché, una vez por planificación).
- El plan tomado puede ser más lento que el que habría elegido PostgreSQL.
- Se ve en EXPLAIN.
- Sigue rechazado lo que ningún plan resuelve, con el mismo error. No cubre MERGE, INSERT sin ON CONFLICT ni UPDATE/DELETE
  dentro de una CTE de otra sentencia.
- Los rechazos que aparecen al ejecutar (no en la admisión) no se reintentan.

### RETURNING, triggers y particiones

No hay código propio: cada uno depende de que la admisión acepte la forma. Si ningún plan la acepta, el rechazo es el de
siempre.

## INSERT ... ON CONFLICT con join o subconsulta

Aquí el orden de las filas importa: de dos filas con la misma clave, `DO NOTHING` guarda la primera (y `DO UPDATE` puede
depender de cuál llega primero). El ejecutor ya rechaza las formas que entregan las filas en otro orden que PostgreSQL
(`rerun/spool/upsert.rs`, D3752). Probar «cualquier plan servido» cambiaría la fila ganadora, así que no vale.

El caso real es otro: el plan rechazado no era de PostgreSQL. Este planificador reescribe subconsultas correlacionadas
(descorrelación, desanidado) y esa reescritura mete un hash join derecho que PostgreSQL no tiene. Por eso, ante un
rechazo, se pide **un solo** plan más: la sentencia tal como está escrita, sin reescrituras propias (descorrelación,
desanidado, unión de grouping sets). Sin tocar `enable_*`: rigen los de la sesión, como en PostgreSQL. Ese es el plan que
elige el planificador de PostgreSQL (el mismo que se usa en todo lo que ya se sirve), así que las filas llegan en el
orden de PostgreSQL. Si el ejecutor tampoco lo sirve, queda el rechazo original.

La garantía es la del planificador portado: si sus costes eligieran otro plan que PostgreSQL, el orden podría diferir,
igual que en cualquier otra sentencia sin ORDER BY.

## Subconsultas correlacionadas en la escritura (D652)

Un UPDATE/DELETE que además lee el producto de un join y tiene SubPlans en su rama no encajaba en la reevaluación: los
pipelines del conjunto de repetición del SubPlan contaban como producto sin rehacer. Los bloqueos y las escrituras que
mueven de partición ya los saltaban para repetirlos en cada llamada (`move_sets`, `rerun/epq/marks.rs`); ahora lo hace
cualquier escritura. Es lo que hace EvalPlanQual: el SubPlan se evalúa de nuevo sobre la versión nueva de la fila, con la
instantánea de la sentencia. `move_sets` sigue devolviendo vacío (y queda el rechazo) si un miembro escribe, bloquea o
conserva datos de la primera ejecución.

## Lo que no cubre: SELECT e INSERT ... SELECT

Hay SELECT que se rechazan con el plan propio y se servirían con otro (bucle anidado en vez de hash join, o al revés).
No se buscan alternativas para ellos: preguntar `plan_served` al planificar cuesta una admisión entera (unos 6 ms en un
UPDATE de tres relaciones, frente a 0,3 ms de planificar) y la pagarían también las sentencias que hoy se sirven. Para
hacerlo sin coste habría que replanificar desde donde se produce el rechazo (ejecutor, con `plancache` y `tcop` pidiendo
el otro plan), no desde el planificador.

## Registro

Las preguntas `plan_served` no escriben «gravity lowerv4: refused» en el log: no son rechazos de ninguna sentencia.

## Pruebas

`tests/dml-joins/`: `mx.py` (planes x datos x estadísticas, contra PostgreSQL 18) `epq.py` (dos sesiones) y `subconsultas.py`
(subconsultas en la escritura e INSERT ... ON CONFLICT).
