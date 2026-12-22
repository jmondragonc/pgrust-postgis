#!/bin/sh
# Construye la imagen pgrust-postgis con el build release de dev/build.sh.
# Uso: docker/build-image.sh [etiqueta]     (por defecto pgrust-postgis:18-3.6)
#   PGRUST_TARGET_VOL  volumen con el build (el mismo de dev/build.sh)
set -e
cd "$(dirname "$0")"
TAG=${1:-pgrust-postgis:18-3.6}
CTX=$(mktemp -d)
trap 'rm -rf "$CTX"' EXIT
cp Dockerfile wrapper.sh 10_postgis.sh "$CTX/"
mkdir "$CTX/bin"
docker run --rm -v "${PGRUST_TARGET_VOL:-pgrust-target-t13}":/t:ro pgrust-dev \
  tar -C /t/release -cf - postgres initdb share | tar -C "$CTX/bin" -xf -
docker build -t "$TAG" "$CTX"
