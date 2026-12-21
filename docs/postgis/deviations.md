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

## GEOS y medidas (rama f1-geos)

- Geometrías curvas (CIRCULARSTRING, CURVEPOLYGON, ...) no se soportan en la ruta GEOS ni en las medidas (falta lwgeom_stroke y los arcos de measures.c).
- No hay caché de geometrías preparadas; los resultados son idénticos, solo cambia el rendimiento.
- GEOS se enlaza por soname (libgeos_c.so.1); debe coincidir con la versión del oráculo (3.14.1) para resultados idénticos bit a bit.

## PROJ y ST_Transform (rama f1-proj)

- `postgis_proj_compiled_version()` devuelve la constante `9.6.0` (la versión contra la que se compiló el PostGIS de referencia): el contrib no compila contra cabeceras de PROJ, enlaza `libproj.so.25` por soname. `postgis_proj_version()` sí informa la versión real en ejecución.
- Contexto PROJ por hilo (`proj_context_create`) en vez del contexto global por defecto de C: los backends de pgrust son hilos. La caché de 128 proyecciones (misma política de evicción que C) también es por hilo.
- `spatial_ref_sys` se lee por SPI con las mismas consultas que C; el esquema de instalación se resuelve una vez por hilo (`pg_extension`, o `postgis_full_version` si no hay extensión).
- La interrupción de GEOS usa un indicador global de la biblioteca (`GEOS_interruptRequest`), no por hilo: hay una ventana de nanosegundos entre pedir la interrupción y consumirla en la que otro hilo con una llamada GEOS en curso podría ver la petición. Limitación conocida del modelo de hilos.
- Sin la característica `geos` o `proj`, las funciones afectadas se registran igual y fallan con `feature_not_supported` (0A000) y un mensaje que nombra la característica.
- Cancelación: con `statement_timeout` y `pg_cancel_backend` las operaciones GEOS largas terminan con 57014 como en C (`tests/postgis/cancel_test.sh`); PostGIS C a veces responde `XX000 ... InterruptedException` en lugar de 57014 según dónde caiga la señal, pgrust siempre 57014. La memoria que GEOS tenía reservada al abortar una operación enorme no vuelve al sistema operativo (en C el backend es un proceso que muere; en pgrust el hilo comparte el proceso): el RSS del servidor crece (~6 MB por cancelación del caso de la prueba, ~20 000 aristas que se cruzan) tras muchas cancelaciones de operaciones de ese tamaño; no crece con operaciones que terminan ni con cancelaciones de consultas sin GEOS. Pendiente de investigar si es retención del asignador (glibc) o fuga real de GEOS al abortar.
## Índices, operadores bbox y estimadores (rama `f1-gist`)

- `geometry_sortsupport` del opclass btree (`lwgeom_sortsupport`) no está
  implementado: el btree usa el comparador de orden (`geometry_cmp`); el
  resultado ordenado es el mismo. El sortsupport de GiST 2D sí está
  (`geometry_gist_sortsupport_2d`), porque cambia la forma del árbol
  (construcción ordenada) y con ella los resultados con geometrías vacías.
- Operadores y funciones no implementados: `<<->>` (`gserialized_distance_nd`),
  `|=|` (`geometry_distance_cpa`) y las clases BRIN y SP-GiST. (`<->` y `<#>`
  de geometry y geography, el KNN y `postgis_index_supportfn` sí están, ver
  "Tareas cruzadas de índices".)
- `box2df_in` y `gidx_in` responden `FEATURE_NOT_SUPPORTED` (en PostGIS
  también fallan: "function ... not implemented").
- El bbox de una geography sin caja guardada (p. ej. un punto) se calcula
  como la caja geocéntrica (ver "Tareas cruzadas de índices").
- Las estadísticas ND/2D (`gserialized_analyze_nd`) usan el mismo muestreo
  que el ANALYZE de pgrust; las estadísticas estándar (MCV, histograma,
  correlación) se calculan antes con `VacAttrStats::std_typanalyze_then`
  (cambio genérico en `commands_analyze`).

## Tareas cruzadas de índices (rama `i2-indice`)

- `postgis_index_supportfn` está implementada (`src/supportfn.rs`) sobre el
  soporte de `prosupport` que el núcleo ya tenía; el núcleo solo ganó dos
  extensiones genéricas (ver `core-hooks.md` §3). Reproduce `ST_Intersects`,
  `ST_DWithin`, `ST_Contains`, `ST_Within`, `ST_Touches`, `ST_ContainsProperly`,
  `ST_CoveredBy`, `ST_Covers`, `ST_Overlaps`, `ST_Crosses` y `ST_Equals` (geometry y,
  donde C lo permite, geography), con índices GiST 2D y ND, y la selectividad
  (`SupportRequestSelectivity`).
- Las funciones `ST_3DIntersects`, `ST_3DDWithin`, `ST_3DDFullyWithin`,
  `ST_DFullyWithin`, `ST_OrderingEquals` y `ST_LineCrossingDirection` no existen
  todavía en pgrust (sus símbolos C no están portados), así que no tienen soporte
  de índice ni casos de prueba; el generador de SQL no las emite y por eso
  `pg_proc.prosupport <> 0` cuenta 6 funciones menos que en el oráculo.
  `postgis_index_supportfn` ya incluye sus entradas (`INDEXABLE`), de modo que
  funcionarán en cuanto se porten.
- `ST_EstimatedExtent` (las 3 firmas) lee la raíz del índice GiST con el mismo
  procedimiento que C (`spatial_index_read_extent`) o, sin índice, el extent de
  `gserialized_analyze_nd`; para geography convierte la caja geocéntrica
  (`gbox_geocentric_get_gbox_cartesian`).
- El bbox de una geography sin caja guardada (puntos) se calcula como caja
  geocéntrica con `gbox_float_round`; antes se trataba como "sin caja", lo que
  rompía el KNN (`index returned tuples in wrong order`) y las estadísticas.
