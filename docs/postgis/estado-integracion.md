# Estado de la integración (rama `integra`)

## Hecho y verificado (2026-12-20)

- Las cuatro ramas (`f1-geos`, `f1-proj`, `f1-gist`, `f1-geography`) están fusionadas en `integra`.
- `dev/Dockerfile` conserva GEOS 3.14.1 / PROJ 9.8.1; las etiquetas de imagen en `dev/*.sh` son `pgrust-dev`.
- `scripts/postgis-gen-sql.py` es un único generador genérico: recorre `src/**/*.rs`, recoge símbolos de todos los `fn lookup`, emite tipos, funciones, casts, operadores, clases de operadores y agregados. Las sobrecargas de geography solo bloquean una función SQL si su cuerpo habla de geography; las funciones de soporte obligatorias dependen del método de acceso (gist 1–7, btree 1, hash 1).
- SQL regenerado: 423 funciones, 5 clases de operadores (incluye `btree_geometry_ops` y `gist_geography_ops`). Cubre la unión de las cuatro ramas.
- `cargo build --release -p main_main -p initdb` compila (Cargo.lock actualizado).
- `cargo test --release -p contrib_postgis`: 18/18.
- Comparador completo contra el oráculo: 87657/87666; las 9 restantes son `ST_IsRing` sobre curvas (desviación documentada).
- `tests/postgis/cancel_test.sh`: comportamiento idéntico a PostGIS C.

## Siguientes pasos

1. Tareas cruzadas de índices (rama `i2-indice`, hechas): geometry `<->`/`<#>` y KNN, geography `&&`/`gist_geography_ops`/`<->`/KNN, `postgis_index_supportfn` (prosupport ya existía en el núcleo; se añadió `index_relid` a la petición y `SelectivityTarget`, ver `core-hooks.md` §3) y `ST_EstimatedExtent` (3 firmas). Casos: `tests/postgis/cases/index_*.sql` (generador `gen_index.py`). Seis funciones sin portar (ST_3DIntersects, ST_3DDWithin, ST_3DDFullyWithin, ST_DFullyWithin, ST_OrderingEquals, ST_LineCrossingDirection) en `deviations.md`. Pendiente de la lista original: GeoJSON / ST_Centroid.
2. Memoria al cancelar operaciones grandes de GEOS (~6 MB por cancelación): revisar que cada `GEOSGeometry` se libere por RAII también cuando GEOS devuelve NULL por interrupción; comparar RSS.
3. Cancelación por hilo: el callback de interrupción solo debe pedir interrupción si el backend del hilo actual tiene un abort pendiente; prueba con dos sesiones concurrentes.
