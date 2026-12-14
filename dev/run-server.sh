#!/bin/sh
# Levanta un servidor pgrust en Docker con el build release de dev/build.sh.
#   dev/run-server.sh            arranca en 127.0.0.1:55441 (usuario postgres, trust)
#   dev/run-server.sh stop       detiene y borra el contenedor
#   dev/run-server.sh logs       muestra el log del servidor
# Requiere haber compilado antes:  dev/build.sh
set -e
cd "$(dirname "$0")/.."
NAME=${PGRUST_NAME:-pgrust-pg}
PORT=${PGRUST_PORT:-55441}

case "${1:-start}" in
stop)
  docker rm -f "$NAME" >/dev/null 2>&1 || true
  echo "contenedor $NAME eliminado"
  exit 0
  ;;
logs)
  docker logs "$NAME"
  exit 0
  ;;
esac

docker rm -f "$NAME" >/dev/null 2>&1 || true
docker build -q -t pgrust-dev-geos dev >/dev/null

# --no-locale + UTF8: igual que el oráculo con locale C. El stack grande es
# necesario porque los backends son hilos y el parser recursivo lo exige.
docker run -d --name "$NAME" --user postgres \
  -v "$PWD":/src -v "${PGRUST_TARGET_VOL:-pgrust-target-t13}":/src/target \
  -p 127.0.0.1:"$PORT":5432 \
  pgrust-dev-geos sh -c '
    set -e
    BIN=/src/target/release
    rm -rf /tmp/pgdata && mkdir -p /tmp/pgdata
    $BIN/initdb -D /tmp/pgdata/db --no-locale --encoding UTF8 -U postgres >/tmp/initdb.log 2>&1 || { cat /tmp/initdb.log; exit 1; }
    echo "host all all 0.0.0.0/0 trust" >> /tmp/pgdata/db/pg_hba.conf
    ulimit -s 65520
    export RUST_MIN_STACK=33554432
    exec $BIN/postgres -D /tmp/pgdata/db -p 5432 -c listen_addresses=* -c io_method=sync -c max_stack_depth=60000
  ' >/dev/null

# Espera a que acepte conexiones.
i=0
while [ $i -lt 60 ]; do
  if PGPASSWORD= psql -h 127.0.0.1 -p "$PORT" -U postgres -Atc 'select 1' postgres >/dev/null 2>&1; then
    echo "pgrust listo en 127.0.0.1:$PORT"
    exit 0
  fi
  i=$((i + 1))
  sleep 1
done
echo "el servidor no arrancó; log:" >&2
docker logs "$NAME" >&2 || true
exit 1
