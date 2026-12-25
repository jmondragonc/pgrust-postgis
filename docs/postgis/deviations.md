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
- La interrupción de GEOS es por contexto: el callback se registra con `GEOSContext_setInterruptCallback_r` (GEOS ≥ 3.13) en el contexto de cada hilo y devuelve «interrumpir» solo si el backend de ese hilo tiene un abort pendiente. Ya no se usa el callback global de la biblioteca (`GEOS_interruptRegisterCallback`/`GEOS_interruptRequest`), que compartían todos los hilos del proceso; la cancelación de una sesión no corta la operación GEOS de otra (prueba de dos sesiones en `tests/postgis/cancel_test.sh`).
- Sin la característica `geos` o `proj`, las funciones afectadas se registran igual y fallan con `feature_not_supported` (0A000) y un mensaje que nombra la característica.
- Cancelación: con `statement_timeout` y `pg_cancel_backend` las operaciones GEOS largas terminan con 57014 como en C (`tests/postgis/cancel_test.sh`); PostGIS C a veces responde `XX000 ... InterruptedException` en lugar de 57014 según dónde caiga la señal, pgrust siempre 57014. **Fuga de memoria de ST_Buffer al cancelarse (fallo de GEOS 3.14.1, no de pgrust):** `BufferBuilder::computeNodedEdges` crea el `MCIndexNoder` con `new` y solo lo libera en la ruta normal; si el noding lanza `InterruptedException` el noder (con todas sus cadenas monótonas, ~6 MB en la prueba de ~20 000 aristas) queda sin referencias. Se reproduce con un programa C puro contra libgeos_c (sin pgrust) y valgrind lo marca como `definitely lost` en `BufferBuilder::getNoder`; `malloc_trim` no devuelve nada (es memoria perdida, no retenida por el asignador). `ST_UnaryUnion` y el resto de operaciones interrumpidas no pierden memoria. En PostGIS C ocurre igual, pero el backend es un proceso y el sistema operativo recupera todo al salir; en pgrust el hilo comparte proceso y el RSS crece ~6 MB por cada `ST_Buffer` cancelado de ese tamaño (proporcional al número de aristas de la entrada). No se puede corregir desde el contrib sin parchear GEOS (el puntero del noder no es alcanzable desde la API C; interponer `operator new` en libgeos o ejecutar el buffer en otro proceso se descartó por riesgo). Mitigación: actualizar GEOS cuando corrijan el `delete` del noder en la ruta de excepción (verificar en 3.15+) y vigilar el RSS en producción. Medición (`tests/postgis/cancel_test.sh`, 50 cancelaciones con statement_timeout=1s): ST_Buffer pgrust +315 MB (≈6,3 MB cada una) vs oráculo +0,1 MB; ST_UnaryUnion pgrust +3,3 MB (sin tendencia) vs oráculo 0.
## Índices, operadores bbox y estimadores (rama `f1-gist`)

- `geometry_sortsupport` del opclass btree (`lwgeom_sortsupport`) no está
  implementado: el btree usa el comparador de orden (`geometry_cmp`); el
  resultado ordenado es el mismo. El sortsupport de GiST 2D sí está
  (`geometry_gist_sortsupport_2d`), porque cambia la forma del árbol
  (construcción ordenada) y con ella los resultados con geometrías vacías.
- Operadores y funciones no implementados: las clases BRIN y SP-GiST. (`<->`,
  `<#>`, `<<->>`, `|=|`, el KNN y `postgis_index_supportfn` sí están, ver
  "Tareas cruzadas de índices" y "Medidas y LRS".)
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
- `ST_3DIntersects`, `ST_3DDWithin`, `ST_3DDFullyWithin` y `ST_DFullyWithin` dan
  error con geometrías curvas cuando el cálculo pasa por 2D o por GEOS (misma
  limitación de curvas de la sección "GEOS y medidas"); en 3D con Z responden como C.
- `ST_3DIntersects`/`ST_3DDWithin`: si el punto coincide con el centroide de los
  vértices de una cara, C lee una variable sin inicializar (`projp` en
  `project_point_on_plane`); aquí vale (0 0 0) o el valor anterior del recorrido,
  y el resultado puede diferir de C.
- Punto en el borde de un sólido (`box3d::geometry`): C sesga el rayo al azar y su
  respuesta varía entre llamadas; aquí la semilla es fija. Sólido contra geometría
  vacía: C desreferencia una caja NULL; aquí devuelve falso.
- `ST_EstimatedExtent` (las 3 firmas) lee la raíz del índice GiST con el mismo
  procedimiento que C (`spatial_index_read_extent`) o, sin índice, el extent de
  `gserialized_analyze_nd`; para geography convierte la caja geocéntrica
  (`gbox_geocentric_get_gbox_cartesian`).
- El bbox de una geography sin caja guardada (puntos) se calcula como caja
  geocéntrica con `gbox_float_round`; antes se trataba como "sin caja", lo que
  rompía el KNN (`index returned tuples in wrong order`) y las estadísticas.

## GEOS restante y clustering (rama `f3-geos`)

- Las siete funciones de ventana (`ST_ClusterDBSCAN`, `ST_ClusterKMeans`,
  `ST_ClusterIntersectingWin`, `ST_ClusterWithinWin`, `ST_CoverageSimplify`,
  `ST_CoverageInvalidEdges`, `ST_CoverageClean`) usan el objeto de ventana del
  núcleo (`core-hooks.md` §4). Su estado de partición vive en memoria de Rust,
  fuera de la contabilidad de `work_mem` (C lo reserva en el contexto de la
  partición).
- `ST_CoverageClean` exige GEOS 3.14 al compilar y el PostGIS de referencia está
  compilado contra 3.13.1: allí siempre da error. Aquí funciona. Sus casos
  (`tests/postgis/cases_geos/`) se comparan llamando a GEOS directamente, con
  `tests/postgis/window_clean_geos.py`.
- `ST_ClusterKMeans` con radio `NaN` o coordenadas infinitas no se prueba: en C
  hay `assert` que pueden tumbar el backend.
- `ST_Node` de un MultiLineString con alguna parte vacía (y otras no vacías):
  C muere con segfault en `GEOSNode`; pgrust descarta las partes vacías y noda
  el resto. El caso no se envía al oráculo.
- Las geometrías curvas siguen sin soporte en estas funciones (mismo error que
  el resto de la ruta GEOS).

## Formatos de entrada y salida (rama `f3-formatos`)

- `ST_AsMVTGeom` valida polígonos con el mismo wagyu 0.5.0 que PostGIS, compilado
  desde sus cabeceras C++ (`crates/contrib/postgis/wagyu/`).
- `ST_AsMVT` con un punto vacío escribe en C memoria sin inicializar y con una
  línea vacía escribe fuera del búfer; aquí la línea vacía da geometría vacía y el
  punto vacío `(0 0)`. No se comparan con el oráculo.
- `ST_AsMVT` con una columna `cstring`: C falla con `pfree called with invalid
  pointer`; aquí la columna sale como texto (un caso de `fmt_mvt_agg.sql`).
- `ST_AsSVG` de un arco con tres puntos colineales: C lee un centro sin
  inicializar y la bandera de arco grande sale de basura de la pila; aquí el
  centro vale (0 0). Son los 8 casos que difieren en `fmt_svg.sql`.
- `ST_AsSVG` relativo y `ST_AsX3D` con una línea vacía dentro de otra geometría:
  C lee fuera del arreglo de puntos (puede tumbar el backend); aquí no se escribe
  nada de esa línea. No se comparan.
- `ST_AsGeoJson(record)` con `geom_column` apuntando a una columna que no es
  geometría ni geografía: C la interpreta como geometría y lee basura; aquí es un
  error. No se compara.
- `ST_AsGeobuf` con geometrías ZM: C escribe x, y, m y deja sin escribir el resto
  del arreglo de coordenadas (memoria sin inicializar); aquí esos huecos valen 0.
  Con `geom_name` apuntando a una columna no espacial C lee basura; aquí es un
  error. No se comparan.

## Medidas y LRS (rama `f3-medidas`)

- Las líneas y puntos 3D (`ST_3DClosestPoint`, `ST_3DShortestLine`, `ST_3DLongestLine`)
  con una sola geometría con Z y alguna vacía: C se cae o devuelve memoria sin
  inicializar; aquí NULL. El generador no manda esas llamadas al oráculo.
- `ST_ClosestPoint`/`ST_ShortestLine` de geography con un miembro vacío dentro de
  una colección (`MULTIPOINT((1 1),EMPTY)`): C devuelve coordenadas sin
  inicializar (p. ej. `2.66e-308`) y aquí `POINT(0 0)`. Son las diferencias que
  quedan en `medidas_geography.sql` (72).
- `medidas_cercanos.sql`: 1427 diferencias, 1424 por geometrías curvas (C mide
  los arcos; aquí el error de curvas de siempre) y 3 por el punto en el
  centroide de una cara (variable sin inicializar en C, ver "Tareas cruzadas de
  índices").
- Curvas en `<<->>`, `ST_3DDistance` y compañía: C mide los arcos; aquí el error
  de curvas de siempre (`medidas_tray.sql`, 2 casos).
- `ST_LocateBetween`/`ST_LocateBetweenElevations` con `offset` distinto de 0 sobre
  un tramo de línea: `lwgeom_offsetcurve` no está portado y responde
  `FEATURE_NOT_SUPPORTED` ("offsetting clipped lines is not supported"). Con
  puntos sueltos el desplazamiento sí se aplica.
- Memoria sin inicializar en C, que aquí vale 0:
  Z/M de `ST_LineInterpolatePoint(s)` de geography; Z/M de
  `ST_Project(geometry, ...)` con distancia no finita; Z/M del punto añadido por
  `ST_LineExtend` cuando los dos vértices del extremo tienen la misma XY y
  distinto Z o M (`medidas_varios.sql`).
- `ST_LineLocatePoint` de geography con `use_spheroid => false`: C usa el radio
  de un esferoide sin inicializar; aquí el de WGS84.
- Nombre de un literal `spheroid` de más de 17 caracteres: se trunca a 17 (C
  escribe fuera del campo y muestra hasta 19).

## Edición, transformaciones afines e información (rama `f3-edicion`)

- Curvas: `ST_ForceSFS` y `postgis_geos_noop` sobre geometrías curvas responden
  error (`lwgeom_stroke` no está portado); C devuelve la línea aproximada.
- `ST_Scale` con un factor `POINT EMPTY`: C lee memoria sin inicializar; aquí
  los factores valen 0.
- `ST_SetEffectiveArea` sobre colecciones con partes cortas de distinta
  dimensión: C corrompe memoria; aquí M se rellena con 0.
- `postgis_srs_search` con límites vacíos: C desreferencia NULL; aquí es error.
- `postgis_libprotobuf_version` devuelve NULL y `postgis_full_version` no la
  nombra: MVT y Geobuf están implementados sin libprotobuf-c.
- Versiones: las de PostGIS (3.6.4, revisión 94d984b, fecha de compilación) y las
  "compiled" de GEOS (3.13.1) y PROJ (9.6.0) son las del PostGIS de referencia,
  fijadas como constantes.
- `ST_Letters` no está: depende de `ST_GeomFromTWKB` (formatos).

## Entrada GML y KML (rama `f3-xml`)

- `ST_GeomFromGML`/`ST_GeomFromKML` usan el mismo libxml2 que PostGIS, con
  `XML_PARSE_NONET` (C no pasa opciones): sin acceso a red y sin entidades
  externas (cargador nulo global de pgrust).
- `xlink:href` que se referencia a sí mismo por un ciclo indirecto: C recorre
  sin límite y desborda la pila; aquí hay un máximo de 1024 niveles y de 8 Mi
  elementos visitados, y al superarlo el error es `invalid GML representation`.
  No se envía al oráculo.
- `xlink:href` en un elemento cuyo namespace no tiene prefijo: C escribe fuera
  del búfer de la expresión XPath (puede caer); aquí es un error. No se compara.

## FlatGeobuf (rama `f3-xml`)

C no verifica la entrada (su llamada a `Verifier` está invertida y nunca falla),
así que varias entradas tumban el backend. Aquí toda lectura está comprobada y
los datos corruptos dan error. No se envían al oráculo; se prueban contra pgrust
con `tests/postgis/fgb_corrupt.py`.

- Parte vacía dentro de una colección (`GEOMETRYCOLLECTION(POINT EMPTY,...)`,
  escrita por el propio C): segfault en C. Aquí se lee como parte vacía.
- Archivo sin filas leído de vuelta (`ST_AsFlatGeobuf` sobre cero filas) y datos
  `NULL`: segfault en C; aquí cero filas.
- Tipo de destino cuyas dos primeras columnas no son entero y geometría, tamaño
  de nodo del índice menor que 2, anidamiento de `parts` mayor que 200: C cae o
  escribe fuera; aquí es un error.
- Fecha ilegible en una propiedad y `timestamptz` infinito: C usa memoria sin
  inicializar; aquí es un error.
- `geom_name` que apunta a una columna que no es geometría: C la lee como
  geometría; aquí es un error. Fila `NULL` en el agregado: C cae; aquí se ignora.
- El mensaje `get_column_type: '<oid>' column type not supported` lleva el OID
  del tipo, que cambia de una base a otra: no se compara.

## MARC21 (rama `f3-xml`)

- `ST_GeomFromMARC21` analiza el XML como la entrada GML (sin red ni entidades
  externas).
- Un `subfield` sin atributo `code` en el campo 034 tumba a C; aquí se ignora.
- Un literal con decimales más corto que su formato (`E07.5`) hace que C lea
  memoria sin inicializar; aquí esas posiciones están vacías. No se compara.


## BRIN y SP-GiST (rama `f4-indices`)

Los dos índices dan los mismos resultados que PostGIS C, incluido donde C no
coincide con el recorrido secuencial. Eso se copia, no se corrige:

- SP-GiST 2D: una geometría `EMPTY` se comprime a una caja que cubre todo el
  plano, así que `&&`, `~` y otros la devuelven por índice y no sin él.
- SP-GiST 3D y ND: indexar una `EMPTY` es un error (`function ... returned
  NULL`). El OID del mensaje ND cambia de una base a otra.
- BRIN 2D: `@` y `~` sobre rangos con `EMPTY` difieren del recorrido secuencial.
- BRIN geography: el primer valor del rango se trunca a dos dimensiones.

Diferencias, solo donde C lee memoria sin inicializar, falla o no es
determinista:

- SP-GiST 2D con muchos duplicados (nodos *all the same*), `&>` y `|&>`: C
  reparte las filas al azar entre nodos y su poda es errónea en el borde; el
  resultado cambia de una ejecución a otra. No se compara.
- SP-GiST ND con 2 y 4 dimensiones mezcladas y `&&&`: C desborda la copia de la
  caja en `nextCubeBox` (`pfree called with invalid pointer`). Aquí responde.
- SP-GiST ND con consulta sin caja en una hoja, `picksplit` de una dimensión sin
  valores y BRIN ND al mezclar resúmenes de distinta dimensión: C lee memoria
  fuera del valor; aquí se devuelve falso o se recorren las dimensiones comunes.
