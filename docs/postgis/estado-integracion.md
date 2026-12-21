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

1. Tareas cruzadas: geography `&&` / `gist_geography_ops` / `<->` (el SQL ya los emite, falta probarlos contra el oráculo) / GeoJSON / ST_Centroid; geometry `<->` y KNN; `postgis_index_supportfn` (revisar si el núcleo soporta `prosupport`; si no, implementarlo genérico y documentarlo en `core-hooks.md`); `ST_EstimatedExtent`.
2. ~~Memoria al cancelar~~ — diagnosticado (rama `i2-cancel`): fuga de `MCIndexNoder` de GEOS 3.14.1 en `ST_Buffer` interrumpido (no es RAII nuestro ni retención de glibc); detalle y medición en `deviations.md`. Sin arreglo posible en el contrib; queda vigilar el RSS y actualizar GEOS cuando lo corrijan.
3. ~~Cancelación por hilo~~ — hecho (rama `i2-cancel`): callback de interrupción por contexto GEOS (`GEOSContext_setInterruptCallback_r`); prueba de dos sesiones en `tests/postgis/cancel_test.sh`.
