#!/bin/sh
# Lanza el binario pgrust del mismo nombre con la pila que necesitan los backends, que son
# hilos: el tamaño de pila de un hilo sale de RUST_MIN_STACK y del límite del proceso.
#
# `postgres -V` responde con la versión de los clientes de la imagen: pg_ctl compara la cadena
# completa (con el sufijo de Debian) y se niega a arrancar si no es idéntica a la suya.
name=$(basename "$0")
if [ "$name" = postgres ] && [ $# -eq 1 ] && [ "$1" = -V ]; then
  /usr/lib/postgresql/18/bin/pg_ctl --version | sed 's/^pg_ctl/postgres/'
  exit 0
fi
ulimit -s 65520 2>/dev/null || true
export RUST_MIN_STACK="${RUST_MIN_STACK:-33554432}"
exec "/usr/local/pgrust/bin/$name" "$@"
