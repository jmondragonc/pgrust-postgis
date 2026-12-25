# Estado de la integración (rama `integra`)

## Tanda F4 (2026-12-24)

Cobertura: las 777 funciones que registra la extensión en PostGIS 3.6.4 (`pg_depend`
del oráculo), con la misma lista de firmas en los dos lados. Fusionadas: curvas
(`ST_CurveToLine`, `ST_LineToCurve`, arcos en medidas y GEOS), `ST_MinimumBoundingCircle`,
`overlaps_geog`, `geometry_sortsupport`, y las clases de operadores BRIN y SP-GiST.

- Comparador completo: 235134 de 235234. Las 100 restantes, reejecutadas y agrupadas, son
  casos donde C usa memoria sin inicializar o falla (`deviations.md`): 72 de
  `ST_ShortestLine`/`ST_ClosestPoint` de geography con miembros vacíos, 17 de medidas 3D,
  8 de `ST_AsSVG` con arcos colineales, 2 de `ST_LineExtend` y 1 de `ST_AsMVT` con `cstring`.
- `cargo test`: `contrib_postgis` 22/22, `fmgr_core` 39/39.
- `tests/dml-joins` contra PostgreSQL 18: `mx.py`, `extra.py`, `islas.py` (36) y
  `subconsultas.py` (504) sin fallos.
- `ST_UnaryUnion` cancelada 200 veces en un servidor recién arrancado: memoria anónima de
  247 MB al inicio y 211 MB al final, sin tendencia.
- Pendiente: formas de consulta que el ejecutor aún rechaza (`gravity: refused`).

## Tanda F3 (2026-12-24)

Cobertura: 737 de 774 firmas de `postgis--3.6.4.sql`. Fusionadas: GEOS restante y
clustering, funciones de ventana (`ST_ClusterDBSCAN`, `ST_ClusterKMeans`,
`ST_Coverage*`), medidas 3D y LRS, edición y transformaciones afines, formatos (MVT,
TWKB, GeoHash, SVG, KML, GML, X3D, GeoJSON, Geobuf, FlatGeobuf, MARC21) y UPDATE/DELETE
sobre joins (`docs/design/dml-sobre-joins.md`).

- Faltan: BRIN, SP-GiST, `ST_CurveToLine`, `ST_LineToCurve`, `ST_MinimumBoundingCircle`,
  `overlaps_geog` y `geometry_sortsupport`. `ST_Letters` se emite pero no se ha
  comparado con el oráculo.
- Comparador completo: 215918 de 219563 antes de `f3-xml`. De las 3645 diferencias, 3287
  son geometrías curvas; 196 eran los casos de `ST_CoverageClean`, que el oráculo no trae
  (ahora en `cases_geos/`, 196/196 contra GEOS); 84 de `ST_ChaikinSmoothing` en XYM,
  corregidas; el resto, lecturas de memoria sin inicializar en C (`deviations.md`).
- Tras corregir y fusionar `f3-xml` se repitieron 14 archivos (los nuevos y los
  afectados): 20091 de 20129; las 38 restantes son 37 de curvas y una columna `cstring`
  en `ST_AsMVT`.
- `cargo test -p contrib_postgis`: 22/22.
- `tests/dml-joins` contra PostgreSQL 18: `mx.py` y `extra.py` sin fallos; `epq.py` (dos
  sesiones) 448 de 448, todas con espera real del candado.
- `tests/postgis/cancel_test.sh`: sin fallos.

## Hecho y verificado (2026-12-20)

- Las cuatro ramas (`f1-geos`, `f1-proj`, `f1-gist`, `f1-geography`) están fusionadas en `integra`.
- `dev/Dockerfile` conserva GEOS 3.14.1 / PROJ 9.8.1; las etiquetas de imagen en `dev/*.sh` son `pgrust-dev`.
- `scripts/postgis-gen-sql.py` es un único generador genérico: recorre `src/**/*.rs`, recoge símbolos de todos los `fn lookup`, emite tipos, funciones, casts, operadores, clases de operadores y agregados. Las sobrecargas de geography solo bloquean una función SQL si su cuerpo habla de geography; las funciones de soporte obligatorias dependen del método de acceso (gist 1–7, btree 1, hash 1).
- SQL regenerado: 442 funciones, 5 clases de operadores (incluye `btree_geometry_ops` y `gist_geography_ops`). Cubre la unión de las cuatro ramas.
- `cargo build --release -p main_main -p initdb` compila (Cargo.lock actualizado).
- `cargo test --release -p contrib_postgis`: 18/18.
- Comparador completo contra el oráculo, con `i2-cancel` e `i2-indice` ya fusionadas (2026-12-21): 88462/88471, sin caídas del servidor; las 9 restantes son `ST_IsRing` sobre curvas (desviación documentada).
- `tests/postgis/cancel_test.sh`: comportamiento idéntico a PostGIS C, más prueba de dos sesiones concurrentes (la sesión larga no se ve afectada por cancelaciones de otra) y tendencia del RSS: 10 cancelaciones de calentamiento y, en las 50 siguientes, mediana de la primera mitad contra la de la segunda. Antes comparaba solo inicio y fin, y contaba como fuga la subida única con que el asignador llena sus arenas. Corrida del 2026-12-22: `ST_UnaryUnion` +268 kB (límite 10 MB); `ST_Buffer` 5,6 MB por cancelación, la fuga conocida de GEOS, que confirma que la medición detecta fugas.
- Comparador con las seis funciones nuevas (2026-12-22): 103112/104875; las 1763 restantes son geometrías curvas.
- Imagen Docker (`docker/build-image.sh`): reemplazo de `postgis/postgis:18-3.6` con el mismo entrypoint. Probada con roles y scripts de inicio propios, `pg_trgm`, `unaccent`, `pg_stat_statements`, `vector`, reinicio con datos y rechazo de clave incorrecta. No trae `postgis_topology` ni `postgis_tiger_geocoder`.
- Migración con `pg_dump` desde PostgreSQL 17 + PostGIS 3.7 (93 tablas, 309 747 filas, 250 índices): 92 tablas idénticas; en la otra cambian 14 filas de una columna `tsvector` generada con `unaccent`, porque las reglas de `unaccent` de PostgreSQL 18 son más amplias que las de 17 (PostgreSQL 18 en C da lo mismo que pgrust). Si el origen tiene `postgis_topology`, hay que excluirla de la lista de `pg_restore`.

## Siguientes pasos

1. Tareas cruzadas de índices (rama `i2-indice`, hechas): geometry `<->`/`<#>` y KNN, geography `&&`/`gist_geography_ops`/`<->`/KNN, `postgis_index_supportfn` (prosupport ya existía en el núcleo; se añadió `index_relid` a la petición y `SelectivityTarget`, ver `core-hooks.md` §3) y `ST_EstimatedExtent` (3 firmas). Casos: `tests/postgis/cases/index_*.sql` (generador `gen_index.py`). Las seis funciones que faltaban (ST_3DIntersects, ST_3DDWithin, ST_3DDFullyWithin, ST_DFullyWithin, ST_OrderingEquals, ST_LineCrossingDirection) están portadas; casos `rel_*.sql` (generador `gen_relations3d.py`). Pendiente de la lista original: GeoJSON / ST_Centroid.
2. ~~Memoria al cancelar~~ — diagnosticado (rama `i2-cancel`): fuga de `MCIndexNoder` de GEOS 3.14.1 en `ST_Buffer` interrumpido (no es RAII nuestro ni retención de glibc); detalle y medición en `deviations.md`. Sin arreglo posible en el contrib; queda vigilar el RSS y actualizar GEOS cuando lo corrijan.
3. ~~Cancelación por hilo~~ — hecho (rama `i2-cancel`): callback de interrupción por contexto GEOS (`GEOSContext_setInterruptCallback_r`); prueba de dos sesiones en `tests/postgis/cancel_test.sh`.

## Estado de la rama `i2-indice` (tareas cruzadas de índices)

- Hecho y verificado: KNN geometry, geography (`&&`, `<->`, KNN), `postgis_index_supportfn`, `ST_EstimatedExtent`. Comparador de los casos nuevos `index_*`: 805/805 coinciden (extent 49, geography 146, knn_geometry 161, support 449). `measures_basic` 3926/3926.
- Corrida completa repetida tras la fusión en `integra`: ver arriba.
- En curso: nada sin commitear.
- Siguiente paso: soporte de curvas en medidas y GEOS (arcos de `measures.c`, `lwgeom_stroke`); luego la imagen Docker.
- Para acelerar el comparador (de ~2 h a ~15 min en la Mac), correr `diff.py` dentro de un contenedor Linux con `psql` y `python3`: el costo dominante es arrancar `psql` en macOS.
