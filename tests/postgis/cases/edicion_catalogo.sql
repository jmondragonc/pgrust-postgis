-- generado por gen_edicion.py
SELECT postgis_version()
SELECT postgis_lib_version()
SELECT postgis_liblwgeom_version()
SELECT postgis_lib_revision()
SELECT postgis_lib_build_date()
SELECT postgis_scripts_installed()
SELECT postgis_scripts_released()
SELECT postgis_scripts_build_date()
SELECT postgis_svn_version()
SELECT postgis_geos_version()
SELECT postgis_geos_compiled_version()
SELECT postgis_libjson_version()
SELECT postgis_proj_version()
SELECT postgis_proj_compiled_version()
SELECT _postgis_scripts_pgsql_version()
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('POINT EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('POINT EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('POINT(0 0)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('POINT(0 0)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('POINT(-170 10)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('POINT(-170 10)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('POINT(190 -5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('POINT(190 -5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('POINT Z (1 2 3)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('POINT Z (1 2 3)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('POINT M (4 5 6)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('POINT M (4 5 6)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('POINT ZM (-1 -2 -3 -4)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('POINT ZM (-1 -2 -3 -4)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('SRID=4326;POINT(181 45)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('SRID=4326;POINT(181 45)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('POINT(1e300 -1e-300)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('POINT(1e300 -1e-300)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('POINT(10 10)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('POINT(10 10)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('MULTIPOINT EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('MULTIPOINT EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('MULTIPOINT((0 0))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('MULTIPOINT((0 0))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('LINESTRING EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('LINESTRING EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('LINESTRING(0 0,1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('LINESTRING(0 0,1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('LINESTRING(0 0,1 1,2 0)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('LINESTRING(0 0,1 1,2 0)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('LINESTRING(0 0,0 0)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('LINESTRING(0 0,0 0)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('LINESTRING(5 0,5 10)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('LINESTRING(5 0,5 10)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('MULTILINESTRING EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('MULTILINESTRING EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('MULTILINESTRING((0 0,1 1))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('MULTILINESTRING((0 0,1 1))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('POLYGON EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('POLYGON EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('MULTIPOLYGON EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('MULTIPOLYGON EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('TRIANGLE EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('TRIANGLE EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('TIN EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('TIN EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('POLYHEDRALSURFACE EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('POLYHEDRALSURFACE EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('GEOMETRYCOLLECTION EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('GEOMETRYCOLLECTION EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('CIRCULARSTRING(0 0,1 1,2 0)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('CIRCULARSTRING(0 0,1 1,2 0)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('CIRCULARSTRING EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('CIRCULARSTRING EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_noop('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT postgis_geos_noop('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry) AS g OFFSET 0) q
SELECT * FROM postgis_srs('EPSG','4326')
SELECT * FROM postgis_srs('EPSG','3857')
SELECT * FROM postgis_srs('EPSG','4269')
SELECT * FROM postgis_srs('EPSG','32718')
SELECT * FROM postgis_srs('EPSG','2000')
SELECT * FROM postgis_srs('EPSG','3035')
SELECT * FROM postgis_srs('EPSG','5773')
SELECT * FROM postgis_srs('EPSG','7415')
SELECT * FROM postgis_srs('EPSG','4978')
SELECT * FROM postgis_srs('EPSG','nope')
SELECT * FROM postgis_srs('EPSG','')
SELECT * FROM postgis_srs('EPSG','99999999')
SELECT * FROM postgis_srs('ESRI','102100')
SELECT * FROM postgis_srs('ESRI','54009')
SELECT * FROM postgis_srs('IAU_2015','49900')
SELECT * FROM postgis_srs('epsg','4326')
SELECT * FROM postgis_srs('NOPE','1')
SELECT count(*), md5(string_agg(c, ',')) FROM postgis_srs_codes('EPSG') c
SELECT count(*), md5(string_agg(c, ',')) FROM postgis_srs_codes('ESRI') c
SELECT count(*), md5(string_agg(c, ',')) FROM postgis_srs_codes('IAU_2015') c
SELECT count(*), md5(string_agg(c, ',')) FROM postgis_srs_codes('OGC') c
SELECT count(*), md5(string_agg(c, ',')) FROM postgis_srs_codes('NOPE') c
SELECT count(*), md5(string_agg(c, ',')) FROM postgis_srs_codes('') c
SELECT * FROM postgis_srs_codes('EPSG') LIMIT 5
SELECT count(*), md5(string_agg(t::text, ',')) FROM postgis_srs_all() t
SELECT auth_srid, ST_AsText(point_sw), ST_AsText(point_ne), md5(srtext || proj4text || srname) FROM postgis_srs_search('SRID=4326;POINT(-77 -12)')
SELECT auth_srid, ST_AsText(point_sw), ST_AsText(point_ne), md5(srtext || proj4text || srname) FROM postgis_srs_search('SRID=4326;LINESTRING(-77 -12,-76 -11)')
SELECT auth_srid, ST_AsText(point_sw), ST_AsText(point_ne), md5(srtext || proj4text || srname) FROM postgis_srs_search('SRID=4326;POLYGON((2 48,3 48,3 49,2 49,2 48))')
SELECT auth_srid, ST_AsText(point_sw), ST_AsText(point_ne), md5(srtext || proj4text || srname) FROM postgis_srs_search('SRID=4326;POINT(0 0)')
SELECT auth_srid, ST_AsText(point_sw), ST_AsText(point_ne), md5(srtext || proj4text || srname) FROM postgis_srs_search('SRID=4326;POINT(179 -17)')
SELECT auth_srid, ST_AsText(point_sw), ST_AsText(point_ne), md5(srtext || proj4text || srname) FROM postgis_srs_search('SRID=4326;LINESTRING(-180 -90,180 90)')
SELECT count(*), md5(string_agg(auth_srid, ',')) FROM postgis_srs_search('SRID=3857;POINT(-8571600 -1348000)')
SELECT count(*), md5(string_agg(auth_srid, ',')) FROM postgis_srs_search('SRID=4326;POINT(-77 -12)','ESRI')
SELECT get_proj4_from_srid(4326), get_proj4_from_srid(3857), get_proj4_from_srid(0), get_proj4_from_srid(123456)
