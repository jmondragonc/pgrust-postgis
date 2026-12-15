# Estado de la integración (rama `integra`)

## Hecho y verificado

- Las cuatro ramas (`f1-geos`, `f1-proj`, `f1-gist`, `f1-geography`) están fusionadas en `integra` (commits de merge, sin marcas de conflicto en `lib.rs`, `Cargo.toml`, `deviations.md` ni el generador).
- `dev/Dockerfile` conserva GEOS 3.14.1 / PROJ 9.8.1 (sin paquetes `-dev`); las etiquetas de imagen en `dev/*.sh` son `pgrust-dev`.
- `scripts/postgis-gen-sql.py` es un único generador genérico: recorre `src/**/*.rs`, recoge símbolos de todos los `fn lookup` (incluye brazos `"a" | "b" =>`), emite tipos (geometry, geography, box3d, box2d, box2df, gidx, geometry_dump), funciones, casts, operadores, clases de operadores, agregados; `SUPPORT` y `analyze` solo si la función existe.
- El SQL de la extensión se regeneró con ese script (414 funciones, 18 casts, 39 operadores, 4 clases de operadores, 8 agregados).

## NO verificado (no se compiló ni se corrió nada tras la fusión)

- `cargo build` (Cargo.lock se tomó de una rama y puede necesitar actualización: compilar primero sin `--locked`).
- Pruebas unitarias; `nofeature.rs` (su test compara listas de símbolos con los `lookup` de GEOS/PROJ).
- Arnés completo contra el oráculo, `tests/postgis/cancel_test.sh`.
- Posibles choques de símbolos entre `geography::lookup` y `geos::lookup`; que el generador emita bien las clases de operadores (revisar el SQL generado: operadores sin argumentos explícitos usan el tipo de la clase) y las funciones SQL de geography.
- `lib.rs`: orden de los delegados `lookup` (gist, measures_fc, geojson, acc_fc, geos, transform, nofeature; geography va primero).

## Siguientes pasos

1. `PGRUST_TARGET_VOL=pgrust-target-integra dev/build.sh "cargo build --release -p main_main -p initdb"` (sin `--locked`), arreglar errores; luego unit tests.
2. Arrancar servidor y correr el arnés completo; corregir diferencias (puede que el generador omita algo que antes emitía alguna rama: comparar conteos contra el SQL de cada rama).
3. Tareas cruzadas pendientes (nada iniciado): geography `&&` / `gist_geography_ops` / `<->` / GeoJSON / ST_Centroid; geometry `<->` y KNN; `postgis_index_supportfn` (revisar si el núcleo soporta `prosupport`; si no, implementarlo y documentarlo en `core-hooks.md`); `ST_EstimatedExtent`.
4. Memoria al cancelar operaciones grandes de GEOS (~6 MB por cancelación): revisar que cada `GEOSGeometry` se libere por RAII también cuando GEOS devuelve NULL por interrupción; comparar RSS/`malloc_stats`.
5. Cancelación por hilo: el callback de interrupción solo debe pedir interrupción si el backend del hilo actual tiene un abort pendiente; añadir prueba con dos sesiones concurrentes.
