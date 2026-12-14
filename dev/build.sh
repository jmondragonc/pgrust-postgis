#!/bin/sh
# Corre un comando en el contenedor de desarrollo (caché de target y cargo en volúmenes).
# Uso: dev/build.sh ["comando"]   (por defecto compila postgres + initdb en release)
set -e
cd "$(dirname "$0")/.."
docker build -q -t pgrust-dev-geos dev >/dev/null
docker run --rm -v "$PWD":/src -v "${PGRUST_TARGET_VOL:-pgrust-target-t13}":/src/target -v pgrust-cargo:/usr/local/cargo/registry \
  -e CARGO_BUILD_JOBS=14 pgrust-dev-geos sh -c "${1:-cargo build --release --locked -p main_main -p initdb}"
