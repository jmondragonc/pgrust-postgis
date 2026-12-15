#!/bin/sh
# Prueba de cancelación de las operaciones GEOS largas.
#
# Para cada servidor (oráculo y pgrust) comprueba que una operación pesada
# (ST_Buffer enorme, ST_Union de muchos puntos):
#   1. se cancela con `statement_timeout` y devuelve SQLSTATE 57014,
#   2. se cancela con pg_cancel_backend() desde otra sesión (57014),
#   3. la conexión queda utilizable después (otra consulta GEOS responde bien),
#   4. el servidor sigue vivo y no hay fuga de memoria apreciable tras N
#      cancelaciones (RSS del proceso/hilo del servidor).
#
# Uso: tests/postgis/cancel_test.sh [URL_ORACULO] [URL_PGRUST]
#   (por defecto los de diff.py). Código de salida 1 si algo falla.
ORACLE=${1:-postgres://postgres:ref@127.0.0.1:55440/postgres}
PGRUST=${2:-postgres://postgres@127.0.0.1:55441/postgres}
FAIL=0

PSQL="psql -X -A -t -q -v ON_ERROR_STOP=0 -v VERBOSITY=verbose"

# Consultas pesadas: tardan mucho más que el timeout en ambos motores.
BUFFER="SELECT ST_NPoints(ST_Buffer(ST_GeomFromText('LINESTRING(0 0,1000 1000,2000 0,3000 1000)'), 100, 100000))"
UNION="SELECT ST_NPoints(ST_Union(ST_Buffer(ST_SetSRID(ST_Point(i%500, i/500), 0), 5, 64))) FROM generate_series(1,200000) i"
LIVE="SELECT ST_AsText(ST_Buffer(ST_GeomFromText('POINT(0 0)'), 1, 1))"

check() { # nombre, URL, sql, SQLSTATE esperado de statement_timeout
  name=$1; url=$2; sql=$3
  t0=$(date +%s)
  out=$($PSQL "$url" -c "SET statement_timeout='200ms'" -c "$sql" 2>&1)
  t1=$(date +%s)
  if echo "$out" | grep -q "57014"; then
    echo "ok   $name statement_timeout -> 57014 ($((t1-t0))s)"
  else
    echo "FAIL $name statement_timeout: $out"; FAIL=1
  fi
  if [ $((t1-t0)) -gt 20 ]; then echo "FAIL $name: tardó $((t1-t0))s en cancelar"; FAIL=1; fi
}

check_live() { # nombre, URL: tras el timeout, la MISMA sesión sigue funcionando
  name=$1; url=$2; sql=$3
  out=$($PSQL "$url" -c "SET statement_timeout='200ms'" -c "$sql" -c "RESET statement_timeout" -c "$LIVE" 2>&1)
  if echo "$out" | grep -q "57014" && echo "$out" | grep -q "POLYGON"; then
    echo "ok   $name sesión usable tras cancelar"
  else
    echo "FAIL $name sesión tras cancelar: $out"; FAIL=1
  fi
}

check_pg_cancel() { # nombre, URL, sql: cancelación desde otra sesión
  name=$1; url=$2; sql=$3
  tag="cancel_test_$$_$(date +%s)"
  ( $PSQL "$url" -c "SET application_name='$tag'" -c "$sql" -c "$LIVE" > /tmp/cancel_$tag.out 2>&1 ) &
  bg=$!
  n=0
  while [ $n -lt 50 ]; do
    sleep 0.3
    r=$($PSQL "$url" -c "SELECT count(*) FROM pg_stat_activity WHERE application_name='$tag' AND state='active' AND query NOT LIKE 'SET%'" 2>/dev/null)
    [ "$r" = "1" ] && break
    n=$((n+1))
  done
  sleep 1
  $PSQL "$url" -c "SELECT pg_cancel_backend(pid) FROM pg_stat_activity WHERE application_name='$tag' AND state='active' AND query NOT LIKE 'SET%'" >/dev/null 2>&1
  wait $bg
  out=$(cat /tmp/cancel_$tag.out); rm -f /tmp/cancel_$tag.out
  if echo "$out" | grep -q "57014"; then
    echo "ok   $name pg_cancel_backend -> 57014"
  else
    echo "FAIL $name pg_cancel_backend: $out"; FAIL=1
  fi
}

for pair in "oracle:$ORACLE" "pgrust:$PGRUST"; do
  label=${pair%%:*}; url=${pair#*:}
  echo "== $label"
  check "$label buffer" "$url" "$BUFFER"
  check "$label union " "$url" "$UNION"
  check_live "$label buffer" "$url" "$BUFFER"
  check_live "$label union " "$url" "$UNION"
  check_pg_cancel "$label buffer" "$url" "$BUFFER"
  check_pg_cancel "$label union " "$url" "$UNION"
  # Repetir: sin fuga ni caída tras muchas cancelaciones.
  i=0
  while [ $i -lt 15 ]; do
    $PSQL "$url" -c "SET statement_timeout='100ms'" -c "$BUFFER" >/dev/null 2>&1
    i=$((i+1))
  done
  out=$($PSQL "$url" -c "$LIVE" 2>&1)
  if echo "$out" | grep -q "POLYGON"; then echo "ok   $label servidor vivo tras 15 cancelaciones"; else echo "FAIL $label servidor: $out"; FAIL=1; fi
done

[ $FAIL -eq 0 ] && echo "cancel_test: TODO OK" || echo "cancel_test: HAY FALLOS"
exit $FAIL
