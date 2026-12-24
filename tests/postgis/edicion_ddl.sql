-- Disparador cache_bbox, extensiones de índice y funciones de catálogo sobre
-- tablas reales. Todo dentro de una transacción que se revierte. Comparar la
-- salida de `psql -X -A -f edicion_ddl.sql` contra el PostGIS de referencia.
\set ON_ERROR_ROLLBACK on
\set VERBOSITY terse
BEGIN;
CREATE SCHEMA f3e_tmp;
SET LOCAL search_path = f3e_tmp, public;
CREATE TABLE t (id int, g geometry, x int);
CREATE TRIGGER bb BEFORE INSERT OR UPDATE ON t FOR EACH ROW EXECUTE FUNCTION postgis_cache_bbox('g');
INSERT INTO t VALUES (1, 'POINT(1 2)', 0), (2, 'LINESTRING(0 0,5 5)', 0), (3, NULL, 0), (4, 'POINT EMPTY', 0),
    (5, postgis_dropbbox('POLYGON((0 0,1 0,1 1,0 0))'), 0);
SELECT id, postgis_hasbbox(g), ST_MemSize(g), ST_AsText(g) FROM t ORDER BY id;
UPDATE t SET g = 'SRID=4326;POINT(7 8)', x = 1 WHERE id = 1;
SELECT id, postgis_hasbbox(g), ST_MemSize(g), ST_AsEWKT(g), x FROM t WHERE id = 1;
CREATE TABLE u (g geometry, n int);
CREATE TRIGGER a1 AFTER INSERT ON u FOR EACH ROW EXECUTE FUNCTION postgis_cache_bbox('g');
INSERT INTO u VALUES ('POINT(1 1)', 1);
DROP TRIGGER a1 ON u;
CREATE TRIGGER a2 BEFORE INSERT ON u FOR EACH STATEMENT EXECUTE FUNCTION postgis_cache_bbox('g');
INSERT INTO u VALUES ('POINT(1 1)', 1);
DROP TRIGGER a2 ON u;
CREATE TRIGGER a3 BEFORE DELETE ON u FOR EACH ROW EXECUTE FUNCTION postgis_cache_bbox('g');
DELETE FROM u;
DROP TRIGGER a3 ON u;
CREATE TRIGGER a4 BEFORE INSERT ON u FOR EACH ROW EXECUTE FUNCTION postgis_cache_bbox('nope');
INSERT INTO u VALUES ('POINT(1 1)', 1);
DROP TRIGGER a4 ON u;
CREATE TRIGGER a5 BEFORE INSERT ON u FOR EACH ROW EXECUTE FUNCTION postgis_cache_bbox('n');
INSERT INTO u VALUES ('POINT(1 1)', 1);
DROP TRIGGER a5 ON u;
CREATE TRIGGER a6 BEFORE INSERT ON u FOR EACH ROW EXECUTE FUNCTION postgis_cache_bbox();
INSERT INTO u VALUES ('POINT(1 1)', 1);
DROP TRIGGER a6 ON u;
SELECT postgis_cache_bbox();
SELECT count(*) FROM u;

-- extensiones
CREATE TABLE e (g geometry, h geometry);
SELECT _postgis_index_extent('e', 'g');
SELECT ST_FindExtent('f3e_tmp', 'e', 'g');
INSERT INTO e SELECT ST_MakePoint(i, -i * 2), ST_MakePoint(i, i) FROM generate_series(1, 2000) i;
INSERT INTO e VALUES ('LINESTRING(-7 -3,900.123456789 4000.5)', NULL), (NULL, NULL), ('POINT EMPTY', NULL);
SELECT ST_FindExtent('e', 'g');
SELECT ST_FindExtent('f3e_tmp', 'e', 'g');
SELECT _postgis_index_extent('e', 'g');
CREATE INDEX ON e USING gist (g);
CREATE INDEX ON e USING gist (h gist_geometry_ops_nd);
SELECT _postgis_index_extent('e', 'g');
SELECT _postgis_index_extent('e', 'h');
SELECT _postgis_index_extent('e', 'nope');
SELECT _postgis_index_extent(0::regclass, 'g');

-- columnas de geometría
CREATE TABLE c (id int);
SELECT AddGeometryColumn('c', 'g1', 4326, 'POINT', 2);
SELECT AddGeometryColumn('f3e_tmp', 'c', 'g2', 3857, 'LINESTRINGM', 3, false);
SELECT AddGeometryColumn('', 'f3e_tmp', 'c', 'g3', 0, 'GEOMETRY', 4);
SELECT AddGeometryColumn('c', 'bad', 4326, 'NOPE', 2);
SELECT AddGeometryColumn('c', 'bad', 4326, 'POINT', 5);
SELECT AddGeometryColumn('c', 'bad', 999999, 'POINT', 2);
SELECT f_table_schema, f_table_name, f_geometry_column, coord_dimension, srid, type
  FROM geometry_columns WHERE f_table_schema = 'f3e_tmp' AND f_table_name = 'c' ORDER BY 3;
SELECT find_srid('f3e_tmp', 'c', 'g1'), find_srid('', 'c', 'g2');
SELECT find_srid('f3e_tmp', 'c', 'nope');
SELECT UpdateGeometrySRID('c', 'g1', 4269);
SELECT UpdateGeometrySRID('f3e_tmp', 'c', 'g2', 4326);
SELECT find_srid('f3e_tmp', 'c', 'g1'), find_srid('f3e_tmp', 'c', 'g2');
SELECT DropGeometryColumn('c', 'g3');
SELECT DropGeometryColumn('f3e_tmp', 'c', 'nope');
CREATE TABLE p (g geometry);
INSERT INTO p VALUES ('SRID=4326;POINT Z (1 2 3)');
SELECT Populate_Geometry_Columns('p'::regclass);
CREATE TABLE p2 (g geometry);
INSERT INTO p2 VALUES ('LINESTRING(0 0,1 1)');
SELECT Populate_Geometry_Columns('p2'::regclass, false);
SELECT f_table_name, coord_dimension, srid, type FROM geometry_columns
  WHERE f_table_schema = 'f3e_tmp' AND f_table_name IN ('p', 'p2') ORDER BY 1;
CREATE TABLE gg (g geography(PointZ, 4326));
SELECT f_table_name, f_geography_column, coord_dimension, srid, type FROM geography_columns
  WHERE f_table_schema = 'f3e_tmp';
SELECT DropGeometryTable('p2');
SELECT DropGeometryTable('f3e_tmp', 'c');
SELECT DropGeometryTable('nope');
ROLLBACK;
