-- generado por gen_gist.py
SELECT 'POINT(0 0)'::geometry && 'POINT(0 0)'::geometry
SELECT 'POINT(0 0)'::geometry && 'POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry && 'POINT(-1 2)'::geometry
SELECT 'POINT(0 0)'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0 0)'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0 0)'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0 0)'::geometry && 'POINT EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0 0)'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0 0)'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0 0)'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0 0)'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0 0)'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0 0)'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0 0)'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0 0)'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0 0)'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0 0)'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'POINT(0 0)'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1 1)'::geometry && 'POINT(0 0)'::geometry
SELECT 'POINT(1 1)'::geometry && 'POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry && 'POINT(-1 2)'::geometry
SELECT 'POINT(1 1)'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1 1)'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1 1)'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1 1)'::geometry && 'POINT EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1 1)'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1 1)'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1 1)'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1 1)'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1 1)'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1 1)'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1 1)'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1 1)'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1 1)'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1 1)'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'POINT(1 1)'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'POINT(-1 2)'::geometry && 'POINT(0 0)'::geometry
SELECT 'POINT(-1 2)'::geometry && 'POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry && 'POINT(-1 2)'::geometry
SELECT 'POINT(-1 2)'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(-1 2)'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(-1 2)'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(-1 2)'::geometry && 'POINT EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(-1 2)'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(-1 2)'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(-1 2)'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(-1 2)'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(-1 2)'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(-1 2)'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(-1 2)'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(-1 2)'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'POINT(-1 2)'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'POINT(0 0)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'POINT(-1 2)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'POINT EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'POINT(0 0)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'POINT(-1 2)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'POINT EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'POINT(0 0)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'POINT(-1 2)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'POINT EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'POINT EMPTY'::geometry && 'POINT(0 0)'::geometry
SELECT 'POINT EMPTY'::geometry && 'POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry && 'POINT(-1 2)'::geometry
SELECT 'POINT EMPTY'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT EMPTY'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'POINT EMPTY'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'POINT EMPTY'::geometry && 'POINT EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT EMPTY'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT EMPTY'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT EMPTY'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT EMPTY'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT EMPTY'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT EMPTY'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT EMPTY'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT EMPTY'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT EMPTY'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT EMPTY'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'POINT EMPTY'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'POINT(0 0)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'POINT EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'POINT(0 0)'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'POINT(-1 2)'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'POINT EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'POINT(0 0)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'POINT(-1 2)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'POINT EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'POINT(0 0)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'POINT(-1 2)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'POINT EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'POINT(0 0)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'POINT(-1 2)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'POINT EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'POINT(0 0)'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'POINT(-1 2)'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'POINT EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'POINT(0 0)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'POINT(-1 2)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'POINT EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'POINT(0 0)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'POINT(-1 2)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'POINT EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'POINT(0 0)'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'POINT(-1 2)'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'POINT EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'POINT(0 0)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'POINT(-1 2)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'POINT EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'POINT(0 0)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'POINT(-1 2)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'POINT EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'POINT(0 0)'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'POINT(-1 2)'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'POINT EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'POINT(0 0)'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'POINT(-1 2)'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'POINT EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'LINESTRING EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'POLYGON EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'POINT M (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'POINT(NaN 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry && 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'POINT(0 0)'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'POINT(1 1)'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'POINT EMPTY'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'POINT(0 0)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'POINT(-1 2)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'POINT EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'LINESTRING EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'POLYGON EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'POINT M (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'POINT(NaN 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &&& 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'POINT(0 0)'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'POINT(1 1)'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'POINT(-1 2)'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'POINT EMPTY'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'POINT(0 0)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'POINT(-1 2)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'POINT EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'LINESTRING EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'POLYGON EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'POINT M (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'POINT(NaN 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~ 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0 0)'::geometry @ 'POINT(0 0)'::geometry
SELECT 'POINT(0 0)'::geometry @ 'POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'POINT(0 0)'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0 0)'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0 0)'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0 0)'::geometry @ 'POINT EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0 0)'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0 0)'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0 0)'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0 0)'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0 0)'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0 0)'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0 0)'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0 0)'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0 0)'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0 0)'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'POINT(0 0)'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1 1)'::geometry @ 'POINT(0 0)'::geometry
SELECT 'POINT(1 1)'::geometry @ 'POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'POINT(1 1)'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1 1)'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1 1)'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1 1)'::geometry @ 'POINT EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1 1)'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1 1)'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1 1)'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1 1)'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1 1)'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1 1)'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1 1)'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1 1)'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1 1)'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1 1)'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'POINT(1 1)'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'POINT(0 0)'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'POINT EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'POINT(-1 2)'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'POINT(0 0)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'POINT EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'POINT(0 0)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'POINT EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'POINT(0 0)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'POINT EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'POINT EMPTY'::geometry @ 'POINT(0 0)'::geometry
SELECT 'POINT EMPTY'::geometry @ 'POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'POINT EMPTY'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT EMPTY'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT EMPTY'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT EMPTY'::geometry @ 'POINT EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT EMPTY'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT EMPTY'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT EMPTY'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT EMPTY'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT EMPTY'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT EMPTY'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT EMPTY'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT EMPTY'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT EMPTY'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT EMPTY'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'POINT EMPTY'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'POINT(0 0)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'POINT EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'POINT(0 0)'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'POINT EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'POINT(0 0)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'POINT EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'POINT(0 0)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'POINT EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'POINT(0 0)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'POINT EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'POINT(0 0)'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'POINT EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'POINT(0 0)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'POINT EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'POINT(0 0)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'POINT EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'POINT(0 0)'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'POINT EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'POINT(0 0)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'POINT EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'POINT(0 0)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'POINT EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'POINT(0 0)'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'POINT EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'POINT(0 0)'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'POINT(-1 2)'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'POINT EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'LINESTRING EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'POLYGON EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'POINT M (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'POINT(NaN 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry @ 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'POINT(0 0)'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'POINT(1 1)'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'POINT(-1 2)'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'POINT EMPTY'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'POINT(0 0)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'POINT(-1 2)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'POINT EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'LINESTRING EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'POLYGON EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'POINT M (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'POINT(NaN 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry ~= 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0 0)'::geometry << 'POINT(0 0)'::geometry
SELECT 'POINT(0 0)'::geometry << 'POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry << 'POINT(-1 2)'::geometry
SELECT 'POINT(0 0)'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0 0)'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0 0)'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0 0)'::geometry << 'POINT EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0 0)'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0 0)'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0 0)'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0 0)'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0 0)'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0 0)'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0 0)'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0 0)'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0 0)'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0 0)'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'POINT(0 0)'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1 1)'::geometry << 'POINT(0 0)'::geometry
SELECT 'POINT(1 1)'::geometry << 'POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry << 'POINT(-1 2)'::geometry
SELECT 'POINT(1 1)'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1 1)'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1 1)'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1 1)'::geometry << 'POINT EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1 1)'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1 1)'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1 1)'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1 1)'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1 1)'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1 1)'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1 1)'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1 1)'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1 1)'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1 1)'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'POINT(1 1)'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'POINT(-1 2)'::geometry << 'POINT(0 0)'::geometry
SELECT 'POINT(-1 2)'::geometry << 'POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry << 'POINT(-1 2)'::geometry
SELECT 'POINT(-1 2)'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(-1 2)'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(-1 2)'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(-1 2)'::geometry << 'POINT EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(-1 2)'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(-1 2)'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(-1 2)'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(-1 2)'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(-1 2)'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(-1 2)'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(-1 2)'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(-1 2)'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'POINT(-1 2)'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'POINT(0 0)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'POINT(-1 2)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'POINT EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'POINT(0 0)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'POINT(-1 2)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'POINT EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'POINT(0 0)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'POINT(-1 2)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'POINT EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'POINT EMPTY'::geometry << 'POINT(0 0)'::geometry
SELECT 'POINT EMPTY'::geometry << 'POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry << 'POINT(-1 2)'::geometry
SELECT 'POINT EMPTY'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT EMPTY'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'POINT EMPTY'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'POINT EMPTY'::geometry << 'POINT EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT EMPTY'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT EMPTY'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT EMPTY'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT EMPTY'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT EMPTY'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT EMPTY'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT EMPTY'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT EMPTY'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT EMPTY'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT EMPTY'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'POINT EMPTY'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'POINT(0 0)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'POINT EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'POINT(0 0)'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'POINT(-1 2)'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'POINT EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'POINT(0 0)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'POINT(-1 2)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'POINT EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'POINT(0 0)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'POINT(-1 2)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'POINT EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'POINT(0 0)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'POINT(-1 2)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'POINT EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'POINT(0 0)'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'POINT(-1 2)'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'POINT EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'POINT(0 0)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'POINT(-1 2)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'POINT EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'POINT(0 0)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'POINT(-1 2)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'POINT EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'POINT(0 0)'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'POINT(-1 2)'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'POINT EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'POINT(0 0)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'POINT(-1 2)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'POINT EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'POINT(0 0)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'POINT(-1 2)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'POINT EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'POINT(0 0)'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'POINT(-1 2)'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'POINT EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'POINT(0 0)'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'POINT(-1 2)'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'POINT EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'LINESTRING EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'POLYGON EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'POINT M (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'POINT(NaN 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry << 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0 0)'::geometry >> 'POINT(0 0)'::geometry
SELECT 'POINT(0 0)'::geometry >> 'POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'POINT(0 0)'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0 0)'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0 0)'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0 0)'::geometry >> 'POINT EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0 0)'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0 0)'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0 0)'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0 0)'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0 0)'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0 0)'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0 0)'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0 0)'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0 0)'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0 0)'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'POINT(0 0)'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1 1)'::geometry >> 'POINT(0 0)'::geometry
SELECT 'POINT(1 1)'::geometry >> 'POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'POINT(1 1)'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1 1)'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1 1)'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1 1)'::geometry >> 'POINT EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1 1)'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1 1)'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1 1)'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1 1)'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1 1)'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1 1)'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1 1)'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1 1)'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1 1)'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1 1)'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'POINT(1 1)'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'POINT(0 0)'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'POINT EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'POINT(-1 2)'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'POINT(0 0)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'POINT EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'POINT(0 0)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'POINT EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'POINT(0 0)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'POINT EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'POINT EMPTY'::geometry >> 'POINT(0 0)'::geometry
SELECT 'POINT EMPTY'::geometry >> 'POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'POINT EMPTY'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT EMPTY'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT EMPTY'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT EMPTY'::geometry >> 'POINT EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT EMPTY'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT EMPTY'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT EMPTY'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT EMPTY'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT EMPTY'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT EMPTY'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT EMPTY'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT EMPTY'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT EMPTY'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT EMPTY'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'POINT EMPTY'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'POINT(0 0)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'POINT EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'POINT(0 0)'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'POINT EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'POINT(0 0)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'POINT EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'POINT(0 0)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'POINT EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'POINT(0 0)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'POINT EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'POINT(0 0)'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'POINT EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'POINT(0 0)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'POINT EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'POINT(0 0)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'POINT EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'POINT(0 0)'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'POINT EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'POINT(0 0)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'POINT EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'POINT(0 0)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'POINT EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'POINT(0 0)'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'POINT EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'POINT(0 0)'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'POINT(-1 2)'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'POINT EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'POLYGON EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'POINT(NaN 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry >> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0 0)'::geometry &< 'POINT(0 0)'::geometry
SELECT 'POINT(0 0)'::geometry &< 'POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'POINT(0 0)'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0 0)'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0 0)'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0 0)'::geometry &< 'POINT EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0 0)'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0 0)'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0 0)'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0 0)'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0 0)'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0 0)'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0 0)'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0 0)'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0 0)'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0 0)'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'POINT(0 0)'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1 1)'::geometry &< 'POINT(0 0)'::geometry
SELECT 'POINT(1 1)'::geometry &< 'POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'POINT(1 1)'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1 1)'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1 1)'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1 1)'::geometry &< 'POINT EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1 1)'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1 1)'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1 1)'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1 1)'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1 1)'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1 1)'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1 1)'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1 1)'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1 1)'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1 1)'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'POINT(1 1)'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'POINT(0 0)'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'POINT EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'POINT(0 0)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'POINT EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'POINT(0 0)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'POINT EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'POINT(0 0)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'POINT EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'POINT EMPTY'::geometry &< 'POINT(0 0)'::geometry
SELECT 'POINT EMPTY'::geometry &< 'POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'POINT EMPTY'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT EMPTY'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'POINT EMPTY'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'POINT EMPTY'::geometry &< 'POINT EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT EMPTY'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT EMPTY'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT EMPTY'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT EMPTY'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT EMPTY'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT EMPTY'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT EMPTY'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT EMPTY'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT EMPTY'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT EMPTY'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'POINT EMPTY'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'POINT(0 0)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'POINT EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'POINT(0 0)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'POINT EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'POINT(0 0)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'POINT EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'POINT(0 0)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'POINT EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'POINT(0 0)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'POINT EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'POINT(0 0)'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'POINT EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'POINT(0 0)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'POINT EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'POINT(0 0)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'POINT EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'POINT(0 0)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'POINT EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'POINT(0 0)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'POINT EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'POINT(0 0)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'POINT EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'POINT(0 0)'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'POINT EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'POINT(0 0)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'POINT(-1 2)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'POINT EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'LINESTRING EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'POLYGON EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'POINT M (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'POINT(NaN 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &< 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0 0)'::geometry &> 'POINT(0 0)'::geometry
SELECT 'POINT(0 0)'::geometry &> 'POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'POINT(0 0)'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0 0)'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0 0)'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0 0)'::geometry &> 'POINT EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0 0)'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0 0)'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0 0)'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0 0)'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0 0)'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0 0)'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0 0)'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0 0)'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0 0)'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0 0)'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'POINT(0 0)'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1 1)'::geometry &> 'POINT(0 0)'::geometry
SELECT 'POINT(1 1)'::geometry &> 'POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'POINT(1 1)'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1 1)'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1 1)'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1 1)'::geometry &> 'POINT EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1 1)'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1 1)'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1 1)'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1 1)'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1 1)'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1 1)'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1 1)'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1 1)'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1 1)'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1 1)'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'POINT(1 1)'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'POINT(0 0)'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'POINT EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'POINT(0 0)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'POINT EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'POINT(0 0)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'POINT EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'POINT(0 0)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'POINT EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'POINT EMPTY'::geometry &> 'POINT(0 0)'::geometry
SELECT 'POINT EMPTY'::geometry &> 'POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'POINT EMPTY'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT EMPTY'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT EMPTY'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT EMPTY'::geometry &> 'POINT EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT EMPTY'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT EMPTY'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT EMPTY'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT EMPTY'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT EMPTY'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT EMPTY'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT EMPTY'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT EMPTY'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT EMPTY'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT EMPTY'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'POINT EMPTY'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'POINT(0 0)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'POINT EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'POINT(0 0)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'POINT EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'POINT(0 0)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'POINT EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'POINT(0 0)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'POINT EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'POINT(0 0)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'POINT EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'POINT(0 0)'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'POINT EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'POINT(0 0)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'POINT EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'POINT(0 0)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'POINT EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'POINT(0 0)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'POINT EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'POINT(0 0)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'POINT EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'POINT(0 0)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'POINT EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'POINT(0 0)'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'POINT EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'POINT(0 0)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'POINT(-1 2)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'POINT EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'POLYGON EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'POINT(NaN 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'POINT(0 0)'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'POINT(1 1)'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'POINT(-1 2)'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'POINT EMPTY'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'POINT(0 0)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'POINT(-1 2)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'POINT EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'POLYGON EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'POINT(NaN 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'POINT(0 0)'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'POINT(1 1)'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'POINT(-1 2)'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'POINT EMPTY'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'POINT(0 0)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'POINT(-1 2)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'POINT EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'POLYGON EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'POINT(NaN 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |>> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'POINT(0 0)'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'POINT(1 1)'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'POINT(-1 2)'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'POINT EMPTY'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'POINT(0 0)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'POINT(-1 2)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'POINT EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'LINESTRING EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'POLYGON EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'POINT M (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'POINT(NaN 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry &<| 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'POINT(0 0)'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'POINT(1 1)'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'POINT(-1 2)'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'POINT EMPTY'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'POINT(0 0)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'POINT(-1 2)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'POINT EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'POLYGON EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'POINT(NaN 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry |&> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'POINT(0 0)'::geometry <#> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'POINT(1 1)'::geometry <#> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'POINT(-1 2)'::geometry <#> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'POINT(1e10 -1e10)'::geometry <#> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'POINT(0.1 0.1)'::geometry <#> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'POINT(1.0000001 1)'::geometry <#> 'POINT(Infinity 1)'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'POINT EMPTY'::geometry <#> 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,1 1)'::geometry <#> 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(0 0,0 5)'::geometry <#> 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING(-3 -3,3 3)'::geometry <#> 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING EMPTY'::geometry <#> 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry <#> 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry <#> 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry <#> 'POINT(Infinity 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'POLYGON EMPTY'::geometry <#> 'POINT(Infinity 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'MULTIPOINT(0 0,5 5)'::geometry <#> 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 3)'::geometry <#> 'POINT(Infinity 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'POINT Z (1 2 -3)'::geometry <#> 'POINT(Infinity 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'LINESTRING Z (0 0 0,1 1 1)'::geometry <#> 'POINT(Infinity 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'POINT M (1 2 3)'::geometry <#> 'POINT(Infinity 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'POINT ZM (1 2 3 4)'::geometry <#> 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POINT(1 1)'::geometry <#> 'POINT(Infinity 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry <#> 'POINT(Infinity 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry <#> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'POINT(NaN 1)'::geometry <#> 'POINT(Infinity 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'POINT(0 0)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'POINT(-1 2)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'POINT(1e10 -1e10)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'POINT(0.1 0.1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'POINT(1.0000001 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'POINT EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'LINESTRING(0 0,1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'LINESTRING(0 0,0 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'LINESTRING(-3 -3,3 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'LINESTRING EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'POLYGON((0 0,0 10,10 10,10 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'POLYGON((2 2,2 4,4 4,4 2,2 2))'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'POLYGON((20 20,20 30,30 30,30 20,20 20))'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'POLYGON EMPTY'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'MULTIPOINT(0 0,5 5)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'POINT Z (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'POINT Z (1 2 -3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'LINESTRING Z (0 0 0,1 1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'POINT M (1 2 3)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'POINT ZM (1 2 3 4)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'SRID=4326;POINT(1 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'SRID=4326;POLYGON((0 0,0 1,1 1,1 0,0 0))'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,5 5))'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'POINT(NaN 1)'::geometry
SELECT 'POINT(Infinity 1)'::geometry <#> 'POINT(Infinity 1)'::geometry
