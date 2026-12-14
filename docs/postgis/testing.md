# pgrust-postgis — plan de pruebas

Meta: entregar al mantenedor de pgrust (Michael Malis; no acepta PRs, contacto por Discord o
maintainers@pgrust.com) una rama con evidencia del mismo tipo que él usa en pgrust: pruebas formales,
fuzzing diferencial y simulación. Criterio: "idéntico a PostGIS 3.6.4 en C", no "parecido".

Oráculo en todas las capas: PostGIS 3.6.4 + GEOS 3.14.1 + PROJ 9.8.1 (`postgis/postgis:18-3.6`),
mismas librerías enlazadas en el build de pgrust.

## Capa 1 — Equivalencia formal C ≡ Rust (Kani)

Igual que `proofs/` de pgrust: cada núcleo puro se enlaza junto a su función C original de
liblwgeom y Kani demuestra igualdad para todas las entradas (o hasta un límite declarado).
- Serialización GSERIALIZED v2 (cabecera, flags, SRID de 21 bits, bbox float4 redondeada hacia afuera).
- Lectura/escritura WKB/EWKB/hex; impresión de dobles (`lwprint_double`) y WKT.
- Typmod (empaquetado y validación).
- Medidas cartesianas, distancia punto-segmento, punto en polígono, cálculo de bbox.
Registro en `proofs/USER_FACING_FUNCTIONS.tsv` con el mismo formato (`proved(...)`, `tested`, `wall`).

## Capa 2 — Diferencial determinista (arnés propio)

`tests/postgis/diff.py`: casos en `tests/postgis/cases/*.sql`, cada consulta en ambos motores,
comparación fila a fila (valor, NULL, SQLSTATE y mensaje de error). Casos por función:
todas las clases de geometría, EMPTY, Z/M/ZM, SRID, coordenadas extremas, -0, NaN/Inf, inválidas,
anillos sin cerrar, colecciones anidadas. Tolerancia 0 salvo medidas flotantes documentadas en
`deviations.md`.

## Capa 3 — Suite de regresión oficial de PostGIS

`postgis-src/regress/` (core, loader, dumper…) corrida contra pgrust con `pg_regress`
`--use-existing`. Meta: misma salida esperada que PostGIS. Cada test que falte se lista con motivo.

## Capa 4 — Fuzzing diferencial

Extender el generador de pgrust (`crates/bin/fuzzgen`, ledger `docs/fuzzing/rulings.toml`) con un
"deck" espacial: geometrías aleatorias válidas e inválidas, composición de funciones
(`ST_Buffer(ST_Intersection(a,b),r)`), predicados sobre índices GiST vs escaneo secuencial (mismo
resultado con y sin índice), KNN vs ORDER BY ST_Distance. Corridas largas sin divergencias nuevas.

## Capa 5 — Compatibilidad de disco y herramientas

- Directorio de datos creado por Postgres 18 + PostGIS C (tablas e índices GiST) arrancado con
  pgrust: lee las mismas geometrías y usa los mismos índices.
- `pg_dump` de PostGIS C → restaurar en pgrust y al revés.
- Herramientas reales: `shp2pgsql`, `ogr2ogr` (GDAL), `osm2pgsql` con un extracto de OSM de Perú,
  QGIS/GeoServer conectándose, ORMs (GeoAlchemy, Django GIS, pgx en Go).

## Capa 6 — Concurrencia, memoria y cancelación (pgrust usa hilos)

- pgbench espacial con 1–64 clientes: GEOS/PROJ por hilo sin fugas ni carreras (ThreadSanitizer en
  build de prueba).
- Cancelación de consultas largas (`statement_timeout`, `pg_cancel_backend`) dentro de llamadas GEOS
  (callback de interrupción).
- Límites de memoria: geometrías enormes, el vigilante de memoria de pgrust no deja colgado al server.
- Caídas en medio de escrituras e índices GiST: el simulador de caídas de pgrust (`crash-simulator/`).

## Capa 7 — Rendimiento

Benchmarks publicados en `benchmarks.md` frente a PostGIS C, misma máquina: KNN, radio
(`ST_DWithin`), punto en polígono, joins espaciales, carga masiva, tamaño de índice, ANALYZE y
calidad de estimaciones (EXPLAIN filas estimadas vs reales).

## Entrega al mantenedor

1. Issue en malisper/pgrust (o el #82) + mensaje en Discord con: rama pública, resumen de cobertura
   (funciones portadas / 776), resultados de cada capa, desviaciones conocidas y benchmarks.
2. Cambios al núcleo separados en commits propios y genéricos (sirven a cualquier extensión).
3. Ofrecer partir en entregas: núcleo (hooks) → postgis_core Rust puro → GEOS/PROJ detrás de feature.
