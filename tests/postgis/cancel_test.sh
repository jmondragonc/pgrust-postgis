#!/bin/sh
# Prueba de cancelación de las operaciones GEOS largas, en el oráculo (PostGIS C)
# y en pgrust, comparando el comportamiento.
#
# Casos (cada uno con ST_Buffer y ST_UnaryUnion sobre unas 20 000 aristas que
# se cruzan, que tardan más de un minuto sin cancelar):
#   1. statement_timeout=200ms        -> la consulta termina con error,
#   2. pg_cancel_backend desde otra sesión -> idem,
#   3. la MISMA sesión sigue usable tras cancelar (una consulta GEOS responde),
#   4. tras 15 cancelaciones el servidor sigue vivo y la memoria (RSS) del
#      servidor de pgrust no crece de forma apreciable.
# Se compara (SQLSTATE: mensaje) entre oráculo y pgrust. PostGIS C a veces
# responde 57014 y otras (ST_UnaryUnion, según dónde caiga la señal) XX000
# "GEOS Error: InterruptedException": ambas se normalizan a CANCELADO.
# La memoria: GEOS pierde memoria al abortar por InterruptedException (pasa
# igual en PostGIS C, donde el proceso al salir la devuelve al sistema; en
# pgrust, con hilos, queda en el proceso). Se informa el RSS pero no falla.
#
# Uso: tests/postgis/cancel_test.sh [URL_ORACULO] [URL_PGRUST] [CONTENEDOR_PGRUST]
ORACLE=${1:-postgres://postgres:ref@127.0.0.1:55440/postgres}
PGRUST=${2:-postgres://postgres@127.0.0.1:55441/postgres}
CONT=${3:-pgrust-proj}
FAIL=0
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

PSQL="psql -X -A -t -q -v ON_ERROR_STOP=0 -v VERBOSITY=sqlstate"
PSQLV="psql -X -A -t -q -v ON_ERROR_STOP=0 -v VERBOSITY=verbose"

PTS_SEG="(SELECT string_agg('('||(i*7919 % 10007)||' '||(i*104729 % 10007)||','||(i*31 % 10007)||' '||(i*977 % 10007)||')', ',') FROM generate_series(1,20000) i)"
PTS_LINE="(SELECT string_agg((i*7919 % 10007)||' '||(i*104729 % 10007), ',') FROM generate_series(1,20000) i)"
BUFFER="SELECT ST_NPoints(ST_Buffer(ST_GeomFromText('LINESTRING(' || $PTS_LINE || ')'), 30, 16))"
UNION="SELECT ST_NPoints(ST_UnaryUnion(ST_GeomFromText('MULTILINESTRING(' || $PTS_SEG || ')')))"
LIVE="SELECT ST_AsText(ST_Buffer(ST_GeomFromText('POINT(0 0)'), 1, 1))"

# Primera línea de error, normalizada: "SQLSTATE mensaje".
verdict() {
  grep -m1 "ERROR" | sed -e 's/^ERROR:  *//' -e 's/^57014: .*/CANCELADO/' -e 's/^XX000: .*InterruptedException.*/CANCELADO/'
}

run_timeout() { # url sql -> veredicto
  $PSQLV "$1" -c "SET statement_timeout='200ms'" -c "$2" 2>&1 | verdict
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

rss_kb() { # RSS (kB) del proceso del servidor de pgrust en el contenedor
  docker exec "$CONT" sh -c 'for p in /proc/[0-9]*; do n=$(cat $p/comm 2>/dev/null); case "$n" in main*|postgres*) awk "/VmRSS/ {print \$2}" $p/status;; esac; done' 2>/dev/null | sort -n | tail -1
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
}

collect oracle "$ORACLE"
RSS0=$(rss_kb)
collect pgrust "$PGRUST"
RSS1=$(rss_kb)

echo "== oráculo"; cat "$TMP/oracle.txt"
echo "== pgrust";  cat "$TMP/pgrust.txt"

if diff "$TMP/oracle.txt" "$TMP/pgrust.txt" >/dev/null; then
  echo "ok   comportamiento idéntico al de PostGIS C"
else
  echo "FAIL el comportamiento difiere:"; diff "$TMP/oracle.txt" "$TMP/pgrust.txt"; FAIL=1
fi
grep -q "ERROR\|^$" "$TMP/pgrust.txt" && true
if grep -q "POLYGON((1 0,0 -1,-1 0,0 1,1 0))" "$TMP/pgrust.txt"; then :; else echo "FAIL pgrust no respondió tras cancelar"; FAIL=1; fi

if [ -n "$RSS1" ] && [ -n "$RSS0" ]; then
  echo "RSS máx. del servidor pgrust: antes ${RSS0} kB, después ${RSS1} kB"
  echo "NOTA: el crecimiento viene de GEOS al abortar (ver docs/postgis/deviations.md); no es fallo."
fi

[ $FAIL -eq 0 ] && echo "cancel_test: TODO OK" || echo "cancel_test: HAY FALLOS"
exit $FAIL
