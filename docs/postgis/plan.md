# pgrust-postgis — plan

Objetivo: PostGIS compatible (resultados iguales a PostGIS 3.6 en C) dentro de pgrust, como contrib
`crates/contrib/postgis`. Se usa con `CREATE EXTENSION postgis;` igual que en Postgres.

## Decisiones

- **Núcleo en Rust puro**: port de liblwgeom (GSERIALIZED v2 byte a byte, WKB/EWKB/WKT/EWKT/hex,
  GeoJSON, typmod, bbox, medidas cartesianas, geodésicas con GeographicLib/Karney, GiST 2D/ND, KNN).
- **GEOS y PROJ por FFI** (libgeos_c `_r` con un contexto por hilo, libproj). Son los que definen los
  resultados de PostGIS; reimplementarlos daría "parecido a PostGIS", no "compatible".
- pgrust usa **hilos, no procesos**: todo estado de sesión (contexto GEOS, caché PROJ, caché de
  SRID de `spatial_ref_sys`) va en `thread_local!`.
- **Oráculo**: contenedor `postgis/postgis:18-3.6` (PostGIS 3.6.4, GEOS 3.14.1, PROJ 9.8.1).
  Mismas versiones de GEOS/PROJ en el build de pgrust para comparar bit a bit.
- Prueba de aceptación de cada función: arnés diferencial que genera geometrías (todas las clases,
  vacías, SRID, Z/M, inválidas) y compara fila por fila pgrust vs oráculo. Tolerancia 0 salvo
  medidas en coma flotante (1e-9 relativo, documentado).

## Cambios al núcleo de pgrust (fuera del contrib)

1. `optimizer/plan/planner/src/plancat.rs`: brazos de `dynamic_estimator_name` para
   `gserialized_gist_sel_2d/nd`, `gserialized_gist_joinsel_2d/nd`, `geography_gist_selectivity`
   + módulo `postgis_selfuncs.rs`. Mientras tanto, `areasel`/`contsel`.
2. `commands/analyze`: setters de slots de estadística (`stakind`, `stanumbers`, `stavalues`) para
   guardar el histograma ND de PostGIS.
3. Registro: `Cargo.toml` (members), `_support/seams_init` (dependencia + `init_seams()`).

## Fases (orden por uso real en proyectos)

**F1 — Tipos y lo que usa una app web** (criterio de salida: las consultas de una app web de lugares corren igual
que en PostGIS y el benchmark KNN/radio supera a PostGIS)
- Tipos `geometry`, `geography`, `box2d`, `box3d`, `spatial_ref_sys` cargada.
- I/O completo, typmod `(Point,4326)`, casts geometry↔geography↔bytea↔text.
- Constructores/accesores: `ST_MakePoint`, `ST_Point`, `ST_SetSRID`, `ST_SRID`, `ST_X/Y/Z/M`,
  `ST_GeomFromText/WKB/EWKT/GeoJSON`, `ST_AsText/AsEWKT/AsBinary/AsEWKB/AsGeoJSON`, `ST_GeometryType`,
  `ST_NPoints`, `ST_IsEmpty`, `ST_Envelope`, `ST_MakeEnvelope`.
- Operadores de bbox `&&`, `~`, `@`, `=`, `<->`, `<#>`; GiST 2D y ND con KNN; GiST geography.
- Medidas: `ST_Distance`, `ST_DWithin`, `ST_Length`, `ST_Area`, `ST_Perimeter`, `ST_Azimuth`
  (cartesianas y geodésicas).
- Predicados con atajo punto-en-polígono: `ST_Contains`, `ST_Within`, `ST_Covers`, `ST_CoveredBy`,
  `ST_Intersects`, `ST_Disjoint` (GEOS cuando no aplica el atajo).
- `ST_Transform` (PROJ).

**F2 — GEOS completo**: overlay (`ST_Union`, `ST_Intersection`, `ST_Difference`, `ST_SymDifference`),
`ST_Buffer`, `ST_Simplify*`, `ST_MakeValid`, `ST_IsValid*`, `ST_ConvexHull`, `ST_Centroid`,
`ST_PointOnSurface`, `ST_Collect`, `ST_Multi`, `ST_Dump*`, `ST_ClusterDBSCAN/KMeans`, agregados.

**F3 — Resto de postgis**: curvas, 3D, LRS, `ST_AsMVT/ST_AsMVTGeom` (teselas vectoriales),
`ST_AsGeobuf/FlatGeobuf`, selectividad e histogramas, `postgis_sfcgal` opcional.

**F4 — Extensiones hermanas**: `postgis_raster`, `postgis_topology`, `postgis_tiger_geocoder`,
`address_standardizer`, `h3`.

Salida global: suite de regresión oficial de PostGIS (`regress/`) pasando contra pgrust, y
benchmarks pgbench espaciales vs PostGIS C publicados en `docs/postgis/benchmarks.md`.

## Entorno

- Build: `dev/build.sh` (contenedor `rust:1.96-bookworm` + RE2 + GEOS + PROJ; caché en volúmenes).
- Oráculo local: `docker run -d --name postgis-ref -p 127.0.0.1:55440:5432 postgis/postgis:18-3.6`.
- Rama `postgis` sobre `malisper/pgrust` main.
