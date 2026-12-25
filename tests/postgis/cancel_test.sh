#!/bin/sh
# Prueba de cancelación de las operaciones GEOS largas, en el oráculo (PostGIS C)
# y en pgrust, comparando el comportamiento.
#
# Casos (cada uno con ST_Buffer y ST_UnaryUnion sobre unas 20 000 aristas que
# se cruzan, que tardan más de un minuto sin cancelar):
#   1. statement_timeout=200ms        -> la consulta termina con error,
#   2. pg_cancel_backend desde otra sesión -> idem,
#   3. la MISMA sesión sigue usable tras cancelar (una consulta GEOS responde),
#   4. tras 15 cancelaciones el servidor sigue vivo,
#   5. DOS SESIONES CONCURRENTES (en pgrust son hilos del mismo proceso): la
#      sesión 1 corre una operación GEOS larga SIN cancelar mientras la sesión 2
#      cancela otras (statement_timeout y pg_cancel_backend). La sesión 1 debe
#      terminar con el mismo resultado que sin concurrencia. Con un callback de
#      interrupción global al proceso, la cancelación de la sesión 2 cortaba la
#      operación de la sesión 1.
#   6. memoria: tendencia del RSS durante 50 cancelaciones de ST_Buffer y 50 de
#      ST_UnaryUnion, tras un calentamiento (ver docs/postgis/deviations.md: GEOS 3.14.1 pierde
#      el MCIndexNoder de ST_Buffer al abortar; es un fallo de GEOS, también en C,
#      donde el proceso al salir devuelve la memoria al sistema).
# Se compara (SQLSTATE: mensaje) entre oráculo y pgrust. PostGIS C a veces
# responde 57014 y otras (ST_UnaryUnion, según dónde caiga la señal) XX000
# "GEOS Error: InterruptedException": ambas se normalizan a CANCELADO.
#
# Uso: tests/postgis/cancel_test.sh [URL_ORACULO] [URL_PGRUST] [CONTENEDOR_PGRUST]
# Variables de entorno equivalentes (el argumento posicional manda):
#   ORACLE_URL (postgres://postgres:ref@127.0.0.1:55440/postgres)
#   PGRUST_URL (postgres://postgres@127.0.0.1:55441/postgres)
#   PGRUST_CONT (pgrust-proj)   contenedor del servidor pgrust, para medir RSS
#   ORACLE_CONT (postgis-ref)   contenedor del oráculo, para medir RSS
#   RSS_CANCELS (50)            cancelaciones por operación en la medición de RSS
#   RSS_WARMUP (10)             cancelaciones previas que no cuentan en el RSS
#   MEDIUM_PTS (1000)           puntos de la operación larga de la sesión 1
#   CANCEL_ONLY=concurrent      solo la prueba de dos sesiones, solo en pgrust
ORACLE=${1:-${ORACLE_URL:-postgres://postgres:ref@127.0.0.1:55440/postgres}}
PGRUST=${2:-${PGRUST_URL:-postgres://postgres@127.0.0.1:55441/postgres}}
CONT=${3:-${PGRUST_CONT:-pgrust-proj}}
ORACLE_CONT=${ORACLE_CONT:-postgis-ref}
RSS_CANCELS=${RSS_CANCELS:-50}
RSS_WARMUP=${RSS_WARMUP:-10}
MEDIUM_PTS=${MEDIUM_PTS:-1000}
FAIL=0
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

PSQL="psql -X -A -t -q -v ON_ERROR_STOP=0 -v VERBOSITY=sqlstate"
PSQLV="psql -X -A -t -q -v ON_ERROR_STOP=0 -v VERBOSITY=verbose"

PTS_SEG="(SELECT string_agg('('||(i*7919 % 10007)||' '||(i*104729 % 10007)||','||(i*31 % 10007)||' '||(i*977 % 10007)||')', ',') FROM generate_series(1,20000) i)"
PTS_LINE="(SELECT string_agg((i*7919 % 10007)||' '||(i*104729 % 10007), ',') FROM generate_series(1,20000) i)"
PTS_MED="(SELECT string_agg((i*7919 % 10007)||' '||(i*104729 % 10007), ',') FROM generate_series(1,$MEDIUM_PTS) i)"
BUFFER="SELECT ST_NPoints(ST_Buffer(ST_GeomFromText('LINESTRING(' || $PTS_LINE || ')'), 30, 16))"
UNION="SELECT ST_NPoints(ST_UnaryUnion(ST_GeomFromText('MULTILINESTRING(' || $PTS_SEG || ')')))"
# Operación larga que TERMINA (unos segundos): la sesión 1 de la prueba concurrente.
MEDIUM="SELECT ST_NPoints(ST_Buffer(ST_GeomFromText('LINESTRING(' || $PTS_MED || ')'), 30, 16))"
LIVE="SELECT ST_AsText(ST_Buffer(ST_GeomFromText('POINT(0 0)'), 1, 1))"

# Primera línea de error, normalizada: "SQLSTATE mensaje".
verdict() {
  grep -m1 "ERROR" | sed -e 's/^ERROR:  *//' -e 's/^57014: .*/CANCELADO/' -e 's/^XX000: .*InterruptedException.*/CANCELADO/'
}

run_timeout() { # url sql [timeout] -> veredicto
  $PSQLV "$1" -c "SET statement_timeout='${3:-200ms}'" -c "$2" 2>&1 | verdict
}

run_live() { # url sql -> veredicto de la consulta cancelada + "|" + resultado de la siguiente
  $PSQLV "$1" -c "SET statement_timeout='200ms'" -c "$2" -c "RESET statement_timeout" -c "$LIVE" 2>&1 \
    | awk '/ERROR/ && !e {e=1; sub(/^ERROR: +/,""); if ($0 ~ /^57014: / || $0 ~ /InterruptedException/) $0="CANCELADO"; printf "%s|", $0} /^POLYGON/ {printf "%s", $0}'
}

run_cancel() { # url sql -> veredicto con pg_cancel_backend desde otra sesión
  tag="cancel_test_$$_$RANDOM"
  ( $PSQLV "$1" -c "SET application_name='$tag'" -c "$2" 2>&1 | verdict > "$TMP/$tag.out" ) &
  bg=$!
  n=0
  while [ $n -lt 100 ]; do
    sleep 0.2
    r=$($PSQL "$1" -c "SELECT count(*) FROM pg_stat_activity WHERE application_name='$tag' AND state='active' AND query NOT LIKE 'SET%'" 2>/dev/null)
    [ "$r" = "1" ] && break
    n=$((n+1))
  done
  sleep 1
  $PSQL "$1" -c "SELECT pg_cancel_backend(pid) FROM pg_stat_activity WHERE application_name='$tag' AND state='active' AND query NOT LIKE 'SET%'" >/dev/null 2>&1
  wait $bg
  cat "$TMP/$tag.out"
}

rss_kb() { # contenedor -> suma del RSS (kB) de todos los procesos del servidor (postgres/main)
  docker exec "$1" sh -c 'for p in /proc/[0-9]*; do n=$(cat $p/comm 2>/dev/null); case "$n" in main*|postgres*) awk "/VmRSS/ {print \$2}" $p/status;; esac; done' 2>/dev/null | awk '{s+=$1} END {print s+0}'
}

# Sesión 1 larga sin cancelar mientras la sesión 2 cancela operaciones GEOS.
concurrent() { # etiqueta url -> escribe $TMP/etiqueta.conc
  label=$1; url=$2; cout=$TMP/$label.conc
  expected=$($PSQL "$url" -c "$MEDIUM")
  ( $PSQL "$url" -c "$MEDIUM" > "$TMP/$label.s1" 2>&1; date +%s > "$TMP/$label.s1end" ) &
  s1pid=$!
  sleep 1
  c1=$(run_timeout "$url" "$BUFFER")
  c2=$(run_timeout "$url" "$UNION")
  c3=$(run_cancel "$url" "$BUFFER")
  c4=$(run_cancel "$url" "$UNION")
  tcancels=$(date +%s)
  wait $s1pid
  got=$(cat "$TMP/$label.s1")
  s1end=$(cat "$TMP/$label.s1end")
  if [ "$got" = "$expected" ] && [ -n "$got" ]; then ok=OK; else ok="FALLA(obtuvo '$got', esperado '$expected')"; fi
  echo "dos sesiones: sesión1 (operación larga sin cancelar)=$ok; sesión2: timeout buffer=$c1 | timeout union=$c2 | cancel_backend buffer=$c3 | cancel_backend union=$c4" > "$cout"
  # La prueba solo vale si las cancelaciones ocurrieron mientras la sesión 1 seguía corriendo.
  if [ "$s1end" -lt "$tcancels" ]; then
    echo "FAIL $label: la sesión 1 terminó antes que las cancelaciones; sube MEDIUM_PTS (la prueba no es válida)"; FAIL=1
  fi
  echo "     $label: sesión 1 resultado=$got, terminó $((s1end-tcancels))s después de la última cancelación"
}

collect() { # etiqueta url -> escribe $TMP/etiqueta.txt
  label=$1; url=$2; out=$TMP/$label.txt; : > "$out"
  for case in buffer union; do
    eval sql=\$$(echo $case | tr a-z A-Z)
    t0=$(date +%s)
    v=$(run_timeout "$url" "$sql")
    t1=$(date +%s)
    echo "$case timeout: $v" >> "$out"
    [ $((t1-t0)) -gt 30 ] && { echo "FAIL $label $case: tardó $((t1-t0))s en cancelar"; FAIL=1; }
    echo "$case live: $(run_live "$url" "$sql")" >> "$out"
    echo "$case pg_cancel_backend: $(run_cancel "$url" "$sql")" >> "$out"
  done
  i=0
  while [ $i -lt 15 ]; do
    $PSQL "$url" -c "SET statement_timeout='100ms'" -c "$BUFFER" >/dev/null 2>&1
    i=$((i+1))
  done
  echo "tras 15 cancelaciones: $($PSQL "$url" -c "$LIVE" 2>&1)" >> "$out"
  concurrent "$label" "$url"
  cat "$TMP/$label.conc" >> "$out"
}

# Tendencia del RSS durante N cancelaciones de una operación (statement_timeout 1s,
# para que GEOS ya esté dentro del cálculo). Antes hace RSS_WARMUP cancelaciones que no
# cuentan: el asignador llena sus arenas y el RSS sube una vez aunque no haya fuga.
# Después toma una muestra cada 5 y compara la mediana de la primera mitad con la de la
# segunda. Devuelve "mediana1 mediana2 crecimiento_kB canceladas".
rss_cancels() { # contenedor url sql
  i=0; done_=0; samples=""
  while [ $i -lt $((RSS_WARMUP + RSS_CANCELS)) ]; do
    $PSQLV "$2" -c "SET statement_timeout='1s'" -c "$3" 2>&1 | verdict | grep -q CANCELADO && done_=$((done_+1))
    i=$((i+1))
    [ $i -gt "$RSS_WARMUP" ] && [ $(((i - RSS_WARMUP) % 5)) -eq 0 ] && samples="$samples $(rss_kb "$1")"
  done
  echo "$samples" | awk -v c="$done_" '
    function med(lo, hi,   k, j, t, n, v) {
      n = 0; for (k = lo; k <= hi; k++) v[++n] = $k + 0
      for (k = 2; k <= n; k++) for (j = k; j > 1 && v[j-1] > v[j]; j--) { t = v[j]; v[j] = v[j-1]; v[j-1] = t }
      return n % 2 ? v[(n+1)/2] : int((v[n/2] + v[n/2+1]) / 2)
    }
    { h = int(NF / 2); m1 = med(1, h); m2 = med(NF - h + 1, NF); print m1, m2, m2 - m1, c }'
}

# Modo rápido: solo la prueba de dos sesiones en pgrust (CANCEL_ONLY=concurrent).
if [ "$CANCEL_ONLY" = concurrent ]; then
  concurrent pgrust "$PGRUST"
  cat "$TMP/pgrust.conc"
  if grep -q "sesión1 (operación larga sin cancelar)=OK" "$TMP/pgrust.conc" && [ $FAIL -eq 0 ]; then
    echo "ok   dos sesiones"; exit 0
  fi
  echo "FAIL dos sesiones"; exit 1
fi

collect oracle "$ORACLE"
collect pgrust "$PGRUST"

echo "== oráculo"; cat "$TMP/oracle.txt"
echo "== pgrust";  cat "$TMP/pgrust.txt"

if diff "$TMP/oracle.txt" "$TMP/pgrust.txt" >/dev/null; then
  echo "ok   comportamiento idéntico al de PostGIS C"
else
  echo "FAIL el comportamiento difiere:"; diff "$TMP/oracle.txt" "$TMP/pgrust.txt"; FAIL=1
fi
if grep -q "POLYGON((1 0,0 -1,-1 0,0 1,1 0))" "$TMP/pgrust.txt"; then :; else echo "FAIL pgrust no respondió tras cancelar"; FAIL=1; fi
if grep -q "sesión1 (operación larga sin cancelar)=OK" "$TMP/pgrust.txt"; then
  echo "ok   dos sesiones: la cancelación de una sesión no corta la operación GEOS de la otra"
else
  echo "FAIL dos sesiones: la sesión 1 fue afectada por la cancelación de la sesión 2"; FAIL=1
fi

# Memoria (RSS total de los procesos del servidor, kB). Los dos servidores se miden a la
# vez; en cada uno las operaciones van una tras otra.
# ST_UnaryUnion va primero: lo que pierde ST_Buffer (abajo) deja el heap de pgrust, un solo
# proceso, fragmentado y su RSS seguiría moviéndose durante la medición siguiente.
echo "== memoria: tendencia del RSS en $RSS_CANCELS cancelaciones tras $RSS_WARMUP de calentamiento (kB: mediana 1.ª mitad, mediana 2.ª mitad, crecimiento)"
for op in UNION BUFFER; do
  eval sql=\$$op
  rss_cancels "$ORACLE_CONT" "$ORACLE" "$sql" > "$TMP/rss.oracle" &
  rss_cancels "$CONT" "$PGRUST" "$sql" > "$TMP/rss.pgrust"
  wait $!
  read -r m1 m2 g n < "$TMP/rss.oracle"; echo "oráculo ST_$op: $m1 $m2 $g"
  read -r m1 m2 g n < "$TMP/rss.pgrust"; echo "pgrust  ST_$op: $m1 $m2 $g"
  # Sin cancelaciones reales o sin lectura del RSS la medición no vale nada.
  if [ "$n" != $((RSS_WARMUP + RSS_CANCELS)) ] || [ "${m1:-0}" -le 0 ]; then
    echo "FAIL ST_$op: medición no válida (canceladas: $n, RSS: $m1 kB)"; FAIL=1
  fi
  eval G_$op=$g
done
# Entre las medianas de las dos mitades hay RSS_CANCELS/2 cancelaciones.
HALF=$((RSS_CANCELS / 2))
# ST_UnaryUnion no debe retener memoria: límite 400 kB por cancelación (10 MB con 50).
if [ "$G_UNION" -gt $((HALF * 400)) ]; then
  echo "FAIL ST_UnaryUnion retiene memoria al cancelarse (+${G_UNION} kB en $HALF cancelaciones)"; FAIL=1
fi
# ST_Buffer: fuga conocida de GEOS 3.14.1 (BufferBuilder::computeNodedEdges no libera el
# MCIndexNoder si el noding lanza InterruptedException). Se informa; falla solo si empeora
# más allá de lo medido (~6 MB por cancelación del caso de la prueba, límite 12 MB).
per=$((G_BUFFER / HALF))
echo "     ST_Buffer pgrust: ~${per} kB por cancelación (fuga de GEOS, ver deviations.md)"
[ "$per" -gt 12288 ] && { echo "FAIL ST_Buffer retiene más de 12 MB por cancelación"; FAIL=1; }

[ $FAIL -eq 0 ] && echo "cancel_test: TODO OK" || echo "cancel_test: HAY FALLOS"
exit $FAIL
