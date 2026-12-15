-- generado por gen_transform.py
SELECT postgis_proj_version()
SELECT postgis_proj_compiled_version()
SELECT ST_AsHEXEWKB(ST_Transform(ST_Transform(ST_Transform(ST_GeomFromEWKT('SRID=4326;POINT(-77.03 -12.04)'),3857),32718),4326))
SELECT count(*), sum(ST_X(ST_Transform(ST_SetSRID(ST_Point(-77+i*0.01,-12),4326),32718))) FROM generate_series(1,200) i
SELECT sum(ST_NPoints(ST_Transform(ST_Buffer(ST_SetSRID(ST_Point(-77.03+i*0.001,-12.04),4326),0.01),32718))) FROM generate_series(1,60) i
SELECT ST_AsText(ST_Transform(ST_SetSRID(ST_Point(-77.03,-12.04),4326),srid),0) FROM (VALUES (32718),(3857),(24892),(4269)) v(srid) ORDER BY srid
SELECT ST_X(ST_Transform(ST_SetSRID(ST_Point(-77.03,-12.04),4326),32718)) = ST_X(ST_Transform(ST_SetSRID(ST_Point(-77.03,-12.04),4326),32718))
SELECT ST_AsHEXEWKB(ST_Transform(ST_GeomFromEWKT('SRID=4326;POINT(1 1)'),99999))
SELECT ST_AsHEXEWKB(ST_Transform(ST_GeomFromEWKT('SRID=4326;POINT(1 1)'),3857))
CREATE TEMP TABLE _t AS SELECT 1 AS x; SELECT ST_AsHEXEWKB(ST_Transform(ST_GeomFromEWKT('SRID=4326;POINT(-77.03 -12.04)'),3857))
WITH p AS (SELECT ST_GeomFromEWKT('SRID=4326;POINT(-77.03 -12.04)') AS geom) SELECT ST_AsHEXEWKB(ST_Transform(geom,32718)) FROM p
SELECT ST_Distance(ST_Transform(ST_GeomFromEWKT('SRID=4326;POINT(-77.03 -12.04)'),32718),ST_Transform(ST_GeomFromEWKT('SRID=4326;POINT(-77.1 -12.1)'),32718))
SELECT ST_Area(ST_Transform(ST_GeomFromEWKT('SRID=4326;POLYGON((-77.06 -12.08,-77.0 -12.08,-77.0 -12.02,-77.06 -12.02,-77.06 -12.08))'),32718))
SELECT ST_Length(ST_Transform(ST_GeomFromEWKT('SRID=4326;LINESTRING(-77.1 -12.1,-77.0 -12.0,-76.9 -12.05)'),32718))
SELECT ST_Intersects(ST_Transform(ST_GeomFromEWKT('SRID=4326;POINT(-77.03 -12.04)'),32718),ST_Transform(ST_GeomFromEWKT('SRID=4326;POLYGON((-77.06 -12.08,-77.0 -12.08,-77.0 -12.02,-77.06 -12.02,-77.06 -12.08))'),32718))
SELECT ST_AsEWKT(ST_Transform(ST_Buffer(ST_Transform(ST_GeomFromEWKT('SRID=4326;POINT(-77.03 -12.04)'),32718),500),4326),6)
SELECT ST_AsHEXEWKB(ST_Transform(ST_Buffer(ST_Transform(ST_GeomFromEWKT('SRID=4326;POINT(-77.03 -12.04)'),32718),500),4326))
