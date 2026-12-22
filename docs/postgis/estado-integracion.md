# Estado de la integración (rama `integra`)

## Hecho y verificado (2026-12-20)

- Las cuatro ramas (`f1-geos`, `f1-proj`, `f1-gist`, `f1-geography`) están fusionadas en `integra`.
- `dev/Dockerfile` conserva GEOS 3.14.1 / PROJ 9.8.1; las etiquetas de imagen en `dev/*.sh` son `pgrust-dev`.
- `scripts/postgis-gen-sql.py` es un único generador genérico: recorre `src/**/*.rs`, recoge símbolos de todos los `fn lookup`, emite tipos, funciones, casts, operadores, clases de operadores y agregados. Las sobrecargas de geography solo bloquean una función SQL si su cuerpo habla de geography; las funciones de soporte obligatorias dependen del método de acceso (gist 1–7, btree 1, hash 1).
- SQL regenerado: 423 funciones, 5 clases de operadores (incluye `btree_geometry_ops` y `gist_geography_ops`). Cubre la unión de las cuatro ramas.
- `cargo build --release -p main_main -p initdb` compila (Cargo.lock actualizado).
- `cargo test --release -p contrib_postgis`: 18/18.
- Comparador completo contra el oráculo: 87657/87666; las 9 restantes son `ST_IsRing` sobre curvas (desviación documentada).
- `tests/postgis/cancel_test.sh`: comportamiento idéntico a PostGIS C, más prueba de dos sesiones concurrentes (la sesión larga no se ve afectada por cancelaciones de otra) y medición de RSS tras 50 cancelaciones.

## Siguientes pasos

1. Tareas cruzadas de índices (rama `i2-indice`, hechas): geometry `<->`/`<#>` y KNN, geography `&&`/`gist_geography_ops`/`<->`/KNN, `postgis_index_supportfn` (prosupport ya existía en el núcleo; se añadió `index_relid` a la petición y `SelectivityTarget`, ver `core-hooks.md` §3) y `ST_EstimatedExtent` (3 firmas). Casos: `tests/postgis/cases/index_*.sql` (generador `gen_index.py`). Seis funciones sin portar (ST_3DIntersects, ST_3DDWithin, ST_3DDFullyWithin, ST_DFullyWithin, ST_OrderingEquals, ST_LineCrossingDirection) en `deviations.md`. Pendiente de la lista original: GeoJSON / ST_Centroid.
2. ~~Memoria al cancelar~~ — diagnosticado (rama `i2-cancel`): fuga de `MCIndexNoder` de GEOS 3.14.1 en `ST_Buffer` interrumpido (no es RAII nuestro ni retención de glibc); detalle y medición en `deviations.md`. Sin arreglo posible en el contrib; queda vigilar el RSS y actualizar GEOS cuando lo corrijan.
3. ~~Cancelación por hilo~~ — hecho (rama `i2-cancel`): callback de interrupción por contexto GEOS (`GEOSContext_setInterruptCallback_r`); prueba de dos sesiones en `tests/postgis/cancel_test.sh`.

## Estado de la rama `i2-indice` (tareas cruzadas de índices)

- Hecho y verificado: KNN geometry, geography (`&&`, `<->`, KNN), `postgis_index_supportfn`, `ST_EstimatedExtent`. Comparador de los casos nuevos `index_*`: 805/805 coinciden (extent 49, geography 146, knn_geometry 161, support 449). `measures_basic` 3926/3926.
- Última corrida completa (88471 casos): 88378 coinciden; los 89 `error-vs-valor` y 4 `difieren` salvo los 9 ST_IsRing en curvas (documentados) vinieron de un aborto del servidor (ST_DWithin en JOIN, ya corregido en el último commit) y de cortes de conexión externos; los archivos afectados (`index_support`, `measures_basic`) se repitieron después en limpio con 0 diferencias. No se repitió la corrida completa tras el último arreglo.
- En curso: nada sin commitear.
- Siguiente paso exacto: repetir la corrida completa (`diff.py --setup -j 8 --pgrust ...:55442`, ~2 h), correr `cargo test -p contrib_postgis` (línea base 18/18) y portar las 6 funciones pendientes (ver `deviations.md`); luego GeoJSON / ST_Centroid.
