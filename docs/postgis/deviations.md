# Desviaciones respecto a PostGIS 3.6.4 (etapa F1a)

Lista de diferencias intencionadas entre `contrib_postgis` y PostGIS 3.6.4 real.
El resto del comportamiento implementado se verifica byte a byte con
`tests/postgis/diff.py` contra el servidor de referencia.

## Alcance

- Solo se implementa el tipo `geometry` y los símbolos listados en `lookup`
  (`crates/contrib/postgis/src/lib.rs`): E/S de texto y binario, typmod,
  constructores de punto, `ST_SetSRID`/`ST_SRID`, accesores básicos y
  conversiones WKT/WKB/EWKT/EWKB/HEXEWKB.
- No hay `geography`, `box2d`, `box3d`, `geometry_dump`, `raster`, topología,
  ni ninguna función de análisis espacial (eso es F1b en adelante).
- `scripts/postgis-gen-sql.py` genera `postgis--3.6.4.sql` a partir del SQL
  oficial: omite toda función C cuyo símbolo no esté implementado y toda
  función SQL que dependa de una omitida. `-v` lista lo omitido.
- `spatial_ref_sys` se carga completa (8500 filas) pero sin las funciones que
  la usan para transformar (`ST_Transform`, PROJ no está portado).
- No se crean operadores (`=`, `&&`, `<->`...), clases de operadores ni índices
  GiST/BRIN: `geometry = geometry` no existe todavía.
- Se omite la opción `analyze =` del tipo (`gserialized_analyze_nd` no está
  portado) y el `\echo` de protección del script.

## Comportamiento

- GeoJSON: `geometry_in`/`ST_GeomFromEWKT` con texto que empieza por `{`
  responde `FEATURE_NOT_SUPPORTED` ("GeoJSON input is not supported in this
  build") en vez de interpretar el JSON.
- El texto del `HINT` de error de sintaxis (`"<trozo>" <-- parse error at
  position N within geometry`) reproduce el formato de PostGIS; la posición
  coincide en todos los casos del arnés, pero la herramienta de C la deriva
  del estado interno del analizador flex y no se garantiza en entradas
  patológicas fuera de la batería.
- `geometry_recv`/`geometry_send` (protocolo binario) están implementadas pero
  el arnés solo usa texto: no hay cobertura diferencial de esas dos.
- Los NOTICE de `clamp_srid` y `lwcircstring_construct` se emiten al terminar
  la función SQL (cola por hilo, `thread_local!`), no en el instante exacto
  de la conversión; el orden respecto a un error posterior es el mismo.
- Los mensajes de PostGIS que incluyen direcciones de memoria (`%p`, por
  ejemplo "Unable to add geometry (0x...) to curvepoly (0x...)") salen con
  `0x0`; el arnés normaliza esas direcciones.

## Casos excluidos del arnés (`tests/postgis/gen_cases.py`, `EXCLUDE`)

- Entradas que tumban el backend de PostGIS 3.6.4 de referencia
  (comportamiento indefinido en C): EWKT que es solo el prefijo
  `SRID=n` o `SRID=n;`, y conversiones de cualquier tipo distinto de
  `POLYHEDRALSURFACE` a `geometry(PolyhedralSurface...)`. pgrust responde
  con error normal en ambos.
- Llamadas directas a funciones de salida `cstring` por SQL
  (`geometry_out(...)`, `geometry_typmod_out(...)`): el ejecutor del núcleo
  de pgrust rechaza hoy columnas de salida `cstring` ("gravity: refused"). La
  salida de texto del tipo funciona por el camino normal (`SELECT g`).
- El operador `=` entre geometrías (ver Alcance). GeoJSON ya está soportado (ver más abajo).

## GEOS y medidas (rama f1-geos)

- Geometrías curvas (CIRCULARSTRING, CURVEPOLYGON, ...) no se soportan en la ruta GEOS ni en las medidas (falta lwgeom_stroke y los arcos de measures.c).
- No hay caché de geometrías preparadas; los resultados son idénticos, solo cambia el rendimiento.
- GEOS se enlaza por soname (libgeos_c.so.1); debe coincidir con la versión del oráculo (3.14.1) para resultados idénticos bit a bit.

## Accesores, constructores y GeoJSON (rama f1-geos)

- `ST_IsRing` sobre CIRCULARSTRING/COMPOUNDCURVE falla con "curved geometries are not supported by this build" (C las convierte con `lwgeom_stroke`, no portado). 9 casos de `accessors_scalars.sql` difieren por esto.
- `ST_SnapToGrid` con punto de desplazamiento vacío: C lee memoria sin inicializar (resultado no determinista); aquí se usa 0. No hay caso de prueba.
- `ST_MakePolygon(linea, ARRAY[NULL]::geometry[])`: C lee fuera del arreglo (no mira el bitmap de nulos) y responde "Hole 0 is not a line"; se imita ese mensaje.
- `ST_Simplify` sobre TRIANGLE/TIN: C compacta los puntos sobre el propio datum sin marcar `modified`; se reproduce el mismo resultado byte a byte.
- `ST_AsGeoJSON(record, ...)` (`ST_AsGeoJsonRow`) no está implementada (el tipo `record` no está disponible en este build); tampoco la variante de geography (no existe el tipo).
- La entrada GeoJSON emula json-c 0.18 en modo no estricto (comentarios, comillas simples, comas finales, NaN/Infinity, mismos mensajes y desplazamientos de error). El núcleo (`geojson::geojson_out`/`geojson_in`) no depende de PostgreSQL para reutilizarlo con geography.
- Las consultas a `spatial_ref_sys` (CRS corto/largo y SRID por nombre) usan SPI con la misma consulta que C, resolviendo el esquema de la tabla en cada llamada (C lo cachea).
