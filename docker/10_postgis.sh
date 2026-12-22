#!/bin/bash
# Igual que la imagen oficial, pero solo con postgis: topology y tiger no están portadas.
set -e
export PGUSER="$POSTGRES_USER"

psql -v ON_ERROR_STOP=1 --no-psqlrc --dbname="$POSTGRES_DB" <<-'EOSQL'
	CREATE DATABASE template_postgis IS_TEMPLATE true;
EOSQL

for DB in template_postgis "$POSTGRES_DB"; do
	echo "Loading PostGIS extension into $DB"
	psql -v ON_ERROR_STOP=1 --no-psqlrc --dbname="$DB" -c 'CREATE EXTENSION IF NOT EXISTS postgis'
done
