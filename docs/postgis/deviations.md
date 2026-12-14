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
- GeoJSON y el operador `=` entre geometrías (ver Alcance).

## Índices, operadores bbox y estimadores (rama `f1-gist`)

- `geometry_sortsupport` del opclass btree (`lwgeom_sortsupport`) no está
  implementado: el btree usa el comparador de orden (`geometry_cmp`); el
  resultado ordenado es el mismo. El sortsupport de GiST 2D sí está
  (`geometry_gist_sortsupport_2d`), porque cambia la forma del árbol
  (construcción ordenada) y con ella los resultados con geometrías vacías.
- Operadores y funciones no implementados aquí: `<->` (necesita `ST_Distance`,
  que es del módulo de GEOS/medidas), `<<->>` (`gserialized_distance_nd`),
  `|=|` (`geometry_distance_cpa`) y las clases BRIN y SP-GiST.
- `postgis_index_supportfn` (prosupport de `ST_Intersects`, `ST_DWithin`...)
  no se implementa: esas funciones no existen en esta rama.
- `box2df_in` y `gidx_in` responden `FEATURE_NOT_SUPPORTED` (en PostGIS
  también fallan: "function ... not implemented").
- El bbox de un geometry geodésico sin caja guardada no se calcula en esta
  rama (depende del tipo `geography`): se trata como sin caja.
- Las estadísticas ND/2D (`gserialized_analyze_nd`) usan el mismo muestreo
  que el ANALYZE de pgrust; las estadísticas estándar (MCV, histograma,
  correlación) se calculan antes con `VacAttrStats::std_typanalyze_then`
  (cambio genérico en `commands_analyze`).
