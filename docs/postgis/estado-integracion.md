# Estado de la integración (rama `integra`)

## Hecho y verificado (2026-12-20)

- Las cuatro ramas (`f1-geos`, `f1-proj`, `f1-gist`, `f1-geography`) están fusionadas en `integra`.
- `dev/Dockerfile` conserva GEOS 3.14.1 / PROJ 9.8.1; las etiquetas de imagen en `dev/*.sh` son `pgrust-dev`.
- `scripts/postgis-gen-sql.py` es un único generador genérico: recorre `src/**/*.rs`, recoge símbolos de todos los `fn lookup`, emite tipos, funciones, casts, operadores, clases de operadores y agregados. Las sobrecargas de geography solo bloquean una función SQL si su cuerpo habla de geography; las funciones de soporte obligatorias dependen del método de acceso (gist 1–7, btree 1, hash 1).
- SQL regenerado: 442 funciones, 5 clases de operadores (incluye `btree_geometry_ops` y `gist_geography_ops`). Cubre la unión de las cuatro ramas.
- `cargo build --release -p main_main -p initdb` compila (Cargo.lock actualizado).
- `cargo test --release -p contrib_postgis`: 18/18.
- Comparador completo contra el oráculo, con `i2-cancel` e `i2-indice` ya fusionadas (2026-12-21): 88462/88471, sin caídas del servidor; las 9 restantes son `ST_IsRing` sobre curvas (desviación documentada).
- `tests/postgis/cancel_test.sh`: comportamiento idéntico a PostGIS C, más prueba de dos sesiones concurrentes (la sesión larga no se ve afectada por cancelaciones de otra) y medición de RSS tras 50 cancelaciones. El control de RSS de `ST_UnaryUnion` (límite 25 MB) es ruidoso con la máquina cargada: una corrida en paralelo con el comparador dio +31,5 MB y falló; en servidor recién arrancado y sin carga da +10,5 MB y pasa. Una medición aparte de 60 cancelaciones seguidas no mostró crecimiento (246 a 233 MB).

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
