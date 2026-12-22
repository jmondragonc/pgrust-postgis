# Imagen pgrust-postgis: reemplazo directo de postgis/postgis:18-3.6 con el servidor pgrust.
# Se construye con docker/build-image.sh (el contexto lleva los binarios ya compilados).
#
# Conserva de la imagen oficial el entrypoint, los clientes (psql, pg_dump, pg_ctl...) y las
# mismas GEOS 3.14.1 / PROJ 9.8.1 contra las que se verifica el contrib.
FROM postgis/postgis:18-3.6

COPY bin/ /usr/local/pgrust/bin/
COPY wrapper.sh /usr/local/pgrust/wrapper.sh
COPY 10_postgis.sh /docker-entrypoint-initdb.d/10_postgis.sh

# `postgres` e `initdb` pasan a ser pgrust también para quien use la ruta completa (pg_ctl).
RUN set -eu; \
    chmod 0755 /usr/local/pgrust/wrapper.sh /usr/local/pgrust/bin/postgres /usr/local/pgrust/bin/initdb \
      /docker-entrypoint-initdb.d/10_postgis.sh; \
    for b in postgres initdb; do \
      rm -f /usr/lib/postgresql/18/bin/$b; \
      ln -s /usr/local/pgrust/wrapper.sh /usr/lib/postgresql/18/bin/$b; \
    done; \
    rm -f /usr/local/bin/update-postgis.sh; \
    printf '%s\n' '' '# pgrust-postgis: valores con los que se verifica este servidor' \
      'io_method = sync' 'max_stack_depth = 60000kB' "listen_addresses = '*'" \
      "unix_socket_directories = '/var/run/postgresql'" \
      >> /usr/local/pgrust/bin/share/postgresql.conf.sample; \
    postgres -V; initdb -V
