-- generado por gen_edicion.py
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT EMPTY'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT EMPTY'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT EMPTY'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT EMPTY'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT EMPTY'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT EMPTY'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT EMPTY'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT EMPTY'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT EMPTY'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT EMPTY'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT EMPTY'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT EMPTY'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT EMPTY'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POINT EMPTY'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POINT EMPTY'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POINT EMPTY'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POINT EMPTY'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT EMPTY'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POINT EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT EMPTY'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT EMPTY'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT EMPTY'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT EMPTY'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT EMPTY'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT(0 0)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT(0 0)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT(0 0)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT(0 0)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT(0 0)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT(0 0)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT(0 0)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT(0 0)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT(0 0)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT(0 0)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT(0 0)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT(0 0)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT(0 0)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POINT(0 0)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POINT(0 0)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POINT(0 0)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POINT(0 0)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(0 0)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POINT(0 0)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(0 0)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(0 0)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(0 0)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(0 0)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(0 0)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT(-170 10)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT(-170 10)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT(-170 10)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT(-170 10)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT(-170 10)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT(-170 10)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT(-170 10)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT(-170 10)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT(-170 10)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT(-170 10)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT(-170 10)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT(-170 10)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT(-170 10)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POINT(-170 10)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POINT(-170 10)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POINT(-170 10)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POINT(-170 10)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(-170 10)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POINT(-170 10)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(-170 10)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(-170 10)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(-170 10)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(-170 10)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(-170 10)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT(190 -5)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT(190 -5)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT(190 -5)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT(190 -5)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT(190 -5)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT(190 -5)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT(190 -5)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT(190 -5)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT(190 -5)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT(190 -5)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT(190 -5)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT(190 -5)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT(190 -5)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POINT(190 -5)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POINT(190 -5)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POINT(190 -5)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POINT(190 -5)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(190 -5)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POINT(190 -5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(190 -5)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(190 -5)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(190 -5)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(190 -5)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(190 -5)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT Z (1 2 3)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT Z (1 2 3)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT Z (1 2 3)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT Z (1 2 3)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT Z (1 2 3)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT Z (1 2 3)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT Z (1 2 3)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT Z (1 2 3)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT Z (1 2 3)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT Z (1 2 3)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT Z (1 2 3)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT Z (1 2 3)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT Z (1 2 3)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POINT Z (1 2 3)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POINT Z (1 2 3)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POINT Z (1 2 3)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POINT Z (1 2 3)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT Z (1 2 3)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POINT Z (1 2 3)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT Z (1 2 3)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT Z (1 2 3)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT Z (1 2 3)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT Z (1 2 3)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT Z (1 2 3)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT M (4 5 6)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT M (4 5 6)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT M (4 5 6)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT M (4 5 6)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT M (4 5 6)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT M (4 5 6)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT M (4 5 6)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT M (4 5 6)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT M (4 5 6)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT M (4 5 6)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT M (4 5 6)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT M (4 5 6)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT M (4 5 6)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POINT M (4 5 6)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POINT M (4 5 6)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POINT M (4 5 6)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POINT M (4 5 6)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT M (4 5 6)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POINT M (4 5 6)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT M (4 5 6)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT M (4 5 6)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT M (4 5 6)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT M (4 5 6)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT M (4 5 6)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT ZM (-1 -2 -3 -4)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT ZM (-1 -2 -3 -4)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT ZM (-1 -2 -3 -4)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT ZM (-1 -2 -3 -4)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT ZM (-1 -2 -3 -4)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (-1 -2 -3 -4)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (-1 -2 -3 -4)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (-1 -2 -3 -4)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (-1 -2 -3 -4)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (-1 -2 -3 -4)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT ZM (-1 -2 -3 -4)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT ZM (-1 -2 -3 -4)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT ZM (-1 -2 -3 -4)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POINT ZM (-1 -2 -3 -4)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POINT ZM (-1 -2 -3 -4)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POINT ZM (-1 -2 -3 -4)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POINT ZM (-1 -2 -3 -4)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-1 -2 -3 -4)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POINT ZM (-1 -2 -3 -4)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-1 -2 -3 -4)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-1 -2 -3 -4)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-1 -2 -3 -4)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-1 -2 -3 -4)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-1 -2 -3 -4)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('SRID=4326;POINT(181 45)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('SRID=4326;POINT(181 45)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('SRID=4326;POINT(181 45)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('SRID=4326;POINT(181 45)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('SRID=4326;POINT(181 45)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('SRID=4326;POINT(181 45)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('SRID=4326;POINT(181 45)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('SRID=4326;POINT(181 45)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('SRID=4326;POINT(181 45)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('SRID=4326;POINT(181 45)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('SRID=4326;POINT(181 45)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('SRID=4326;POINT(181 45)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('SRID=4326;POINT(181 45)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('SRID=4326;POINT(181 45)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('SRID=4326;POINT(181 45)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('SRID=4326;POINT(181 45)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('SRID=4326;POINT(181 45)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('SRID=4326;POINT(181 45)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('SRID=4326;POINT(181 45)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('SRID=4326;POINT(181 45)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('SRID=4326;POINT(181 45)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('SRID=4326;POINT(181 45)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('SRID=4326;POINT(181 45)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('SRID=4326;POINT(181 45)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT(1e300 -1e-300)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT(1e300 -1e-300)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT(1e300 -1e-300)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT(1e300 -1e-300)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT(1e300 -1e-300)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT(1e300 -1e-300)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT(1e300 -1e-300)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT(1e300 -1e-300)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT(1e300 -1e-300)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT(1e300 -1e-300)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT(1e300 -1e-300)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT(1e300 -1e-300)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT(1e300 -1e-300)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POINT(1e300 -1e-300)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POINT(1e300 -1e-300)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POINT(1e300 -1e-300)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POINT(1e300 -1e-300)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(1e300 -1e-300)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POINT(1e300 -1e-300)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(1e300 -1e-300)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(1e300 -1e-300)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(1e300 -1e-300)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(1e300 -1e-300)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(1e300 -1e-300)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT(10 10)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT(10 10)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT(10 10)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT(10 10)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT(10 10)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT(10 10)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT(10 10)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT(10 10)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT(10 10)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT(10 10)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT(10 10)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT(10 10)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT(10 10)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POINT(10 10)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POINT(10 10)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POINT(10 10)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POINT(10 10)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(10 10)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POINT(10 10)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(10 10)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(10 10)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(10 10)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(10 10)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT(10 10)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT EMPTY'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT EMPTY'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT EMPTY'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT EMPTY'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT EMPTY'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT EMPTY'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT EMPTY'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT EMPTY'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT EMPTY'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT EMPTY'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT EMPTY'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT EMPTY'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT EMPTY'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOINT EMPTY'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOINT EMPTY'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOINT EMPTY'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOINT EMPTY'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT EMPTY'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOINT EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT EMPTY'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT EMPTY'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT EMPTY'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT EMPTY'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT EMPTY'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT((0 0))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT((0 0))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT((0 0))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT((0 0))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT((0 0))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT((0 0))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT((0 0))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT((0 0))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT((0 0))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT((0 0))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT((0 0))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT((0 0))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT((0 0))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOINT((0 0))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOINT((0 0))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOINT((0 0))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOINT((0 0))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT((0 0))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOINT((0 0))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT((0 0))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT((0 0))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT((0 0))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT((0 0))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT((0 0))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT((0 0),EMPTY,(5 5))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT Z ((-1 0 1),(200 1 2))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING EMPTY'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING EMPTY'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING EMPTY'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING EMPTY'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING EMPTY'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING EMPTY'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING EMPTY'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING EMPTY'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING EMPTY'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING EMPTY'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING EMPTY'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING EMPTY'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING EMPTY'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('LINESTRING EMPTY'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('LINESTRING EMPTY'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('LINESTRING EMPTY'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('LINESTRING EMPTY'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING EMPTY'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('LINESTRING EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING EMPTY'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING EMPTY'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING EMPTY'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING EMPTY'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING EMPTY'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING(0 0,1 1)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING(0 0,1 1)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING(0 0,1 1)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING(0 0,1 1)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING(0 0,1 1)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0 0,1 1)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0 0,1 1)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0 0,1 1)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0 0,1 1)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0 0,1 1)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING(0 0,1 1)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING(0 0,1 1)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING(0 0,1 1)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('LINESTRING(0 0,1 1)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('LINESTRING(0 0,1 1)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('LINESTRING(0 0,1 1)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('LINESTRING(0 0,1 1)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,1 1)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('LINESTRING(0 0,1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,1 1)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,1 1)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,1 1)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,1 1)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,1 1)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING(0 0,1 1,2 0)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING(0 0,1 1,2 0)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING(0 0,1 1,2 0)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING(0 0,1 1,2 0)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING(0 0,1 1,2 0)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0 0,1 1,2 0)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0 0,1 1,2 0)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0 0,1 1,2 0)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0 0,1 1,2 0)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0 0,1 1,2 0)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING(0 0,1 1,2 0)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING(0 0,1 1,2 0)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING(0 0,1 1,2 0)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('LINESTRING(0 0,1 1,2 0)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('LINESTRING(0 0,1 1,2 0)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('LINESTRING(0 0,1 1,2 0)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('LINESTRING(0 0,1 1,2 0)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,1 1,2 0)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('LINESTRING(0 0,1 1,2 0)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,1 1,2 0)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,1 1,2 0)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,1 1,2 0)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,1 1,2 0)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,1 1,2 0)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(-10 0,10 0,10 10,-10 10)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING Z (0 0 1,5 5 2,10 0 3)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING M (0 0 7,3 0 8,3 3 9)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING ZM (0 0 1 2,3 4 5 6)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('SRID=4326;LINESTRING(170 0,190 10,200 0)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING(0 0,0 0)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING(0 0,0 0)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING(0 0,0 0)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING(0 0,0 0)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING(0 0,0 0)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0 0,0 0)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0 0,0 0)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0 0,0 0)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0 0,0 0)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0 0,0 0)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING(0 0,0 0)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING(0 0,0 0)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING(0 0,0 0)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('LINESTRING(0 0,0 0)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('LINESTRING(0 0,0 0)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('LINESTRING(0 0,0 0)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('LINESTRING(0 0,0 0)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,0 0)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('LINESTRING(0 0,0 0)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,0 0)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,0 0)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,0 0)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,0 0)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,0 0)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,10 0,10 10,0 10,0 0)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING(5 0,5 10)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING(5 0,5 10)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING(5 0,5 10)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING(5 0,5 10)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING(5 0,5 10)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(5 0,5 10)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(5 0,5 10)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(5 0,5 10)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(5 0,5 10)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(5 0,5 10)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING(5 0,5 10)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING(5 0,5 10)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING(5 0,5 10)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('LINESTRING(5 0,5 10)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('LINESTRING(5 0,5 10)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('LINESTRING(5 0,5 10)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('LINESTRING(5 0,5 10)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(5 0,5 10)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('LINESTRING(5 0,5 10)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(5 0,5 10)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(5 0,5 10)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(5 0,5 10)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(5 0,5 10)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(5 0,5 10)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING EMPTY'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING EMPTY'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING EMPTY'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTILINESTRING EMPTY'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTILINESTRING EMPTY'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING EMPTY'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING EMPTY'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING EMPTY'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING EMPTY'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING EMPTY'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING EMPTY'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING EMPTY'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING EMPTY'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTILINESTRING EMPTY'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTILINESTRING EMPTY'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTILINESTRING EMPTY'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTILINESTRING EMPTY'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING EMPTY'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTILINESTRING EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING EMPTY'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING EMPTY'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING EMPTY'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING EMPTY'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING EMPTY'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING((0 0,1 1))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING((0 0,1 1))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING((0 0,1 1))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTILINESTRING((0 0,1 1))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTILINESTRING((0 0,1 1))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING((0 0,1 1))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING((0 0,1 1))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING((0 0,1 1))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING((0 0,1 1))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING((0 0,1 1))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING((0 0,1 1))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING((0 0,1 1))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING((0 0,1 1))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTILINESTRING((0 0,1 1))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTILINESTRING((0 0,1 1))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTILINESTRING((0 0,1 1))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTILINESTRING((0 0,1 1))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING((0 0,1 1))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTILINESTRING((0 0,1 1))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING((0 0,1 1))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING((0 0,1 1))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING((0 0,1 1))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING((0 0,1 1))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING((0 0,1 1))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING(EMPTY,(1 1,8 8))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON EMPTY'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON EMPTY'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON EMPTY'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYGON EMPTY'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYGON EMPTY'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON EMPTY'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON EMPTY'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON EMPTY'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON EMPTY'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON EMPTY'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON EMPTY'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON EMPTY'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON EMPTY'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POLYGON EMPTY'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POLYGON EMPTY'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POLYGON EMPTY'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POLYGON EMPTY'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON EMPTY'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POLYGON EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON EMPTY'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON EMPTY'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON EMPTY'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON EMPTY'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON EMPTY'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON((0 0,0 4,4 4,4 0,0 0))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON((0 0,0 4,4 4,4 0,0 0),(1 1,2 1,2 2,1 2,1 1))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON EMPTY'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON EMPTY'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON EMPTY'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON EMPTY'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON EMPTY'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON EMPTY'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON EMPTY'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON EMPTY'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON EMPTY'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON EMPTY'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON EMPTY'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON EMPTY'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON EMPTY'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOLYGON EMPTY'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOLYGON EMPTY'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOLYGON EMPTY'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOLYGON EMPTY'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON EMPTY'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOLYGON EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON EMPTY'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON EMPTY'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON EMPTY'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON EMPTY'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON EMPTY'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON(((0 0,0 4,4 4,4 0,0 0)),((10 10,10 12,12 12,12 10,10 10)))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TRIANGLE((0 0,0 3,3 0,0 0))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TRIANGLE((0 0,3 0,0 3,0 0))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('TRIANGLE EMPTY'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('TRIANGLE EMPTY'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('TRIANGLE EMPTY'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('TRIANGLE EMPTY'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('TRIANGLE EMPTY'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('TRIANGLE EMPTY'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('TRIANGLE EMPTY'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('TRIANGLE EMPTY'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('TRIANGLE EMPTY'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('TRIANGLE EMPTY'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('TRIANGLE EMPTY'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('TRIANGLE EMPTY'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('TRIANGLE EMPTY'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('TRIANGLE EMPTY'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('TRIANGLE EMPTY'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('TRIANGLE EMPTY'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('TRIANGLE EMPTY'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TRIANGLE EMPTY'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('TRIANGLE EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TRIANGLE EMPTY'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TRIANGLE EMPTY'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TRIANGLE EMPTY'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TRIANGLE EMPTY'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TRIANGLE EMPTY'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('TIN EMPTY'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('TIN EMPTY'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('TIN EMPTY'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('TIN EMPTY'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('TIN EMPTY'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('TIN EMPTY'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('TIN EMPTY'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('TIN EMPTY'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('TIN EMPTY'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('TIN EMPTY'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('TIN EMPTY'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('TIN EMPTY'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('TIN EMPTY'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('TIN EMPTY'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('TIN EMPTY'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('TIN EMPTY'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('TIN EMPTY'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TIN EMPTY'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('TIN EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TIN EMPTY'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TIN EMPTY'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TIN EMPTY'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TIN EMPTY'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('TIN EMPTY'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYHEDRALSURFACE EMPTY'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYHEDRALSURFACE EMPTY'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYHEDRALSURFACE EMPTY'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYHEDRALSURFACE EMPTY'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYHEDRALSURFACE EMPTY'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYHEDRALSURFACE EMPTY'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYHEDRALSURFACE EMPTY'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYHEDRALSURFACE EMPTY'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYHEDRALSURFACE EMPTY'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYHEDRALSURFACE EMPTY'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYHEDRALSURFACE EMPTY'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYHEDRALSURFACE EMPTY'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYHEDRALSURFACE EMPTY'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POLYHEDRALSURFACE EMPTY'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POLYHEDRALSURFACE EMPTY'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POLYHEDRALSURFACE EMPTY'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POLYHEDRALSURFACE EMPTY'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYHEDRALSURFACE EMPTY'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POLYHEDRALSURFACE EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYHEDRALSURFACE EMPTY'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYHEDRALSURFACE EMPTY'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYHEDRALSURFACE EMPTY'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYHEDRALSURFACE EMPTY'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYHEDRALSURFACE EMPTY'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION EMPTY'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION EMPTY'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION EMPTY'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('GEOMETRYCOLLECTION EMPTY'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('GEOMETRYCOLLECTION EMPTY'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION EMPTY'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION EMPTY'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION EMPTY'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION EMPTY'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION EMPTY'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION EMPTY'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION EMPTY'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION EMPTY'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('GEOMETRYCOLLECTION EMPTY'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('GEOMETRYCOLLECTION EMPTY'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('GEOMETRYCOLLECTION EMPTY'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('GEOMETRYCOLLECTION EMPTY'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION EMPTY'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('GEOMETRYCOLLECTION EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION EMPTY'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION EMPTY'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION EMPTY'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION EMPTY'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION EMPTY'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((0 0,0 4,4 4,4 0,0 0)))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('CIRCULARSTRING(0 0,1 1,2 0)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('CIRCULARSTRING(0 0,1 1,2 0)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('CIRCULARSTRING(0 0,1 1,2 0)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('CIRCULARSTRING(0 0,1 1,2 0)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('CIRCULARSTRING(0 0,1 1,2 0)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('CIRCULARSTRING(0 0,1 1,2 0)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('CIRCULARSTRING(0 0,1 1,2 0)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('CIRCULARSTRING(0 0,1 1,2 0)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('CIRCULARSTRING(0 0,1 1,2 0)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('CIRCULARSTRING(0 0,1 1,2 0)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('CIRCULARSTRING(0 0,1 1,2 0)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('CIRCULARSTRING(0 0,1 1,2 0)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('CIRCULARSTRING(0 0,1 1,2 0)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('CIRCULARSTRING(0 0,1 1,2 0)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('CIRCULARSTRING(0 0,1 1,2 0)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('CIRCULARSTRING(0 0,1 1,2 0)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('CIRCULARSTRING(0 0,1 1,2 0)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('CIRCULARSTRING(0 0,1 1,2 0)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('CIRCULARSTRING(0 0,1 1,2 0)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('CIRCULARSTRING(0 0,1 1,2 0)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('CIRCULARSTRING(0 0,1 1,2 0)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('CIRCULARSTRING(0 0,1 1,2 0)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('CIRCULARSTRING(0 0,1 1,2 0)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('CIRCULARSTRING(0 0,1 1,2 0)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('CIRCULARSTRING EMPTY'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('CIRCULARSTRING EMPTY'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('CIRCULARSTRING EMPTY'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('CIRCULARSTRING EMPTY'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('CIRCULARSTRING EMPTY'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('CIRCULARSTRING EMPTY'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('CIRCULARSTRING EMPTY'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('CIRCULARSTRING EMPTY'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('CIRCULARSTRING EMPTY'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('CIRCULARSTRING EMPTY'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('CIRCULARSTRING EMPTY'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('CIRCULARSTRING EMPTY'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('CIRCULARSTRING EMPTY'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('CIRCULARSTRING EMPTY'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('CIRCULARSTRING EMPTY'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('CIRCULARSTRING EMPTY'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('CIRCULARSTRING EMPTY'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('CIRCULARSTRING EMPTY'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('CIRCULARSTRING EMPTY'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('CIRCULARSTRING EMPTY'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('CIRCULARSTRING EMPTY'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('CIRCULARSTRING EMPTY'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('CIRCULARSTRING EMPTY'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('CIRCULARSTRING EMPTY'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('COMPOUNDCURVE((0 0,1 1),(1 1,2 2))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('CURVEPOLYGON((0 0,0 5,5 5,0 0))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON M (((-17.16549222549592 3.96895694930436 14,-9.634 -14 0,14.1 16 -15,-17.16549222549592 3.96895694930436 14)))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON M (((-17.16549222549592 3.96895694930436 14,-9.634 -14 0,14.1 16 -15,-17.16549222549592 3.96895694930436 14)))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON M (((-17.16549222549592 3.96895694930436 14,-9.634 -14 0,14.1 16 -15,-17.16549222549592 3.96895694930436 14)))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON M (((-17.16549222549592 3.96895694930436 14,-9.634 -14 0,14.1 16 -15,-17.16549222549592 3.96895694930436 14)))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON M (((-17.16549222549592 3.96895694930436 14,-9.634 -14 0,14.1 16 -15,-17.16549222549592 3.96895694930436 14)))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON M (((-17.16549222549592 3.96895694930436 14,-9.634 -14 0,14.1 16 -15,-17.16549222549592 3.96895694930436 14)))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON M (((-17.16549222549592 3.96895694930436 14,-9.634 -14 0,14.1 16 -15,-17.16549222549592 3.96895694930436 14)))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON M (((-17.16549222549592 3.96895694930436 14,-9.634 -14 0,14.1 16 -15,-17.16549222549592 3.96895694930436 14)))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON M (((-17.16549222549592 3.96895694930436 14,-9.634 -14 0,14.1 16 -15,-17.16549222549592 3.96895694930436 14)))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON M (((-17.16549222549592 3.96895694930436 14,-9.634 -14 0,14.1 16 -15,-17.16549222549592 3.96895694930436 14)))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON M (((-17.16549222549592 3.96895694930436 14,-9.634 -14 0,14.1 16 -15,-17.16549222549592 3.96895694930436 14)))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON M (((-17.16549222549592 3.96895694930436 14,-9.634 -14 0,14.1 16 -15,-17.16549222549592 3.96895694930436 14)))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON M (((-17.16549222549592 3.96895694930436 14,-9.634 -14 0,14.1 16 -15,-17.16549222549592 3.96895694930436 14)))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOLYGON M (((-17.16549222549592 3.96895694930436 14,-9.634 -14 0,14.1 16 -15,-17.16549222549592 3.96895694930436 14)))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOLYGON M (((-17.16549222549592 3.96895694930436 14,-9.634 -14 0,14.1 16 -15,-17.16549222549592 3.96895694930436 14)))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOLYGON M (((-17.16549222549592 3.96895694930436 14,-9.634 -14 0,14.1 16 -15,-17.16549222549592 3.96895694930436 14)))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOLYGON M (((-17.16549222549592 3.96895694930436 14,-9.634 -14 0,14.1 16 -15,-17.16549222549592 3.96895694930436 14)))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON M (((-17.16549222549592 3.96895694930436 14,-9.634 -14 0,14.1 16 -15,-17.16549222549592 3.96895694930436 14)))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOLYGON M (((-17.16549222549592 3.96895694930436 14,-9.634 -14 0,14.1 16 -15,-17.16549222549592 3.96895694930436 14)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON M (((-17.16549222549592 3.96895694930436 14,-9.634 -14 0,14.1 16 -15,-17.16549222549592 3.96895694930436 14)))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON M (((-17.16549222549592 3.96895694930436 14,-9.634 -14 0,14.1 16 -15,-17.16549222549592 3.96895694930436 14)))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON M (((-17.16549222549592 3.96895694930436 14,-9.634 -14 0,14.1 16 -15,-17.16549222549592 3.96895694930436 14)))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON M (((-17.16549222549592 3.96895694930436 14,-9.634 -14 0,14.1 16 -15,-17.16549222549592 3.96895694930436 14)))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON M (((-17.16549222549592 3.96895694930436 14,-9.634 -14 0,14.1 16 -15,-17.16549222549592 3.96895694930436 14)))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT ((-16 -16),(5 14),(16 -13.535150756949212),(1 -15),(17.7 18))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT ((-16 -16),(5 14),(16 -13.535150756949212),(1 -15),(17.7 18))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT ((-16 -16),(5 14),(16 -13.535150756949212),(1 -15),(17.7 18))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT ((-16 -16),(5 14),(16 -13.535150756949212),(1 -15),(17.7 18))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT ((-16 -16),(5 14),(16 -13.535150756949212),(1 -15),(17.7 18))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((-16 -16),(5 14),(16 -13.535150756949212),(1 -15),(17.7 18))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((-16 -16),(5 14),(16 -13.535150756949212),(1 -15),(17.7 18))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((-16 -16),(5 14),(16 -13.535150756949212),(1 -15),(17.7 18))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((-16 -16),(5 14),(16 -13.535150756949212),(1 -15),(17.7 18))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((-16 -16),(5 14),(16 -13.535150756949212),(1 -15),(17.7 18))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT ((-16 -16),(5 14),(16 -13.535150756949212),(1 -15),(17.7 18))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT ((-16 -16),(5 14),(16 -13.535150756949212),(1 -15),(17.7 18))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT ((-16 -16),(5 14),(16 -13.535150756949212),(1 -15),(17.7 18))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOINT ((-16 -16),(5 14),(16 -13.535150756949212),(1 -15),(17.7 18))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOINT ((-16 -16),(5 14),(16 -13.535150756949212),(1 -15),(17.7 18))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOINT ((-16 -16),(5 14),(16 -13.535150756949212),(1 -15),(17.7 18))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOINT ((-16 -16),(5 14),(16 -13.535150756949212),(1 -15),(17.7 18))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((-16 -16),(5 14),(16 -13.535150756949212),(1 -15),(17.7 18))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOINT ((-16 -16),(5 14),(16 -13.535150756949212),(1 -15),(17.7 18))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((-16 -16),(5 14),(16 -13.535150756949212),(1 -15),(17.7 18))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((-16 -16),(5 14),(16 -13.535150756949212),(1 -15),(17.7 18))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((-16 -16),(5 14),(16 -13.535150756949212),(1 -15),(17.7 18))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((-16 -16),(5 14),(16 -13.535150756949212),(1 -15),(17.7 18))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((-16 -16),(5 14),(16 -13.535150756949212),(1 -15),(17.7 18))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING ZM (9 0 -3 11,16 -12 8.892389861908331 19,-7.543476075397457 6 -8 -15,0.2 3.336540951603677 -10 20,-9 8.72629817801521 -20 9.291,6.056 9 19.94573957335713 -11)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING ZM (9 0 -3 11,16 -12 8.892389861908331 19,-7.543476075397457 6 -8 -15,0.2 3.336540951603677 -10 20,-9 8.72629817801521 -20 9.291,6.056 9 19.94573957335713 -11)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING ZM (9 0 -3 11,16 -12 8.892389861908331 19,-7.543476075397457 6 -8 -15,0.2 3.336540951603677 -10 20,-9 8.72629817801521 -20 9.291,6.056 9 19.94573957335713 -11)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING ZM (9 0 -3 11,16 -12 8.892389861908331 19,-7.543476075397457 6 -8 -15,0.2 3.336540951603677 -10 20,-9 8.72629817801521 -20 9.291,6.056 9 19.94573957335713 -11)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING ZM (9 0 -3 11,16 -12 8.892389861908331 19,-7.543476075397457 6 -8 -15,0.2 3.336540951603677 -10 20,-9 8.72629817801521 -20 9.291,6.056 9 19.94573957335713 -11)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING ZM (9 0 -3 11,16 -12 8.892389861908331 19,-7.543476075397457 6 -8 -15,0.2 3.336540951603677 -10 20,-9 8.72629817801521 -20 9.291,6.056 9 19.94573957335713 -11)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING ZM (9 0 -3 11,16 -12 8.892389861908331 19,-7.543476075397457 6 -8 -15,0.2 3.336540951603677 -10 20,-9 8.72629817801521 -20 9.291,6.056 9 19.94573957335713 -11)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING ZM (9 0 -3 11,16 -12 8.892389861908331 19,-7.543476075397457 6 -8 -15,0.2 3.336540951603677 -10 20,-9 8.72629817801521 -20 9.291,6.056 9 19.94573957335713 -11)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING ZM (9 0 -3 11,16 -12 8.892389861908331 19,-7.543476075397457 6 -8 -15,0.2 3.336540951603677 -10 20,-9 8.72629817801521 -20 9.291,6.056 9 19.94573957335713 -11)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING ZM (9 0 -3 11,16 -12 8.892389861908331 19,-7.543476075397457 6 -8 -15,0.2 3.336540951603677 -10 20,-9 8.72629817801521 -20 9.291,6.056 9 19.94573957335713 -11)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING ZM (9 0 -3 11,16 -12 8.892389861908331 19,-7.543476075397457 6 -8 -15,0.2 3.336540951603677 -10 20,-9 8.72629817801521 -20 9.291,6.056 9 19.94573957335713 -11)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING ZM (9 0 -3 11,16 -12 8.892389861908331 19,-7.543476075397457 6 -8 -15,0.2 3.336540951603677 -10 20,-9 8.72629817801521 -20 9.291,6.056 9 19.94573957335713 -11)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING ZM (9 0 -3 11,16 -12 8.892389861908331 19,-7.543476075397457 6 -8 -15,0.2 3.336540951603677 -10 20,-9 8.72629817801521 -20 9.291,6.056 9 19.94573957335713 -11)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('LINESTRING ZM (9 0 -3 11,16 -12 8.892389861908331 19,-7.543476075397457 6 -8 -15,0.2 3.336540951603677 -10 20,-9 8.72629817801521 -20 9.291,6.056 9 19.94573957335713 -11)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('LINESTRING ZM (9 0 -3 11,16 -12 8.892389861908331 19,-7.543476075397457 6 -8 -15,0.2 3.336540951603677 -10 20,-9 8.72629817801521 -20 9.291,6.056 9 19.94573957335713 -11)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('LINESTRING ZM (9 0 -3 11,16 -12 8.892389861908331 19,-7.543476075397457 6 -8 -15,0.2 3.336540951603677 -10 20,-9 8.72629817801521 -20 9.291,6.056 9 19.94573957335713 -11)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('LINESTRING ZM (9 0 -3 11,16 -12 8.892389861908331 19,-7.543476075397457 6 -8 -15,0.2 3.336540951603677 -10 20,-9 8.72629817801521 -20 9.291,6.056 9 19.94573957335713 -11)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING ZM (9 0 -3 11,16 -12 8.892389861908331 19,-7.543476075397457 6 -8 -15,0.2 3.336540951603677 -10 20,-9 8.72629817801521 -20 9.291,6.056 9 19.94573957335713 -11)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('LINESTRING ZM (9 0 -3 11,16 -12 8.892389861908331 19,-7.543476075397457 6 -8 -15,0.2 3.336540951603677 -10 20,-9 8.72629817801521 -20 9.291,6.056 9 19.94573957335713 -11)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING ZM (9 0 -3 11,16 -12 8.892389861908331 19,-7.543476075397457 6 -8 -15,0.2 3.336540951603677 -10 20,-9 8.72629817801521 -20 9.291,6.056 9 19.94573957335713 -11)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING ZM (9 0 -3 11,16 -12 8.892389861908331 19,-7.543476075397457 6 -8 -15,0.2 3.336540951603677 -10 20,-9 8.72629817801521 -20 9.291,6.056 9 19.94573957335713 -11)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING ZM (9 0 -3 11,16 -12 8.892389861908331 19,-7.543476075397457 6 -8 -15,0.2 3.336540951603677 -10 20,-9 8.72629817801521 -20 9.291,6.056 9 19.94573957335713 -11)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING ZM (9 0 -3 11,16 -12 8.892389861908331 19,-7.543476075397457 6 -8 -15,0.2 3.336540951603677 -10 20,-9 8.72629817801521 -20 9.291,6.056 9 19.94573957335713 -11)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING ZM (9 0 -3 11,16 -12 8.892389861908331 19,-7.543476075397457 6 -8 -15,0.2 3.336540951603677 -10 20,-9 8.72629817801521 -20 9.291,6.056 9 19.94573957335713 -11)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING (7.7 12,11.6 8,-6 -16,-11.633 12,17 6,-6 8.2)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING (7.7 12,11.6 8,-6 -16,-11.633 12,17 6,-6 8.2)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING (7.7 12,11.6 8,-6 -16,-11.633 12,17 6,-6 8.2)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING (7.7 12,11.6 8,-6 -16,-11.633 12,17 6,-6 8.2)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING (7.7 12,11.6 8,-6 -16,-11.633 12,17 6,-6 8.2)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (7.7 12,11.6 8,-6 -16,-11.633 12,17 6,-6 8.2)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (7.7 12,11.6 8,-6 -16,-11.633 12,17 6,-6 8.2)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (7.7 12,11.6 8,-6 -16,-11.633 12,17 6,-6 8.2)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (7.7 12,11.6 8,-6 -16,-11.633 12,17 6,-6 8.2)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (7.7 12,11.6 8,-6 -16,-11.633 12,17 6,-6 8.2)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING (7.7 12,11.6 8,-6 -16,-11.633 12,17 6,-6 8.2)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING (7.7 12,11.6 8,-6 -16,-11.633 12,17 6,-6 8.2)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING (7.7 12,11.6 8,-6 -16,-11.633 12,17 6,-6 8.2)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('LINESTRING (7.7 12,11.6 8,-6 -16,-11.633 12,17 6,-6 8.2)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('LINESTRING (7.7 12,11.6 8,-6 -16,-11.633 12,17 6,-6 8.2)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('LINESTRING (7.7 12,11.6 8,-6 -16,-11.633 12,17 6,-6 8.2)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('LINESTRING (7.7 12,11.6 8,-6 -16,-11.633 12,17 6,-6 8.2)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (7.7 12,11.6 8,-6 -16,-11.633 12,17 6,-6 8.2)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('LINESTRING (7.7 12,11.6 8,-6 -16,-11.633 12,17 6,-6 8.2)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (7.7 12,11.6 8,-6 -16,-11.633 12,17 6,-6 8.2)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (7.7 12,11.6 8,-6 -16,-11.633 12,17 6,-6 8.2)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (7.7 12,11.6 8,-6 -16,-11.633 12,17 6,-6 8.2)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (7.7 12,11.6 8,-6 -16,-11.633 12,17 6,-6 8.2)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (7.7 12,11.6 8,-6 -16,-11.633 12,17 6,-6 8.2)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON M ((15 -4.1 12,-4 -20 18.282,14.9 -17.1 9.457142230567182,11.2 -2 -17.40607997496796,15 -4.1 12))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON M ((15 -4.1 12,-4 -20 18.282,14.9 -17.1 9.457142230567182,11.2 -2 -17.40607997496796,15 -4.1 12))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON M ((15 -4.1 12,-4 -20 18.282,14.9 -17.1 9.457142230567182,11.2 -2 -17.40607997496796,15 -4.1 12))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYGON M ((15 -4.1 12,-4 -20 18.282,14.9 -17.1 9.457142230567182,11.2 -2 -17.40607997496796,15 -4.1 12))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYGON M ((15 -4.1 12,-4 -20 18.282,14.9 -17.1 9.457142230567182,11.2 -2 -17.40607997496796,15 -4.1 12))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON M ((15 -4.1 12,-4 -20 18.282,14.9 -17.1 9.457142230567182,11.2 -2 -17.40607997496796,15 -4.1 12))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON M ((15 -4.1 12,-4 -20 18.282,14.9 -17.1 9.457142230567182,11.2 -2 -17.40607997496796,15 -4.1 12))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON M ((15 -4.1 12,-4 -20 18.282,14.9 -17.1 9.457142230567182,11.2 -2 -17.40607997496796,15 -4.1 12))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON M ((15 -4.1 12,-4 -20 18.282,14.9 -17.1 9.457142230567182,11.2 -2 -17.40607997496796,15 -4.1 12))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON M ((15 -4.1 12,-4 -20 18.282,14.9 -17.1 9.457142230567182,11.2 -2 -17.40607997496796,15 -4.1 12))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON M ((15 -4.1 12,-4 -20 18.282,14.9 -17.1 9.457142230567182,11.2 -2 -17.40607997496796,15 -4.1 12))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON M ((15 -4.1 12,-4 -20 18.282,14.9 -17.1 9.457142230567182,11.2 -2 -17.40607997496796,15 -4.1 12))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON M ((15 -4.1 12,-4 -20 18.282,14.9 -17.1 9.457142230567182,11.2 -2 -17.40607997496796,15 -4.1 12))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POLYGON M ((15 -4.1 12,-4 -20 18.282,14.9 -17.1 9.457142230567182,11.2 -2 -17.40607997496796,15 -4.1 12))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POLYGON M ((15 -4.1 12,-4 -20 18.282,14.9 -17.1 9.457142230567182,11.2 -2 -17.40607997496796,15 -4.1 12))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POLYGON M ((15 -4.1 12,-4 -20 18.282,14.9 -17.1 9.457142230567182,11.2 -2 -17.40607997496796,15 -4.1 12))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POLYGON M ((15 -4.1 12,-4 -20 18.282,14.9 -17.1 9.457142230567182,11.2 -2 -17.40607997496796,15 -4.1 12))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON M ((15 -4.1 12,-4 -20 18.282,14.9 -17.1 9.457142230567182,11.2 -2 -17.40607997496796,15 -4.1 12))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POLYGON M ((15 -4.1 12,-4 -20 18.282,14.9 -17.1 9.457142230567182,11.2 -2 -17.40607997496796,15 -4.1 12))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON M ((15 -4.1 12,-4 -20 18.282,14.9 -17.1 9.457142230567182,11.2 -2 -17.40607997496796,15 -4.1 12))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON M ((15 -4.1 12,-4 -20 18.282,14.9 -17.1 9.457142230567182,11.2 -2 -17.40607997496796,15 -4.1 12))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON M ((15 -4.1 12,-4 -20 18.282,14.9 -17.1 9.457142230567182,11.2 -2 -17.40607997496796,15 -4.1 12))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON M ((15 -4.1 12,-4 -20 18.282,14.9 -17.1 9.457142230567182,11.2 -2 -17.40607997496796,15 -4.1 12))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON M ((15 -4.1 12,-4 -20 18.282,14.9 -17.1 9.457142230567182,11.2 -2 -17.40607997496796,15 -4.1 12))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON Z ((5.996958512086547 -5.789311271506378 19.516027516350704,-16 19.9 5.638,3 -20 -8.059,-18 7.0 6.358215709548727,-19 -3.656 18,10.077590094738213 -15 -16.161370946837096,5.996958512086547 -5.789311271506378 19.516027516350704),(-4 -3 -19,-7.6 9 -10.342895495655121,18 8 9.0,7.595780110698868 9 -16.091,-14.0 -16.217 -20,-4 -3 -19))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON Z ((5.996958512086547 -5.789311271506378 19.516027516350704,-16 19.9 5.638,3 -20 -8.059,-18 7.0 6.358215709548727,-19 -3.656 18,10.077590094738213 -15 -16.161370946837096,5.996958512086547 -5.789311271506378 19.516027516350704),(-4 -3 -19,-7.6 9 -10.342895495655121,18 8 9.0,7.595780110698868 9 -16.091,-14.0 -16.217 -20,-4 -3 -19))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON Z ((5.996958512086547 -5.789311271506378 19.516027516350704,-16 19.9 5.638,3 -20 -8.059,-18 7.0 6.358215709548727,-19 -3.656 18,10.077590094738213 -15 -16.161370946837096,5.996958512086547 -5.789311271506378 19.516027516350704),(-4 -3 -19,-7.6 9 -10.342895495655121,18 8 9.0,7.595780110698868 9 -16.091,-14.0 -16.217 -20,-4 -3 -19))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYGON Z ((5.996958512086547 -5.789311271506378 19.516027516350704,-16 19.9 5.638,3 -20 -8.059,-18 7.0 6.358215709548727,-19 -3.656 18,10.077590094738213 -15 -16.161370946837096,5.996958512086547 -5.789311271506378 19.516027516350704),(-4 -3 -19,-7.6 9 -10.342895495655121,18 8 9.0,7.595780110698868 9 -16.091,-14.0 -16.217 -20,-4 -3 -19))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYGON Z ((5.996958512086547 -5.789311271506378 19.516027516350704,-16 19.9 5.638,3 -20 -8.059,-18 7.0 6.358215709548727,-19 -3.656 18,10.077590094738213 -15 -16.161370946837096,5.996958512086547 -5.789311271506378 19.516027516350704),(-4 -3 -19,-7.6 9 -10.342895495655121,18 8 9.0,7.595780110698868 9 -16.091,-14.0 -16.217 -20,-4 -3 -19))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON Z ((5.996958512086547 -5.789311271506378 19.516027516350704,-16 19.9 5.638,3 -20 -8.059,-18 7.0 6.358215709548727,-19 -3.656 18,10.077590094738213 -15 -16.161370946837096,5.996958512086547 -5.789311271506378 19.516027516350704),(-4 -3 -19,-7.6 9 -10.342895495655121,18 8 9.0,7.595780110698868 9 -16.091,-14.0 -16.217 -20,-4 -3 -19))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON Z ((5.996958512086547 -5.789311271506378 19.516027516350704,-16 19.9 5.638,3 -20 -8.059,-18 7.0 6.358215709548727,-19 -3.656 18,10.077590094738213 -15 -16.161370946837096,5.996958512086547 -5.789311271506378 19.516027516350704),(-4 -3 -19,-7.6 9 -10.342895495655121,18 8 9.0,7.595780110698868 9 -16.091,-14.0 -16.217 -20,-4 -3 -19))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON Z ((5.996958512086547 -5.789311271506378 19.516027516350704,-16 19.9 5.638,3 -20 -8.059,-18 7.0 6.358215709548727,-19 -3.656 18,10.077590094738213 -15 -16.161370946837096,5.996958512086547 -5.789311271506378 19.516027516350704),(-4 -3 -19,-7.6 9 -10.342895495655121,18 8 9.0,7.595780110698868 9 -16.091,-14.0 -16.217 -20,-4 -3 -19))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON Z ((5.996958512086547 -5.789311271506378 19.516027516350704,-16 19.9 5.638,3 -20 -8.059,-18 7.0 6.358215709548727,-19 -3.656 18,10.077590094738213 -15 -16.161370946837096,5.996958512086547 -5.789311271506378 19.516027516350704),(-4 -3 -19,-7.6 9 -10.342895495655121,18 8 9.0,7.595780110698868 9 -16.091,-14.0 -16.217 -20,-4 -3 -19))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON Z ((5.996958512086547 -5.789311271506378 19.516027516350704,-16 19.9 5.638,3 -20 -8.059,-18 7.0 6.358215709548727,-19 -3.656 18,10.077590094738213 -15 -16.161370946837096,5.996958512086547 -5.789311271506378 19.516027516350704),(-4 -3 -19,-7.6 9 -10.342895495655121,18 8 9.0,7.595780110698868 9 -16.091,-14.0 -16.217 -20,-4 -3 -19))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON Z ((5.996958512086547 -5.789311271506378 19.516027516350704,-16 19.9 5.638,3 -20 -8.059,-18 7.0 6.358215709548727,-19 -3.656 18,10.077590094738213 -15 -16.161370946837096,5.996958512086547 -5.789311271506378 19.516027516350704),(-4 -3 -19,-7.6 9 -10.342895495655121,18 8 9.0,7.595780110698868 9 -16.091,-14.0 -16.217 -20,-4 -3 -19))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON Z ((5.996958512086547 -5.789311271506378 19.516027516350704,-16 19.9 5.638,3 -20 -8.059,-18 7.0 6.358215709548727,-19 -3.656 18,10.077590094738213 -15 -16.161370946837096,5.996958512086547 -5.789311271506378 19.516027516350704),(-4 -3 -19,-7.6 9 -10.342895495655121,18 8 9.0,7.595780110698868 9 -16.091,-14.0 -16.217 -20,-4 -3 -19))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON Z ((5.996958512086547 -5.789311271506378 19.516027516350704,-16 19.9 5.638,3 -20 -8.059,-18 7.0 6.358215709548727,-19 -3.656 18,10.077590094738213 -15 -16.161370946837096,5.996958512086547 -5.789311271506378 19.516027516350704),(-4 -3 -19,-7.6 9 -10.342895495655121,18 8 9.0,7.595780110698868 9 -16.091,-14.0 -16.217 -20,-4 -3 -19))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POLYGON Z ((5.996958512086547 -5.789311271506378 19.516027516350704,-16 19.9 5.638,3 -20 -8.059,-18 7.0 6.358215709548727,-19 -3.656 18,10.077590094738213 -15 -16.161370946837096,5.996958512086547 -5.789311271506378 19.516027516350704),(-4 -3 -19,-7.6 9 -10.342895495655121,18 8 9.0,7.595780110698868 9 -16.091,-14.0 -16.217 -20,-4 -3 -19))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POLYGON Z ((5.996958512086547 -5.789311271506378 19.516027516350704,-16 19.9 5.638,3 -20 -8.059,-18 7.0 6.358215709548727,-19 -3.656 18,10.077590094738213 -15 -16.161370946837096,5.996958512086547 -5.789311271506378 19.516027516350704),(-4 -3 -19,-7.6 9 -10.342895495655121,18 8 9.0,7.595780110698868 9 -16.091,-14.0 -16.217 -20,-4 -3 -19))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POLYGON Z ((5.996958512086547 -5.789311271506378 19.516027516350704,-16 19.9 5.638,3 -20 -8.059,-18 7.0 6.358215709548727,-19 -3.656 18,10.077590094738213 -15 -16.161370946837096,5.996958512086547 -5.789311271506378 19.516027516350704),(-4 -3 -19,-7.6 9 -10.342895495655121,18 8 9.0,7.595780110698868 9 -16.091,-14.0 -16.217 -20,-4 -3 -19))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POLYGON Z ((5.996958512086547 -5.789311271506378 19.516027516350704,-16 19.9 5.638,3 -20 -8.059,-18 7.0 6.358215709548727,-19 -3.656 18,10.077590094738213 -15 -16.161370946837096,5.996958512086547 -5.789311271506378 19.516027516350704),(-4 -3 -19,-7.6 9 -10.342895495655121,18 8 9.0,7.595780110698868 9 -16.091,-14.0 -16.217 -20,-4 -3 -19))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON Z ((5.996958512086547 -5.789311271506378 19.516027516350704,-16 19.9 5.638,3 -20 -8.059,-18 7.0 6.358215709548727,-19 -3.656 18,10.077590094738213 -15 -16.161370946837096,5.996958512086547 -5.789311271506378 19.516027516350704),(-4 -3 -19,-7.6 9 -10.342895495655121,18 8 9.0,7.595780110698868 9 -16.091,-14.0 -16.217 -20,-4 -3 -19))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POLYGON Z ((5.996958512086547 -5.789311271506378 19.516027516350704,-16 19.9 5.638,3 -20 -8.059,-18 7.0 6.358215709548727,-19 -3.656 18,10.077590094738213 -15 -16.161370946837096,5.996958512086547 -5.789311271506378 19.516027516350704),(-4 -3 -19,-7.6 9 -10.342895495655121,18 8 9.0,7.595780110698868 9 -16.091,-14.0 -16.217 -20,-4 -3 -19))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON Z ((5.996958512086547 -5.789311271506378 19.516027516350704,-16 19.9 5.638,3 -20 -8.059,-18 7.0 6.358215709548727,-19 -3.656 18,10.077590094738213 -15 -16.161370946837096,5.996958512086547 -5.789311271506378 19.516027516350704),(-4 -3 -19,-7.6 9 -10.342895495655121,18 8 9.0,7.595780110698868 9 -16.091,-14.0 -16.217 -20,-4 -3 -19))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON Z ((5.996958512086547 -5.789311271506378 19.516027516350704,-16 19.9 5.638,3 -20 -8.059,-18 7.0 6.358215709548727,-19 -3.656 18,10.077590094738213 -15 -16.161370946837096,5.996958512086547 -5.789311271506378 19.516027516350704),(-4 -3 -19,-7.6 9 -10.342895495655121,18 8 9.0,7.595780110698868 9 -16.091,-14.0 -16.217 -20,-4 -3 -19))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON Z ((5.996958512086547 -5.789311271506378 19.516027516350704,-16 19.9 5.638,3 -20 -8.059,-18 7.0 6.358215709548727,-19 -3.656 18,10.077590094738213 -15 -16.161370946837096,5.996958512086547 -5.789311271506378 19.516027516350704),(-4 -3 -19,-7.6 9 -10.342895495655121,18 8 9.0,7.595780110698868 9 -16.091,-14.0 -16.217 -20,-4 -3 -19))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON Z ((5.996958512086547 -5.789311271506378 19.516027516350704,-16 19.9 5.638,3 -20 -8.059,-18 7.0 6.358215709548727,-19 -3.656 18,10.077590094738213 -15 -16.161370946837096,5.996958512086547 -5.789311271506378 19.516027516350704),(-4 -3 -19,-7.6 9 -10.342895495655121,18 8 9.0,7.595780110698868 9 -16.091,-14.0 -16.217 -20,-4 -3 -19))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON Z ((5.996958512086547 -5.789311271506378 19.516027516350704,-16 19.9 5.638,3 -20 -8.059,-18 7.0 6.358215709548727,-19 -3.656 18,10.077590094738213 -15 -16.161370946837096,5.996958512086547 -5.789311271506378 19.516027516350704),(-4 -3 -19,-7.6 9 -10.342895495655121,18 8 9.0,7.595780110698868 9 -16.091,-14.0 -16.217 -20,-4 -3 -19))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING (-18 -4,-5.8 14,-17 -19,11.0 -10.461435703756807,-11 10.301,-17.6 13,16.079 -3)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING (-18 -4,-5.8 14,-17 -19,11.0 -10.461435703756807,-11 10.301,-17.6 13,16.079 -3)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING (-18 -4,-5.8 14,-17 -19,11.0 -10.461435703756807,-11 10.301,-17.6 13,16.079 -3)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING (-18 -4,-5.8 14,-17 -19,11.0 -10.461435703756807,-11 10.301,-17.6 13,16.079 -3)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING (-18 -4,-5.8 14,-17 -19,11.0 -10.461435703756807,-11 10.301,-17.6 13,16.079 -3)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (-18 -4,-5.8 14,-17 -19,11.0 -10.461435703756807,-11 10.301,-17.6 13,16.079 -3)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (-18 -4,-5.8 14,-17 -19,11.0 -10.461435703756807,-11 10.301,-17.6 13,16.079 -3)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (-18 -4,-5.8 14,-17 -19,11.0 -10.461435703756807,-11 10.301,-17.6 13,16.079 -3)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (-18 -4,-5.8 14,-17 -19,11.0 -10.461435703756807,-11 10.301,-17.6 13,16.079 -3)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (-18 -4,-5.8 14,-17 -19,11.0 -10.461435703756807,-11 10.301,-17.6 13,16.079 -3)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING (-18 -4,-5.8 14,-17 -19,11.0 -10.461435703756807,-11 10.301,-17.6 13,16.079 -3)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING (-18 -4,-5.8 14,-17 -19,11.0 -10.461435703756807,-11 10.301,-17.6 13,16.079 -3)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING (-18 -4,-5.8 14,-17 -19,11.0 -10.461435703756807,-11 10.301,-17.6 13,16.079 -3)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('LINESTRING (-18 -4,-5.8 14,-17 -19,11.0 -10.461435703756807,-11 10.301,-17.6 13,16.079 -3)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('LINESTRING (-18 -4,-5.8 14,-17 -19,11.0 -10.461435703756807,-11 10.301,-17.6 13,16.079 -3)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('LINESTRING (-18 -4,-5.8 14,-17 -19,11.0 -10.461435703756807,-11 10.301,-17.6 13,16.079 -3)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('LINESTRING (-18 -4,-5.8 14,-17 -19,11.0 -10.461435703756807,-11 10.301,-17.6 13,16.079 -3)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (-18 -4,-5.8 14,-17 -19,11.0 -10.461435703756807,-11 10.301,-17.6 13,16.079 -3)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('LINESTRING (-18 -4,-5.8 14,-17 -19,11.0 -10.461435703756807,-11 10.301,-17.6 13,16.079 -3)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (-18 -4,-5.8 14,-17 -19,11.0 -10.461435703756807,-11 10.301,-17.6 13,16.079 -3)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (-18 -4,-5.8 14,-17 -19,11.0 -10.461435703756807,-11 10.301,-17.6 13,16.079 -3)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (-18 -4,-5.8 14,-17 -19,11.0 -10.461435703756807,-11 10.301,-17.6 13,16.079 -3)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (-18 -4,-5.8 14,-17 -19,11.0 -10.461435703756807,-11 10.301,-17.6 13,16.079 -3)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (-18 -4,-5.8 14,-17 -19,11.0 -10.461435703756807,-11 10.301,-17.6 13,16.079 -3)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING M ((4.0 19 16.599542616492847,-10 -15.2 -15,11 13.5 1.839044436430338,9.6 -5.190794999406968 -1,3.7 -5 -14.36581003520157,-16.408045470820582 -13 10.469264756639248))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING M ((4.0 19 16.599542616492847,-10 -15.2 -15,11 13.5 1.839044436430338,9.6 -5.190794999406968 -1,3.7 -5 -14.36581003520157,-16.408045470820582 -13 10.469264756639248))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING M ((4.0 19 16.599542616492847,-10 -15.2 -15,11 13.5 1.839044436430338,9.6 -5.190794999406968 -1,3.7 -5 -14.36581003520157,-16.408045470820582 -13 10.469264756639248))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTILINESTRING M ((4.0 19 16.599542616492847,-10 -15.2 -15,11 13.5 1.839044436430338,9.6 -5.190794999406968 -1,3.7 -5 -14.36581003520157,-16.408045470820582 -13 10.469264756639248))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTILINESTRING M ((4.0 19 16.599542616492847,-10 -15.2 -15,11 13.5 1.839044436430338,9.6 -5.190794999406968 -1,3.7 -5 -14.36581003520157,-16.408045470820582 -13 10.469264756639248))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING M ((4.0 19 16.599542616492847,-10 -15.2 -15,11 13.5 1.839044436430338,9.6 -5.190794999406968 -1,3.7 -5 -14.36581003520157,-16.408045470820582 -13 10.469264756639248))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING M ((4.0 19 16.599542616492847,-10 -15.2 -15,11 13.5 1.839044436430338,9.6 -5.190794999406968 -1,3.7 -5 -14.36581003520157,-16.408045470820582 -13 10.469264756639248))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING M ((4.0 19 16.599542616492847,-10 -15.2 -15,11 13.5 1.839044436430338,9.6 -5.190794999406968 -1,3.7 -5 -14.36581003520157,-16.408045470820582 -13 10.469264756639248))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING M ((4.0 19 16.599542616492847,-10 -15.2 -15,11 13.5 1.839044436430338,9.6 -5.190794999406968 -1,3.7 -5 -14.36581003520157,-16.408045470820582 -13 10.469264756639248))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING M ((4.0 19 16.599542616492847,-10 -15.2 -15,11 13.5 1.839044436430338,9.6 -5.190794999406968 -1,3.7 -5 -14.36581003520157,-16.408045470820582 -13 10.469264756639248))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING M ((4.0 19 16.599542616492847,-10 -15.2 -15,11 13.5 1.839044436430338,9.6 -5.190794999406968 -1,3.7 -5 -14.36581003520157,-16.408045470820582 -13 10.469264756639248))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING M ((4.0 19 16.599542616492847,-10 -15.2 -15,11 13.5 1.839044436430338,9.6 -5.190794999406968 -1,3.7 -5 -14.36581003520157,-16.408045470820582 -13 10.469264756639248))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING M ((4.0 19 16.599542616492847,-10 -15.2 -15,11 13.5 1.839044436430338,9.6 -5.190794999406968 -1,3.7 -5 -14.36581003520157,-16.408045470820582 -13 10.469264756639248))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTILINESTRING M ((4.0 19 16.599542616492847,-10 -15.2 -15,11 13.5 1.839044436430338,9.6 -5.190794999406968 -1,3.7 -5 -14.36581003520157,-16.408045470820582 -13 10.469264756639248))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTILINESTRING M ((4.0 19 16.599542616492847,-10 -15.2 -15,11 13.5 1.839044436430338,9.6 -5.190794999406968 -1,3.7 -5 -14.36581003520157,-16.408045470820582 -13 10.469264756639248))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTILINESTRING M ((4.0 19 16.599542616492847,-10 -15.2 -15,11 13.5 1.839044436430338,9.6 -5.190794999406968 -1,3.7 -5 -14.36581003520157,-16.408045470820582 -13 10.469264756639248))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTILINESTRING M ((4.0 19 16.599542616492847,-10 -15.2 -15,11 13.5 1.839044436430338,9.6 -5.190794999406968 -1,3.7 -5 -14.36581003520157,-16.408045470820582 -13 10.469264756639248))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING M ((4.0 19 16.599542616492847,-10 -15.2 -15,11 13.5 1.839044436430338,9.6 -5.190794999406968 -1,3.7 -5 -14.36581003520157,-16.408045470820582 -13 10.469264756639248))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTILINESTRING M ((4.0 19 16.599542616492847,-10 -15.2 -15,11 13.5 1.839044436430338,9.6 -5.190794999406968 -1,3.7 -5 -14.36581003520157,-16.408045470820582 -13 10.469264756639248))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING M ((4.0 19 16.599542616492847,-10 -15.2 -15,11 13.5 1.839044436430338,9.6 -5.190794999406968 -1,3.7 -5 -14.36581003520157,-16.408045470820582 -13 10.469264756639248))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING M ((4.0 19 16.599542616492847,-10 -15.2 -15,11 13.5 1.839044436430338,9.6 -5.190794999406968 -1,3.7 -5 -14.36581003520157,-16.408045470820582 -13 10.469264756639248))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING M ((4.0 19 16.599542616492847,-10 -15.2 -15,11 13.5 1.839044436430338,9.6 -5.190794999406968 -1,3.7 -5 -14.36581003520157,-16.408045470820582 -13 10.469264756639248))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING M ((4.0 19 16.599542616492847,-10 -15.2 -15,11 13.5 1.839044436430338,9.6 -5.190794999406968 -1,3.7 -5 -14.36581003520157,-16.408045470820582 -13 10.469264756639248))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING M ((4.0 19 16.599542616492847,-10 -15.2 -15,11 13.5 1.839044436430338,9.6 -5.190794999406968 -1,3.7 -5 -14.36581003520157,-16.408045470820582 -13 10.469264756639248))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON ((-1 -7,6.092 18.81839441838261,-12 20,8 -11,-16 -12,6.6 10.2,-1 -7),(-6.142915118891455 -0.79,-8 -3.25585215109141,5.1 4.273,-6.142915118891455 -0.79))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON ((-1 -7,6.092 18.81839441838261,-12 20,8 -11,-16 -12,6.6 10.2,-1 -7),(-6.142915118891455 -0.79,-8 -3.25585215109141,5.1 4.273,-6.142915118891455 -0.79))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON ((-1 -7,6.092 18.81839441838261,-12 20,8 -11,-16 -12,6.6 10.2,-1 -7),(-6.142915118891455 -0.79,-8 -3.25585215109141,5.1 4.273,-6.142915118891455 -0.79))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYGON ((-1 -7,6.092 18.81839441838261,-12 20,8 -11,-16 -12,6.6 10.2,-1 -7),(-6.142915118891455 -0.79,-8 -3.25585215109141,5.1 4.273,-6.142915118891455 -0.79))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYGON ((-1 -7,6.092 18.81839441838261,-12 20,8 -11,-16 -12,6.6 10.2,-1 -7),(-6.142915118891455 -0.79,-8 -3.25585215109141,5.1 4.273,-6.142915118891455 -0.79))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON ((-1 -7,6.092 18.81839441838261,-12 20,8 -11,-16 -12,6.6 10.2,-1 -7),(-6.142915118891455 -0.79,-8 -3.25585215109141,5.1 4.273,-6.142915118891455 -0.79))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON ((-1 -7,6.092 18.81839441838261,-12 20,8 -11,-16 -12,6.6 10.2,-1 -7),(-6.142915118891455 -0.79,-8 -3.25585215109141,5.1 4.273,-6.142915118891455 -0.79))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON ((-1 -7,6.092 18.81839441838261,-12 20,8 -11,-16 -12,6.6 10.2,-1 -7),(-6.142915118891455 -0.79,-8 -3.25585215109141,5.1 4.273,-6.142915118891455 -0.79))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON ((-1 -7,6.092 18.81839441838261,-12 20,8 -11,-16 -12,6.6 10.2,-1 -7),(-6.142915118891455 -0.79,-8 -3.25585215109141,5.1 4.273,-6.142915118891455 -0.79))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON ((-1 -7,6.092 18.81839441838261,-12 20,8 -11,-16 -12,6.6 10.2,-1 -7),(-6.142915118891455 -0.79,-8 -3.25585215109141,5.1 4.273,-6.142915118891455 -0.79))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON ((-1 -7,6.092 18.81839441838261,-12 20,8 -11,-16 -12,6.6 10.2,-1 -7),(-6.142915118891455 -0.79,-8 -3.25585215109141,5.1 4.273,-6.142915118891455 -0.79))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON ((-1 -7,6.092 18.81839441838261,-12 20,8 -11,-16 -12,6.6 10.2,-1 -7),(-6.142915118891455 -0.79,-8 -3.25585215109141,5.1 4.273,-6.142915118891455 -0.79))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON ((-1 -7,6.092 18.81839441838261,-12 20,8 -11,-16 -12,6.6 10.2,-1 -7),(-6.142915118891455 -0.79,-8 -3.25585215109141,5.1 4.273,-6.142915118891455 -0.79))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POLYGON ((-1 -7,6.092 18.81839441838261,-12 20,8 -11,-16 -12,6.6 10.2,-1 -7),(-6.142915118891455 -0.79,-8 -3.25585215109141,5.1 4.273,-6.142915118891455 -0.79))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POLYGON ((-1 -7,6.092 18.81839441838261,-12 20,8 -11,-16 -12,6.6 10.2,-1 -7),(-6.142915118891455 -0.79,-8 -3.25585215109141,5.1 4.273,-6.142915118891455 -0.79))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POLYGON ((-1 -7,6.092 18.81839441838261,-12 20,8 -11,-16 -12,6.6 10.2,-1 -7),(-6.142915118891455 -0.79,-8 -3.25585215109141,5.1 4.273,-6.142915118891455 -0.79))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POLYGON ((-1 -7,6.092 18.81839441838261,-12 20,8 -11,-16 -12,6.6 10.2,-1 -7),(-6.142915118891455 -0.79,-8 -3.25585215109141,5.1 4.273,-6.142915118891455 -0.79))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON ((-1 -7,6.092 18.81839441838261,-12 20,8 -11,-16 -12,6.6 10.2,-1 -7),(-6.142915118891455 -0.79,-8 -3.25585215109141,5.1 4.273,-6.142915118891455 -0.79))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POLYGON ((-1 -7,6.092 18.81839441838261,-12 20,8 -11,-16 -12,6.6 10.2,-1 -7),(-6.142915118891455 -0.79,-8 -3.25585215109141,5.1 4.273,-6.142915118891455 -0.79))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON ((-1 -7,6.092 18.81839441838261,-12 20,8 -11,-16 -12,6.6 10.2,-1 -7),(-6.142915118891455 -0.79,-8 -3.25585215109141,5.1 4.273,-6.142915118891455 -0.79))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON ((-1 -7,6.092 18.81839441838261,-12 20,8 -11,-16 -12,6.6 10.2,-1 -7),(-6.142915118891455 -0.79,-8 -3.25585215109141,5.1 4.273,-6.142915118891455 -0.79))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON ((-1 -7,6.092 18.81839441838261,-12 20,8 -11,-16 -12,6.6 10.2,-1 -7),(-6.142915118891455 -0.79,-8 -3.25585215109141,5.1 4.273,-6.142915118891455 -0.79))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON ((-1 -7,6.092 18.81839441838261,-12 20,8 -11,-16 -12,6.6 10.2,-1 -7),(-6.142915118891455 -0.79,-8 -3.25585215109141,5.1 4.273,-6.142915118891455 -0.79))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON ((-1 -7,6.092 18.81839441838261,-12 20,8 -11,-16 -12,6.6 10.2,-1 -7),(-6.142915118891455 -0.79,-8 -3.25585215109141,5.1 4.273,-6.142915118891455 -0.79))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON Z (((8.384 19.2 -17.4,12 12.2 1.5,-14 1 11,-7 6.1 -2,-3.8 -2 -12.787850945536077,8.384 19.2 -17.4)),((-12.428221641824567 0 19.637,-14.90981453206491 -14 -16.570344014449645,3 -20 16.5,10 7 4.7,-12.428221641824567 0 19.637)),((18 15 19.5,-3.301879057950615 -17.516 -17,9.53 2 -18,18 15 19.5)))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON Z (((8.384 19.2 -17.4,12 12.2 1.5,-14 1 11,-7 6.1 -2,-3.8 -2 -12.787850945536077,8.384 19.2 -17.4)),((-12.428221641824567 0 19.637,-14.90981453206491 -14 -16.570344014449645,3 -20 16.5,10 7 4.7,-12.428221641824567 0 19.637)),((18 15 19.5,-3.301879057950615 -17.516 -17,9.53 2 -18,18 15 19.5)))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON Z (((8.384 19.2 -17.4,12 12.2 1.5,-14 1 11,-7 6.1 -2,-3.8 -2 -12.787850945536077,8.384 19.2 -17.4)),((-12.428221641824567 0 19.637,-14.90981453206491 -14 -16.570344014449645,3 -20 16.5,10 7 4.7,-12.428221641824567 0 19.637)),((18 15 19.5,-3.301879057950615 -17.516 -17,9.53 2 -18,18 15 19.5)))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON Z (((8.384 19.2 -17.4,12 12.2 1.5,-14 1 11,-7 6.1 -2,-3.8 -2 -12.787850945536077,8.384 19.2 -17.4)),((-12.428221641824567 0 19.637,-14.90981453206491 -14 -16.570344014449645,3 -20 16.5,10 7 4.7,-12.428221641824567 0 19.637)),((18 15 19.5,-3.301879057950615 -17.516 -17,9.53 2 -18,18 15 19.5)))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON Z (((8.384 19.2 -17.4,12 12.2 1.5,-14 1 11,-7 6.1 -2,-3.8 -2 -12.787850945536077,8.384 19.2 -17.4)),((-12.428221641824567 0 19.637,-14.90981453206491 -14 -16.570344014449645,3 -20 16.5,10 7 4.7,-12.428221641824567 0 19.637)),((18 15 19.5,-3.301879057950615 -17.516 -17,9.53 2 -18,18 15 19.5)))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON Z (((8.384 19.2 -17.4,12 12.2 1.5,-14 1 11,-7 6.1 -2,-3.8 -2 -12.787850945536077,8.384 19.2 -17.4)),((-12.428221641824567 0 19.637,-14.90981453206491 -14 -16.570344014449645,3 -20 16.5,10 7 4.7,-12.428221641824567 0 19.637)),((18 15 19.5,-3.301879057950615 -17.516 -17,9.53 2 -18,18 15 19.5)))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON Z (((8.384 19.2 -17.4,12 12.2 1.5,-14 1 11,-7 6.1 -2,-3.8 -2 -12.787850945536077,8.384 19.2 -17.4)),((-12.428221641824567 0 19.637,-14.90981453206491 -14 -16.570344014449645,3 -20 16.5,10 7 4.7,-12.428221641824567 0 19.637)),((18 15 19.5,-3.301879057950615 -17.516 -17,9.53 2 -18,18 15 19.5)))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON Z (((8.384 19.2 -17.4,12 12.2 1.5,-14 1 11,-7 6.1 -2,-3.8 -2 -12.787850945536077,8.384 19.2 -17.4)),((-12.428221641824567 0 19.637,-14.90981453206491 -14 -16.570344014449645,3 -20 16.5,10 7 4.7,-12.428221641824567 0 19.637)),((18 15 19.5,-3.301879057950615 -17.516 -17,9.53 2 -18,18 15 19.5)))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON Z (((8.384 19.2 -17.4,12 12.2 1.5,-14 1 11,-7 6.1 -2,-3.8 -2 -12.787850945536077,8.384 19.2 -17.4)),((-12.428221641824567 0 19.637,-14.90981453206491 -14 -16.570344014449645,3 -20 16.5,10 7 4.7,-12.428221641824567 0 19.637)),((18 15 19.5,-3.301879057950615 -17.516 -17,9.53 2 -18,18 15 19.5)))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON Z (((8.384 19.2 -17.4,12 12.2 1.5,-14 1 11,-7 6.1 -2,-3.8 -2 -12.787850945536077,8.384 19.2 -17.4)),((-12.428221641824567 0 19.637,-14.90981453206491 -14 -16.570344014449645,3 -20 16.5,10 7 4.7,-12.428221641824567 0 19.637)),((18 15 19.5,-3.301879057950615 -17.516 -17,9.53 2 -18,18 15 19.5)))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON Z (((8.384 19.2 -17.4,12 12.2 1.5,-14 1 11,-7 6.1 -2,-3.8 -2 -12.787850945536077,8.384 19.2 -17.4)),((-12.428221641824567 0 19.637,-14.90981453206491 -14 -16.570344014449645,3 -20 16.5,10 7 4.7,-12.428221641824567 0 19.637)),((18 15 19.5,-3.301879057950615 -17.516 -17,9.53 2 -18,18 15 19.5)))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON Z (((8.384 19.2 -17.4,12 12.2 1.5,-14 1 11,-7 6.1 -2,-3.8 -2 -12.787850945536077,8.384 19.2 -17.4)),((-12.428221641824567 0 19.637,-14.90981453206491 -14 -16.570344014449645,3 -20 16.5,10 7 4.7,-12.428221641824567 0 19.637)),((18 15 19.5,-3.301879057950615 -17.516 -17,9.53 2 -18,18 15 19.5)))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON Z (((8.384 19.2 -17.4,12 12.2 1.5,-14 1 11,-7 6.1 -2,-3.8 -2 -12.787850945536077,8.384 19.2 -17.4)),((-12.428221641824567 0 19.637,-14.90981453206491 -14 -16.570344014449645,3 -20 16.5,10 7 4.7,-12.428221641824567 0 19.637)),((18 15 19.5,-3.301879057950615 -17.516 -17,9.53 2 -18,18 15 19.5)))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOLYGON Z (((8.384 19.2 -17.4,12 12.2 1.5,-14 1 11,-7 6.1 -2,-3.8 -2 -12.787850945536077,8.384 19.2 -17.4)),((-12.428221641824567 0 19.637,-14.90981453206491 -14 -16.570344014449645,3 -20 16.5,10 7 4.7,-12.428221641824567 0 19.637)),((18 15 19.5,-3.301879057950615 -17.516 -17,9.53 2 -18,18 15 19.5)))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOLYGON Z (((8.384 19.2 -17.4,12 12.2 1.5,-14 1 11,-7 6.1 -2,-3.8 -2 -12.787850945536077,8.384 19.2 -17.4)),((-12.428221641824567 0 19.637,-14.90981453206491 -14 -16.570344014449645,3 -20 16.5,10 7 4.7,-12.428221641824567 0 19.637)),((18 15 19.5,-3.301879057950615 -17.516 -17,9.53 2 -18,18 15 19.5)))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOLYGON Z (((8.384 19.2 -17.4,12 12.2 1.5,-14 1 11,-7 6.1 -2,-3.8 -2 -12.787850945536077,8.384 19.2 -17.4)),((-12.428221641824567 0 19.637,-14.90981453206491 -14 -16.570344014449645,3 -20 16.5,10 7 4.7,-12.428221641824567 0 19.637)),((18 15 19.5,-3.301879057950615 -17.516 -17,9.53 2 -18,18 15 19.5)))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOLYGON Z (((8.384 19.2 -17.4,12 12.2 1.5,-14 1 11,-7 6.1 -2,-3.8 -2 -12.787850945536077,8.384 19.2 -17.4)),((-12.428221641824567 0 19.637,-14.90981453206491 -14 -16.570344014449645,3 -20 16.5,10 7 4.7,-12.428221641824567 0 19.637)),((18 15 19.5,-3.301879057950615 -17.516 -17,9.53 2 -18,18 15 19.5)))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON Z (((8.384 19.2 -17.4,12 12.2 1.5,-14 1 11,-7 6.1 -2,-3.8 -2 -12.787850945536077,8.384 19.2 -17.4)),((-12.428221641824567 0 19.637,-14.90981453206491 -14 -16.570344014449645,3 -20 16.5,10 7 4.7,-12.428221641824567 0 19.637)),((18 15 19.5,-3.301879057950615 -17.516 -17,9.53 2 -18,18 15 19.5)))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOLYGON Z (((8.384 19.2 -17.4,12 12.2 1.5,-14 1 11,-7 6.1 -2,-3.8 -2 -12.787850945536077,8.384 19.2 -17.4)),((-12.428221641824567 0 19.637,-14.90981453206491 -14 -16.570344014449645,3 -20 16.5,10 7 4.7,-12.428221641824567 0 19.637)),((18 15 19.5,-3.301879057950615 -17.516 -17,9.53 2 -18,18 15 19.5)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON Z (((8.384 19.2 -17.4,12 12.2 1.5,-14 1 11,-7 6.1 -2,-3.8 -2 -12.787850945536077,8.384 19.2 -17.4)),((-12.428221641824567 0 19.637,-14.90981453206491 -14 -16.570344014449645,3 -20 16.5,10 7 4.7,-12.428221641824567 0 19.637)),((18 15 19.5,-3.301879057950615 -17.516 -17,9.53 2 -18,18 15 19.5)))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON Z (((8.384 19.2 -17.4,12 12.2 1.5,-14 1 11,-7 6.1 -2,-3.8 -2 -12.787850945536077,8.384 19.2 -17.4)),((-12.428221641824567 0 19.637,-14.90981453206491 -14 -16.570344014449645,3 -20 16.5,10 7 4.7,-12.428221641824567 0 19.637)),((18 15 19.5,-3.301879057950615 -17.516 -17,9.53 2 -18,18 15 19.5)))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON Z (((8.384 19.2 -17.4,12 12.2 1.5,-14 1 11,-7 6.1 -2,-3.8 -2 -12.787850945536077,8.384 19.2 -17.4)),((-12.428221641824567 0 19.637,-14.90981453206491 -14 -16.570344014449645,3 -20 16.5,10 7 4.7,-12.428221641824567 0 19.637)),((18 15 19.5,-3.301879057950615 -17.516 -17,9.53 2 -18,18 15 19.5)))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON Z (((8.384 19.2 -17.4,12 12.2 1.5,-14 1 11,-7 6.1 -2,-3.8 -2 -12.787850945536077,8.384 19.2 -17.4)),((-12.428221641824567 0 19.637,-14.90981453206491 -14 -16.570344014449645,3 -20 16.5,10 7 4.7,-12.428221641824567 0 19.637)),((18 15 19.5,-3.301879057950615 -17.516 -17,9.53 2 -18,18 15 19.5)))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON Z (((8.384 19.2 -17.4,12 12.2 1.5,-14 1 11,-7 6.1 -2,-3.8 -2 -12.787850945536077,8.384 19.2 -17.4)),((-12.428221641824567 0 19.637,-14.90981453206491 -14 -16.570344014449645,3 -20 16.5,10 7 4.7,-12.428221641824567 0 19.637)),((18 15 19.5,-3.301879057950615 -17.516 -17,9.53 2 -18,18 15 19.5)))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING M (3.2 2 10,-8.548247879013351 -17.5 13.7,-10 7 -14)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING M (3.2 2 10,-8.548247879013351 -17.5 13.7,-10 7 -14)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING M (3.2 2 10,-8.548247879013351 -17.5 13.7,-10 7 -14)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING M (3.2 2 10,-8.548247879013351 -17.5 13.7,-10 7 -14)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING M (3.2 2 10,-8.548247879013351 -17.5 13.7,-10 7 -14)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING M (3.2 2 10,-8.548247879013351 -17.5 13.7,-10 7 -14)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING M (3.2 2 10,-8.548247879013351 -17.5 13.7,-10 7 -14)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING M (3.2 2 10,-8.548247879013351 -17.5 13.7,-10 7 -14)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING M (3.2 2 10,-8.548247879013351 -17.5 13.7,-10 7 -14)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING M (3.2 2 10,-8.548247879013351 -17.5 13.7,-10 7 -14)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING M (3.2 2 10,-8.548247879013351 -17.5 13.7,-10 7 -14)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING M (3.2 2 10,-8.548247879013351 -17.5 13.7,-10 7 -14)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING M (3.2 2 10,-8.548247879013351 -17.5 13.7,-10 7 -14)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('LINESTRING M (3.2 2 10,-8.548247879013351 -17.5 13.7,-10 7 -14)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('LINESTRING M (3.2 2 10,-8.548247879013351 -17.5 13.7,-10 7 -14)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('LINESTRING M (3.2 2 10,-8.548247879013351 -17.5 13.7,-10 7 -14)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('LINESTRING M (3.2 2 10,-8.548247879013351 -17.5 13.7,-10 7 -14)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING M (3.2 2 10,-8.548247879013351 -17.5 13.7,-10 7 -14)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('LINESTRING M (3.2 2 10,-8.548247879013351 -17.5 13.7,-10 7 -14)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING M (3.2 2 10,-8.548247879013351 -17.5 13.7,-10 7 -14)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING M (3.2 2 10,-8.548247879013351 -17.5 13.7,-10 7 -14)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING M (3.2 2 10,-8.548247879013351 -17.5 13.7,-10 7 -14)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING M (3.2 2 10,-8.548247879013351 -17.5 13.7,-10 7 -14)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING M (3.2 2 10,-8.548247879013351 -17.5 13.7,-10 7 -14)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON (((10 11,-9 -20,15 -2,16 8,-3.56584933779693 -19,10 11)),((-19 -19,-5 20,0 -3,-19 -19)),((12.32683819386147 -5,12 -17,-14 -11,18.362 13.78277423397983,16 -15,-1.515 -18,12.32683819386147 -5)))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON (((10 11,-9 -20,15 -2,16 8,-3.56584933779693 -19,10 11)),((-19 -19,-5 20,0 -3,-19 -19)),((12.32683819386147 -5,12 -17,-14 -11,18.362 13.78277423397983,16 -15,-1.515 -18,12.32683819386147 -5)))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON (((10 11,-9 -20,15 -2,16 8,-3.56584933779693 -19,10 11)),((-19 -19,-5 20,0 -3,-19 -19)),((12.32683819386147 -5,12 -17,-14 -11,18.362 13.78277423397983,16 -15,-1.515 -18,12.32683819386147 -5)))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON (((10 11,-9 -20,15 -2,16 8,-3.56584933779693 -19,10 11)),((-19 -19,-5 20,0 -3,-19 -19)),((12.32683819386147 -5,12 -17,-14 -11,18.362 13.78277423397983,16 -15,-1.515 -18,12.32683819386147 -5)))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON (((10 11,-9 -20,15 -2,16 8,-3.56584933779693 -19,10 11)),((-19 -19,-5 20,0 -3,-19 -19)),((12.32683819386147 -5,12 -17,-14 -11,18.362 13.78277423397983,16 -15,-1.515 -18,12.32683819386147 -5)))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON (((10 11,-9 -20,15 -2,16 8,-3.56584933779693 -19,10 11)),((-19 -19,-5 20,0 -3,-19 -19)),((12.32683819386147 -5,12 -17,-14 -11,18.362 13.78277423397983,16 -15,-1.515 -18,12.32683819386147 -5)))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON (((10 11,-9 -20,15 -2,16 8,-3.56584933779693 -19,10 11)),((-19 -19,-5 20,0 -3,-19 -19)),((12.32683819386147 -5,12 -17,-14 -11,18.362 13.78277423397983,16 -15,-1.515 -18,12.32683819386147 -5)))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON (((10 11,-9 -20,15 -2,16 8,-3.56584933779693 -19,10 11)),((-19 -19,-5 20,0 -3,-19 -19)),((12.32683819386147 -5,12 -17,-14 -11,18.362 13.78277423397983,16 -15,-1.515 -18,12.32683819386147 -5)))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON (((10 11,-9 -20,15 -2,16 8,-3.56584933779693 -19,10 11)),((-19 -19,-5 20,0 -3,-19 -19)),((12.32683819386147 -5,12 -17,-14 -11,18.362 13.78277423397983,16 -15,-1.515 -18,12.32683819386147 -5)))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON (((10 11,-9 -20,15 -2,16 8,-3.56584933779693 -19,10 11)),((-19 -19,-5 20,0 -3,-19 -19)),((12.32683819386147 -5,12 -17,-14 -11,18.362 13.78277423397983,16 -15,-1.515 -18,12.32683819386147 -5)))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON (((10 11,-9 -20,15 -2,16 8,-3.56584933779693 -19,10 11)),((-19 -19,-5 20,0 -3,-19 -19)),((12.32683819386147 -5,12 -17,-14 -11,18.362 13.78277423397983,16 -15,-1.515 -18,12.32683819386147 -5)))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON (((10 11,-9 -20,15 -2,16 8,-3.56584933779693 -19,10 11)),((-19 -19,-5 20,0 -3,-19 -19)),((12.32683819386147 -5,12 -17,-14 -11,18.362 13.78277423397983,16 -15,-1.515 -18,12.32683819386147 -5)))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON (((10 11,-9 -20,15 -2,16 8,-3.56584933779693 -19,10 11)),((-19 -19,-5 20,0 -3,-19 -19)),((12.32683819386147 -5,12 -17,-14 -11,18.362 13.78277423397983,16 -15,-1.515 -18,12.32683819386147 -5)))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOLYGON (((10 11,-9 -20,15 -2,16 8,-3.56584933779693 -19,10 11)),((-19 -19,-5 20,0 -3,-19 -19)),((12.32683819386147 -5,12 -17,-14 -11,18.362 13.78277423397983,16 -15,-1.515 -18,12.32683819386147 -5)))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOLYGON (((10 11,-9 -20,15 -2,16 8,-3.56584933779693 -19,10 11)),((-19 -19,-5 20,0 -3,-19 -19)),((12.32683819386147 -5,12 -17,-14 -11,18.362 13.78277423397983,16 -15,-1.515 -18,12.32683819386147 -5)))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOLYGON (((10 11,-9 -20,15 -2,16 8,-3.56584933779693 -19,10 11)),((-19 -19,-5 20,0 -3,-19 -19)),((12.32683819386147 -5,12 -17,-14 -11,18.362 13.78277423397983,16 -15,-1.515 -18,12.32683819386147 -5)))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOLYGON (((10 11,-9 -20,15 -2,16 8,-3.56584933779693 -19,10 11)),((-19 -19,-5 20,0 -3,-19 -19)),((12.32683819386147 -5,12 -17,-14 -11,18.362 13.78277423397983,16 -15,-1.515 -18,12.32683819386147 -5)))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON (((10 11,-9 -20,15 -2,16 8,-3.56584933779693 -19,10 11)),((-19 -19,-5 20,0 -3,-19 -19)),((12.32683819386147 -5,12 -17,-14 -11,18.362 13.78277423397983,16 -15,-1.515 -18,12.32683819386147 -5)))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOLYGON (((10 11,-9 -20,15 -2,16 8,-3.56584933779693 -19,10 11)),((-19 -19,-5 20,0 -3,-19 -19)),((12.32683819386147 -5,12 -17,-14 -11,18.362 13.78277423397983,16 -15,-1.515 -18,12.32683819386147 -5)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON (((10 11,-9 -20,15 -2,16 8,-3.56584933779693 -19,10 11)),((-19 -19,-5 20,0 -3,-19 -19)),((12.32683819386147 -5,12 -17,-14 -11,18.362 13.78277423397983,16 -15,-1.515 -18,12.32683819386147 -5)))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON (((10 11,-9 -20,15 -2,16 8,-3.56584933779693 -19,10 11)),((-19 -19,-5 20,0 -3,-19 -19)),((12.32683819386147 -5,12 -17,-14 -11,18.362 13.78277423397983,16 -15,-1.515 -18,12.32683819386147 -5)))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON (((10 11,-9 -20,15 -2,16 8,-3.56584933779693 -19,10 11)),((-19 -19,-5 20,0 -3,-19 -19)),((12.32683819386147 -5,12 -17,-14 -11,18.362 13.78277423397983,16 -15,-1.515 -18,12.32683819386147 -5)))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON (((10 11,-9 -20,15 -2,16 8,-3.56584933779693 -19,10 11)),((-19 -19,-5 20,0 -3,-19 -19)),((12.32683819386147 -5,12 -17,-14 -11,18.362 13.78277423397983,16 -15,-1.515 -18,12.32683819386147 -5)))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON (((10 11,-9 -20,15 -2,16 8,-3.56584933779693 -19,10 11)),((-19 -19,-5 20,0 -3,-19 -19)),((12.32683819386147 -5,12 -17,-14 -11,18.362 13.78277423397983,16 -15,-1.515 -18,12.32683819386147 -5)))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON (((-4 17,8 -6,11 8,-5.048320669129511 16,-14 -3.6,-8 -10.518,-4 17)),((12 17.327363861199736,-5 -17.9,-19 -9.084164955258833,12 17.327363861199736)))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON (((-4 17,8 -6,11 8,-5.048320669129511 16,-14 -3.6,-8 -10.518,-4 17)),((12 17.327363861199736,-5 -17.9,-19 -9.084164955258833,12 17.327363861199736)))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON (((-4 17,8 -6,11 8,-5.048320669129511 16,-14 -3.6,-8 -10.518,-4 17)),((12 17.327363861199736,-5 -17.9,-19 -9.084164955258833,12 17.327363861199736)))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON (((-4 17,8 -6,11 8,-5.048320669129511 16,-14 -3.6,-8 -10.518,-4 17)),((12 17.327363861199736,-5 -17.9,-19 -9.084164955258833,12 17.327363861199736)))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON (((-4 17,8 -6,11 8,-5.048320669129511 16,-14 -3.6,-8 -10.518,-4 17)),((12 17.327363861199736,-5 -17.9,-19 -9.084164955258833,12 17.327363861199736)))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON (((-4 17,8 -6,11 8,-5.048320669129511 16,-14 -3.6,-8 -10.518,-4 17)),((12 17.327363861199736,-5 -17.9,-19 -9.084164955258833,12 17.327363861199736)))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON (((-4 17,8 -6,11 8,-5.048320669129511 16,-14 -3.6,-8 -10.518,-4 17)),((12 17.327363861199736,-5 -17.9,-19 -9.084164955258833,12 17.327363861199736)))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON (((-4 17,8 -6,11 8,-5.048320669129511 16,-14 -3.6,-8 -10.518,-4 17)),((12 17.327363861199736,-5 -17.9,-19 -9.084164955258833,12 17.327363861199736)))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON (((-4 17,8 -6,11 8,-5.048320669129511 16,-14 -3.6,-8 -10.518,-4 17)),((12 17.327363861199736,-5 -17.9,-19 -9.084164955258833,12 17.327363861199736)))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON (((-4 17,8 -6,11 8,-5.048320669129511 16,-14 -3.6,-8 -10.518,-4 17)),((12 17.327363861199736,-5 -17.9,-19 -9.084164955258833,12 17.327363861199736)))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON (((-4 17,8 -6,11 8,-5.048320669129511 16,-14 -3.6,-8 -10.518,-4 17)),((12 17.327363861199736,-5 -17.9,-19 -9.084164955258833,12 17.327363861199736)))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON (((-4 17,8 -6,11 8,-5.048320669129511 16,-14 -3.6,-8 -10.518,-4 17)),((12 17.327363861199736,-5 -17.9,-19 -9.084164955258833,12 17.327363861199736)))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON (((-4 17,8 -6,11 8,-5.048320669129511 16,-14 -3.6,-8 -10.518,-4 17)),((12 17.327363861199736,-5 -17.9,-19 -9.084164955258833,12 17.327363861199736)))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOLYGON (((-4 17,8 -6,11 8,-5.048320669129511 16,-14 -3.6,-8 -10.518,-4 17)),((12 17.327363861199736,-5 -17.9,-19 -9.084164955258833,12 17.327363861199736)))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOLYGON (((-4 17,8 -6,11 8,-5.048320669129511 16,-14 -3.6,-8 -10.518,-4 17)),((12 17.327363861199736,-5 -17.9,-19 -9.084164955258833,12 17.327363861199736)))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOLYGON (((-4 17,8 -6,11 8,-5.048320669129511 16,-14 -3.6,-8 -10.518,-4 17)),((12 17.327363861199736,-5 -17.9,-19 -9.084164955258833,12 17.327363861199736)))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOLYGON (((-4 17,8 -6,11 8,-5.048320669129511 16,-14 -3.6,-8 -10.518,-4 17)),((12 17.327363861199736,-5 -17.9,-19 -9.084164955258833,12 17.327363861199736)))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON (((-4 17,8 -6,11 8,-5.048320669129511 16,-14 -3.6,-8 -10.518,-4 17)),((12 17.327363861199736,-5 -17.9,-19 -9.084164955258833,12 17.327363861199736)))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOLYGON (((-4 17,8 -6,11 8,-5.048320669129511 16,-14 -3.6,-8 -10.518,-4 17)),((12 17.327363861199736,-5 -17.9,-19 -9.084164955258833,12 17.327363861199736)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON (((-4 17,8 -6,11 8,-5.048320669129511 16,-14 -3.6,-8 -10.518,-4 17)),((12 17.327363861199736,-5 -17.9,-19 -9.084164955258833,12 17.327363861199736)))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON (((-4 17,8 -6,11 8,-5.048320669129511 16,-14 -3.6,-8 -10.518,-4 17)),((12 17.327363861199736,-5 -17.9,-19 -9.084164955258833,12 17.327363861199736)))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON (((-4 17,8 -6,11 8,-5.048320669129511 16,-14 -3.6,-8 -10.518,-4 17)),((12 17.327363861199736,-5 -17.9,-19 -9.084164955258833,12 17.327363861199736)))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON (((-4 17,8 -6,11 8,-5.048320669129511 16,-14 -3.6,-8 -10.518,-4 17)),((12 17.327363861199736,-5 -17.9,-19 -9.084164955258833,12 17.327363861199736)))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON (((-4 17,8 -6,11 8,-5.048320669129511 16,-14 -3.6,-8 -10.518,-4 17)),((12 17.327363861199736,-5 -17.9,-19 -9.084164955258833,12 17.327363861199736)))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON ZM ((-16 14.017 9 15,-2 9.0 -9 16.542,-12 -11 -10.724 19.394586627294736,-16 14.017 9 15),(-15 -8.011415858287453 -0.0 8.9,-12.50912967478607 13 -10 12.3,-1 -9.838737995165925 4.184303648510216 -9.3,-15 -8.011415858287453 -0.0 8.9))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON ZM ((-16 14.017 9 15,-2 9.0 -9 16.542,-12 -11 -10.724 19.394586627294736,-16 14.017 9 15),(-15 -8.011415858287453 -0.0 8.9,-12.50912967478607 13 -10 12.3,-1 -9.838737995165925 4.184303648510216 -9.3,-15 -8.011415858287453 -0.0 8.9))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON ZM ((-16 14.017 9 15,-2 9.0 -9 16.542,-12 -11 -10.724 19.394586627294736,-16 14.017 9 15),(-15 -8.011415858287453 -0.0 8.9,-12.50912967478607 13 -10 12.3,-1 -9.838737995165925 4.184303648510216 -9.3,-15 -8.011415858287453 -0.0 8.9))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYGON ZM ((-16 14.017 9 15,-2 9.0 -9 16.542,-12 -11 -10.724 19.394586627294736,-16 14.017 9 15),(-15 -8.011415858287453 -0.0 8.9,-12.50912967478607 13 -10 12.3,-1 -9.838737995165925 4.184303648510216 -9.3,-15 -8.011415858287453 -0.0 8.9))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYGON ZM ((-16 14.017 9 15,-2 9.0 -9 16.542,-12 -11 -10.724 19.394586627294736,-16 14.017 9 15),(-15 -8.011415858287453 -0.0 8.9,-12.50912967478607 13 -10 12.3,-1 -9.838737995165925 4.184303648510216 -9.3,-15 -8.011415858287453 -0.0 8.9))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON ZM ((-16 14.017 9 15,-2 9.0 -9 16.542,-12 -11 -10.724 19.394586627294736,-16 14.017 9 15),(-15 -8.011415858287453 -0.0 8.9,-12.50912967478607 13 -10 12.3,-1 -9.838737995165925 4.184303648510216 -9.3,-15 -8.011415858287453 -0.0 8.9))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON ZM ((-16 14.017 9 15,-2 9.0 -9 16.542,-12 -11 -10.724 19.394586627294736,-16 14.017 9 15),(-15 -8.011415858287453 -0.0 8.9,-12.50912967478607 13 -10 12.3,-1 -9.838737995165925 4.184303648510216 -9.3,-15 -8.011415858287453 -0.0 8.9))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON ZM ((-16 14.017 9 15,-2 9.0 -9 16.542,-12 -11 -10.724 19.394586627294736,-16 14.017 9 15),(-15 -8.011415858287453 -0.0 8.9,-12.50912967478607 13 -10 12.3,-1 -9.838737995165925 4.184303648510216 -9.3,-15 -8.011415858287453 -0.0 8.9))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON ZM ((-16 14.017 9 15,-2 9.0 -9 16.542,-12 -11 -10.724 19.394586627294736,-16 14.017 9 15),(-15 -8.011415858287453 -0.0 8.9,-12.50912967478607 13 -10 12.3,-1 -9.838737995165925 4.184303648510216 -9.3,-15 -8.011415858287453 -0.0 8.9))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON ZM ((-16 14.017 9 15,-2 9.0 -9 16.542,-12 -11 -10.724 19.394586627294736,-16 14.017 9 15),(-15 -8.011415858287453 -0.0 8.9,-12.50912967478607 13 -10 12.3,-1 -9.838737995165925 4.184303648510216 -9.3,-15 -8.011415858287453 -0.0 8.9))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON ZM ((-16 14.017 9 15,-2 9.0 -9 16.542,-12 -11 -10.724 19.394586627294736,-16 14.017 9 15),(-15 -8.011415858287453 -0.0 8.9,-12.50912967478607 13 -10 12.3,-1 -9.838737995165925 4.184303648510216 -9.3,-15 -8.011415858287453 -0.0 8.9))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON ZM ((-16 14.017 9 15,-2 9.0 -9 16.542,-12 -11 -10.724 19.394586627294736,-16 14.017 9 15),(-15 -8.011415858287453 -0.0 8.9,-12.50912967478607 13 -10 12.3,-1 -9.838737995165925 4.184303648510216 -9.3,-15 -8.011415858287453 -0.0 8.9))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON ZM ((-16 14.017 9 15,-2 9.0 -9 16.542,-12 -11 -10.724 19.394586627294736,-16 14.017 9 15),(-15 -8.011415858287453 -0.0 8.9,-12.50912967478607 13 -10 12.3,-1 -9.838737995165925 4.184303648510216 -9.3,-15 -8.011415858287453 -0.0 8.9))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POLYGON ZM ((-16 14.017 9 15,-2 9.0 -9 16.542,-12 -11 -10.724 19.394586627294736,-16 14.017 9 15),(-15 -8.011415858287453 -0.0 8.9,-12.50912967478607 13 -10 12.3,-1 -9.838737995165925 4.184303648510216 -9.3,-15 -8.011415858287453 -0.0 8.9))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POLYGON ZM ((-16 14.017 9 15,-2 9.0 -9 16.542,-12 -11 -10.724 19.394586627294736,-16 14.017 9 15),(-15 -8.011415858287453 -0.0 8.9,-12.50912967478607 13 -10 12.3,-1 -9.838737995165925 4.184303648510216 -9.3,-15 -8.011415858287453 -0.0 8.9))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POLYGON ZM ((-16 14.017 9 15,-2 9.0 -9 16.542,-12 -11 -10.724 19.394586627294736,-16 14.017 9 15),(-15 -8.011415858287453 -0.0 8.9,-12.50912967478607 13 -10 12.3,-1 -9.838737995165925 4.184303648510216 -9.3,-15 -8.011415858287453 -0.0 8.9))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POLYGON ZM ((-16 14.017 9 15,-2 9.0 -9 16.542,-12 -11 -10.724 19.394586627294736,-16 14.017 9 15),(-15 -8.011415858287453 -0.0 8.9,-12.50912967478607 13 -10 12.3,-1 -9.838737995165925 4.184303648510216 -9.3,-15 -8.011415858287453 -0.0 8.9))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON ZM ((-16 14.017 9 15,-2 9.0 -9 16.542,-12 -11 -10.724 19.394586627294736,-16 14.017 9 15),(-15 -8.011415858287453 -0.0 8.9,-12.50912967478607 13 -10 12.3,-1 -9.838737995165925 4.184303648510216 -9.3,-15 -8.011415858287453 -0.0 8.9))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POLYGON ZM ((-16 14.017 9 15,-2 9.0 -9 16.542,-12 -11 -10.724 19.394586627294736,-16 14.017 9 15),(-15 -8.011415858287453 -0.0 8.9,-12.50912967478607 13 -10 12.3,-1 -9.838737995165925 4.184303648510216 -9.3,-15 -8.011415858287453 -0.0 8.9))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON ZM ((-16 14.017 9 15,-2 9.0 -9 16.542,-12 -11 -10.724 19.394586627294736,-16 14.017 9 15),(-15 -8.011415858287453 -0.0 8.9,-12.50912967478607 13 -10 12.3,-1 -9.838737995165925 4.184303648510216 -9.3,-15 -8.011415858287453 -0.0 8.9))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON ZM ((-16 14.017 9 15,-2 9.0 -9 16.542,-12 -11 -10.724 19.394586627294736,-16 14.017 9 15),(-15 -8.011415858287453 -0.0 8.9,-12.50912967478607 13 -10 12.3,-1 -9.838737995165925 4.184303648510216 -9.3,-15 -8.011415858287453 -0.0 8.9))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON ZM ((-16 14.017 9 15,-2 9.0 -9 16.542,-12 -11 -10.724 19.394586627294736,-16 14.017 9 15),(-15 -8.011415858287453 -0.0 8.9,-12.50912967478607 13 -10 12.3,-1 -9.838737995165925 4.184303648510216 -9.3,-15 -8.011415858287453 -0.0 8.9))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON ZM ((-16 14.017 9 15,-2 9.0 -9 16.542,-12 -11 -10.724 19.394586627294736,-16 14.017 9 15),(-15 -8.011415858287453 -0.0 8.9,-12.50912967478607 13 -10 12.3,-1 -9.838737995165925 4.184303648510216 -9.3,-15 -8.011415858287453 -0.0 8.9))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON ZM ((-16 14.017 9 15,-2 9.0 -9 16.542,-12 -11 -10.724 19.394586627294736,-16 14.017 9 15),(-15 -8.011415858287453 -0.0 8.9,-12.50912967478607 13 -10 12.3,-1 -9.838737995165925 4.184303648510216 -9.3,-15 -8.011415858287453 -0.0 8.9))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT ((-13 -6))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT ((-13 -6))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT ((-13 -6))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT ((-13 -6))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT ((-13 -6))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((-13 -6))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((-13 -6))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((-13 -6))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((-13 -6))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((-13 -6))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT ((-13 -6))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT ((-13 -6))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT ((-13 -6))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOINT ((-13 -6))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOINT ((-13 -6))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOINT ((-13 -6))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOINT ((-13 -6))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((-13 -6))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOINT ((-13 -6))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((-13 -6))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((-13 -6))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((-13 -6))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((-13 -6))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((-13 -6))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING Z (4 -11 18,-3 -2 11)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING Z (4 -11 18,-3 -2 11)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING Z (4 -11 18,-3 -2 11)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING Z (4 -11 18,-3 -2 11)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING Z (4 -11 18,-3 -2 11)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING Z (4 -11 18,-3 -2 11)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING Z (4 -11 18,-3 -2 11)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING Z (4 -11 18,-3 -2 11)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING Z (4 -11 18,-3 -2 11)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING Z (4 -11 18,-3 -2 11)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING Z (4 -11 18,-3 -2 11)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING Z (4 -11 18,-3 -2 11)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING Z (4 -11 18,-3 -2 11)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('LINESTRING Z (4 -11 18,-3 -2 11)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('LINESTRING Z (4 -11 18,-3 -2 11)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('LINESTRING Z (4 -11 18,-3 -2 11)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('LINESTRING Z (4 -11 18,-3 -2 11)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING Z (4 -11 18,-3 -2 11)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('LINESTRING Z (4 -11 18,-3 -2 11)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING Z (4 -11 18,-3 -2 11)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING Z (4 -11 18,-3 -2 11)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING Z (4 -11 18,-3 -2 11)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING Z (4 -11 18,-3 -2 11)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING Z (4 -11 18,-3 -2 11)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION (POINT (-16.7 12),LINESTRING (-13 -14,7.644 -19.952183402715097,20 -10,1 -15.8))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION (POINT (-16.7 12),LINESTRING (-13 -14,7.644 -19.952183402715097,20 -10,1 -15.8))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION (POINT (-16.7 12),LINESTRING (-13 -14,7.644 -19.952183402715097,20 -10,1 -15.8))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('GEOMETRYCOLLECTION (POINT (-16.7 12),LINESTRING (-13 -14,7.644 -19.952183402715097,20 -10,1 -15.8))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('GEOMETRYCOLLECTION (POINT (-16.7 12),LINESTRING (-13 -14,7.644 -19.952183402715097,20 -10,1 -15.8))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION (POINT (-16.7 12),LINESTRING (-13 -14,7.644 -19.952183402715097,20 -10,1 -15.8))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION (POINT (-16.7 12),LINESTRING (-13 -14,7.644 -19.952183402715097,20 -10,1 -15.8))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION (POINT (-16.7 12),LINESTRING (-13 -14,7.644 -19.952183402715097,20 -10,1 -15.8))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION (POINT (-16.7 12),LINESTRING (-13 -14,7.644 -19.952183402715097,20 -10,1 -15.8))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION (POINT (-16.7 12),LINESTRING (-13 -14,7.644 -19.952183402715097,20 -10,1 -15.8))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION (POINT (-16.7 12),LINESTRING (-13 -14,7.644 -19.952183402715097,20 -10,1 -15.8))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION (POINT (-16.7 12),LINESTRING (-13 -14,7.644 -19.952183402715097,20 -10,1 -15.8))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION (POINT (-16.7 12),LINESTRING (-13 -14,7.644 -19.952183402715097,20 -10,1 -15.8))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('GEOMETRYCOLLECTION (POINT (-16.7 12),LINESTRING (-13 -14,7.644 -19.952183402715097,20 -10,1 -15.8))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('GEOMETRYCOLLECTION (POINT (-16.7 12),LINESTRING (-13 -14,7.644 -19.952183402715097,20 -10,1 -15.8))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('GEOMETRYCOLLECTION (POINT (-16.7 12),LINESTRING (-13 -14,7.644 -19.952183402715097,20 -10,1 -15.8))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('GEOMETRYCOLLECTION (POINT (-16.7 12),LINESTRING (-13 -14,7.644 -19.952183402715097,20 -10,1 -15.8))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION (POINT (-16.7 12),LINESTRING (-13 -14,7.644 -19.952183402715097,20 -10,1 -15.8))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('GEOMETRYCOLLECTION (POINT (-16.7 12),LINESTRING (-13 -14,7.644 -19.952183402715097,20 -10,1 -15.8))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION (POINT (-16.7 12),LINESTRING (-13 -14,7.644 -19.952183402715097,20 -10,1 -15.8))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION (POINT (-16.7 12),LINESTRING (-13 -14,7.644 -19.952183402715097,20 -10,1 -15.8))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION (POINT (-16.7 12),LINESTRING (-13 -14,7.644 -19.952183402715097,20 -10,1 -15.8))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION (POINT (-16.7 12),LINESTRING (-13 -14,7.644 -19.952183402715097,20 -10,1 -15.8))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION (POINT (-16.7 12),LINESTRING (-13 -14,7.644 -19.952183402715097,20 -10,1 -15.8))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON ((-6.3 -17.139,14.8 -5,14 -1,18 -14.934,18.281 11.892,-15 2.219252688020216,-6.3 -17.139),(0 6,11 -17,-19 17.0,19.8 -13,0 6))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON ((-6.3 -17.139,14.8 -5,14 -1,18 -14.934,18.281 11.892,-15 2.219252688020216,-6.3 -17.139),(0 6,11 -17,-19 17.0,19.8 -13,0 6))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON ((-6.3 -17.139,14.8 -5,14 -1,18 -14.934,18.281 11.892,-15 2.219252688020216,-6.3 -17.139),(0 6,11 -17,-19 17.0,19.8 -13,0 6))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYGON ((-6.3 -17.139,14.8 -5,14 -1,18 -14.934,18.281 11.892,-15 2.219252688020216,-6.3 -17.139),(0 6,11 -17,-19 17.0,19.8 -13,0 6))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYGON ((-6.3 -17.139,14.8 -5,14 -1,18 -14.934,18.281 11.892,-15 2.219252688020216,-6.3 -17.139),(0 6,11 -17,-19 17.0,19.8 -13,0 6))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON ((-6.3 -17.139,14.8 -5,14 -1,18 -14.934,18.281 11.892,-15 2.219252688020216,-6.3 -17.139),(0 6,11 -17,-19 17.0,19.8 -13,0 6))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON ((-6.3 -17.139,14.8 -5,14 -1,18 -14.934,18.281 11.892,-15 2.219252688020216,-6.3 -17.139),(0 6,11 -17,-19 17.0,19.8 -13,0 6))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON ((-6.3 -17.139,14.8 -5,14 -1,18 -14.934,18.281 11.892,-15 2.219252688020216,-6.3 -17.139),(0 6,11 -17,-19 17.0,19.8 -13,0 6))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON ((-6.3 -17.139,14.8 -5,14 -1,18 -14.934,18.281 11.892,-15 2.219252688020216,-6.3 -17.139),(0 6,11 -17,-19 17.0,19.8 -13,0 6))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON ((-6.3 -17.139,14.8 -5,14 -1,18 -14.934,18.281 11.892,-15 2.219252688020216,-6.3 -17.139),(0 6,11 -17,-19 17.0,19.8 -13,0 6))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON ((-6.3 -17.139,14.8 -5,14 -1,18 -14.934,18.281 11.892,-15 2.219252688020216,-6.3 -17.139),(0 6,11 -17,-19 17.0,19.8 -13,0 6))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON ((-6.3 -17.139,14.8 -5,14 -1,18 -14.934,18.281 11.892,-15 2.219252688020216,-6.3 -17.139),(0 6,11 -17,-19 17.0,19.8 -13,0 6))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON ((-6.3 -17.139,14.8 -5,14 -1,18 -14.934,18.281 11.892,-15 2.219252688020216,-6.3 -17.139),(0 6,11 -17,-19 17.0,19.8 -13,0 6))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POLYGON ((-6.3 -17.139,14.8 -5,14 -1,18 -14.934,18.281 11.892,-15 2.219252688020216,-6.3 -17.139),(0 6,11 -17,-19 17.0,19.8 -13,0 6))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POLYGON ((-6.3 -17.139,14.8 -5,14 -1,18 -14.934,18.281 11.892,-15 2.219252688020216,-6.3 -17.139),(0 6,11 -17,-19 17.0,19.8 -13,0 6))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POLYGON ((-6.3 -17.139,14.8 -5,14 -1,18 -14.934,18.281 11.892,-15 2.219252688020216,-6.3 -17.139),(0 6,11 -17,-19 17.0,19.8 -13,0 6))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POLYGON ((-6.3 -17.139,14.8 -5,14 -1,18 -14.934,18.281 11.892,-15 2.219252688020216,-6.3 -17.139),(0 6,11 -17,-19 17.0,19.8 -13,0 6))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON ((-6.3 -17.139,14.8 -5,14 -1,18 -14.934,18.281 11.892,-15 2.219252688020216,-6.3 -17.139),(0 6,11 -17,-19 17.0,19.8 -13,0 6))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POLYGON ((-6.3 -17.139,14.8 -5,14 -1,18 -14.934,18.281 11.892,-15 2.219252688020216,-6.3 -17.139),(0 6,11 -17,-19 17.0,19.8 -13,0 6))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON ((-6.3 -17.139,14.8 -5,14 -1,18 -14.934,18.281 11.892,-15 2.219252688020216,-6.3 -17.139),(0 6,11 -17,-19 17.0,19.8 -13,0 6))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON ((-6.3 -17.139,14.8 -5,14 -1,18 -14.934,18.281 11.892,-15 2.219252688020216,-6.3 -17.139),(0 6,11 -17,-19 17.0,19.8 -13,0 6))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON ((-6.3 -17.139,14.8 -5,14 -1,18 -14.934,18.281 11.892,-15 2.219252688020216,-6.3 -17.139),(0 6,11 -17,-19 17.0,19.8 -13,0 6))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON ((-6.3 -17.139,14.8 -5,14 -1,18 -14.934,18.281 11.892,-15 2.219252688020216,-6.3 -17.139),(0 6,11 -17,-19 17.0,19.8 -13,0 6))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON ((-6.3 -17.139,14.8 -5,14 -1,18 -14.934,18.281 11.892,-15 2.219252688020216,-6.3 -17.139),(0 6,11 -17,-19 17.0,19.8 -13,0 6))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT ZM ((-13 -10 13 -11),(-1 0.428 -7 -8.6),(-15 -6 -8.218 10))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT ZM ((-13 -10 13 -11),(-1 0.428 -7 -8.6),(-15 -6 -8.218 10))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT ZM ((-13 -10 13 -11),(-1 0.428 -7 -8.6),(-15 -6 -8.218 10))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT ZM ((-13 -10 13 -11),(-1 0.428 -7 -8.6),(-15 -6 -8.218 10))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT ZM ((-13 -10 13 -11),(-1 0.428 -7 -8.6),(-15 -6 -8.218 10))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ZM ((-13 -10 13 -11),(-1 0.428 -7 -8.6),(-15 -6 -8.218 10))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ZM ((-13 -10 13 -11),(-1 0.428 -7 -8.6),(-15 -6 -8.218 10))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ZM ((-13 -10 13 -11),(-1 0.428 -7 -8.6),(-15 -6 -8.218 10))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ZM ((-13 -10 13 -11),(-1 0.428 -7 -8.6),(-15 -6 -8.218 10))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ZM ((-13 -10 13 -11),(-1 0.428 -7 -8.6),(-15 -6 -8.218 10))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT ZM ((-13 -10 13 -11),(-1 0.428 -7 -8.6),(-15 -6 -8.218 10))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT ZM ((-13 -10 13 -11),(-1 0.428 -7 -8.6),(-15 -6 -8.218 10))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT ZM ((-13 -10 13 -11),(-1 0.428 -7 -8.6),(-15 -6 -8.218 10))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOINT ZM ((-13 -10 13 -11),(-1 0.428 -7 -8.6),(-15 -6 -8.218 10))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOINT ZM ((-13 -10 13 -11),(-1 0.428 -7 -8.6),(-15 -6 -8.218 10))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOINT ZM ((-13 -10 13 -11),(-1 0.428 -7 -8.6),(-15 -6 -8.218 10))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOINT ZM ((-13 -10 13 -11),(-1 0.428 -7 -8.6),(-15 -6 -8.218 10))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ZM ((-13 -10 13 -11),(-1 0.428 -7 -8.6),(-15 -6 -8.218 10))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOINT ZM ((-13 -10 13 -11),(-1 0.428 -7 -8.6),(-15 -6 -8.218 10))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ZM ((-13 -10 13 -11),(-1 0.428 -7 -8.6),(-15 -6 -8.218 10))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ZM ((-13 -10 13 -11),(-1 0.428 -7 -8.6),(-15 -6 -8.218 10))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ZM ((-13 -10 13 -11),(-1 0.428 -7 -8.6),(-15 -6 -8.218 10))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ZM ((-13 -10 13 -11),(-1 0.428 -7 -8.6),(-15 -6 -8.218 10))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ZM ((-13 -10 13 -11),(-1 0.428 -7 -8.6),(-15 -6 -8.218 10))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT ((9 -15),(-4.465 13),(-3 -11),(9 -2.5))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT ((9 -15),(-4.465 13),(-3 -11),(9 -2.5))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT ((9 -15),(-4.465 13),(-3 -11),(9 -2.5))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT ((9 -15),(-4.465 13),(-3 -11),(9 -2.5))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT ((9 -15),(-4.465 13),(-3 -11),(9 -2.5))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((9 -15),(-4.465 13),(-3 -11),(9 -2.5))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((9 -15),(-4.465 13),(-3 -11),(9 -2.5))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((9 -15),(-4.465 13),(-3 -11),(9 -2.5))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((9 -15),(-4.465 13),(-3 -11),(9 -2.5))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((9 -15),(-4.465 13),(-3 -11),(9 -2.5))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT ((9 -15),(-4.465 13),(-3 -11),(9 -2.5))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT ((9 -15),(-4.465 13),(-3 -11),(9 -2.5))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT ((9 -15),(-4.465 13),(-3 -11),(9 -2.5))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOINT ((9 -15),(-4.465 13),(-3 -11),(9 -2.5))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOINT ((9 -15),(-4.465 13),(-3 -11),(9 -2.5))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOINT ((9 -15),(-4.465 13),(-3 -11),(9 -2.5))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOINT ((9 -15),(-4.465 13),(-3 -11),(9 -2.5))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((9 -15),(-4.465 13),(-3 -11),(9 -2.5))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOINT ((9 -15),(-4.465 13),(-3 -11),(9 -2.5))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((9 -15),(-4.465 13),(-3 -11),(9 -2.5))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((9 -15),(-4.465 13),(-3 -11),(9 -2.5))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((9 -15),(-4.465 13),(-3 -11),(9 -2.5))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((9 -15),(-4.465 13),(-3 -11),(9 -2.5))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((9 -15),(-4.465 13),(-3 -11),(9 -2.5))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING ((-12 4.918,-18 -7.101,14.796 -14,-5 19,-2 -4,-18 -2,-8 -13.315863036709183))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING ((-12 4.918,-18 -7.101,14.796 -14,-5 19,-2 -4,-18 -2,-8 -13.315863036709183))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING ((-12 4.918,-18 -7.101,14.796 -14,-5 19,-2 -4,-18 -2,-8 -13.315863036709183))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTILINESTRING ((-12 4.918,-18 -7.101,14.796 -14,-5 19,-2 -4,-18 -2,-8 -13.315863036709183))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTILINESTRING ((-12 4.918,-18 -7.101,14.796 -14,-5 19,-2 -4,-18 -2,-8 -13.315863036709183))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING ((-12 4.918,-18 -7.101,14.796 -14,-5 19,-2 -4,-18 -2,-8 -13.315863036709183))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING ((-12 4.918,-18 -7.101,14.796 -14,-5 19,-2 -4,-18 -2,-8 -13.315863036709183))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING ((-12 4.918,-18 -7.101,14.796 -14,-5 19,-2 -4,-18 -2,-8 -13.315863036709183))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING ((-12 4.918,-18 -7.101,14.796 -14,-5 19,-2 -4,-18 -2,-8 -13.315863036709183))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING ((-12 4.918,-18 -7.101,14.796 -14,-5 19,-2 -4,-18 -2,-8 -13.315863036709183))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING ((-12 4.918,-18 -7.101,14.796 -14,-5 19,-2 -4,-18 -2,-8 -13.315863036709183))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING ((-12 4.918,-18 -7.101,14.796 -14,-5 19,-2 -4,-18 -2,-8 -13.315863036709183))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING ((-12 4.918,-18 -7.101,14.796 -14,-5 19,-2 -4,-18 -2,-8 -13.315863036709183))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTILINESTRING ((-12 4.918,-18 -7.101,14.796 -14,-5 19,-2 -4,-18 -2,-8 -13.315863036709183))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTILINESTRING ((-12 4.918,-18 -7.101,14.796 -14,-5 19,-2 -4,-18 -2,-8 -13.315863036709183))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTILINESTRING ((-12 4.918,-18 -7.101,14.796 -14,-5 19,-2 -4,-18 -2,-8 -13.315863036709183))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTILINESTRING ((-12 4.918,-18 -7.101,14.796 -14,-5 19,-2 -4,-18 -2,-8 -13.315863036709183))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING ((-12 4.918,-18 -7.101,14.796 -14,-5 19,-2 -4,-18 -2,-8 -13.315863036709183))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTILINESTRING ((-12 4.918,-18 -7.101,14.796 -14,-5 19,-2 -4,-18 -2,-8 -13.315863036709183))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING ((-12 4.918,-18 -7.101,14.796 -14,-5 19,-2 -4,-18 -2,-8 -13.315863036709183))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING ((-12 4.918,-18 -7.101,14.796 -14,-5 19,-2 -4,-18 -2,-8 -13.315863036709183))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING ((-12 4.918,-18 -7.101,14.796 -14,-5 19,-2 -4,-18 -2,-8 -13.315863036709183))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING ((-12 4.918,-18 -7.101,14.796 -14,-5 19,-2 -4,-18 -2,-8 -13.315863036709183))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING ((-12 4.918,-18 -7.101,14.796 -14,-5 19,-2 -4,-18 -2,-8 -13.315863036709183))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON ZM ((-8.9 -8.537 -20 18,9 -17 16.732854405574557 1,-16 -6 4 13,4 -5.724086228929281 18 -4,-11.068 4 -6.3 -4.714,-8.9 -8.537 -20 18),(-5.7 -18 13.435 19.27,7 -16 20 11,4 1 -5 -15.176510076793965,-12 -16 -6 15,7 6.352 -13.061497617376624 -9,-5.7 -18 13.435 19.27))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON ZM ((-8.9 -8.537 -20 18,9 -17 16.732854405574557 1,-16 -6 4 13,4 -5.724086228929281 18 -4,-11.068 4 -6.3 -4.714,-8.9 -8.537 -20 18),(-5.7 -18 13.435 19.27,7 -16 20 11,4 1 -5 -15.176510076793965,-12 -16 -6 15,7 6.352 -13.061497617376624 -9,-5.7 -18 13.435 19.27))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POLYGON ZM ((-8.9 -8.537 -20 18,9 -17 16.732854405574557 1,-16 -6 4 13,4 -5.724086228929281 18 -4,-11.068 4 -6.3 -4.714,-8.9 -8.537 -20 18),(-5.7 -18 13.435 19.27,7 -16 20 11,4 1 -5 -15.176510076793965,-12 -16 -6 15,7 6.352 -13.061497617376624 -9,-5.7 -18 13.435 19.27))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYGON ZM ((-8.9 -8.537 -20 18,9 -17 16.732854405574557 1,-16 -6 4 13,4 -5.724086228929281 18 -4,-11.068 4 -6.3 -4.714,-8.9 -8.537 -20 18),(-5.7 -18 13.435 19.27,7 -16 20 11,4 1 -5 -15.176510076793965,-12 -16 -6 15,7 6.352 -13.061497617376624 -9,-5.7 -18 13.435 19.27))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POLYGON ZM ((-8.9 -8.537 -20 18,9 -17 16.732854405574557 1,-16 -6 4 13,4 -5.724086228929281 18 -4,-11.068 4 -6.3 -4.714,-8.9 -8.537 -20 18),(-5.7 -18 13.435 19.27,7 -16 20 11,4 1 -5 -15.176510076793965,-12 -16 -6 15,7 6.352 -13.061497617376624 -9,-5.7 -18 13.435 19.27))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON ZM ((-8.9 -8.537 -20 18,9 -17 16.732854405574557 1,-16 -6 4 13,4 -5.724086228929281 18 -4,-11.068 4 -6.3 -4.714,-8.9 -8.537 -20 18),(-5.7 -18 13.435 19.27,7 -16 20 11,4 1 -5 -15.176510076793965,-12 -16 -6 15,7 6.352 -13.061497617376624 -9,-5.7 -18 13.435 19.27))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON ZM ((-8.9 -8.537 -20 18,9 -17 16.732854405574557 1,-16 -6 4 13,4 -5.724086228929281 18 -4,-11.068 4 -6.3 -4.714,-8.9 -8.537 -20 18),(-5.7 -18 13.435 19.27,7 -16 20 11,4 1 -5 -15.176510076793965,-12 -16 -6 15,7 6.352 -13.061497617376624 -9,-5.7 -18 13.435 19.27))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON ZM ((-8.9 -8.537 -20 18,9 -17 16.732854405574557 1,-16 -6 4 13,4 -5.724086228929281 18 -4,-11.068 4 -6.3 -4.714,-8.9 -8.537 -20 18),(-5.7 -18 13.435 19.27,7 -16 20 11,4 1 -5 -15.176510076793965,-12 -16 -6 15,7 6.352 -13.061497617376624 -9,-5.7 -18 13.435 19.27))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON ZM ((-8.9 -8.537 -20 18,9 -17 16.732854405574557 1,-16 -6 4 13,4 -5.724086228929281 18 -4,-11.068 4 -6.3 -4.714,-8.9 -8.537 -20 18),(-5.7 -18 13.435 19.27,7 -16 20 11,4 1 -5 -15.176510076793965,-12 -16 -6 15,7 6.352 -13.061497617376624 -9,-5.7 -18 13.435 19.27))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POLYGON ZM ((-8.9 -8.537 -20 18,9 -17 16.732854405574557 1,-16 -6 4 13,4 -5.724086228929281 18 -4,-11.068 4 -6.3 -4.714,-8.9 -8.537 -20 18),(-5.7 -18 13.435 19.27,7 -16 20 11,4 1 -5 -15.176510076793965,-12 -16 -6 15,7 6.352 -13.061497617376624 -9,-5.7 -18 13.435 19.27))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON ZM ((-8.9 -8.537 -20 18,9 -17 16.732854405574557 1,-16 -6 4 13,4 -5.724086228929281 18 -4,-11.068 4 -6.3 -4.714,-8.9 -8.537 -20 18),(-5.7 -18 13.435 19.27,7 -16 20 11,4 1 -5 -15.176510076793965,-12 -16 -6 15,7 6.352 -13.061497617376624 -9,-5.7 -18 13.435 19.27))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON ZM ((-8.9 -8.537 -20 18,9 -17 16.732854405574557 1,-16 -6 4 13,4 -5.724086228929281 18 -4,-11.068 4 -6.3 -4.714,-8.9 -8.537 -20 18),(-5.7 -18 13.435 19.27,7 -16 20 11,4 1 -5 -15.176510076793965,-12 -16 -6 15,7 6.352 -13.061497617376624 -9,-5.7 -18 13.435 19.27))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POLYGON ZM ((-8.9 -8.537 -20 18,9 -17 16.732854405574557 1,-16 -6 4 13,4 -5.724086228929281 18 -4,-11.068 4 -6.3 -4.714,-8.9 -8.537 -20 18),(-5.7 -18 13.435 19.27,7 -16 20 11,4 1 -5 -15.176510076793965,-12 -16 -6 15,7 6.352 -13.061497617376624 -9,-5.7 -18 13.435 19.27))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POLYGON ZM ((-8.9 -8.537 -20 18,9 -17 16.732854405574557 1,-16 -6 4 13,4 -5.724086228929281 18 -4,-11.068 4 -6.3 -4.714,-8.9 -8.537 -20 18),(-5.7 -18 13.435 19.27,7 -16 20 11,4 1 -5 -15.176510076793965,-12 -16 -6 15,7 6.352 -13.061497617376624 -9,-5.7 -18 13.435 19.27))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POLYGON ZM ((-8.9 -8.537 -20 18,9 -17 16.732854405574557 1,-16 -6 4 13,4 -5.724086228929281 18 -4,-11.068 4 -6.3 -4.714,-8.9 -8.537 -20 18),(-5.7 -18 13.435 19.27,7 -16 20 11,4 1 -5 -15.176510076793965,-12 -16 -6 15,7 6.352 -13.061497617376624 -9,-5.7 -18 13.435 19.27))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POLYGON ZM ((-8.9 -8.537 -20 18,9 -17 16.732854405574557 1,-16 -6 4 13,4 -5.724086228929281 18 -4,-11.068 4 -6.3 -4.714,-8.9 -8.537 -20 18),(-5.7 -18 13.435 19.27,7 -16 20 11,4 1 -5 -15.176510076793965,-12 -16 -6 15,7 6.352 -13.061497617376624 -9,-5.7 -18 13.435 19.27))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POLYGON ZM ((-8.9 -8.537 -20 18,9 -17 16.732854405574557 1,-16 -6 4 13,4 -5.724086228929281 18 -4,-11.068 4 -6.3 -4.714,-8.9 -8.537 -20 18),(-5.7 -18 13.435 19.27,7 -16 20 11,4 1 -5 -15.176510076793965,-12 -16 -6 15,7 6.352 -13.061497617376624 -9,-5.7 -18 13.435 19.27))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON ZM ((-8.9 -8.537 -20 18,9 -17 16.732854405574557 1,-16 -6 4 13,4 -5.724086228929281 18 -4,-11.068 4 -6.3 -4.714,-8.9 -8.537 -20 18),(-5.7 -18 13.435 19.27,7 -16 20 11,4 1 -5 -15.176510076793965,-12 -16 -6 15,7 6.352 -13.061497617376624 -9,-5.7 -18 13.435 19.27))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POLYGON ZM ((-8.9 -8.537 -20 18,9 -17 16.732854405574557 1,-16 -6 4 13,4 -5.724086228929281 18 -4,-11.068 4 -6.3 -4.714,-8.9 -8.537 -20 18),(-5.7 -18 13.435 19.27,7 -16 20 11,4 1 -5 -15.176510076793965,-12 -16 -6 15,7 6.352 -13.061497617376624 -9,-5.7 -18 13.435 19.27))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON ZM ((-8.9 -8.537 -20 18,9 -17 16.732854405574557 1,-16 -6 4 13,4 -5.724086228929281 18 -4,-11.068 4 -6.3 -4.714,-8.9 -8.537 -20 18),(-5.7 -18 13.435 19.27,7 -16 20 11,4 1 -5 -15.176510076793965,-12 -16 -6 15,7 6.352 -13.061497617376624 -9,-5.7 -18 13.435 19.27))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON ZM ((-8.9 -8.537 -20 18,9 -17 16.732854405574557 1,-16 -6 4 13,4 -5.724086228929281 18 -4,-11.068 4 -6.3 -4.714,-8.9 -8.537 -20 18),(-5.7 -18 13.435 19.27,7 -16 20 11,4 1 -5 -15.176510076793965,-12 -16 -6 15,7 6.352 -13.061497617376624 -9,-5.7 -18 13.435 19.27))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON ZM ((-8.9 -8.537 -20 18,9 -17 16.732854405574557 1,-16 -6 4 13,4 -5.724086228929281 18 -4,-11.068 4 -6.3 -4.714,-8.9 -8.537 -20 18),(-5.7 -18 13.435 19.27,7 -16 20 11,4 1 -5 -15.176510076793965,-12 -16 -6 15,7 6.352 -13.061497617376624 -9,-5.7 -18 13.435 19.27))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON ZM ((-8.9 -8.537 -20 18,9 -17 16.732854405574557 1,-16 -6 4 13,4 -5.724086228929281 18 -4,-11.068 4 -6.3 -4.714,-8.9 -8.537 -20 18),(-5.7 -18 13.435 19.27,7 -16 20 11,4 1 -5 -15.176510076793965,-12 -16 -6 15,7 6.352 -13.061497617376624 -9,-5.7 -18 13.435 19.27))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POLYGON ZM ((-8.9 -8.537 -20 18,9 -17 16.732854405574557 1,-16 -6 4 13,4 -5.724086228929281 18 -4,-11.068 4 -6.3 -4.714,-8.9 -8.537 -20 18),(-5.7 -18 13.435 19.27,7 -16 20 11,4 1 -5 -15.176510076793965,-12 -16 -6 15,7 6.352 -13.061497617376624 -9,-5.7 -18 13.435 19.27))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON M (((-19.8 15.833 -7,5.115870704788811 -16.7 4,7 -11 7,-19.8 15.833 -7)))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON M (((-19.8 15.833 -7,5.115870704788811 -16.7 4,7 -11 7,-19.8 15.833 -7)))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON M (((-19.8 15.833 -7,5.115870704788811 -16.7 4,7 -11 7,-19.8 15.833 -7)))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON M (((-19.8 15.833 -7,5.115870704788811 -16.7 4,7 -11 7,-19.8 15.833 -7)))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON M (((-19.8 15.833 -7,5.115870704788811 -16.7 4,7 -11 7,-19.8 15.833 -7)))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON M (((-19.8 15.833 -7,5.115870704788811 -16.7 4,7 -11 7,-19.8 15.833 -7)))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON M (((-19.8 15.833 -7,5.115870704788811 -16.7 4,7 -11 7,-19.8 15.833 -7)))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON M (((-19.8 15.833 -7,5.115870704788811 -16.7 4,7 -11 7,-19.8 15.833 -7)))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON M (((-19.8 15.833 -7,5.115870704788811 -16.7 4,7 -11 7,-19.8 15.833 -7)))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON M (((-19.8 15.833 -7,5.115870704788811 -16.7 4,7 -11 7,-19.8 15.833 -7)))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON M (((-19.8 15.833 -7,5.115870704788811 -16.7 4,7 -11 7,-19.8 15.833 -7)))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON M (((-19.8 15.833 -7,5.115870704788811 -16.7 4,7 -11 7,-19.8 15.833 -7)))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON M (((-19.8 15.833 -7,5.115870704788811 -16.7 4,7 -11 7,-19.8 15.833 -7)))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOLYGON M (((-19.8 15.833 -7,5.115870704788811 -16.7 4,7 -11 7,-19.8 15.833 -7)))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOLYGON M (((-19.8 15.833 -7,5.115870704788811 -16.7 4,7 -11 7,-19.8 15.833 -7)))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOLYGON M (((-19.8 15.833 -7,5.115870704788811 -16.7 4,7 -11 7,-19.8 15.833 -7)))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOLYGON M (((-19.8 15.833 -7,5.115870704788811 -16.7 4,7 -11 7,-19.8 15.833 -7)))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON M (((-19.8 15.833 -7,5.115870704788811 -16.7 4,7 -11 7,-19.8 15.833 -7)))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOLYGON M (((-19.8 15.833 -7,5.115870704788811 -16.7 4,7 -11 7,-19.8 15.833 -7)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON M (((-19.8 15.833 -7,5.115870704788811 -16.7 4,7 -11 7,-19.8 15.833 -7)))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON M (((-19.8 15.833 -7,5.115870704788811 -16.7 4,7 -11 7,-19.8 15.833 -7)))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON M (((-19.8 15.833 -7,5.115870704788811 -16.7 4,7 -11 7,-19.8 15.833 -7)))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON M (((-19.8 15.833 -7,5.115870704788811 -16.7 4,7 -11 7,-19.8 15.833 -7)))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON M (((-19.8 15.833 -7,5.115870704788811 -16.7 4,7 -11 7,-19.8 15.833 -7)))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING (18.771 -7,-6.2 -4.2,-3 -9,18.895 -13.7,-5 -8,18 -11,-4.051 -12.2)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING (18.771 -7,-6.2 -4.2,-3 -9,18.895 -13.7,-5 -8,18 -11,-4.051 -12.2)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING (18.771 -7,-6.2 -4.2,-3 -9,18.895 -13.7,-5 -8,18 -11,-4.051 -12.2)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING (18.771 -7,-6.2 -4.2,-3 -9,18.895 -13.7,-5 -8,18 -11,-4.051 -12.2)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING (18.771 -7,-6.2 -4.2,-3 -9,18.895 -13.7,-5 -8,18 -11,-4.051 -12.2)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (18.771 -7,-6.2 -4.2,-3 -9,18.895 -13.7,-5 -8,18 -11,-4.051 -12.2)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (18.771 -7,-6.2 -4.2,-3 -9,18.895 -13.7,-5 -8,18 -11,-4.051 -12.2)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (18.771 -7,-6.2 -4.2,-3 -9,18.895 -13.7,-5 -8,18 -11,-4.051 -12.2)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (18.771 -7,-6.2 -4.2,-3 -9,18.895 -13.7,-5 -8,18 -11,-4.051 -12.2)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (18.771 -7,-6.2 -4.2,-3 -9,18.895 -13.7,-5 -8,18 -11,-4.051 -12.2)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING (18.771 -7,-6.2 -4.2,-3 -9,18.895 -13.7,-5 -8,18 -11,-4.051 -12.2)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING (18.771 -7,-6.2 -4.2,-3 -9,18.895 -13.7,-5 -8,18 -11,-4.051 -12.2)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING (18.771 -7,-6.2 -4.2,-3 -9,18.895 -13.7,-5 -8,18 -11,-4.051 -12.2)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('LINESTRING (18.771 -7,-6.2 -4.2,-3 -9,18.895 -13.7,-5 -8,18 -11,-4.051 -12.2)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('LINESTRING (18.771 -7,-6.2 -4.2,-3 -9,18.895 -13.7,-5 -8,18 -11,-4.051 -12.2)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('LINESTRING (18.771 -7,-6.2 -4.2,-3 -9,18.895 -13.7,-5 -8,18 -11,-4.051 -12.2)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('LINESTRING (18.771 -7,-6.2 -4.2,-3 -9,18.895 -13.7,-5 -8,18 -11,-4.051 -12.2)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (18.771 -7,-6.2 -4.2,-3 -9,18.895 -13.7,-5 -8,18 -11,-4.051 -12.2)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('LINESTRING (18.771 -7,-6.2 -4.2,-3 -9,18.895 -13.7,-5 -8,18 -11,-4.051 -12.2)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (18.771 -7,-6.2 -4.2,-3 -9,18.895 -13.7,-5 -8,18 -11,-4.051 -12.2)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (18.771 -7,-6.2 -4.2,-3 -9,18.895 -13.7,-5 -8,18 -11,-4.051 -12.2)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (18.771 -7,-6.2 -4.2,-3 -9,18.895 -13.7,-5 -8,18 -11,-4.051 -12.2)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (18.771 -7,-6.2 -4.2,-3 -9,18.895 -13.7,-5 -8,18 -11,-4.051 -12.2)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (18.771 -7,-6.2 -4.2,-3 -9,18.895 -13.7,-5 -8,18 -11,-4.051 -12.2)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT Z ((-6 2.358 -1.042703008817547),(4 19 1),(-3.057893192540774 14 6.699226682115068),(-13.1 8.869 -11.9),(7.934211596560306 -6.790893769769095 -10))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT Z ((-6 2.358 -1.042703008817547),(4 19 1),(-3.057893192540774 14 6.699226682115068),(-13.1 8.869 -11.9),(7.934211596560306 -6.790893769769095 -10))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT Z ((-6 2.358 -1.042703008817547),(4 19 1),(-3.057893192540774 14 6.699226682115068),(-13.1 8.869 -11.9),(7.934211596560306 -6.790893769769095 -10))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT Z ((-6 2.358 -1.042703008817547),(4 19 1),(-3.057893192540774 14 6.699226682115068),(-13.1 8.869 -11.9),(7.934211596560306 -6.790893769769095 -10))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT Z ((-6 2.358 -1.042703008817547),(4 19 1),(-3.057893192540774 14 6.699226682115068),(-13.1 8.869 -11.9),(7.934211596560306 -6.790893769769095 -10))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT Z ((-6 2.358 -1.042703008817547),(4 19 1),(-3.057893192540774 14 6.699226682115068),(-13.1 8.869 -11.9),(7.934211596560306 -6.790893769769095 -10))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT Z ((-6 2.358 -1.042703008817547),(4 19 1),(-3.057893192540774 14 6.699226682115068),(-13.1 8.869 -11.9),(7.934211596560306 -6.790893769769095 -10))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT Z ((-6 2.358 -1.042703008817547),(4 19 1),(-3.057893192540774 14 6.699226682115068),(-13.1 8.869 -11.9),(7.934211596560306 -6.790893769769095 -10))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT Z ((-6 2.358 -1.042703008817547),(4 19 1),(-3.057893192540774 14 6.699226682115068),(-13.1 8.869 -11.9),(7.934211596560306 -6.790893769769095 -10))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT Z ((-6 2.358 -1.042703008817547),(4 19 1),(-3.057893192540774 14 6.699226682115068),(-13.1 8.869 -11.9),(7.934211596560306 -6.790893769769095 -10))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT Z ((-6 2.358 -1.042703008817547),(4 19 1),(-3.057893192540774 14 6.699226682115068),(-13.1 8.869 -11.9),(7.934211596560306 -6.790893769769095 -10))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT Z ((-6 2.358 -1.042703008817547),(4 19 1),(-3.057893192540774 14 6.699226682115068),(-13.1 8.869 -11.9),(7.934211596560306 -6.790893769769095 -10))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT Z ((-6 2.358 -1.042703008817547),(4 19 1),(-3.057893192540774 14 6.699226682115068),(-13.1 8.869 -11.9),(7.934211596560306 -6.790893769769095 -10))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOINT Z ((-6 2.358 -1.042703008817547),(4 19 1),(-3.057893192540774 14 6.699226682115068),(-13.1 8.869 -11.9),(7.934211596560306 -6.790893769769095 -10))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOINT Z ((-6 2.358 -1.042703008817547),(4 19 1),(-3.057893192540774 14 6.699226682115068),(-13.1 8.869 -11.9),(7.934211596560306 -6.790893769769095 -10))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOINT Z ((-6 2.358 -1.042703008817547),(4 19 1),(-3.057893192540774 14 6.699226682115068),(-13.1 8.869 -11.9),(7.934211596560306 -6.790893769769095 -10))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOINT Z ((-6 2.358 -1.042703008817547),(4 19 1),(-3.057893192540774 14 6.699226682115068),(-13.1 8.869 -11.9),(7.934211596560306 -6.790893769769095 -10))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT Z ((-6 2.358 -1.042703008817547),(4 19 1),(-3.057893192540774 14 6.699226682115068),(-13.1 8.869 -11.9),(7.934211596560306 -6.790893769769095 -10))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOINT Z ((-6 2.358 -1.042703008817547),(4 19 1),(-3.057893192540774 14 6.699226682115068),(-13.1 8.869 -11.9),(7.934211596560306 -6.790893769769095 -10))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT Z ((-6 2.358 -1.042703008817547),(4 19 1),(-3.057893192540774 14 6.699226682115068),(-13.1 8.869 -11.9),(7.934211596560306 -6.790893769769095 -10))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT Z ((-6 2.358 -1.042703008817547),(4 19 1),(-3.057893192540774 14 6.699226682115068),(-13.1 8.869 -11.9),(7.934211596560306 -6.790893769769095 -10))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT Z ((-6 2.358 -1.042703008817547),(4 19 1),(-3.057893192540774 14 6.699226682115068),(-13.1 8.869 -11.9),(7.934211596560306 -6.790893769769095 -10))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT Z ((-6 2.358 -1.042703008817547),(4 19 1),(-3.057893192540774 14 6.699226682115068),(-13.1 8.869 -11.9),(7.934211596560306 -6.790893769769095 -10))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT Z ((-6 2.358 -1.042703008817547),(4 19 1),(-3.057893192540774 14 6.699226682115068),(-13.1 8.869 -11.9),(7.934211596560306 -6.790893769769095 -10))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT Z ((14.48183136732738 -13.188 4),(-17 -13.538 -12),(-7.113 -19 -3),(16 9 1.01285336474643))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT Z ((14.48183136732738 -13.188 4),(-17 -13.538 -12),(-7.113 -19 -3),(16 9 1.01285336474643))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT Z ((14.48183136732738 -13.188 4),(-17 -13.538 -12),(-7.113 -19 -3),(16 9 1.01285336474643))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT Z ((14.48183136732738 -13.188 4),(-17 -13.538 -12),(-7.113 -19 -3),(16 9 1.01285336474643))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT Z ((14.48183136732738 -13.188 4),(-17 -13.538 -12),(-7.113 -19 -3),(16 9 1.01285336474643))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT Z ((14.48183136732738 -13.188 4),(-17 -13.538 -12),(-7.113 -19 -3),(16 9 1.01285336474643))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT Z ((14.48183136732738 -13.188 4),(-17 -13.538 -12),(-7.113 -19 -3),(16 9 1.01285336474643))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT Z ((14.48183136732738 -13.188 4),(-17 -13.538 -12),(-7.113 -19 -3),(16 9 1.01285336474643))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT Z ((14.48183136732738 -13.188 4),(-17 -13.538 -12),(-7.113 -19 -3),(16 9 1.01285336474643))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT Z ((14.48183136732738 -13.188 4),(-17 -13.538 -12),(-7.113 -19 -3),(16 9 1.01285336474643))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT Z ((14.48183136732738 -13.188 4),(-17 -13.538 -12),(-7.113 -19 -3),(16 9 1.01285336474643))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT Z ((14.48183136732738 -13.188 4),(-17 -13.538 -12),(-7.113 -19 -3),(16 9 1.01285336474643))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT Z ((14.48183136732738 -13.188 4),(-17 -13.538 -12),(-7.113 -19 -3),(16 9 1.01285336474643))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOINT Z ((14.48183136732738 -13.188 4),(-17 -13.538 -12),(-7.113 -19 -3),(16 9 1.01285336474643))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOINT Z ((14.48183136732738 -13.188 4),(-17 -13.538 -12),(-7.113 -19 -3),(16 9 1.01285336474643))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOINT Z ((14.48183136732738 -13.188 4),(-17 -13.538 -12),(-7.113 -19 -3),(16 9 1.01285336474643))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOINT Z ((14.48183136732738 -13.188 4),(-17 -13.538 -12),(-7.113 -19 -3),(16 9 1.01285336474643))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT Z ((14.48183136732738 -13.188 4),(-17 -13.538 -12),(-7.113 -19 -3),(16 9 1.01285336474643))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOINT Z ((14.48183136732738 -13.188 4),(-17 -13.538 -12),(-7.113 -19 -3),(16 9 1.01285336474643))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT Z ((14.48183136732738 -13.188 4),(-17 -13.538 -12),(-7.113 -19 -3),(16 9 1.01285336474643))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT Z ((14.48183136732738 -13.188 4),(-17 -13.538 -12),(-7.113 -19 -3),(16 9 1.01285336474643))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT Z ((14.48183136732738 -13.188 4),(-17 -13.538 -12),(-7.113 -19 -3),(16 9 1.01285336474643))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT Z ((14.48183136732738 -13.188 4),(-17 -13.538 -12),(-7.113 -19 -3),(16 9 1.01285336474643))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT Z ((14.48183136732738 -13.188 4),(-17 -13.538 -12),(-7.113 -19 -3),(16 9 1.01285336474643))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING M ((12.3 1.214435027507534 6.3,-16.875560865221008 -18.356678262338338 9,-19 -8 -17.2,10.4 9.688 16,2.097 5 -4.9))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING M ((12.3 1.214435027507534 6.3,-16.875560865221008 -18.356678262338338 9,-19 -8 -17.2,10.4 9.688 16,2.097 5 -4.9))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING M ((12.3 1.214435027507534 6.3,-16.875560865221008 -18.356678262338338 9,-19 -8 -17.2,10.4 9.688 16,2.097 5 -4.9))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTILINESTRING M ((12.3 1.214435027507534 6.3,-16.875560865221008 -18.356678262338338 9,-19 -8 -17.2,10.4 9.688 16,2.097 5 -4.9))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTILINESTRING M ((12.3 1.214435027507534 6.3,-16.875560865221008 -18.356678262338338 9,-19 -8 -17.2,10.4 9.688 16,2.097 5 -4.9))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING M ((12.3 1.214435027507534 6.3,-16.875560865221008 -18.356678262338338 9,-19 -8 -17.2,10.4 9.688 16,2.097 5 -4.9))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING M ((12.3 1.214435027507534 6.3,-16.875560865221008 -18.356678262338338 9,-19 -8 -17.2,10.4 9.688 16,2.097 5 -4.9))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING M ((12.3 1.214435027507534 6.3,-16.875560865221008 -18.356678262338338 9,-19 -8 -17.2,10.4 9.688 16,2.097 5 -4.9))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING M ((12.3 1.214435027507534 6.3,-16.875560865221008 -18.356678262338338 9,-19 -8 -17.2,10.4 9.688 16,2.097 5 -4.9))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING M ((12.3 1.214435027507534 6.3,-16.875560865221008 -18.356678262338338 9,-19 -8 -17.2,10.4 9.688 16,2.097 5 -4.9))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING M ((12.3 1.214435027507534 6.3,-16.875560865221008 -18.356678262338338 9,-19 -8 -17.2,10.4 9.688 16,2.097 5 -4.9))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING M ((12.3 1.214435027507534 6.3,-16.875560865221008 -18.356678262338338 9,-19 -8 -17.2,10.4 9.688 16,2.097 5 -4.9))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING M ((12.3 1.214435027507534 6.3,-16.875560865221008 -18.356678262338338 9,-19 -8 -17.2,10.4 9.688 16,2.097 5 -4.9))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTILINESTRING M ((12.3 1.214435027507534 6.3,-16.875560865221008 -18.356678262338338 9,-19 -8 -17.2,10.4 9.688 16,2.097 5 -4.9))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTILINESTRING M ((12.3 1.214435027507534 6.3,-16.875560865221008 -18.356678262338338 9,-19 -8 -17.2,10.4 9.688 16,2.097 5 -4.9))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTILINESTRING M ((12.3 1.214435027507534 6.3,-16.875560865221008 -18.356678262338338 9,-19 -8 -17.2,10.4 9.688 16,2.097 5 -4.9))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTILINESTRING M ((12.3 1.214435027507534 6.3,-16.875560865221008 -18.356678262338338 9,-19 -8 -17.2,10.4 9.688 16,2.097 5 -4.9))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING M ((12.3 1.214435027507534 6.3,-16.875560865221008 -18.356678262338338 9,-19 -8 -17.2,10.4 9.688 16,2.097 5 -4.9))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTILINESTRING M ((12.3 1.214435027507534 6.3,-16.875560865221008 -18.356678262338338 9,-19 -8 -17.2,10.4 9.688 16,2.097 5 -4.9))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING M ((12.3 1.214435027507534 6.3,-16.875560865221008 -18.356678262338338 9,-19 -8 -17.2,10.4 9.688 16,2.097 5 -4.9))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING M ((12.3 1.214435027507534 6.3,-16.875560865221008 -18.356678262338338 9,-19 -8 -17.2,10.4 9.688 16,2.097 5 -4.9))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING M ((12.3 1.214435027507534 6.3,-16.875560865221008 -18.356678262338338 9,-19 -8 -17.2,10.4 9.688 16,2.097 5 -4.9))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING M ((12.3 1.214435027507534 6.3,-16.875560865221008 -18.356678262338338 9,-19 -8 -17.2,10.4 9.688 16,2.097 5 -4.9))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING M ((12.3 1.214435027507534 6.3,-16.875560865221008 -18.356678262338338 9,-19 -8 -17.2,10.4 9.688 16,2.097 5 -4.9))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON (((5 9,-9.6 -11,-8 -5,-1.797599545304493 12,2.024377211957372 16,9 11.0,5 9)),((12 20,-17 -13,-15 -4,17 13.046757773066211,8 5.830299048207529,12 20)),((-5.0 -18,11.6 -16,-19.821 -19.4,6.7 -16.885,-10.034432176123902 -19.951,-5.0 -18)))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON (((5 9,-9.6 -11,-8 -5,-1.797599545304493 12,2.024377211957372 16,9 11.0,5 9)),((12 20,-17 -13,-15 -4,17 13.046757773066211,8 5.830299048207529,12 20)),((-5.0 -18,11.6 -16,-19.821 -19.4,6.7 -16.885,-10.034432176123902 -19.951,-5.0 -18)))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON (((5 9,-9.6 -11,-8 -5,-1.797599545304493 12,2.024377211957372 16,9 11.0,5 9)),((12 20,-17 -13,-15 -4,17 13.046757773066211,8 5.830299048207529,12 20)),((-5.0 -18,11.6 -16,-19.821 -19.4,6.7 -16.885,-10.034432176123902 -19.951,-5.0 -18)))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON (((5 9,-9.6 -11,-8 -5,-1.797599545304493 12,2.024377211957372 16,9 11.0,5 9)),((12 20,-17 -13,-15 -4,17 13.046757773066211,8 5.830299048207529,12 20)),((-5.0 -18,11.6 -16,-19.821 -19.4,6.7 -16.885,-10.034432176123902 -19.951,-5.0 -18)))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON (((5 9,-9.6 -11,-8 -5,-1.797599545304493 12,2.024377211957372 16,9 11.0,5 9)),((12 20,-17 -13,-15 -4,17 13.046757773066211,8 5.830299048207529,12 20)),((-5.0 -18,11.6 -16,-19.821 -19.4,6.7 -16.885,-10.034432176123902 -19.951,-5.0 -18)))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON (((5 9,-9.6 -11,-8 -5,-1.797599545304493 12,2.024377211957372 16,9 11.0,5 9)),((12 20,-17 -13,-15 -4,17 13.046757773066211,8 5.830299048207529,12 20)),((-5.0 -18,11.6 -16,-19.821 -19.4,6.7 -16.885,-10.034432176123902 -19.951,-5.0 -18)))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON (((5 9,-9.6 -11,-8 -5,-1.797599545304493 12,2.024377211957372 16,9 11.0,5 9)),((12 20,-17 -13,-15 -4,17 13.046757773066211,8 5.830299048207529,12 20)),((-5.0 -18,11.6 -16,-19.821 -19.4,6.7 -16.885,-10.034432176123902 -19.951,-5.0 -18)))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON (((5 9,-9.6 -11,-8 -5,-1.797599545304493 12,2.024377211957372 16,9 11.0,5 9)),((12 20,-17 -13,-15 -4,17 13.046757773066211,8 5.830299048207529,12 20)),((-5.0 -18,11.6 -16,-19.821 -19.4,6.7 -16.885,-10.034432176123902 -19.951,-5.0 -18)))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON (((5 9,-9.6 -11,-8 -5,-1.797599545304493 12,2.024377211957372 16,9 11.0,5 9)),((12 20,-17 -13,-15 -4,17 13.046757773066211,8 5.830299048207529,12 20)),((-5.0 -18,11.6 -16,-19.821 -19.4,6.7 -16.885,-10.034432176123902 -19.951,-5.0 -18)))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON (((5 9,-9.6 -11,-8 -5,-1.797599545304493 12,2.024377211957372 16,9 11.0,5 9)),((12 20,-17 -13,-15 -4,17 13.046757773066211,8 5.830299048207529,12 20)),((-5.0 -18,11.6 -16,-19.821 -19.4,6.7 -16.885,-10.034432176123902 -19.951,-5.0 -18)))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON (((5 9,-9.6 -11,-8 -5,-1.797599545304493 12,2.024377211957372 16,9 11.0,5 9)),((12 20,-17 -13,-15 -4,17 13.046757773066211,8 5.830299048207529,12 20)),((-5.0 -18,11.6 -16,-19.821 -19.4,6.7 -16.885,-10.034432176123902 -19.951,-5.0 -18)))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON (((5 9,-9.6 -11,-8 -5,-1.797599545304493 12,2.024377211957372 16,9 11.0,5 9)),((12 20,-17 -13,-15 -4,17 13.046757773066211,8 5.830299048207529,12 20)),((-5.0 -18,11.6 -16,-19.821 -19.4,6.7 -16.885,-10.034432176123902 -19.951,-5.0 -18)))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON (((5 9,-9.6 -11,-8 -5,-1.797599545304493 12,2.024377211957372 16,9 11.0,5 9)),((12 20,-17 -13,-15 -4,17 13.046757773066211,8 5.830299048207529,12 20)),((-5.0 -18,11.6 -16,-19.821 -19.4,6.7 -16.885,-10.034432176123902 -19.951,-5.0 -18)))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOLYGON (((5 9,-9.6 -11,-8 -5,-1.797599545304493 12,2.024377211957372 16,9 11.0,5 9)),((12 20,-17 -13,-15 -4,17 13.046757773066211,8 5.830299048207529,12 20)),((-5.0 -18,11.6 -16,-19.821 -19.4,6.7 -16.885,-10.034432176123902 -19.951,-5.0 -18)))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOLYGON (((5 9,-9.6 -11,-8 -5,-1.797599545304493 12,2.024377211957372 16,9 11.0,5 9)),((12 20,-17 -13,-15 -4,17 13.046757773066211,8 5.830299048207529,12 20)),((-5.0 -18,11.6 -16,-19.821 -19.4,6.7 -16.885,-10.034432176123902 -19.951,-5.0 -18)))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOLYGON (((5 9,-9.6 -11,-8 -5,-1.797599545304493 12,2.024377211957372 16,9 11.0,5 9)),((12 20,-17 -13,-15 -4,17 13.046757773066211,8 5.830299048207529,12 20)),((-5.0 -18,11.6 -16,-19.821 -19.4,6.7 -16.885,-10.034432176123902 -19.951,-5.0 -18)))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOLYGON (((5 9,-9.6 -11,-8 -5,-1.797599545304493 12,2.024377211957372 16,9 11.0,5 9)),((12 20,-17 -13,-15 -4,17 13.046757773066211,8 5.830299048207529,12 20)),((-5.0 -18,11.6 -16,-19.821 -19.4,6.7 -16.885,-10.034432176123902 -19.951,-5.0 -18)))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON (((5 9,-9.6 -11,-8 -5,-1.797599545304493 12,2.024377211957372 16,9 11.0,5 9)),((12 20,-17 -13,-15 -4,17 13.046757773066211,8 5.830299048207529,12 20)),((-5.0 -18,11.6 -16,-19.821 -19.4,6.7 -16.885,-10.034432176123902 -19.951,-5.0 -18)))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOLYGON (((5 9,-9.6 -11,-8 -5,-1.797599545304493 12,2.024377211957372 16,9 11.0,5 9)),((12 20,-17 -13,-15 -4,17 13.046757773066211,8 5.830299048207529,12 20)),((-5.0 -18,11.6 -16,-19.821 -19.4,6.7 -16.885,-10.034432176123902 -19.951,-5.0 -18)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON (((5 9,-9.6 -11,-8 -5,-1.797599545304493 12,2.024377211957372 16,9 11.0,5 9)),((12 20,-17 -13,-15 -4,17 13.046757773066211,8 5.830299048207529,12 20)),((-5.0 -18,11.6 -16,-19.821 -19.4,6.7 -16.885,-10.034432176123902 -19.951,-5.0 -18)))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON (((5 9,-9.6 -11,-8 -5,-1.797599545304493 12,2.024377211957372 16,9 11.0,5 9)),((12 20,-17 -13,-15 -4,17 13.046757773066211,8 5.830299048207529,12 20)),((-5.0 -18,11.6 -16,-19.821 -19.4,6.7 -16.885,-10.034432176123902 -19.951,-5.0 -18)))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON (((5 9,-9.6 -11,-8 -5,-1.797599545304493 12,2.024377211957372 16,9 11.0,5 9)),((12 20,-17 -13,-15 -4,17 13.046757773066211,8 5.830299048207529,12 20)),((-5.0 -18,11.6 -16,-19.821 -19.4,6.7 -16.885,-10.034432176123902 -19.951,-5.0 -18)))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON (((5 9,-9.6 -11,-8 -5,-1.797599545304493 12,2.024377211957372 16,9 11.0,5 9)),((12 20,-17 -13,-15 -4,17 13.046757773066211,8 5.830299048207529,12 20)),((-5.0 -18,11.6 -16,-19.821 -19.4,6.7 -16.885,-10.034432176123902 -19.951,-5.0 -18)))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON (((5 9,-9.6 -11,-8 -5,-1.797599545304493 12,2.024377211957372 16,9 11.0,5 9)),((12 20,-17 -13,-15 -4,17 13.046757773066211,8 5.830299048207529,12 20)),((-5.0 -18,11.6 -16,-19.821 -19.4,6.7 -16.885,-10.034432176123902 -19.951,-5.0 -18)))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT ZM ((-14.069039744663034 16 17 -17.1),(15 14 -17 -14),(-10 18.0 9 4),(-15.191579830907958 17 -10.834 -12))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT ZM ((-14.069039744663034 16 17 -17.1),(15 14 -17 -14),(-10 18.0 9 4),(-15.191579830907958 17 -10.834 -12))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT ZM ((-14.069039744663034 16 17 -17.1),(15 14 -17 -14),(-10 18.0 9 4),(-15.191579830907958 17 -10.834 -12))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT ZM ((-14.069039744663034 16 17 -17.1),(15 14 -17 -14),(-10 18.0 9 4),(-15.191579830907958 17 -10.834 -12))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT ZM ((-14.069039744663034 16 17 -17.1),(15 14 -17 -14),(-10 18.0 9 4),(-15.191579830907958 17 -10.834 -12))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ZM ((-14.069039744663034 16 17 -17.1),(15 14 -17 -14),(-10 18.0 9 4),(-15.191579830907958 17 -10.834 -12))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ZM ((-14.069039744663034 16 17 -17.1),(15 14 -17 -14),(-10 18.0 9 4),(-15.191579830907958 17 -10.834 -12))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ZM ((-14.069039744663034 16 17 -17.1),(15 14 -17 -14),(-10 18.0 9 4),(-15.191579830907958 17 -10.834 -12))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ZM ((-14.069039744663034 16 17 -17.1),(15 14 -17 -14),(-10 18.0 9 4),(-15.191579830907958 17 -10.834 -12))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ZM ((-14.069039744663034 16 17 -17.1),(15 14 -17 -14),(-10 18.0 9 4),(-15.191579830907958 17 -10.834 -12))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT ZM ((-14.069039744663034 16 17 -17.1),(15 14 -17 -14),(-10 18.0 9 4),(-15.191579830907958 17 -10.834 -12))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT ZM ((-14.069039744663034 16 17 -17.1),(15 14 -17 -14),(-10 18.0 9 4),(-15.191579830907958 17 -10.834 -12))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT ZM ((-14.069039744663034 16 17 -17.1),(15 14 -17 -14),(-10 18.0 9 4),(-15.191579830907958 17 -10.834 -12))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOINT ZM ((-14.069039744663034 16 17 -17.1),(15 14 -17 -14),(-10 18.0 9 4),(-15.191579830907958 17 -10.834 -12))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOINT ZM ((-14.069039744663034 16 17 -17.1),(15 14 -17 -14),(-10 18.0 9 4),(-15.191579830907958 17 -10.834 -12))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOINT ZM ((-14.069039744663034 16 17 -17.1),(15 14 -17 -14),(-10 18.0 9 4),(-15.191579830907958 17 -10.834 -12))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOINT ZM ((-14.069039744663034 16 17 -17.1),(15 14 -17 -14),(-10 18.0 9 4),(-15.191579830907958 17 -10.834 -12))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ZM ((-14.069039744663034 16 17 -17.1),(15 14 -17 -14),(-10 18.0 9 4),(-15.191579830907958 17 -10.834 -12))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOINT ZM ((-14.069039744663034 16 17 -17.1),(15 14 -17 -14),(-10 18.0 9 4),(-15.191579830907958 17 -10.834 -12))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ZM ((-14.069039744663034 16 17 -17.1),(15 14 -17 -14),(-10 18.0 9 4),(-15.191579830907958 17 -10.834 -12))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ZM ((-14.069039744663034 16 17 -17.1),(15 14 -17 -14),(-10 18.0 9 4),(-15.191579830907958 17 -10.834 -12))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ZM ((-14.069039744663034 16 17 -17.1),(15 14 -17 -14),(-10 18.0 9 4),(-15.191579830907958 17 -10.834 -12))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ZM ((-14.069039744663034 16 17 -17.1),(15 14 -17 -14),(-10 18.0 9 4),(-15.191579830907958 17 -10.834 -12))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ZM ((-14.069039744663034 16 17 -17.1),(15 14 -17 -14),(-10 18.0 9 4),(-15.191579830907958 17 -10.834 -12))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON (((10 10,14.472941958409372 -16.478210211550394,-13 1,18 -9,-16 15,-7 -5,10 10)),((10.3 8,19.2 3,17 -15.5,2 9,-10.833 -8,10.3 8)))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON (((10 10,14.472941958409372 -16.478210211550394,-13 1,18 -9,-16 15,-7 -5,10 10)),((10.3 8,19.2 3,17 -15.5,2 9,-10.833 -8,10.3 8)))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON (((10 10,14.472941958409372 -16.478210211550394,-13 1,18 -9,-16 15,-7 -5,10 10)),((10.3 8,19.2 3,17 -15.5,2 9,-10.833 -8,10.3 8)))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON (((10 10,14.472941958409372 -16.478210211550394,-13 1,18 -9,-16 15,-7 -5,10 10)),((10.3 8,19.2 3,17 -15.5,2 9,-10.833 -8,10.3 8)))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON (((10 10,14.472941958409372 -16.478210211550394,-13 1,18 -9,-16 15,-7 -5,10 10)),((10.3 8,19.2 3,17 -15.5,2 9,-10.833 -8,10.3 8)))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON (((10 10,14.472941958409372 -16.478210211550394,-13 1,18 -9,-16 15,-7 -5,10 10)),((10.3 8,19.2 3,17 -15.5,2 9,-10.833 -8,10.3 8)))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON (((10 10,14.472941958409372 -16.478210211550394,-13 1,18 -9,-16 15,-7 -5,10 10)),((10.3 8,19.2 3,17 -15.5,2 9,-10.833 -8,10.3 8)))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON (((10 10,14.472941958409372 -16.478210211550394,-13 1,18 -9,-16 15,-7 -5,10 10)),((10.3 8,19.2 3,17 -15.5,2 9,-10.833 -8,10.3 8)))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON (((10 10,14.472941958409372 -16.478210211550394,-13 1,18 -9,-16 15,-7 -5,10 10)),((10.3 8,19.2 3,17 -15.5,2 9,-10.833 -8,10.3 8)))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON (((10 10,14.472941958409372 -16.478210211550394,-13 1,18 -9,-16 15,-7 -5,10 10)),((10.3 8,19.2 3,17 -15.5,2 9,-10.833 -8,10.3 8)))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON (((10 10,14.472941958409372 -16.478210211550394,-13 1,18 -9,-16 15,-7 -5,10 10)),((10.3 8,19.2 3,17 -15.5,2 9,-10.833 -8,10.3 8)))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON (((10 10,14.472941958409372 -16.478210211550394,-13 1,18 -9,-16 15,-7 -5,10 10)),((10.3 8,19.2 3,17 -15.5,2 9,-10.833 -8,10.3 8)))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON (((10 10,14.472941958409372 -16.478210211550394,-13 1,18 -9,-16 15,-7 -5,10 10)),((10.3 8,19.2 3,17 -15.5,2 9,-10.833 -8,10.3 8)))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOLYGON (((10 10,14.472941958409372 -16.478210211550394,-13 1,18 -9,-16 15,-7 -5,10 10)),((10.3 8,19.2 3,17 -15.5,2 9,-10.833 -8,10.3 8)))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOLYGON (((10 10,14.472941958409372 -16.478210211550394,-13 1,18 -9,-16 15,-7 -5,10 10)),((10.3 8,19.2 3,17 -15.5,2 9,-10.833 -8,10.3 8)))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOLYGON (((10 10,14.472941958409372 -16.478210211550394,-13 1,18 -9,-16 15,-7 -5,10 10)),((10.3 8,19.2 3,17 -15.5,2 9,-10.833 -8,10.3 8)))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOLYGON (((10 10,14.472941958409372 -16.478210211550394,-13 1,18 -9,-16 15,-7 -5,10 10)),((10.3 8,19.2 3,17 -15.5,2 9,-10.833 -8,10.3 8)))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON (((10 10,14.472941958409372 -16.478210211550394,-13 1,18 -9,-16 15,-7 -5,10 10)),((10.3 8,19.2 3,17 -15.5,2 9,-10.833 -8,10.3 8)))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOLYGON (((10 10,14.472941958409372 -16.478210211550394,-13 1,18 -9,-16 15,-7 -5,10 10)),((10.3 8,19.2 3,17 -15.5,2 9,-10.833 -8,10.3 8)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON (((10 10,14.472941958409372 -16.478210211550394,-13 1,18 -9,-16 15,-7 -5,10 10)),((10.3 8,19.2 3,17 -15.5,2 9,-10.833 -8,10.3 8)))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON (((10 10,14.472941958409372 -16.478210211550394,-13 1,18 -9,-16 15,-7 -5,10 10)),((10.3 8,19.2 3,17 -15.5,2 9,-10.833 -8,10.3 8)))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON (((10 10,14.472941958409372 -16.478210211550394,-13 1,18 -9,-16 15,-7 -5,10 10)),((10.3 8,19.2 3,17 -15.5,2 9,-10.833 -8,10.3 8)))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON (((10 10,14.472941958409372 -16.478210211550394,-13 1,18 -9,-16 15,-7 -5,10 10)),((10.3 8,19.2 3,17 -15.5,2 9,-10.833 -8,10.3 8)))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON (((10 10,14.472941958409372 -16.478210211550394,-13 1,18 -9,-16 15,-7 -5,10 10)),((10.3 8,19.2 3,17 -15.5,2 9,-10.833 -8,10.3 8)))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION ZM (POINT ZM (15.1 -3.052322172631833 16 -4.639407057254367),LINESTRING ZM (-16.5 15.0 9 15.04,13 12 4.8 -16.98887458625623,-1 -13 -6 -12.045,9.833 4 -10.601 1.0,13 -12 -11.976115366116527 13,9.534 18.553 -5 14.611,-18 16 -5 14))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION ZM (POINT ZM (15.1 -3.052322172631833 16 -4.639407057254367),LINESTRING ZM (-16.5 15.0 9 15.04,13 12 4.8 -16.98887458625623,-1 -13 -6 -12.045,9.833 4 -10.601 1.0,13 -12 -11.976115366116527 13,9.534 18.553 -5 14.611,-18 16 -5 14))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION ZM (POINT ZM (15.1 -3.052322172631833 16 -4.639407057254367),LINESTRING ZM (-16.5 15.0 9 15.04,13 12 4.8 -16.98887458625623,-1 -13 -6 -12.045,9.833 4 -10.601 1.0,13 -12 -11.976115366116527 13,9.534 18.553 -5 14.611,-18 16 -5 14))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('GEOMETRYCOLLECTION ZM (POINT ZM (15.1 -3.052322172631833 16 -4.639407057254367),LINESTRING ZM (-16.5 15.0 9 15.04,13 12 4.8 -16.98887458625623,-1 -13 -6 -12.045,9.833 4 -10.601 1.0,13 -12 -11.976115366116527 13,9.534 18.553 -5 14.611,-18 16 -5 14))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('GEOMETRYCOLLECTION ZM (POINT ZM (15.1 -3.052322172631833 16 -4.639407057254367),LINESTRING ZM (-16.5 15.0 9 15.04,13 12 4.8 -16.98887458625623,-1 -13 -6 -12.045,9.833 4 -10.601 1.0,13 -12 -11.976115366116527 13,9.534 18.553 -5 14.611,-18 16 -5 14))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION ZM (POINT ZM (15.1 -3.052322172631833 16 -4.639407057254367),LINESTRING ZM (-16.5 15.0 9 15.04,13 12 4.8 -16.98887458625623,-1 -13 -6 -12.045,9.833 4 -10.601 1.0,13 -12 -11.976115366116527 13,9.534 18.553 -5 14.611,-18 16 -5 14))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION ZM (POINT ZM (15.1 -3.052322172631833 16 -4.639407057254367),LINESTRING ZM (-16.5 15.0 9 15.04,13 12 4.8 -16.98887458625623,-1 -13 -6 -12.045,9.833 4 -10.601 1.0,13 -12 -11.976115366116527 13,9.534 18.553 -5 14.611,-18 16 -5 14))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION ZM (POINT ZM (15.1 -3.052322172631833 16 -4.639407057254367),LINESTRING ZM (-16.5 15.0 9 15.04,13 12 4.8 -16.98887458625623,-1 -13 -6 -12.045,9.833 4 -10.601 1.0,13 -12 -11.976115366116527 13,9.534 18.553 -5 14.611,-18 16 -5 14))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION ZM (POINT ZM (15.1 -3.052322172631833 16 -4.639407057254367),LINESTRING ZM (-16.5 15.0 9 15.04,13 12 4.8 -16.98887458625623,-1 -13 -6 -12.045,9.833 4 -10.601 1.0,13 -12 -11.976115366116527 13,9.534 18.553 -5 14.611,-18 16 -5 14))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION ZM (POINT ZM (15.1 -3.052322172631833 16 -4.639407057254367),LINESTRING ZM (-16.5 15.0 9 15.04,13 12 4.8 -16.98887458625623,-1 -13 -6 -12.045,9.833 4 -10.601 1.0,13 -12 -11.976115366116527 13,9.534 18.553 -5 14.611,-18 16 -5 14))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION ZM (POINT ZM (15.1 -3.052322172631833 16 -4.639407057254367),LINESTRING ZM (-16.5 15.0 9 15.04,13 12 4.8 -16.98887458625623,-1 -13 -6 -12.045,9.833 4 -10.601 1.0,13 -12 -11.976115366116527 13,9.534 18.553 -5 14.611,-18 16 -5 14))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION ZM (POINT ZM (15.1 -3.052322172631833 16 -4.639407057254367),LINESTRING ZM (-16.5 15.0 9 15.04,13 12 4.8 -16.98887458625623,-1 -13 -6 -12.045,9.833 4 -10.601 1.0,13 -12 -11.976115366116527 13,9.534 18.553 -5 14.611,-18 16 -5 14))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION ZM (POINT ZM (15.1 -3.052322172631833 16 -4.639407057254367),LINESTRING ZM (-16.5 15.0 9 15.04,13 12 4.8 -16.98887458625623,-1 -13 -6 -12.045,9.833 4 -10.601 1.0,13 -12 -11.976115366116527 13,9.534 18.553 -5 14.611,-18 16 -5 14))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('GEOMETRYCOLLECTION ZM (POINT ZM (15.1 -3.052322172631833 16 -4.639407057254367),LINESTRING ZM (-16.5 15.0 9 15.04,13 12 4.8 -16.98887458625623,-1 -13 -6 -12.045,9.833 4 -10.601 1.0,13 -12 -11.976115366116527 13,9.534 18.553 -5 14.611,-18 16 -5 14))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('GEOMETRYCOLLECTION ZM (POINT ZM (15.1 -3.052322172631833 16 -4.639407057254367),LINESTRING ZM (-16.5 15.0 9 15.04,13 12 4.8 -16.98887458625623,-1 -13 -6 -12.045,9.833 4 -10.601 1.0,13 -12 -11.976115366116527 13,9.534 18.553 -5 14.611,-18 16 -5 14))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('GEOMETRYCOLLECTION ZM (POINT ZM (15.1 -3.052322172631833 16 -4.639407057254367),LINESTRING ZM (-16.5 15.0 9 15.04,13 12 4.8 -16.98887458625623,-1 -13 -6 -12.045,9.833 4 -10.601 1.0,13 -12 -11.976115366116527 13,9.534 18.553 -5 14.611,-18 16 -5 14))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('GEOMETRYCOLLECTION ZM (POINT ZM (15.1 -3.052322172631833 16 -4.639407057254367),LINESTRING ZM (-16.5 15.0 9 15.04,13 12 4.8 -16.98887458625623,-1 -13 -6 -12.045,9.833 4 -10.601 1.0,13 -12 -11.976115366116527 13,9.534 18.553 -5 14.611,-18 16 -5 14))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION ZM (POINT ZM (15.1 -3.052322172631833 16 -4.639407057254367),LINESTRING ZM (-16.5 15.0 9 15.04,13 12 4.8 -16.98887458625623,-1 -13 -6 -12.045,9.833 4 -10.601 1.0,13 -12 -11.976115366116527 13,9.534 18.553 -5 14.611,-18 16 -5 14))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('GEOMETRYCOLLECTION ZM (POINT ZM (15.1 -3.052322172631833 16 -4.639407057254367),LINESTRING ZM (-16.5 15.0 9 15.04,13 12 4.8 -16.98887458625623,-1 -13 -6 -12.045,9.833 4 -10.601 1.0,13 -12 -11.976115366116527 13,9.534 18.553 -5 14.611,-18 16 -5 14))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION ZM (POINT ZM (15.1 -3.052322172631833 16 -4.639407057254367),LINESTRING ZM (-16.5 15.0 9 15.04,13 12 4.8 -16.98887458625623,-1 -13 -6 -12.045,9.833 4 -10.601 1.0,13 -12 -11.976115366116527 13,9.534 18.553 -5 14.611,-18 16 -5 14))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION ZM (POINT ZM (15.1 -3.052322172631833 16 -4.639407057254367),LINESTRING ZM (-16.5 15.0 9 15.04,13 12 4.8 -16.98887458625623,-1 -13 -6 -12.045,9.833 4 -10.601 1.0,13 -12 -11.976115366116527 13,9.534 18.553 -5 14.611,-18 16 -5 14))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION ZM (POINT ZM (15.1 -3.052322172631833 16 -4.639407057254367),LINESTRING ZM (-16.5 15.0 9 15.04,13 12 4.8 -16.98887458625623,-1 -13 -6 -12.045,9.833 4 -10.601 1.0,13 -12 -11.976115366116527 13,9.534 18.553 -5 14.611,-18 16 -5 14))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION ZM (POINT ZM (15.1 -3.052322172631833 16 -4.639407057254367),LINESTRING ZM (-16.5 15.0 9 15.04,13 12 4.8 -16.98887458625623,-1 -13 -6 -12.045,9.833 4 -10.601 1.0,13 -12 -11.976115366116527 13,9.534 18.553 -5 14.611,-18 16 -5 14))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION ZM (POINT ZM (15.1 -3.052322172631833 16 -4.639407057254367),LINESTRING ZM (-16.5 15.0 9 15.04,13 12 4.8 -16.98887458625623,-1 -13 -6 -12.045,9.833 4 -10.601 1.0,13 -12 -11.976115366116527 13,9.534 18.553 -5 14.611,-18 16 -5 14))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING Z ((-13 -20 2,-12.105 5.1 12,-16.740656970480508 17 -11.480215007890147,-15.0 3 14,-17 0.7 11.525,-17 16 6,17 8 -13),(-19 -5.513855114429251 -5.7,2.028751033157008 -16.039913004022264 14,-6 -13 8,0 -15.044794305507239 5,0 -17 -7,-17 -11 -1.1,12 16 -13),(17.245603610073054 15 -18,-6.7 -10.6 -17,4 3.9 -11,13 7 9.21234091606933,5 -13 -11,17.2 -19 -10.357058830118472,4 4 11.1))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING Z ((-13 -20 2,-12.105 5.1 12,-16.740656970480508 17 -11.480215007890147,-15.0 3 14,-17 0.7 11.525,-17 16 6,17 8 -13),(-19 -5.513855114429251 -5.7,2.028751033157008 -16.039913004022264 14,-6 -13 8,0 -15.044794305507239 5,0 -17 -7,-17 -11 -1.1,12 16 -13),(17.245603610073054 15 -18,-6.7 -10.6 -17,4 3.9 -11,13 7 9.21234091606933,5 -13 -11,17.2 -19 -10.357058830118472,4 4 11.1))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING Z ((-13 -20 2,-12.105 5.1 12,-16.740656970480508 17 -11.480215007890147,-15.0 3 14,-17 0.7 11.525,-17 16 6,17 8 -13),(-19 -5.513855114429251 -5.7,2.028751033157008 -16.039913004022264 14,-6 -13 8,0 -15.044794305507239 5,0 -17 -7,-17 -11 -1.1,12 16 -13),(17.245603610073054 15 -18,-6.7 -10.6 -17,4 3.9 -11,13 7 9.21234091606933,5 -13 -11,17.2 -19 -10.357058830118472,4 4 11.1))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTILINESTRING Z ((-13 -20 2,-12.105 5.1 12,-16.740656970480508 17 -11.480215007890147,-15.0 3 14,-17 0.7 11.525,-17 16 6,17 8 -13),(-19 -5.513855114429251 -5.7,2.028751033157008 -16.039913004022264 14,-6 -13 8,0 -15.044794305507239 5,0 -17 -7,-17 -11 -1.1,12 16 -13),(17.245603610073054 15 -18,-6.7 -10.6 -17,4 3.9 -11,13 7 9.21234091606933,5 -13 -11,17.2 -19 -10.357058830118472,4 4 11.1))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTILINESTRING Z ((-13 -20 2,-12.105 5.1 12,-16.740656970480508 17 -11.480215007890147,-15.0 3 14,-17 0.7 11.525,-17 16 6,17 8 -13),(-19 -5.513855114429251 -5.7,2.028751033157008 -16.039913004022264 14,-6 -13 8,0 -15.044794305507239 5,0 -17 -7,-17 -11 -1.1,12 16 -13),(17.245603610073054 15 -18,-6.7 -10.6 -17,4 3.9 -11,13 7 9.21234091606933,5 -13 -11,17.2 -19 -10.357058830118472,4 4 11.1))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING Z ((-13 -20 2,-12.105 5.1 12,-16.740656970480508 17 -11.480215007890147,-15.0 3 14,-17 0.7 11.525,-17 16 6,17 8 -13),(-19 -5.513855114429251 -5.7,2.028751033157008 -16.039913004022264 14,-6 -13 8,0 -15.044794305507239 5,0 -17 -7,-17 -11 -1.1,12 16 -13),(17.245603610073054 15 -18,-6.7 -10.6 -17,4 3.9 -11,13 7 9.21234091606933,5 -13 -11,17.2 -19 -10.357058830118472,4 4 11.1))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING Z ((-13 -20 2,-12.105 5.1 12,-16.740656970480508 17 -11.480215007890147,-15.0 3 14,-17 0.7 11.525,-17 16 6,17 8 -13),(-19 -5.513855114429251 -5.7,2.028751033157008 -16.039913004022264 14,-6 -13 8,0 -15.044794305507239 5,0 -17 -7,-17 -11 -1.1,12 16 -13),(17.245603610073054 15 -18,-6.7 -10.6 -17,4 3.9 -11,13 7 9.21234091606933,5 -13 -11,17.2 -19 -10.357058830118472,4 4 11.1))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING Z ((-13 -20 2,-12.105 5.1 12,-16.740656970480508 17 -11.480215007890147,-15.0 3 14,-17 0.7 11.525,-17 16 6,17 8 -13),(-19 -5.513855114429251 -5.7,2.028751033157008 -16.039913004022264 14,-6 -13 8,0 -15.044794305507239 5,0 -17 -7,-17 -11 -1.1,12 16 -13),(17.245603610073054 15 -18,-6.7 -10.6 -17,4 3.9 -11,13 7 9.21234091606933,5 -13 -11,17.2 -19 -10.357058830118472,4 4 11.1))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING Z ((-13 -20 2,-12.105 5.1 12,-16.740656970480508 17 -11.480215007890147,-15.0 3 14,-17 0.7 11.525,-17 16 6,17 8 -13),(-19 -5.513855114429251 -5.7,2.028751033157008 -16.039913004022264 14,-6 -13 8,0 -15.044794305507239 5,0 -17 -7,-17 -11 -1.1,12 16 -13),(17.245603610073054 15 -18,-6.7 -10.6 -17,4 3.9 -11,13 7 9.21234091606933,5 -13 -11,17.2 -19 -10.357058830118472,4 4 11.1))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING Z ((-13 -20 2,-12.105 5.1 12,-16.740656970480508 17 -11.480215007890147,-15.0 3 14,-17 0.7 11.525,-17 16 6,17 8 -13),(-19 -5.513855114429251 -5.7,2.028751033157008 -16.039913004022264 14,-6 -13 8,0 -15.044794305507239 5,0 -17 -7,-17 -11 -1.1,12 16 -13),(17.245603610073054 15 -18,-6.7 -10.6 -17,4 3.9 -11,13 7 9.21234091606933,5 -13 -11,17.2 -19 -10.357058830118472,4 4 11.1))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING Z ((-13 -20 2,-12.105 5.1 12,-16.740656970480508 17 -11.480215007890147,-15.0 3 14,-17 0.7 11.525,-17 16 6,17 8 -13),(-19 -5.513855114429251 -5.7,2.028751033157008 -16.039913004022264 14,-6 -13 8,0 -15.044794305507239 5,0 -17 -7,-17 -11 -1.1,12 16 -13),(17.245603610073054 15 -18,-6.7 -10.6 -17,4 3.9 -11,13 7 9.21234091606933,5 -13 -11,17.2 -19 -10.357058830118472,4 4 11.1))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING Z ((-13 -20 2,-12.105 5.1 12,-16.740656970480508 17 -11.480215007890147,-15.0 3 14,-17 0.7 11.525,-17 16 6,17 8 -13),(-19 -5.513855114429251 -5.7,2.028751033157008 -16.039913004022264 14,-6 -13 8,0 -15.044794305507239 5,0 -17 -7,-17 -11 -1.1,12 16 -13),(17.245603610073054 15 -18,-6.7 -10.6 -17,4 3.9 -11,13 7 9.21234091606933,5 -13 -11,17.2 -19 -10.357058830118472,4 4 11.1))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING Z ((-13 -20 2,-12.105 5.1 12,-16.740656970480508 17 -11.480215007890147,-15.0 3 14,-17 0.7 11.525,-17 16 6,17 8 -13),(-19 -5.513855114429251 -5.7,2.028751033157008 -16.039913004022264 14,-6 -13 8,0 -15.044794305507239 5,0 -17 -7,-17 -11 -1.1,12 16 -13),(17.245603610073054 15 -18,-6.7 -10.6 -17,4 3.9 -11,13 7 9.21234091606933,5 -13 -11,17.2 -19 -10.357058830118472,4 4 11.1))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTILINESTRING Z ((-13 -20 2,-12.105 5.1 12,-16.740656970480508 17 -11.480215007890147,-15.0 3 14,-17 0.7 11.525,-17 16 6,17 8 -13),(-19 -5.513855114429251 -5.7,2.028751033157008 -16.039913004022264 14,-6 -13 8,0 -15.044794305507239 5,0 -17 -7,-17 -11 -1.1,12 16 -13),(17.245603610073054 15 -18,-6.7 -10.6 -17,4 3.9 -11,13 7 9.21234091606933,5 -13 -11,17.2 -19 -10.357058830118472,4 4 11.1))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTILINESTRING Z ((-13 -20 2,-12.105 5.1 12,-16.740656970480508 17 -11.480215007890147,-15.0 3 14,-17 0.7 11.525,-17 16 6,17 8 -13),(-19 -5.513855114429251 -5.7,2.028751033157008 -16.039913004022264 14,-6 -13 8,0 -15.044794305507239 5,0 -17 -7,-17 -11 -1.1,12 16 -13),(17.245603610073054 15 -18,-6.7 -10.6 -17,4 3.9 -11,13 7 9.21234091606933,5 -13 -11,17.2 -19 -10.357058830118472,4 4 11.1))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTILINESTRING Z ((-13 -20 2,-12.105 5.1 12,-16.740656970480508 17 -11.480215007890147,-15.0 3 14,-17 0.7 11.525,-17 16 6,17 8 -13),(-19 -5.513855114429251 -5.7,2.028751033157008 -16.039913004022264 14,-6 -13 8,0 -15.044794305507239 5,0 -17 -7,-17 -11 -1.1,12 16 -13),(17.245603610073054 15 -18,-6.7 -10.6 -17,4 3.9 -11,13 7 9.21234091606933,5 -13 -11,17.2 -19 -10.357058830118472,4 4 11.1))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTILINESTRING Z ((-13 -20 2,-12.105 5.1 12,-16.740656970480508 17 -11.480215007890147,-15.0 3 14,-17 0.7 11.525,-17 16 6,17 8 -13),(-19 -5.513855114429251 -5.7,2.028751033157008 -16.039913004022264 14,-6 -13 8,0 -15.044794305507239 5,0 -17 -7,-17 -11 -1.1,12 16 -13),(17.245603610073054 15 -18,-6.7 -10.6 -17,4 3.9 -11,13 7 9.21234091606933,5 -13 -11,17.2 -19 -10.357058830118472,4 4 11.1))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING Z ((-13 -20 2,-12.105 5.1 12,-16.740656970480508 17 -11.480215007890147,-15.0 3 14,-17 0.7 11.525,-17 16 6,17 8 -13),(-19 -5.513855114429251 -5.7,2.028751033157008 -16.039913004022264 14,-6 -13 8,0 -15.044794305507239 5,0 -17 -7,-17 -11 -1.1,12 16 -13),(17.245603610073054 15 -18,-6.7 -10.6 -17,4 3.9 -11,13 7 9.21234091606933,5 -13 -11,17.2 -19 -10.357058830118472,4 4 11.1))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTILINESTRING Z ((-13 -20 2,-12.105 5.1 12,-16.740656970480508 17 -11.480215007890147,-15.0 3 14,-17 0.7 11.525,-17 16 6,17 8 -13),(-19 -5.513855114429251 -5.7,2.028751033157008 -16.039913004022264 14,-6 -13 8,0 -15.044794305507239 5,0 -17 -7,-17 -11 -1.1,12 16 -13),(17.245603610073054 15 -18,-6.7 -10.6 -17,4 3.9 -11,13 7 9.21234091606933,5 -13 -11,17.2 -19 -10.357058830118472,4 4 11.1))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING Z ((-13 -20 2,-12.105 5.1 12,-16.740656970480508 17 -11.480215007890147,-15.0 3 14,-17 0.7 11.525,-17 16 6,17 8 -13),(-19 -5.513855114429251 -5.7,2.028751033157008 -16.039913004022264 14,-6 -13 8,0 -15.044794305507239 5,0 -17 -7,-17 -11 -1.1,12 16 -13),(17.245603610073054 15 -18,-6.7 -10.6 -17,4 3.9 -11,13 7 9.21234091606933,5 -13 -11,17.2 -19 -10.357058830118472,4 4 11.1))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING Z ((-13 -20 2,-12.105 5.1 12,-16.740656970480508 17 -11.480215007890147,-15.0 3 14,-17 0.7 11.525,-17 16 6,17 8 -13),(-19 -5.513855114429251 -5.7,2.028751033157008 -16.039913004022264 14,-6 -13 8,0 -15.044794305507239 5,0 -17 -7,-17 -11 -1.1,12 16 -13),(17.245603610073054 15 -18,-6.7 -10.6 -17,4 3.9 -11,13 7 9.21234091606933,5 -13 -11,17.2 -19 -10.357058830118472,4 4 11.1))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING Z ((-13 -20 2,-12.105 5.1 12,-16.740656970480508 17 -11.480215007890147,-15.0 3 14,-17 0.7 11.525,-17 16 6,17 8 -13),(-19 -5.513855114429251 -5.7,2.028751033157008 -16.039913004022264 14,-6 -13 8,0 -15.044794305507239 5,0 -17 -7,-17 -11 -1.1,12 16 -13),(17.245603610073054 15 -18,-6.7 -10.6 -17,4 3.9 -11,13 7 9.21234091606933,5 -13 -11,17.2 -19 -10.357058830118472,4 4 11.1))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING Z ((-13 -20 2,-12.105 5.1 12,-16.740656970480508 17 -11.480215007890147,-15.0 3 14,-17 0.7 11.525,-17 16 6,17 8 -13),(-19 -5.513855114429251 -5.7,2.028751033157008 -16.039913004022264 14,-6 -13 8,0 -15.044794305507239 5,0 -17 -7,-17 -11 -1.1,12 16 -13),(17.245603610073054 15 -18,-6.7 -10.6 -17,4 3.9 -11,13 7 9.21234091606933,5 -13 -11,17.2 -19 -10.357058830118472,4 4 11.1))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING Z ((-13 -20 2,-12.105 5.1 12,-16.740656970480508 17 -11.480215007890147,-15.0 3 14,-17 0.7 11.525,-17 16 6,17 8 -13),(-19 -5.513855114429251 -5.7,2.028751033157008 -16.039913004022264 14,-6 -13 8,0 -15.044794305507239 5,0 -17 -7,-17 -11 -1.1,12 16 -13),(17.245603610073054 15 -18,-6.7 -10.6 -17,4 3.9 -11,13 7 9.21234091606933,5 -13 -11,17.2 -19 -10.357058830118472,4 4 11.1))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT ((-2.708 -13),(12.686 -2.362))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT ((-2.708 -13),(12.686 -2.362))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT ((-2.708 -13),(12.686 -2.362))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT ((-2.708 -13),(12.686 -2.362))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT ((-2.708 -13),(12.686 -2.362))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((-2.708 -13),(12.686 -2.362))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((-2.708 -13),(12.686 -2.362))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((-2.708 -13),(12.686 -2.362))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((-2.708 -13),(12.686 -2.362))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((-2.708 -13),(12.686 -2.362))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT ((-2.708 -13),(12.686 -2.362))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT ((-2.708 -13),(12.686 -2.362))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT ((-2.708 -13),(12.686 -2.362))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOINT ((-2.708 -13),(12.686 -2.362))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOINT ((-2.708 -13),(12.686 -2.362))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOINT ((-2.708 -13),(12.686 -2.362))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOINT ((-2.708 -13),(12.686 -2.362))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((-2.708 -13),(12.686 -2.362))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOINT ((-2.708 -13),(12.686 -2.362))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((-2.708 -13),(12.686 -2.362))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((-2.708 -13),(12.686 -2.362))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((-2.708 -13),(12.686 -2.362))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((-2.708 -13),(12.686 -2.362))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((-2.708 -13),(12.686 -2.362))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING Z (-5 2.5 -4,1 7.214 -14.588186704817346,-16 -2.281 10.688389435132713,-19 -13 19,13 19 17,-6.4 18 2)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING Z (-5 2.5 -4,1 7.214 -14.588186704817346,-16 -2.281 10.688389435132713,-19 -13 19,13 19 17,-6.4 18 2)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING Z (-5 2.5 -4,1 7.214 -14.588186704817346,-16 -2.281 10.688389435132713,-19 -13 19,13 19 17,-6.4 18 2)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING Z (-5 2.5 -4,1 7.214 -14.588186704817346,-16 -2.281 10.688389435132713,-19 -13 19,13 19 17,-6.4 18 2)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING Z (-5 2.5 -4,1 7.214 -14.588186704817346,-16 -2.281 10.688389435132713,-19 -13 19,13 19 17,-6.4 18 2)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING Z (-5 2.5 -4,1 7.214 -14.588186704817346,-16 -2.281 10.688389435132713,-19 -13 19,13 19 17,-6.4 18 2)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING Z (-5 2.5 -4,1 7.214 -14.588186704817346,-16 -2.281 10.688389435132713,-19 -13 19,13 19 17,-6.4 18 2)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING Z (-5 2.5 -4,1 7.214 -14.588186704817346,-16 -2.281 10.688389435132713,-19 -13 19,13 19 17,-6.4 18 2)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING Z (-5 2.5 -4,1 7.214 -14.588186704817346,-16 -2.281 10.688389435132713,-19 -13 19,13 19 17,-6.4 18 2)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING Z (-5 2.5 -4,1 7.214 -14.588186704817346,-16 -2.281 10.688389435132713,-19 -13 19,13 19 17,-6.4 18 2)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING Z (-5 2.5 -4,1 7.214 -14.588186704817346,-16 -2.281 10.688389435132713,-19 -13 19,13 19 17,-6.4 18 2)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING Z (-5 2.5 -4,1 7.214 -14.588186704817346,-16 -2.281 10.688389435132713,-19 -13 19,13 19 17,-6.4 18 2)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING Z (-5 2.5 -4,1 7.214 -14.588186704817346,-16 -2.281 10.688389435132713,-19 -13 19,13 19 17,-6.4 18 2)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('LINESTRING Z (-5 2.5 -4,1 7.214 -14.588186704817346,-16 -2.281 10.688389435132713,-19 -13 19,13 19 17,-6.4 18 2)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('LINESTRING Z (-5 2.5 -4,1 7.214 -14.588186704817346,-16 -2.281 10.688389435132713,-19 -13 19,13 19 17,-6.4 18 2)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('LINESTRING Z (-5 2.5 -4,1 7.214 -14.588186704817346,-16 -2.281 10.688389435132713,-19 -13 19,13 19 17,-6.4 18 2)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('LINESTRING Z (-5 2.5 -4,1 7.214 -14.588186704817346,-16 -2.281 10.688389435132713,-19 -13 19,13 19 17,-6.4 18 2)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING Z (-5 2.5 -4,1 7.214 -14.588186704817346,-16 -2.281 10.688389435132713,-19 -13 19,13 19 17,-6.4 18 2)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('LINESTRING Z (-5 2.5 -4,1 7.214 -14.588186704817346,-16 -2.281 10.688389435132713,-19 -13 19,13 19 17,-6.4 18 2)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING Z (-5 2.5 -4,1 7.214 -14.588186704817346,-16 -2.281 10.688389435132713,-19 -13 19,13 19 17,-6.4 18 2)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING Z (-5 2.5 -4,1 7.214 -14.588186704817346,-16 -2.281 10.688389435132713,-19 -13 19,13 19 17,-6.4 18 2)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING Z (-5 2.5 -4,1 7.214 -14.588186704817346,-16 -2.281 10.688389435132713,-19 -13 19,13 19 17,-6.4 18 2)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING Z (-5 2.5 -4,1 7.214 -14.588186704817346,-16 -2.281 10.688389435132713,-19 -13 19,13 19 17,-6.4 18 2)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING Z (-5 2.5 -4,1 7.214 -14.588186704817346,-16 -2.281 10.688389435132713,-19 -13 19,13 19 17,-6.4 18 2)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT ((11 -15),(-18.6 8.944),(17 -8),(-9 14),(-18.4 7.511))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT ((11 -15),(-18.6 8.944),(17 -8),(-9 14),(-18.4 7.511))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT ((11 -15),(-18.6 8.944),(17 -8),(-9 14),(-18.4 7.511))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT ((11 -15),(-18.6 8.944),(17 -8),(-9 14),(-18.4 7.511))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT ((11 -15),(-18.6 8.944),(17 -8),(-9 14),(-18.4 7.511))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((11 -15),(-18.6 8.944),(17 -8),(-9 14),(-18.4 7.511))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((11 -15),(-18.6 8.944),(17 -8),(-9 14),(-18.4 7.511))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((11 -15),(-18.6 8.944),(17 -8),(-9 14),(-18.4 7.511))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((11 -15),(-18.6 8.944),(17 -8),(-9 14),(-18.4 7.511))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((11 -15),(-18.6 8.944),(17 -8),(-9 14),(-18.4 7.511))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT ((11 -15),(-18.6 8.944),(17 -8),(-9 14),(-18.4 7.511))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT ((11 -15),(-18.6 8.944),(17 -8),(-9 14),(-18.4 7.511))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT ((11 -15),(-18.6 8.944),(17 -8),(-9 14),(-18.4 7.511))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOINT ((11 -15),(-18.6 8.944),(17 -8),(-9 14),(-18.4 7.511))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOINT ((11 -15),(-18.6 8.944),(17 -8),(-9 14),(-18.4 7.511))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOINT ((11 -15),(-18.6 8.944),(17 -8),(-9 14),(-18.4 7.511))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOINT ((11 -15),(-18.6 8.944),(17 -8),(-9 14),(-18.4 7.511))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((11 -15),(-18.6 8.944),(17 -8),(-9 14),(-18.4 7.511))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOINT ((11 -15),(-18.6 8.944),(17 -8),(-9 14),(-18.4 7.511))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((11 -15),(-18.6 8.944),(17 -8),(-9 14),(-18.4 7.511))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((11 -15),(-18.6 8.944),(17 -8),(-9 14),(-18.4 7.511))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((11 -15),(-18.6 8.944),(17 -8),(-9 14),(-18.4 7.511))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((11 -15),(-18.6 8.944),(17 -8),(-9 14),(-18.4 7.511))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((11 -15),(-18.6 8.944),(17 -8),(-9 14),(-18.4 7.511))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT ZM (-9.454987321814485 15.551261921526972 -12.7 -8)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT ZM (-9.454987321814485 15.551261921526972 -12.7 -8)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT ZM (-9.454987321814485 15.551261921526972 -12.7 -8)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT ZM (-9.454987321814485 15.551261921526972 -12.7 -8)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT ZM (-9.454987321814485 15.551261921526972 -12.7 -8)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (-9.454987321814485 15.551261921526972 -12.7 -8)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (-9.454987321814485 15.551261921526972 -12.7 -8)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (-9.454987321814485 15.551261921526972 -12.7 -8)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (-9.454987321814485 15.551261921526972 -12.7 -8)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (-9.454987321814485 15.551261921526972 -12.7 -8)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT ZM (-9.454987321814485 15.551261921526972 -12.7 -8)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT ZM (-9.454987321814485 15.551261921526972 -12.7 -8)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT ZM (-9.454987321814485 15.551261921526972 -12.7 -8)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POINT ZM (-9.454987321814485 15.551261921526972 -12.7 -8)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POINT ZM (-9.454987321814485 15.551261921526972 -12.7 -8)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POINT ZM (-9.454987321814485 15.551261921526972 -12.7 -8)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POINT ZM (-9.454987321814485 15.551261921526972 -12.7 -8)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-9.454987321814485 15.551261921526972 -12.7 -8)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POINT ZM (-9.454987321814485 15.551261921526972 -12.7 -8)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-9.454987321814485 15.551261921526972 -12.7 -8)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-9.454987321814485 15.551261921526972 -12.7 -8)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-9.454987321814485 15.551261921526972 -12.7 -8)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-9.454987321814485 15.551261921526972 -12.7 -8)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-9.454987321814485 15.551261921526972 -12.7 -8)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING (-3 -1,0 9,5 -6,9 1,-8.617 8,-1.308944725187487 -19.739)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING (-3 -1,0 9,5 -6,9 1,-8.617 8,-1.308944725187487 -19.739)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING (-3 -1,0 9,5 -6,9 1,-8.617 8,-1.308944725187487 -19.739)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING (-3 -1,0 9,5 -6,9 1,-8.617 8,-1.308944725187487 -19.739)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING (-3 -1,0 9,5 -6,9 1,-8.617 8,-1.308944725187487 -19.739)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (-3 -1,0 9,5 -6,9 1,-8.617 8,-1.308944725187487 -19.739)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (-3 -1,0 9,5 -6,9 1,-8.617 8,-1.308944725187487 -19.739)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (-3 -1,0 9,5 -6,9 1,-8.617 8,-1.308944725187487 -19.739)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (-3 -1,0 9,5 -6,9 1,-8.617 8,-1.308944725187487 -19.739)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (-3 -1,0 9,5 -6,9 1,-8.617 8,-1.308944725187487 -19.739)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING (-3 -1,0 9,5 -6,9 1,-8.617 8,-1.308944725187487 -19.739)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING (-3 -1,0 9,5 -6,9 1,-8.617 8,-1.308944725187487 -19.739)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING (-3 -1,0 9,5 -6,9 1,-8.617 8,-1.308944725187487 -19.739)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('LINESTRING (-3 -1,0 9,5 -6,9 1,-8.617 8,-1.308944725187487 -19.739)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('LINESTRING (-3 -1,0 9,5 -6,9 1,-8.617 8,-1.308944725187487 -19.739)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('LINESTRING (-3 -1,0 9,5 -6,9 1,-8.617 8,-1.308944725187487 -19.739)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('LINESTRING (-3 -1,0 9,5 -6,9 1,-8.617 8,-1.308944725187487 -19.739)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (-3 -1,0 9,5 -6,9 1,-8.617 8,-1.308944725187487 -19.739)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('LINESTRING (-3 -1,0 9,5 -6,9 1,-8.617 8,-1.308944725187487 -19.739)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (-3 -1,0 9,5 -6,9 1,-8.617 8,-1.308944725187487 -19.739)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (-3 -1,0 9,5 -6,9 1,-8.617 8,-1.308944725187487 -19.739)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (-3 -1,0 9,5 -6,9 1,-8.617 8,-1.308944725187487 -19.739)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (-3 -1,0 9,5 -6,9 1,-8.617 8,-1.308944725187487 -19.739)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (-3 -1,0 9,5 -6,9 1,-8.617 8,-1.308944725187487 -19.739)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION (POINT (10 -3.9),LINESTRING (-9 -4.31,14 19,-16 -15.3,-9 2))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION (POINT (10 -3.9),LINESTRING (-9 -4.31,14 19,-16 -15.3,-9 2))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION (POINT (10 -3.9),LINESTRING (-9 -4.31,14 19,-16 -15.3,-9 2))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('GEOMETRYCOLLECTION (POINT (10 -3.9),LINESTRING (-9 -4.31,14 19,-16 -15.3,-9 2))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('GEOMETRYCOLLECTION (POINT (10 -3.9),LINESTRING (-9 -4.31,14 19,-16 -15.3,-9 2))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION (POINT (10 -3.9),LINESTRING (-9 -4.31,14 19,-16 -15.3,-9 2))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION (POINT (10 -3.9),LINESTRING (-9 -4.31,14 19,-16 -15.3,-9 2))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION (POINT (10 -3.9),LINESTRING (-9 -4.31,14 19,-16 -15.3,-9 2))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION (POINT (10 -3.9),LINESTRING (-9 -4.31,14 19,-16 -15.3,-9 2))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION (POINT (10 -3.9),LINESTRING (-9 -4.31,14 19,-16 -15.3,-9 2))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION (POINT (10 -3.9),LINESTRING (-9 -4.31,14 19,-16 -15.3,-9 2))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION (POINT (10 -3.9),LINESTRING (-9 -4.31,14 19,-16 -15.3,-9 2))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION (POINT (10 -3.9),LINESTRING (-9 -4.31,14 19,-16 -15.3,-9 2))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('GEOMETRYCOLLECTION (POINT (10 -3.9),LINESTRING (-9 -4.31,14 19,-16 -15.3,-9 2))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('GEOMETRYCOLLECTION (POINT (10 -3.9),LINESTRING (-9 -4.31,14 19,-16 -15.3,-9 2))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('GEOMETRYCOLLECTION (POINT (10 -3.9),LINESTRING (-9 -4.31,14 19,-16 -15.3,-9 2))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('GEOMETRYCOLLECTION (POINT (10 -3.9),LINESTRING (-9 -4.31,14 19,-16 -15.3,-9 2))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION (POINT (10 -3.9),LINESTRING (-9 -4.31,14 19,-16 -15.3,-9 2))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('GEOMETRYCOLLECTION (POINT (10 -3.9),LINESTRING (-9 -4.31,14 19,-16 -15.3,-9 2))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION (POINT (10 -3.9),LINESTRING (-9 -4.31,14 19,-16 -15.3,-9 2))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION (POINT (10 -3.9),LINESTRING (-9 -4.31,14 19,-16 -15.3,-9 2))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION (POINT (10 -3.9),LINESTRING (-9 -4.31,14 19,-16 -15.3,-9 2))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION (POINT (10 -3.9),LINESTRING (-9 -4.31,14 19,-16 -15.3,-9 2))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION (POINT (10 -3.9),LINESTRING (-9 -4.31,14 19,-16 -15.3,-9 2))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT ZM (-13 -3 -4 0)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT ZM (-13 -3 -4 0)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT ZM (-13 -3 -4 0)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT ZM (-13 -3 -4 0)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT ZM (-13 -3 -4 0)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (-13 -3 -4 0)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (-13 -3 -4 0)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (-13 -3 -4 0)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (-13 -3 -4 0)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (-13 -3 -4 0)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT ZM (-13 -3 -4 0)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT ZM (-13 -3 -4 0)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT ZM (-13 -3 -4 0)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POINT ZM (-13 -3 -4 0)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POINT ZM (-13 -3 -4 0)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POINT ZM (-13 -3 -4 0)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POINT ZM (-13 -3 -4 0)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-13 -3 -4 0)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POINT ZM (-13 -3 -4 0)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-13 -3 -4 0)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-13 -3 -4 0)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-13 -3 -4 0)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-13 -3 -4 0)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-13 -3 -4 0)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON M (((9 -11 -5,-7 -10 -0.3,-4 -17.84235811951538 19,-6.8 -9 -10,9 -11 -5)),((-12 18 -15,-6.011035886683906 -4 -2,20 19 -12,-12 18 -15)),((0 -3.101274811109889 -17.7,15 17 -18,17.64327825380321 -3 -8.827499709065982,0 -3.101274811109889 -17.7)))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON M (((9 -11 -5,-7 -10 -0.3,-4 -17.84235811951538 19,-6.8 -9 -10,9 -11 -5)),((-12 18 -15,-6.011035886683906 -4 -2,20 19 -12,-12 18 -15)),((0 -3.101274811109889 -17.7,15 17 -18,17.64327825380321 -3 -8.827499709065982,0 -3.101274811109889 -17.7)))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON M (((9 -11 -5,-7 -10 -0.3,-4 -17.84235811951538 19,-6.8 -9 -10,9 -11 -5)),((-12 18 -15,-6.011035886683906 -4 -2,20 19 -12,-12 18 -15)),((0 -3.101274811109889 -17.7,15 17 -18,17.64327825380321 -3 -8.827499709065982,0 -3.101274811109889 -17.7)))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON M (((9 -11 -5,-7 -10 -0.3,-4 -17.84235811951538 19,-6.8 -9 -10,9 -11 -5)),((-12 18 -15,-6.011035886683906 -4 -2,20 19 -12,-12 18 -15)),((0 -3.101274811109889 -17.7,15 17 -18,17.64327825380321 -3 -8.827499709065982,0 -3.101274811109889 -17.7)))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON M (((9 -11 -5,-7 -10 -0.3,-4 -17.84235811951538 19,-6.8 -9 -10,9 -11 -5)),((-12 18 -15,-6.011035886683906 -4 -2,20 19 -12,-12 18 -15)),((0 -3.101274811109889 -17.7,15 17 -18,17.64327825380321 -3 -8.827499709065982,0 -3.101274811109889 -17.7)))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON M (((9 -11 -5,-7 -10 -0.3,-4 -17.84235811951538 19,-6.8 -9 -10,9 -11 -5)),((-12 18 -15,-6.011035886683906 -4 -2,20 19 -12,-12 18 -15)),((0 -3.101274811109889 -17.7,15 17 -18,17.64327825380321 -3 -8.827499709065982,0 -3.101274811109889 -17.7)))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON M (((9 -11 -5,-7 -10 -0.3,-4 -17.84235811951538 19,-6.8 -9 -10,9 -11 -5)),((-12 18 -15,-6.011035886683906 -4 -2,20 19 -12,-12 18 -15)),((0 -3.101274811109889 -17.7,15 17 -18,17.64327825380321 -3 -8.827499709065982,0 -3.101274811109889 -17.7)))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON M (((9 -11 -5,-7 -10 -0.3,-4 -17.84235811951538 19,-6.8 -9 -10,9 -11 -5)),((-12 18 -15,-6.011035886683906 -4 -2,20 19 -12,-12 18 -15)),((0 -3.101274811109889 -17.7,15 17 -18,17.64327825380321 -3 -8.827499709065982,0 -3.101274811109889 -17.7)))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON M (((9 -11 -5,-7 -10 -0.3,-4 -17.84235811951538 19,-6.8 -9 -10,9 -11 -5)),((-12 18 -15,-6.011035886683906 -4 -2,20 19 -12,-12 18 -15)),((0 -3.101274811109889 -17.7,15 17 -18,17.64327825380321 -3 -8.827499709065982,0 -3.101274811109889 -17.7)))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON M (((9 -11 -5,-7 -10 -0.3,-4 -17.84235811951538 19,-6.8 -9 -10,9 -11 -5)),((-12 18 -15,-6.011035886683906 -4 -2,20 19 -12,-12 18 -15)),((0 -3.101274811109889 -17.7,15 17 -18,17.64327825380321 -3 -8.827499709065982,0 -3.101274811109889 -17.7)))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON M (((9 -11 -5,-7 -10 -0.3,-4 -17.84235811951538 19,-6.8 -9 -10,9 -11 -5)),((-12 18 -15,-6.011035886683906 -4 -2,20 19 -12,-12 18 -15)),((0 -3.101274811109889 -17.7,15 17 -18,17.64327825380321 -3 -8.827499709065982,0 -3.101274811109889 -17.7)))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON M (((9 -11 -5,-7 -10 -0.3,-4 -17.84235811951538 19,-6.8 -9 -10,9 -11 -5)),((-12 18 -15,-6.011035886683906 -4 -2,20 19 -12,-12 18 -15)),((0 -3.101274811109889 -17.7,15 17 -18,17.64327825380321 -3 -8.827499709065982,0 -3.101274811109889 -17.7)))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON M (((9 -11 -5,-7 -10 -0.3,-4 -17.84235811951538 19,-6.8 -9 -10,9 -11 -5)),((-12 18 -15,-6.011035886683906 -4 -2,20 19 -12,-12 18 -15)),((0 -3.101274811109889 -17.7,15 17 -18,17.64327825380321 -3 -8.827499709065982,0 -3.101274811109889 -17.7)))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOLYGON M (((9 -11 -5,-7 -10 -0.3,-4 -17.84235811951538 19,-6.8 -9 -10,9 -11 -5)),((-12 18 -15,-6.011035886683906 -4 -2,20 19 -12,-12 18 -15)),((0 -3.101274811109889 -17.7,15 17 -18,17.64327825380321 -3 -8.827499709065982,0 -3.101274811109889 -17.7)))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOLYGON M (((9 -11 -5,-7 -10 -0.3,-4 -17.84235811951538 19,-6.8 -9 -10,9 -11 -5)),((-12 18 -15,-6.011035886683906 -4 -2,20 19 -12,-12 18 -15)),((0 -3.101274811109889 -17.7,15 17 -18,17.64327825380321 -3 -8.827499709065982,0 -3.101274811109889 -17.7)))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOLYGON M (((9 -11 -5,-7 -10 -0.3,-4 -17.84235811951538 19,-6.8 -9 -10,9 -11 -5)),((-12 18 -15,-6.011035886683906 -4 -2,20 19 -12,-12 18 -15)),((0 -3.101274811109889 -17.7,15 17 -18,17.64327825380321 -3 -8.827499709065982,0 -3.101274811109889 -17.7)))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOLYGON M (((9 -11 -5,-7 -10 -0.3,-4 -17.84235811951538 19,-6.8 -9 -10,9 -11 -5)),((-12 18 -15,-6.011035886683906 -4 -2,20 19 -12,-12 18 -15)),((0 -3.101274811109889 -17.7,15 17 -18,17.64327825380321 -3 -8.827499709065982,0 -3.101274811109889 -17.7)))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON M (((9 -11 -5,-7 -10 -0.3,-4 -17.84235811951538 19,-6.8 -9 -10,9 -11 -5)),((-12 18 -15,-6.011035886683906 -4 -2,20 19 -12,-12 18 -15)),((0 -3.101274811109889 -17.7,15 17 -18,17.64327825380321 -3 -8.827499709065982,0 -3.101274811109889 -17.7)))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOLYGON M (((9 -11 -5,-7 -10 -0.3,-4 -17.84235811951538 19,-6.8 -9 -10,9 -11 -5)),((-12 18 -15,-6.011035886683906 -4 -2,20 19 -12,-12 18 -15)),((0 -3.101274811109889 -17.7,15 17 -18,17.64327825380321 -3 -8.827499709065982,0 -3.101274811109889 -17.7)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON M (((9 -11 -5,-7 -10 -0.3,-4 -17.84235811951538 19,-6.8 -9 -10,9 -11 -5)),((-12 18 -15,-6.011035886683906 -4 -2,20 19 -12,-12 18 -15)),((0 -3.101274811109889 -17.7,15 17 -18,17.64327825380321 -3 -8.827499709065982,0 -3.101274811109889 -17.7)))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON M (((9 -11 -5,-7 -10 -0.3,-4 -17.84235811951538 19,-6.8 -9 -10,9 -11 -5)),((-12 18 -15,-6.011035886683906 -4 -2,20 19 -12,-12 18 -15)),((0 -3.101274811109889 -17.7,15 17 -18,17.64327825380321 -3 -8.827499709065982,0 -3.101274811109889 -17.7)))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON M (((9 -11 -5,-7 -10 -0.3,-4 -17.84235811951538 19,-6.8 -9 -10,9 -11 -5)),((-12 18 -15,-6.011035886683906 -4 -2,20 19 -12,-12 18 -15)),((0 -3.101274811109889 -17.7,15 17 -18,17.64327825380321 -3 -8.827499709065982,0 -3.101274811109889 -17.7)))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON M (((9 -11 -5,-7 -10 -0.3,-4 -17.84235811951538 19,-6.8 -9 -10,9 -11 -5)),((-12 18 -15,-6.011035886683906 -4 -2,20 19 -12,-12 18 -15)),((0 -3.101274811109889 -17.7,15 17 -18,17.64327825380321 -3 -8.827499709065982,0 -3.101274811109889 -17.7)))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON M (((9 -11 -5,-7 -10 -0.3,-4 -17.84235811951538 19,-6.8 -9 -10,9 -11 -5)),((-12 18 -15,-6.011035886683906 -4 -2,20 19 -12,-12 18 -15)),((0 -3.101274811109889 -17.7,15 17 -18,17.64327825380321 -3 -8.827499709065982,0 -3.101274811109889 -17.7)))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT ((15 -3),(14.749 -6.547),(-12 1),(1 -17),(-13.3 10.6))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT ((15 -3),(14.749 -6.547),(-12 1),(1 -17),(-13.3 10.6))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT ((15 -3),(14.749 -6.547),(-12 1),(1 -17),(-13.3 10.6))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT ((15 -3),(14.749 -6.547),(-12 1),(1 -17),(-13.3 10.6))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT ((15 -3),(14.749 -6.547),(-12 1),(1 -17),(-13.3 10.6))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((15 -3),(14.749 -6.547),(-12 1),(1 -17),(-13.3 10.6))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((15 -3),(14.749 -6.547),(-12 1),(1 -17),(-13.3 10.6))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((15 -3),(14.749 -6.547),(-12 1),(1 -17),(-13.3 10.6))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((15 -3),(14.749 -6.547),(-12 1),(1 -17),(-13.3 10.6))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT ((15 -3),(14.749 -6.547),(-12 1),(1 -17),(-13.3 10.6))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT ((15 -3),(14.749 -6.547),(-12 1),(1 -17),(-13.3 10.6))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT ((15 -3),(14.749 -6.547),(-12 1),(1 -17),(-13.3 10.6))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT ((15 -3),(14.749 -6.547),(-12 1),(1 -17),(-13.3 10.6))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOINT ((15 -3),(14.749 -6.547),(-12 1),(1 -17),(-13.3 10.6))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOINT ((15 -3),(14.749 -6.547),(-12 1),(1 -17),(-13.3 10.6))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOINT ((15 -3),(14.749 -6.547),(-12 1),(1 -17),(-13.3 10.6))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOINT ((15 -3),(14.749 -6.547),(-12 1),(1 -17),(-13.3 10.6))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((15 -3),(14.749 -6.547),(-12 1),(1 -17),(-13.3 10.6))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOINT ((15 -3),(14.749 -6.547),(-12 1),(1 -17),(-13.3 10.6))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((15 -3),(14.749 -6.547),(-12 1),(1 -17),(-13.3 10.6))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((15 -3),(14.749 -6.547),(-12 1),(1 -17),(-13.3 10.6))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((15 -3),(14.749 -6.547),(-12 1),(1 -17),(-13.3 10.6))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((15 -3),(14.749 -6.547),(-12 1),(1 -17),(-13.3 10.6))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT ((15 -3),(14.749 -6.547),(-12 1),(1 -17),(-13.3 10.6))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT Z ((-19 0 -19))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT Z ((-19 0 -19))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT Z ((-19 0 -19))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT Z ((-19 0 -19))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT Z ((-19 0 -19))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT Z ((-19 0 -19))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT Z ((-19 0 -19))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT Z ((-19 0 -19))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT Z ((-19 0 -19))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT Z ((-19 0 -19))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT Z ((-19 0 -19))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT Z ((-19 0 -19))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT Z ((-19 0 -19))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOINT Z ((-19 0 -19))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOINT Z ((-19 0 -19))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOINT Z ((-19 0 -19))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOINT Z ((-19 0 -19))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT Z ((-19 0 -19))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOINT Z ((-19 0 -19))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT Z ((-19 0 -19))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT Z ((-19 0 -19))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT Z ((-19 0 -19))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT Z ((-19 0 -19))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT Z ((-19 0 -19))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING (5.2 4,-4 10,7 17.4)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING (5.2 4,-4 10,7 17.4)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING (5.2 4,-4 10,7 17.4)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING (5.2 4,-4 10,7 17.4)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING (5.2 4,-4 10,7 17.4)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (5.2 4,-4 10,7 17.4)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (5.2 4,-4 10,7 17.4)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (5.2 4,-4 10,7 17.4)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (5.2 4,-4 10,7 17.4)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (5.2 4,-4 10,7 17.4)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING (5.2 4,-4 10,7 17.4)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING (5.2 4,-4 10,7 17.4)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING (5.2 4,-4 10,7 17.4)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('LINESTRING (5.2 4,-4 10,7 17.4)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('LINESTRING (5.2 4,-4 10,7 17.4)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('LINESTRING (5.2 4,-4 10,7 17.4)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('LINESTRING (5.2 4,-4 10,7 17.4)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (5.2 4,-4 10,7 17.4)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('LINESTRING (5.2 4,-4 10,7 17.4)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (5.2 4,-4 10,7 17.4)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (5.2 4,-4 10,7 17.4)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (5.2 4,-4 10,7 17.4)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (5.2 4,-4 10,7 17.4)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (5.2 4,-4 10,7 17.4)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON M (((-14 7 -7.996,16 17 6,-6.5 -20 2,-14.184959099613987 0 -16,18.2 -1 7.644,12 11 -5.0,-14 7 -7.996)),((-4 17 15,16.891 -4 -5.565,8 -3 18,-4 17 15)))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON M (((-14 7 -7.996,16 17 6,-6.5 -20 2,-14.184959099613987 0 -16,18.2 -1 7.644,12 11 -5.0,-14 7 -7.996)),((-4 17 15,16.891 -4 -5.565,8 -3 18,-4 17 15)))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON M (((-14 7 -7.996,16 17 6,-6.5 -20 2,-14.184959099613987 0 -16,18.2 -1 7.644,12 11 -5.0,-14 7 -7.996)),((-4 17 15,16.891 -4 -5.565,8 -3 18,-4 17 15)))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON M (((-14 7 -7.996,16 17 6,-6.5 -20 2,-14.184959099613987 0 -16,18.2 -1 7.644,12 11 -5.0,-14 7 -7.996)),((-4 17 15,16.891 -4 -5.565,8 -3 18,-4 17 15)))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON M (((-14 7 -7.996,16 17 6,-6.5 -20 2,-14.184959099613987 0 -16,18.2 -1 7.644,12 11 -5.0,-14 7 -7.996)),((-4 17 15,16.891 -4 -5.565,8 -3 18,-4 17 15)))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON M (((-14 7 -7.996,16 17 6,-6.5 -20 2,-14.184959099613987 0 -16,18.2 -1 7.644,12 11 -5.0,-14 7 -7.996)),((-4 17 15,16.891 -4 -5.565,8 -3 18,-4 17 15)))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON M (((-14 7 -7.996,16 17 6,-6.5 -20 2,-14.184959099613987 0 -16,18.2 -1 7.644,12 11 -5.0,-14 7 -7.996)),((-4 17 15,16.891 -4 -5.565,8 -3 18,-4 17 15)))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON M (((-14 7 -7.996,16 17 6,-6.5 -20 2,-14.184959099613987 0 -16,18.2 -1 7.644,12 11 -5.0,-14 7 -7.996)),((-4 17 15,16.891 -4 -5.565,8 -3 18,-4 17 15)))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON M (((-14 7 -7.996,16 17 6,-6.5 -20 2,-14.184959099613987 0 -16,18.2 -1 7.644,12 11 -5.0,-14 7 -7.996)),((-4 17 15,16.891 -4 -5.565,8 -3 18,-4 17 15)))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON M (((-14 7 -7.996,16 17 6,-6.5 -20 2,-14.184959099613987 0 -16,18.2 -1 7.644,12 11 -5.0,-14 7 -7.996)),((-4 17 15,16.891 -4 -5.565,8 -3 18,-4 17 15)))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON M (((-14 7 -7.996,16 17 6,-6.5 -20 2,-14.184959099613987 0 -16,18.2 -1 7.644,12 11 -5.0,-14 7 -7.996)),((-4 17 15,16.891 -4 -5.565,8 -3 18,-4 17 15)))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON M (((-14 7 -7.996,16 17 6,-6.5 -20 2,-14.184959099613987 0 -16,18.2 -1 7.644,12 11 -5.0,-14 7 -7.996)),((-4 17 15,16.891 -4 -5.565,8 -3 18,-4 17 15)))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON M (((-14 7 -7.996,16 17 6,-6.5 -20 2,-14.184959099613987 0 -16,18.2 -1 7.644,12 11 -5.0,-14 7 -7.996)),((-4 17 15,16.891 -4 -5.565,8 -3 18,-4 17 15)))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOLYGON M (((-14 7 -7.996,16 17 6,-6.5 -20 2,-14.184959099613987 0 -16,18.2 -1 7.644,12 11 -5.0,-14 7 -7.996)),((-4 17 15,16.891 -4 -5.565,8 -3 18,-4 17 15)))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOLYGON M (((-14 7 -7.996,16 17 6,-6.5 -20 2,-14.184959099613987 0 -16,18.2 -1 7.644,12 11 -5.0,-14 7 -7.996)),((-4 17 15,16.891 -4 -5.565,8 -3 18,-4 17 15)))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOLYGON M (((-14 7 -7.996,16 17 6,-6.5 -20 2,-14.184959099613987 0 -16,18.2 -1 7.644,12 11 -5.0,-14 7 -7.996)),((-4 17 15,16.891 -4 -5.565,8 -3 18,-4 17 15)))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOLYGON M (((-14 7 -7.996,16 17 6,-6.5 -20 2,-14.184959099613987 0 -16,18.2 -1 7.644,12 11 -5.0,-14 7 -7.996)),((-4 17 15,16.891 -4 -5.565,8 -3 18,-4 17 15)))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON M (((-14 7 -7.996,16 17 6,-6.5 -20 2,-14.184959099613987 0 -16,18.2 -1 7.644,12 11 -5.0,-14 7 -7.996)),((-4 17 15,16.891 -4 -5.565,8 -3 18,-4 17 15)))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOLYGON M (((-14 7 -7.996,16 17 6,-6.5 -20 2,-14.184959099613987 0 -16,18.2 -1 7.644,12 11 -5.0,-14 7 -7.996)),((-4 17 15,16.891 -4 -5.565,8 -3 18,-4 17 15)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON M (((-14 7 -7.996,16 17 6,-6.5 -20 2,-14.184959099613987 0 -16,18.2 -1 7.644,12 11 -5.0,-14 7 -7.996)),((-4 17 15,16.891 -4 -5.565,8 -3 18,-4 17 15)))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON M (((-14 7 -7.996,16 17 6,-6.5 -20 2,-14.184959099613987 0 -16,18.2 -1 7.644,12 11 -5.0,-14 7 -7.996)),((-4 17 15,16.891 -4 -5.565,8 -3 18,-4 17 15)))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON M (((-14 7 -7.996,16 17 6,-6.5 -20 2,-14.184959099613987 0 -16,18.2 -1 7.644,12 11 -5.0,-14 7 -7.996)),((-4 17 15,16.891 -4 -5.565,8 -3 18,-4 17 15)))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON M (((-14 7 -7.996,16 17 6,-6.5 -20 2,-14.184959099613987 0 -16,18.2 -1 7.644,12 11 -5.0,-14 7 -7.996)),((-4 17 15,16.891 -4 -5.565,8 -3 18,-4 17 15)))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON M (((-14 7 -7.996,16 17 6,-6.5 -20 2,-14.184959099613987 0 -16,18.2 -1 7.644,12 11 -5.0,-14 7 -7.996)),((-4 17 15,16.891 -4 -5.565,8 -3 18,-4 17 15)))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION (POINT (-6 6),LINESTRING (-13 18.558,-7 -13))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION (POINT (-6 6),LINESTRING (-13 18.558,-7 -13))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION (POINT (-6 6),LINESTRING (-13 18.558,-7 -13))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('GEOMETRYCOLLECTION (POINT (-6 6),LINESTRING (-13 18.558,-7 -13))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('GEOMETRYCOLLECTION (POINT (-6 6),LINESTRING (-13 18.558,-7 -13))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION (POINT (-6 6),LINESTRING (-13 18.558,-7 -13))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION (POINT (-6 6),LINESTRING (-13 18.558,-7 -13))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION (POINT (-6 6),LINESTRING (-13 18.558,-7 -13))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION (POINT (-6 6),LINESTRING (-13 18.558,-7 -13))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION (POINT (-6 6),LINESTRING (-13 18.558,-7 -13))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION (POINT (-6 6),LINESTRING (-13 18.558,-7 -13))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION (POINT (-6 6),LINESTRING (-13 18.558,-7 -13))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION (POINT (-6 6),LINESTRING (-13 18.558,-7 -13))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('GEOMETRYCOLLECTION (POINT (-6 6),LINESTRING (-13 18.558,-7 -13))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('GEOMETRYCOLLECTION (POINT (-6 6),LINESTRING (-13 18.558,-7 -13))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('GEOMETRYCOLLECTION (POINT (-6 6),LINESTRING (-13 18.558,-7 -13))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('GEOMETRYCOLLECTION (POINT (-6 6),LINESTRING (-13 18.558,-7 -13))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION (POINT (-6 6),LINESTRING (-13 18.558,-7 -13))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('GEOMETRYCOLLECTION (POINT (-6 6),LINESTRING (-13 18.558,-7 -13))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION (POINT (-6 6),LINESTRING (-13 18.558,-7 -13))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION (POINT (-6 6),LINESTRING (-13 18.558,-7 -13))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION (POINT (-6 6),LINESTRING (-13 18.558,-7 -13))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION (POINT (-6 6),LINESTRING (-13 18.558,-7 -13))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION (POINT (-6 6),LINESTRING (-13 18.558,-7 -13))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION Z (POINT Z (8 -6 -13.9),LINESTRING Z (-12 6 1.893,-5.2 -14 13,12.60089490844301 -3 4.0,-11 10.449 -15,3.299 -6.11717199012768 -8.461))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION Z (POINT Z (8 -6 -13.9),LINESTRING Z (-12 6 1.893,-5.2 -14 13,12.60089490844301 -3 4.0,-11 10.449 -15,3.299 -6.11717199012768 -8.461))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION Z (POINT Z (8 -6 -13.9),LINESTRING Z (-12 6 1.893,-5.2 -14 13,12.60089490844301 -3 4.0,-11 10.449 -15,3.299 -6.11717199012768 -8.461))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('GEOMETRYCOLLECTION Z (POINT Z (8 -6 -13.9),LINESTRING Z (-12 6 1.893,-5.2 -14 13,12.60089490844301 -3 4.0,-11 10.449 -15,3.299 -6.11717199012768 -8.461))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('GEOMETRYCOLLECTION Z (POINT Z (8 -6 -13.9),LINESTRING Z (-12 6 1.893,-5.2 -14 13,12.60089490844301 -3 4.0,-11 10.449 -15,3.299 -6.11717199012768 -8.461))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION Z (POINT Z (8 -6 -13.9),LINESTRING Z (-12 6 1.893,-5.2 -14 13,12.60089490844301 -3 4.0,-11 10.449 -15,3.299 -6.11717199012768 -8.461))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION Z (POINT Z (8 -6 -13.9),LINESTRING Z (-12 6 1.893,-5.2 -14 13,12.60089490844301 -3 4.0,-11 10.449 -15,3.299 -6.11717199012768 -8.461))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION Z (POINT Z (8 -6 -13.9),LINESTRING Z (-12 6 1.893,-5.2 -14 13,12.60089490844301 -3 4.0,-11 10.449 -15,3.299 -6.11717199012768 -8.461))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION Z (POINT Z (8 -6 -13.9),LINESTRING Z (-12 6 1.893,-5.2 -14 13,12.60089490844301 -3 4.0,-11 10.449 -15,3.299 -6.11717199012768 -8.461))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION Z (POINT Z (8 -6 -13.9),LINESTRING Z (-12 6 1.893,-5.2 -14 13,12.60089490844301 -3 4.0,-11 10.449 -15,3.299 -6.11717199012768 -8.461))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION Z (POINT Z (8 -6 -13.9),LINESTRING Z (-12 6 1.893,-5.2 -14 13,12.60089490844301 -3 4.0,-11 10.449 -15,3.299 -6.11717199012768 -8.461))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION Z (POINT Z (8 -6 -13.9),LINESTRING Z (-12 6 1.893,-5.2 -14 13,12.60089490844301 -3 4.0,-11 10.449 -15,3.299 -6.11717199012768 -8.461))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION Z (POINT Z (8 -6 -13.9),LINESTRING Z (-12 6 1.893,-5.2 -14 13,12.60089490844301 -3 4.0,-11 10.449 -15,3.299 -6.11717199012768 -8.461))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('GEOMETRYCOLLECTION Z (POINT Z (8 -6 -13.9),LINESTRING Z (-12 6 1.893,-5.2 -14 13,12.60089490844301 -3 4.0,-11 10.449 -15,3.299 -6.11717199012768 -8.461))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('GEOMETRYCOLLECTION Z (POINT Z (8 -6 -13.9),LINESTRING Z (-12 6 1.893,-5.2 -14 13,12.60089490844301 -3 4.0,-11 10.449 -15,3.299 -6.11717199012768 -8.461))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('GEOMETRYCOLLECTION Z (POINT Z (8 -6 -13.9),LINESTRING Z (-12 6 1.893,-5.2 -14 13,12.60089490844301 -3 4.0,-11 10.449 -15,3.299 -6.11717199012768 -8.461))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('GEOMETRYCOLLECTION Z (POINT Z (8 -6 -13.9),LINESTRING Z (-12 6 1.893,-5.2 -14 13,12.60089490844301 -3 4.0,-11 10.449 -15,3.299 -6.11717199012768 -8.461))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION Z (POINT Z (8 -6 -13.9),LINESTRING Z (-12 6 1.893,-5.2 -14 13,12.60089490844301 -3 4.0,-11 10.449 -15,3.299 -6.11717199012768 -8.461))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('GEOMETRYCOLLECTION Z (POINT Z (8 -6 -13.9),LINESTRING Z (-12 6 1.893,-5.2 -14 13,12.60089490844301 -3 4.0,-11 10.449 -15,3.299 -6.11717199012768 -8.461))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION Z (POINT Z (8 -6 -13.9),LINESTRING Z (-12 6 1.893,-5.2 -14 13,12.60089490844301 -3 4.0,-11 10.449 -15,3.299 -6.11717199012768 -8.461))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION Z (POINT Z (8 -6 -13.9),LINESTRING Z (-12 6 1.893,-5.2 -14 13,12.60089490844301 -3 4.0,-11 10.449 -15,3.299 -6.11717199012768 -8.461))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION Z (POINT Z (8 -6 -13.9),LINESTRING Z (-12 6 1.893,-5.2 -14 13,12.60089490844301 -3 4.0,-11 10.449 -15,3.299 -6.11717199012768 -8.461))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION Z (POINT Z (8 -6 -13.9),LINESTRING Z (-12 6 1.893,-5.2 -14 13,12.60089490844301 -3 4.0,-11 10.449 -15,3.299 -6.11717199012768 -8.461))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION Z (POINT Z (8 -6 -13.9),LINESTRING Z (-12 6 1.893,-5.2 -14 13,12.60089490844301 -3 4.0,-11 10.449 -15,3.299 -6.11717199012768 -8.461))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION M (POINT M (13 -15 -3),LINESTRING M (13 -11 4,-18.508 -4 -18.1,-8.288 12.819564244470932 -3,-12 3.642637371614423 -0.268176472469502))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION M (POINT M (13 -15 -3),LINESTRING M (13 -11 4,-18.508 -4 -18.1,-8.288 12.819564244470932 -3,-12 3.642637371614423 -0.268176472469502))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION M (POINT M (13 -15 -3),LINESTRING M (13 -11 4,-18.508 -4 -18.1,-8.288 12.819564244470932 -3,-12 3.642637371614423 -0.268176472469502))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('GEOMETRYCOLLECTION M (POINT M (13 -15 -3),LINESTRING M (13 -11 4,-18.508 -4 -18.1,-8.288 12.819564244470932 -3,-12 3.642637371614423 -0.268176472469502))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('GEOMETRYCOLLECTION M (POINT M (13 -15 -3),LINESTRING M (13 -11 4,-18.508 -4 -18.1,-8.288 12.819564244470932 -3,-12 3.642637371614423 -0.268176472469502))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION M (POINT M (13 -15 -3),LINESTRING M (13 -11 4,-18.508 -4 -18.1,-8.288 12.819564244470932 -3,-12 3.642637371614423 -0.268176472469502))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION M (POINT M (13 -15 -3),LINESTRING M (13 -11 4,-18.508 -4 -18.1,-8.288 12.819564244470932 -3,-12 3.642637371614423 -0.268176472469502))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION M (POINT M (13 -15 -3),LINESTRING M (13 -11 4,-18.508 -4 -18.1,-8.288 12.819564244470932 -3,-12 3.642637371614423 -0.268176472469502))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION M (POINT M (13 -15 -3),LINESTRING M (13 -11 4,-18.508 -4 -18.1,-8.288 12.819564244470932 -3,-12 3.642637371614423 -0.268176472469502))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION M (POINT M (13 -15 -3),LINESTRING M (13 -11 4,-18.508 -4 -18.1,-8.288 12.819564244470932 -3,-12 3.642637371614423 -0.268176472469502))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION M (POINT M (13 -15 -3),LINESTRING M (13 -11 4,-18.508 -4 -18.1,-8.288 12.819564244470932 -3,-12 3.642637371614423 -0.268176472469502))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION M (POINT M (13 -15 -3),LINESTRING M (13 -11 4,-18.508 -4 -18.1,-8.288 12.819564244470932 -3,-12 3.642637371614423 -0.268176472469502))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION M (POINT M (13 -15 -3),LINESTRING M (13 -11 4,-18.508 -4 -18.1,-8.288 12.819564244470932 -3,-12 3.642637371614423 -0.268176472469502))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('GEOMETRYCOLLECTION M (POINT M (13 -15 -3),LINESTRING M (13 -11 4,-18.508 -4 -18.1,-8.288 12.819564244470932 -3,-12 3.642637371614423 -0.268176472469502))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('GEOMETRYCOLLECTION M (POINT M (13 -15 -3),LINESTRING M (13 -11 4,-18.508 -4 -18.1,-8.288 12.819564244470932 -3,-12 3.642637371614423 -0.268176472469502))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('GEOMETRYCOLLECTION M (POINT M (13 -15 -3),LINESTRING M (13 -11 4,-18.508 -4 -18.1,-8.288 12.819564244470932 -3,-12 3.642637371614423 -0.268176472469502))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('GEOMETRYCOLLECTION M (POINT M (13 -15 -3),LINESTRING M (13 -11 4,-18.508 -4 -18.1,-8.288 12.819564244470932 -3,-12 3.642637371614423 -0.268176472469502))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION M (POINT M (13 -15 -3),LINESTRING M (13 -11 4,-18.508 -4 -18.1,-8.288 12.819564244470932 -3,-12 3.642637371614423 -0.268176472469502))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('GEOMETRYCOLLECTION M (POINT M (13 -15 -3),LINESTRING M (13 -11 4,-18.508 -4 -18.1,-8.288 12.819564244470932 -3,-12 3.642637371614423 -0.268176472469502))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION M (POINT M (13 -15 -3),LINESTRING M (13 -11 4,-18.508 -4 -18.1,-8.288 12.819564244470932 -3,-12 3.642637371614423 -0.268176472469502))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION M (POINT M (13 -15 -3),LINESTRING M (13 -11 4,-18.508 -4 -18.1,-8.288 12.819564244470932 -3,-12 3.642637371614423 -0.268176472469502))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION M (POINT M (13 -15 -3),LINESTRING M (13 -11 4,-18.508 -4 -18.1,-8.288 12.819564244470932 -3,-12 3.642637371614423 -0.268176472469502))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION M (POINT M (13 -15 -3),LINESTRING M (13 -11 4,-18.508 -4 -18.1,-8.288 12.819564244470932 -3,-12 3.642637371614423 -0.268176472469502))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION M (POINT M (13 -15 -3),LINESTRING M (13 -11 4,-18.508 -4 -18.1,-8.288 12.819564244470932 -3,-12 3.642637371614423 -0.268176472469502))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION ZM (POINT ZM (-14.0 0.081461934028777 7 3),LINESTRING ZM (-12.364 -5 8.694899843398623 -5.213970077232482,2 -9.922 4.3 6,-1 -4 10 0.5,14 -4.270659578354717 -14 -12.445624454163626,-15 19.558469726957682 12 -5,14.272578149319067 8.423 -3 -11.4,-9.738 17 -15 6.607442720538018))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION ZM (POINT ZM (-14.0 0.081461934028777 7 3),LINESTRING ZM (-12.364 -5 8.694899843398623 -5.213970077232482,2 -9.922 4.3 6,-1 -4 10 0.5,14 -4.270659578354717 -14 -12.445624454163626,-15 19.558469726957682 12 -5,14.272578149319067 8.423 -3 -11.4,-9.738 17 -15 6.607442720538018))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION ZM (POINT ZM (-14.0 0.081461934028777 7 3),LINESTRING ZM (-12.364 -5 8.694899843398623 -5.213970077232482,2 -9.922 4.3 6,-1 -4 10 0.5,14 -4.270659578354717 -14 -12.445624454163626,-15 19.558469726957682 12 -5,14.272578149319067 8.423 -3 -11.4,-9.738 17 -15 6.607442720538018))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('GEOMETRYCOLLECTION ZM (POINT ZM (-14.0 0.081461934028777 7 3),LINESTRING ZM (-12.364 -5 8.694899843398623 -5.213970077232482,2 -9.922 4.3 6,-1 -4 10 0.5,14 -4.270659578354717 -14 -12.445624454163626,-15 19.558469726957682 12 -5,14.272578149319067 8.423 -3 -11.4,-9.738 17 -15 6.607442720538018))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('GEOMETRYCOLLECTION ZM (POINT ZM (-14.0 0.081461934028777 7 3),LINESTRING ZM (-12.364 -5 8.694899843398623 -5.213970077232482,2 -9.922 4.3 6,-1 -4 10 0.5,14 -4.270659578354717 -14 -12.445624454163626,-15 19.558469726957682 12 -5,14.272578149319067 8.423 -3 -11.4,-9.738 17 -15 6.607442720538018))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION ZM (POINT ZM (-14.0 0.081461934028777 7 3),LINESTRING ZM (-12.364 -5 8.694899843398623 -5.213970077232482,2 -9.922 4.3 6,-1 -4 10 0.5,14 -4.270659578354717 -14 -12.445624454163626,-15 19.558469726957682 12 -5,14.272578149319067 8.423 -3 -11.4,-9.738 17 -15 6.607442720538018))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION ZM (POINT ZM (-14.0 0.081461934028777 7 3),LINESTRING ZM (-12.364 -5 8.694899843398623 -5.213970077232482,2 -9.922 4.3 6,-1 -4 10 0.5,14 -4.270659578354717 -14 -12.445624454163626,-15 19.558469726957682 12 -5,14.272578149319067 8.423 -3 -11.4,-9.738 17 -15 6.607442720538018))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION ZM (POINT ZM (-14.0 0.081461934028777 7 3),LINESTRING ZM (-12.364 -5 8.694899843398623 -5.213970077232482,2 -9.922 4.3 6,-1 -4 10 0.5,14 -4.270659578354717 -14 -12.445624454163626,-15 19.558469726957682 12 -5,14.272578149319067 8.423 -3 -11.4,-9.738 17 -15 6.607442720538018))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION ZM (POINT ZM (-14.0 0.081461934028777 7 3),LINESTRING ZM (-12.364 -5 8.694899843398623 -5.213970077232482,2 -9.922 4.3 6,-1 -4 10 0.5,14 -4.270659578354717 -14 -12.445624454163626,-15 19.558469726957682 12 -5,14.272578149319067 8.423 -3 -11.4,-9.738 17 -15 6.607442720538018))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION ZM (POINT ZM (-14.0 0.081461934028777 7 3),LINESTRING ZM (-12.364 -5 8.694899843398623 -5.213970077232482,2 -9.922 4.3 6,-1 -4 10 0.5,14 -4.270659578354717 -14 -12.445624454163626,-15 19.558469726957682 12 -5,14.272578149319067 8.423 -3 -11.4,-9.738 17 -15 6.607442720538018))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION ZM (POINT ZM (-14.0 0.081461934028777 7 3),LINESTRING ZM (-12.364 -5 8.694899843398623 -5.213970077232482,2 -9.922 4.3 6,-1 -4 10 0.5,14 -4.270659578354717 -14 -12.445624454163626,-15 19.558469726957682 12 -5,14.272578149319067 8.423 -3 -11.4,-9.738 17 -15 6.607442720538018))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION ZM (POINT ZM (-14.0 0.081461934028777 7 3),LINESTRING ZM (-12.364 -5 8.694899843398623 -5.213970077232482,2 -9.922 4.3 6,-1 -4 10 0.5,14 -4.270659578354717 -14 -12.445624454163626,-15 19.558469726957682 12 -5,14.272578149319067 8.423 -3 -11.4,-9.738 17 -15 6.607442720538018))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION ZM (POINT ZM (-14.0 0.081461934028777 7 3),LINESTRING ZM (-12.364 -5 8.694899843398623 -5.213970077232482,2 -9.922 4.3 6,-1 -4 10 0.5,14 -4.270659578354717 -14 -12.445624454163626,-15 19.558469726957682 12 -5,14.272578149319067 8.423 -3 -11.4,-9.738 17 -15 6.607442720538018))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('GEOMETRYCOLLECTION ZM (POINT ZM (-14.0 0.081461934028777 7 3),LINESTRING ZM (-12.364 -5 8.694899843398623 -5.213970077232482,2 -9.922 4.3 6,-1 -4 10 0.5,14 -4.270659578354717 -14 -12.445624454163626,-15 19.558469726957682 12 -5,14.272578149319067 8.423 -3 -11.4,-9.738 17 -15 6.607442720538018))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('GEOMETRYCOLLECTION ZM (POINT ZM (-14.0 0.081461934028777 7 3),LINESTRING ZM (-12.364 -5 8.694899843398623 -5.213970077232482,2 -9.922 4.3 6,-1 -4 10 0.5,14 -4.270659578354717 -14 -12.445624454163626,-15 19.558469726957682 12 -5,14.272578149319067 8.423 -3 -11.4,-9.738 17 -15 6.607442720538018))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('GEOMETRYCOLLECTION ZM (POINT ZM (-14.0 0.081461934028777 7 3),LINESTRING ZM (-12.364 -5 8.694899843398623 -5.213970077232482,2 -9.922 4.3 6,-1 -4 10 0.5,14 -4.270659578354717 -14 -12.445624454163626,-15 19.558469726957682 12 -5,14.272578149319067 8.423 -3 -11.4,-9.738 17 -15 6.607442720538018))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('GEOMETRYCOLLECTION ZM (POINT ZM (-14.0 0.081461934028777 7 3),LINESTRING ZM (-12.364 -5 8.694899843398623 -5.213970077232482,2 -9.922 4.3 6,-1 -4 10 0.5,14 -4.270659578354717 -14 -12.445624454163626,-15 19.558469726957682 12 -5,14.272578149319067 8.423 -3 -11.4,-9.738 17 -15 6.607442720538018))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION ZM (POINT ZM (-14.0 0.081461934028777 7 3),LINESTRING ZM (-12.364 -5 8.694899843398623 -5.213970077232482,2 -9.922 4.3 6,-1 -4 10 0.5,14 -4.270659578354717 -14 -12.445624454163626,-15 19.558469726957682 12 -5,14.272578149319067 8.423 -3 -11.4,-9.738 17 -15 6.607442720538018))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('GEOMETRYCOLLECTION ZM (POINT ZM (-14.0 0.081461934028777 7 3),LINESTRING ZM (-12.364 -5 8.694899843398623 -5.213970077232482,2 -9.922 4.3 6,-1 -4 10 0.5,14 -4.270659578354717 -14 -12.445624454163626,-15 19.558469726957682 12 -5,14.272578149319067 8.423 -3 -11.4,-9.738 17 -15 6.607442720538018))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION ZM (POINT ZM (-14.0 0.081461934028777 7 3),LINESTRING ZM (-12.364 -5 8.694899843398623 -5.213970077232482,2 -9.922 4.3 6,-1 -4 10 0.5,14 -4.270659578354717 -14 -12.445624454163626,-15 19.558469726957682 12 -5,14.272578149319067 8.423 -3 -11.4,-9.738 17 -15 6.607442720538018))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION ZM (POINT ZM (-14.0 0.081461934028777 7 3),LINESTRING ZM (-12.364 -5 8.694899843398623 -5.213970077232482,2 -9.922 4.3 6,-1 -4 10 0.5,14 -4.270659578354717 -14 -12.445624454163626,-15 19.558469726957682 12 -5,14.272578149319067 8.423 -3 -11.4,-9.738 17 -15 6.607442720538018))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION ZM (POINT ZM (-14.0 0.081461934028777 7 3),LINESTRING ZM (-12.364 -5 8.694899843398623 -5.213970077232482,2 -9.922 4.3 6,-1 -4 10 0.5,14 -4.270659578354717 -14 -12.445624454163626,-15 19.558469726957682 12 -5,14.272578149319067 8.423 -3 -11.4,-9.738 17 -15 6.607442720538018))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION ZM (POINT ZM (-14.0 0.081461934028777 7 3),LINESTRING ZM (-12.364 -5 8.694899843398623 -5.213970077232482,2 -9.922 4.3 6,-1 -4 10 0.5,14 -4.270659578354717 -14 -12.445624454163626,-15 19.558469726957682 12 -5,14.272578149319067 8.423 -3 -11.4,-9.738 17 -15 6.607442720538018))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION ZM (POINT ZM (-14.0 0.081461934028777 7 3),LINESTRING ZM (-12.364 -5 8.694899843398623 -5.213970077232482,2 -9.922 4.3 6,-1 -4 10 0.5,14 -4.270659578354717 -14 -12.445624454163626,-15 19.558469726957682 12 -5,14.272578149319067 8.423 -3 -11.4,-9.738 17 -15 6.607442720538018))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT M (-6 -4 19)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT M (-6 -4 19)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT M (-6 -4 19)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT M (-6 -4 19)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT M (-6 -4 19)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT M (-6 -4 19)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT M (-6 -4 19)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT M (-6 -4 19)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT M (-6 -4 19)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT M (-6 -4 19)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT M (-6 -4 19)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT M (-6 -4 19)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT M (-6 -4 19)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POINT M (-6 -4 19)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POINT M (-6 -4 19)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POINT M (-6 -4 19)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POINT M (-6 -4 19)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT M (-6 -4 19)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POINT M (-6 -4 19)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT M (-6 -4 19)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT M (-6 -4 19)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT M (-6 -4 19)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT M (-6 -4 19)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT M (-6 -4 19)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING (-3 -18.676,9 -8.390865843963557,-16.673210289686526 -19.851351778333935)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING (-3 -18.676,9 -8.390865843963557,-16.673210289686526 -19.851351778333935)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING (-3 -18.676,9 -8.390865843963557,-16.673210289686526 -19.851351778333935)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING (-3 -18.676,9 -8.390865843963557,-16.673210289686526 -19.851351778333935)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING (-3 -18.676,9 -8.390865843963557,-16.673210289686526 -19.851351778333935)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (-3 -18.676,9 -8.390865843963557,-16.673210289686526 -19.851351778333935)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (-3 -18.676,9 -8.390865843963557,-16.673210289686526 -19.851351778333935)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (-3 -18.676,9 -8.390865843963557,-16.673210289686526 -19.851351778333935)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (-3 -18.676,9 -8.390865843963557,-16.673210289686526 -19.851351778333935)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (-3 -18.676,9 -8.390865843963557,-16.673210289686526 -19.851351778333935)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING (-3 -18.676,9 -8.390865843963557,-16.673210289686526 -19.851351778333935)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING (-3 -18.676,9 -8.390865843963557,-16.673210289686526 -19.851351778333935)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING (-3 -18.676,9 -8.390865843963557,-16.673210289686526 -19.851351778333935)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('LINESTRING (-3 -18.676,9 -8.390865843963557,-16.673210289686526 -19.851351778333935)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('LINESTRING (-3 -18.676,9 -8.390865843963557,-16.673210289686526 -19.851351778333935)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('LINESTRING (-3 -18.676,9 -8.390865843963557,-16.673210289686526 -19.851351778333935)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('LINESTRING (-3 -18.676,9 -8.390865843963557,-16.673210289686526 -19.851351778333935)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (-3 -18.676,9 -8.390865843963557,-16.673210289686526 -19.851351778333935)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('LINESTRING (-3 -18.676,9 -8.390865843963557,-16.673210289686526 -19.851351778333935)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (-3 -18.676,9 -8.390865843963557,-16.673210289686526 -19.851351778333935)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (-3 -18.676,9 -8.390865843963557,-16.673210289686526 -19.851351778333935)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (-3 -18.676,9 -8.390865843963557,-16.673210289686526 -19.851351778333935)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (-3 -18.676,9 -8.390865843963557,-16.673210289686526 -19.851351778333935)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (-3 -18.676,9 -8.390865843963557,-16.673210289686526 -19.851351778333935)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT ZM (-13 -17 -8 -10)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT ZM (-13 -17 -8 -10)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT ZM (-13 -17 -8 -10)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT ZM (-13 -17 -8 -10)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT ZM (-13 -17 -8 -10)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (-13 -17 -8 -10)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (-13 -17 -8 -10)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (-13 -17 -8 -10)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (-13 -17 -8 -10)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (-13 -17 -8 -10)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT ZM (-13 -17 -8 -10)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT ZM (-13 -17 -8 -10)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT ZM (-13 -17 -8 -10)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POINT ZM (-13 -17 -8 -10)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POINT ZM (-13 -17 -8 -10)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POINT ZM (-13 -17 -8 -10)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POINT ZM (-13 -17 -8 -10)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-13 -17 -8 -10)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POINT ZM (-13 -17 -8 -10)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-13 -17 -8 -10)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-13 -17 -8 -10)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-13 -17 -8 -10)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-13 -17 -8 -10)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-13 -17 -8 -10)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING (5 -1,4 -7.8,10 -19.8)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING (5 -1,4 -7.8,10 -19.8)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('LINESTRING (5 -1,4 -7.8,10 -19.8)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING (5 -1,4 -7.8,10 -19.8)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING (5 -1,4 -7.8,10 -19.8)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (5 -1,4 -7.8,10 -19.8)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (5 -1,4 -7.8,10 -19.8)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (5 -1,4 -7.8,10 -19.8)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (5 -1,4 -7.8,10 -19.8)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING (5 -1,4 -7.8,10 -19.8)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING (5 -1,4 -7.8,10 -19.8)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING (5 -1,4 -7.8,10 -19.8)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('LINESTRING (5 -1,4 -7.8,10 -19.8)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('LINESTRING (5 -1,4 -7.8,10 -19.8)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('LINESTRING (5 -1,4 -7.8,10 -19.8)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('LINESTRING (5 -1,4 -7.8,10 -19.8)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('LINESTRING (5 -1,4 -7.8,10 -19.8)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (5 -1,4 -7.8,10 -19.8)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('LINESTRING (5 -1,4 -7.8,10 -19.8)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (5 -1,4 -7.8,10 -19.8)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (5 -1,4 -7.8,10 -19.8)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (5 -1,4 -7.8,10 -19.8)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (5 -1,4 -7.8,10 -19.8)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING (5 -1,4 -7.8,10 -19.8)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION Z (POINT Z (-0.65 -6.3 -11),LINESTRING Z (7 -1 15,-11 7 2,1.7 17.0 6,1.981196575528319 11 1.598,7 9 -11,-1.5 -15.425 -12))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION Z (POINT Z (-0.65 -6.3 -11),LINESTRING Z (7 -1 15,-11 7 2,1.7 17.0 6,1.981196575528319 11 1.598,7 9 -11,-1.5 -15.425 -12))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('GEOMETRYCOLLECTION Z (POINT Z (-0.65 -6.3 -11),LINESTRING Z (7 -1 15,-11 7 2,1.7 17.0 6,1.981196575528319 11 1.598,7 9 -11,-1.5 -15.425 -12))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('GEOMETRYCOLLECTION Z (POINT Z (-0.65 -6.3 -11),LINESTRING Z (7 -1 15,-11 7 2,1.7 17.0 6,1.981196575528319 11 1.598,7 9 -11,-1.5 -15.425 -12))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('GEOMETRYCOLLECTION Z (POINT Z (-0.65 -6.3 -11),LINESTRING Z (7 -1 15,-11 7 2,1.7 17.0 6,1.981196575528319 11 1.598,7 9 -11,-1.5 -15.425 -12))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION Z (POINT Z (-0.65 -6.3 -11),LINESTRING Z (7 -1 15,-11 7 2,1.7 17.0 6,1.981196575528319 11 1.598,7 9 -11,-1.5 -15.425 -12))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION Z (POINT Z (-0.65 -6.3 -11),LINESTRING Z (7 -1 15,-11 7 2,1.7 17.0 6,1.981196575528319 11 1.598,7 9 -11,-1.5 -15.425 -12))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION Z (POINT Z (-0.65 -6.3 -11),LINESTRING Z (7 -1 15,-11 7 2,1.7 17.0 6,1.981196575528319 11 1.598,7 9 -11,-1.5 -15.425 -12))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION Z (POINT Z (-0.65 -6.3 -11),LINESTRING Z (7 -1 15,-11 7 2,1.7 17.0 6,1.981196575528319 11 1.598,7 9 -11,-1.5 -15.425 -12))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('GEOMETRYCOLLECTION Z (POINT Z (-0.65 -6.3 -11),LINESTRING Z (7 -1 15,-11 7 2,1.7 17.0 6,1.981196575528319 11 1.598,7 9 -11,-1.5 -15.425 -12))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION Z (POINT Z (-0.65 -6.3 -11),LINESTRING Z (7 -1 15,-11 7 2,1.7 17.0 6,1.981196575528319 11 1.598,7 9 -11,-1.5 -15.425 -12))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION Z (POINT Z (-0.65 -6.3 -11),LINESTRING Z (7 -1 15,-11 7 2,1.7 17.0 6,1.981196575528319 11 1.598,7 9 -11,-1.5 -15.425 -12))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('GEOMETRYCOLLECTION Z (POINT Z (-0.65 -6.3 -11),LINESTRING Z (7 -1 15,-11 7 2,1.7 17.0 6,1.981196575528319 11 1.598,7 9 -11,-1.5 -15.425 -12))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('GEOMETRYCOLLECTION Z (POINT Z (-0.65 -6.3 -11),LINESTRING Z (7 -1 15,-11 7 2,1.7 17.0 6,1.981196575528319 11 1.598,7 9 -11,-1.5 -15.425 -12))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('GEOMETRYCOLLECTION Z (POINT Z (-0.65 -6.3 -11),LINESTRING Z (7 -1 15,-11 7 2,1.7 17.0 6,1.981196575528319 11 1.598,7 9 -11,-1.5 -15.425 -12))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('GEOMETRYCOLLECTION Z (POINT Z (-0.65 -6.3 -11),LINESTRING Z (7 -1 15,-11 7 2,1.7 17.0 6,1.981196575528319 11 1.598,7 9 -11,-1.5 -15.425 -12))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('GEOMETRYCOLLECTION Z (POINT Z (-0.65 -6.3 -11),LINESTRING Z (7 -1 15,-11 7 2,1.7 17.0 6,1.981196575528319 11 1.598,7 9 -11,-1.5 -15.425 -12))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION Z (POINT Z (-0.65 -6.3 -11),LINESTRING Z (7 -1 15,-11 7 2,1.7 17.0 6,1.981196575528319 11 1.598,7 9 -11,-1.5 -15.425 -12))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('GEOMETRYCOLLECTION Z (POINT Z (-0.65 -6.3 -11),LINESTRING Z (7 -1 15,-11 7 2,1.7 17.0 6,1.981196575528319 11 1.598,7 9 -11,-1.5 -15.425 -12))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION Z (POINT Z (-0.65 -6.3 -11),LINESTRING Z (7 -1 15,-11 7 2,1.7 17.0 6,1.981196575528319 11 1.598,7 9 -11,-1.5 -15.425 -12))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION Z (POINT Z (-0.65 -6.3 -11),LINESTRING Z (7 -1 15,-11 7 2,1.7 17.0 6,1.981196575528319 11 1.598,7 9 -11,-1.5 -15.425 -12))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION Z (POINT Z (-0.65 -6.3 -11),LINESTRING Z (7 -1 15,-11 7 2,1.7 17.0 6,1.981196575528319 11 1.598,7 9 -11,-1.5 -15.425 -12))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION Z (POINT Z (-0.65 -6.3 -11),LINESTRING Z (7 -1 15,-11 7 2,1.7 17.0 6,1.981196575528319 11 1.598,7 9 -11,-1.5 -15.425 -12))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('GEOMETRYCOLLECTION Z (POINT Z (-0.65 -6.3 -11),LINESTRING Z (7 -1 15,-11 7 2,1.7 17.0 6,1.981196575528319 11 1.598,7 9 -11,-1.5 -15.425 -12))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING Z ((4.2 -19 -8,-15.838801203292912 3.9 1.228550415056429,-15 -9 -1.837,-14 2 -10.0,-3 -5 7,4.209231543864462 -12 -18))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING Z ((4.2 -19 -8,-15.838801203292912 3.9 1.228550415056429,-15 -9 -1.837,-14 2 -10.0,-3 -5 7,4.209231543864462 -12 -18))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING Z ((4.2 -19 -8,-15.838801203292912 3.9 1.228550415056429,-15 -9 -1.837,-14 2 -10.0,-3 -5 7,4.209231543864462 -12 -18))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTILINESTRING Z ((4.2 -19 -8,-15.838801203292912 3.9 1.228550415056429,-15 -9 -1.837,-14 2 -10.0,-3 -5 7,4.209231543864462 -12 -18))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTILINESTRING Z ((4.2 -19 -8,-15.838801203292912 3.9 1.228550415056429,-15 -9 -1.837,-14 2 -10.0,-3 -5 7,4.209231543864462 -12 -18))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING Z ((4.2 -19 -8,-15.838801203292912 3.9 1.228550415056429,-15 -9 -1.837,-14 2 -10.0,-3 -5 7,4.209231543864462 -12 -18))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING Z ((4.2 -19 -8,-15.838801203292912 3.9 1.228550415056429,-15 -9 -1.837,-14 2 -10.0,-3 -5 7,4.209231543864462 -12 -18))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING Z ((4.2 -19 -8,-15.838801203292912 3.9 1.228550415056429,-15 -9 -1.837,-14 2 -10.0,-3 -5 7,4.209231543864462 -12 -18))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING Z ((4.2 -19 -8,-15.838801203292912 3.9 1.228550415056429,-15 -9 -1.837,-14 2 -10.0,-3 -5 7,4.209231543864462 -12 -18))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING Z ((4.2 -19 -8,-15.838801203292912 3.9 1.228550415056429,-15 -9 -1.837,-14 2 -10.0,-3 -5 7,4.209231543864462 -12 -18))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING Z ((4.2 -19 -8,-15.838801203292912 3.9 1.228550415056429,-15 -9 -1.837,-14 2 -10.0,-3 -5 7,4.209231543864462 -12 -18))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING Z ((4.2 -19 -8,-15.838801203292912 3.9 1.228550415056429,-15 -9 -1.837,-14 2 -10.0,-3 -5 7,4.209231543864462 -12 -18))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING Z ((4.2 -19 -8,-15.838801203292912 3.9 1.228550415056429,-15 -9 -1.837,-14 2 -10.0,-3 -5 7,4.209231543864462 -12 -18))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTILINESTRING Z ((4.2 -19 -8,-15.838801203292912 3.9 1.228550415056429,-15 -9 -1.837,-14 2 -10.0,-3 -5 7,4.209231543864462 -12 -18))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTILINESTRING Z ((4.2 -19 -8,-15.838801203292912 3.9 1.228550415056429,-15 -9 -1.837,-14 2 -10.0,-3 -5 7,4.209231543864462 -12 -18))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTILINESTRING Z ((4.2 -19 -8,-15.838801203292912 3.9 1.228550415056429,-15 -9 -1.837,-14 2 -10.0,-3 -5 7,4.209231543864462 -12 -18))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTILINESTRING Z ((4.2 -19 -8,-15.838801203292912 3.9 1.228550415056429,-15 -9 -1.837,-14 2 -10.0,-3 -5 7,4.209231543864462 -12 -18))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING Z ((4.2 -19 -8,-15.838801203292912 3.9 1.228550415056429,-15 -9 -1.837,-14 2 -10.0,-3 -5 7,4.209231543864462 -12 -18))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTILINESTRING Z ((4.2 -19 -8,-15.838801203292912 3.9 1.228550415056429,-15 -9 -1.837,-14 2 -10.0,-3 -5 7,4.209231543864462 -12 -18))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING Z ((4.2 -19 -8,-15.838801203292912 3.9 1.228550415056429,-15 -9 -1.837,-14 2 -10.0,-3 -5 7,4.209231543864462 -12 -18))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING Z ((4.2 -19 -8,-15.838801203292912 3.9 1.228550415056429,-15 -9 -1.837,-14 2 -10.0,-3 -5 7,4.209231543864462 -12 -18))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING Z ((4.2 -19 -8,-15.838801203292912 3.9 1.228550415056429,-15 -9 -1.837,-14 2 -10.0,-3 -5 7,4.209231543864462 -12 -18))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING Z ((4.2 -19 -8,-15.838801203292912 3.9 1.228550415056429,-15 -9 -1.837,-14 2 -10.0,-3 -5 7,4.209231543864462 -12 -18))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING Z ((4.2 -19 -8,-15.838801203292912 3.9 1.228550415056429,-15 -9 -1.837,-14 2 -10.0,-3 -5 7,4.209231543864462 -12 -18))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT M ((-9 -4 0.7),(8.9 -14 8),(-20 12.168 -5.2))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT M ((-9 -4 0.7),(8.9 -14 8),(-20 12.168 -5.2))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOINT M ((-9 -4 0.7),(8.9 -14 8),(-20 12.168 -5.2))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT M ((-9 -4 0.7),(8.9 -14 8),(-20 12.168 -5.2))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOINT M ((-9 -4 0.7),(8.9 -14 8),(-20 12.168 -5.2))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT M ((-9 -4 0.7),(8.9 -14 8),(-20 12.168 -5.2))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT M ((-9 -4 0.7),(8.9 -14 8),(-20 12.168 -5.2))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT M ((-9 -4 0.7),(8.9 -14 8),(-20 12.168 -5.2))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT M ((-9 -4 0.7),(8.9 -14 8),(-20 12.168 -5.2))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOINT M ((-9 -4 0.7),(8.9 -14 8),(-20 12.168 -5.2))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT M ((-9 -4 0.7),(8.9 -14 8),(-20 12.168 -5.2))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT M ((-9 -4 0.7),(8.9 -14 8),(-20 12.168 -5.2))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOINT M ((-9 -4 0.7),(8.9 -14 8),(-20 12.168 -5.2))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOINT M ((-9 -4 0.7),(8.9 -14 8),(-20 12.168 -5.2))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOINT M ((-9 -4 0.7),(8.9 -14 8),(-20 12.168 -5.2))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOINT M ((-9 -4 0.7),(8.9 -14 8),(-20 12.168 -5.2))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOINT M ((-9 -4 0.7),(8.9 -14 8),(-20 12.168 -5.2))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT M ((-9 -4 0.7),(8.9 -14 8),(-20 12.168 -5.2))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOINT M ((-9 -4 0.7),(8.9 -14 8),(-20 12.168 -5.2))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT M ((-9 -4 0.7),(8.9 -14 8),(-20 12.168 -5.2))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT M ((-9 -4 0.7),(8.9 -14 8),(-20 12.168 -5.2))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT M ((-9 -4 0.7),(8.9 -14 8),(-20 12.168 -5.2))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT M ((-9 -4 0.7),(8.9 -14 8),(-20 12.168 -5.2))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOINT M ((-9 -4 0.7),(8.9 -14 8),(-20 12.168 -5.2))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT ZM (-6.963060872397794 -7.542595272067354 14 -16)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT ZM (-6.963060872397794 -7.542595272067354 14 -16)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT ZM (-6.963060872397794 -7.542595272067354 14 -16)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT ZM (-6.963060872397794 -7.542595272067354 14 -16)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT ZM (-6.963060872397794 -7.542595272067354 14 -16)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (-6.963060872397794 -7.542595272067354 14 -16)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (-6.963060872397794 -7.542595272067354 14 -16)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (-6.963060872397794 -7.542595272067354 14 -16)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (-6.963060872397794 -7.542595272067354 14 -16)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (-6.963060872397794 -7.542595272067354 14 -16)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT ZM (-6.963060872397794 -7.542595272067354 14 -16)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT ZM (-6.963060872397794 -7.542595272067354 14 -16)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT ZM (-6.963060872397794 -7.542595272067354 14 -16)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POINT ZM (-6.963060872397794 -7.542595272067354 14 -16)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POINT ZM (-6.963060872397794 -7.542595272067354 14 -16)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POINT ZM (-6.963060872397794 -7.542595272067354 14 -16)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POINT ZM (-6.963060872397794 -7.542595272067354 14 -16)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-6.963060872397794 -7.542595272067354 14 -16)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POINT ZM (-6.963060872397794 -7.542595272067354 14 -16)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-6.963060872397794 -7.542595272067354 14 -16)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-6.963060872397794 -7.542595272067354 14 -16)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-6.963060872397794 -7.542595272067354 14 -16)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-6.963060872397794 -7.542595272067354 14 -16)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (-6.963060872397794 -7.542595272067354 14 -16)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON ZM (((10 13 5.4 14,15.351 -16 -20 10.6,-0.937 7.476 11.6 -8,1.21 17.6 -12 -3,10 13 5.4 14)),((-19.7 14 -6.6 -7,14 2 5.895860030532308 -2,-12 -9 3.0 11,3 -1 20 0,15 -5.267 16.829 -18.5,-19.7 14 -6.6 -7)),((6 -12 13 -7,2.789583475524896 -18.562103313313614 -5 -4,1 0 17 -13.1,5 -6 9.366752746225416 19,0 -1.666 7 3.367993384980817,11 18 7 -6.394,6 -12 13 -7)))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON ZM (((10 13 5.4 14,15.351 -16 -20 10.6,-0.937 7.476 11.6 -8,1.21 17.6 -12 -3,10 13 5.4 14)),((-19.7 14 -6.6 -7,14 2 5.895860030532308 -2,-12 -9 3.0 11,3 -1 20 0,15 -5.267 16.829 -18.5,-19.7 14 -6.6 -7)),((6 -12 13 -7,2.789583475524896 -18.562103313313614 -5 -4,1 0 17 -13.1,5 -6 9.366752746225416 19,0 -1.666 7 3.367993384980817,11 18 7 -6.394,6 -12 13 -7)))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTIPOLYGON ZM (((10 13 5.4 14,15.351 -16 -20 10.6,-0.937 7.476 11.6 -8,1.21 17.6 -12 -3,10 13 5.4 14)),((-19.7 14 -6.6 -7,14 2 5.895860030532308 -2,-12 -9 3.0 11,3 -1 20 0,15 -5.267 16.829 -18.5,-19.7 14 -6.6 -7)),((6 -12 13 -7,2.789583475524896 -18.562103313313614 -5 -4,1 0 17 -13.1,5 -6 9.366752746225416 19,0 -1.666 7 3.367993384980817,11 18 7 -6.394,6 -12 13 -7)))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON ZM (((10 13 5.4 14,15.351 -16 -20 10.6,-0.937 7.476 11.6 -8,1.21 17.6 -12 -3,10 13 5.4 14)),((-19.7 14 -6.6 -7,14 2 5.895860030532308 -2,-12 -9 3.0 11,3 -1 20 0,15 -5.267 16.829 -18.5,-19.7 14 -6.6 -7)),((6 -12 13 -7,2.789583475524896 -18.562103313313614 -5 -4,1 0 17 -13.1,5 -6 9.366752746225416 19,0 -1.666 7 3.367993384980817,11 18 7 -6.394,6 -12 13 -7)))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTIPOLYGON ZM (((10 13 5.4 14,15.351 -16 -20 10.6,-0.937 7.476 11.6 -8,1.21 17.6 -12 -3,10 13 5.4 14)),((-19.7 14 -6.6 -7,14 2 5.895860030532308 -2,-12 -9 3.0 11,3 -1 20 0,15 -5.267 16.829 -18.5,-19.7 14 -6.6 -7)),((6 -12 13 -7,2.789583475524896 -18.562103313313614 -5 -4,1 0 17 -13.1,5 -6 9.366752746225416 19,0 -1.666 7 3.367993384980817,11 18 7 -6.394,6 -12 13 -7)))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON ZM (((10 13 5.4 14,15.351 -16 -20 10.6,-0.937 7.476 11.6 -8,1.21 17.6 -12 -3,10 13 5.4 14)),((-19.7 14 -6.6 -7,14 2 5.895860030532308 -2,-12 -9 3.0 11,3 -1 20 0,15 -5.267 16.829 -18.5,-19.7 14 -6.6 -7)),((6 -12 13 -7,2.789583475524896 -18.562103313313614 -5 -4,1 0 17 -13.1,5 -6 9.366752746225416 19,0 -1.666 7 3.367993384980817,11 18 7 -6.394,6 -12 13 -7)))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON ZM (((10 13 5.4 14,15.351 -16 -20 10.6,-0.937 7.476 11.6 -8,1.21 17.6 -12 -3,10 13 5.4 14)),((-19.7 14 -6.6 -7,14 2 5.895860030532308 -2,-12 -9 3.0 11,3 -1 20 0,15 -5.267 16.829 -18.5,-19.7 14 -6.6 -7)),((6 -12 13 -7,2.789583475524896 -18.562103313313614 -5 -4,1 0 17 -13.1,5 -6 9.366752746225416 19,0 -1.666 7 3.367993384980817,11 18 7 -6.394,6 -12 13 -7)))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON ZM (((10 13 5.4 14,15.351 -16 -20 10.6,-0.937 7.476 11.6 -8,1.21 17.6 -12 -3,10 13 5.4 14)),((-19.7 14 -6.6 -7,14 2 5.895860030532308 -2,-12 -9 3.0 11,3 -1 20 0,15 -5.267 16.829 -18.5,-19.7 14 -6.6 -7)),((6 -12 13 -7,2.789583475524896 -18.562103313313614 -5 -4,1 0 17 -13.1,5 -6 9.366752746225416 19,0 -1.666 7 3.367993384980817,11 18 7 -6.394,6 -12 13 -7)))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON ZM (((10 13 5.4 14,15.351 -16 -20 10.6,-0.937 7.476 11.6 -8,1.21 17.6 -12 -3,10 13 5.4 14)),((-19.7 14 -6.6 -7,14 2 5.895860030532308 -2,-12 -9 3.0 11,3 -1 20 0,15 -5.267 16.829 -18.5,-19.7 14 -6.6 -7)),((6 -12 13 -7,2.789583475524896 -18.562103313313614 -5 -4,1 0 17 -13.1,5 -6 9.366752746225416 19,0 -1.666 7 3.367993384980817,11 18 7 -6.394,6 -12 13 -7)))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTIPOLYGON ZM (((10 13 5.4 14,15.351 -16 -20 10.6,-0.937 7.476 11.6 -8,1.21 17.6 -12 -3,10 13 5.4 14)),((-19.7 14 -6.6 -7,14 2 5.895860030532308 -2,-12 -9 3.0 11,3 -1 20 0,15 -5.267 16.829 -18.5,-19.7 14 -6.6 -7)),((6 -12 13 -7,2.789583475524896 -18.562103313313614 -5 -4,1 0 17 -13.1,5 -6 9.366752746225416 19,0 -1.666 7 3.367993384980817,11 18 7 -6.394,6 -12 13 -7)))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON ZM (((10 13 5.4 14,15.351 -16 -20 10.6,-0.937 7.476 11.6 -8,1.21 17.6 -12 -3,10 13 5.4 14)),((-19.7 14 -6.6 -7,14 2 5.895860030532308 -2,-12 -9 3.0 11,3 -1 20 0,15 -5.267 16.829 -18.5,-19.7 14 -6.6 -7)),((6 -12 13 -7,2.789583475524896 -18.562103313313614 -5 -4,1 0 17 -13.1,5 -6 9.366752746225416 19,0 -1.666 7 3.367993384980817,11 18 7 -6.394,6 -12 13 -7)))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON ZM (((10 13 5.4 14,15.351 -16 -20 10.6,-0.937 7.476 11.6 -8,1.21 17.6 -12 -3,10 13 5.4 14)),((-19.7 14 -6.6 -7,14 2 5.895860030532308 -2,-12 -9 3.0 11,3 -1 20 0,15 -5.267 16.829 -18.5,-19.7 14 -6.6 -7)),((6 -12 13 -7,2.789583475524896 -18.562103313313614 -5 -4,1 0 17 -13.1,5 -6 9.366752746225416 19,0 -1.666 7 3.367993384980817,11 18 7 -6.394,6 -12 13 -7)))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTIPOLYGON ZM (((10 13 5.4 14,15.351 -16 -20 10.6,-0.937 7.476 11.6 -8,1.21 17.6 -12 -3,10 13 5.4 14)),((-19.7 14 -6.6 -7,14 2 5.895860030532308 -2,-12 -9 3.0 11,3 -1 20 0,15 -5.267 16.829 -18.5,-19.7 14 -6.6 -7)),((6 -12 13 -7,2.789583475524896 -18.562103313313614 -5 -4,1 0 17 -13.1,5 -6 9.366752746225416 19,0 -1.666 7 3.367993384980817,11 18 7 -6.394,6 -12 13 -7)))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTIPOLYGON ZM (((10 13 5.4 14,15.351 -16 -20 10.6,-0.937 7.476 11.6 -8,1.21 17.6 -12 -3,10 13 5.4 14)),((-19.7 14 -6.6 -7,14 2 5.895860030532308 -2,-12 -9 3.0 11,3 -1 20 0,15 -5.267 16.829 -18.5,-19.7 14 -6.6 -7)),((6 -12 13 -7,2.789583475524896 -18.562103313313614 -5 -4,1 0 17 -13.1,5 -6 9.366752746225416 19,0 -1.666 7 3.367993384980817,11 18 7 -6.394,6 -12 13 -7)))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTIPOLYGON ZM (((10 13 5.4 14,15.351 -16 -20 10.6,-0.937 7.476 11.6 -8,1.21 17.6 -12 -3,10 13 5.4 14)),((-19.7 14 -6.6 -7,14 2 5.895860030532308 -2,-12 -9 3.0 11,3 -1 20 0,15 -5.267 16.829 -18.5,-19.7 14 -6.6 -7)),((6 -12 13 -7,2.789583475524896 -18.562103313313614 -5 -4,1 0 17 -13.1,5 -6 9.366752746225416 19,0 -1.666 7 3.367993384980817,11 18 7 -6.394,6 -12 13 -7)))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTIPOLYGON ZM (((10 13 5.4 14,15.351 -16 -20 10.6,-0.937 7.476 11.6 -8,1.21 17.6 -12 -3,10 13 5.4 14)),((-19.7 14 -6.6 -7,14 2 5.895860030532308 -2,-12 -9 3.0 11,3 -1 20 0,15 -5.267 16.829 -18.5,-19.7 14 -6.6 -7)),((6 -12 13 -7,2.789583475524896 -18.562103313313614 -5 -4,1 0 17 -13.1,5 -6 9.366752746225416 19,0 -1.666 7 3.367993384980817,11 18 7 -6.394,6 -12 13 -7)))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTIPOLYGON ZM (((10 13 5.4 14,15.351 -16 -20 10.6,-0.937 7.476 11.6 -8,1.21 17.6 -12 -3,10 13 5.4 14)),((-19.7 14 -6.6 -7,14 2 5.895860030532308 -2,-12 -9 3.0 11,3 -1 20 0,15 -5.267 16.829 -18.5,-19.7 14 -6.6 -7)),((6 -12 13 -7,2.789583475524896 -18.562103313313614 -5 -4,1 0 17 -13.1,5 -6 9.366752746225416 19,0 -1.666 7 3.367993384980817,11 18 7 -6.394,6 -12 13 -7)))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON ZM (((10 13 5.4 14,15.351 -16 -20 10.6,-0.937 7.476 11.6 -8,1.21 17.6 -12 -3,10 13 5.4 14)),((-19.7 14 -6.6 -7,14 2 5.895860030532308 -2,-12 -9 3.0 11,3 -1 20 0,15 -5.267 16.829 -18.5,-19.7 14 -6.6 -7)),((6 -12 13 -7,2.789583475524896 -18.562103313313614 -5 -4,1 0 17 -13.1,5 -6 9.366752746225416 19,0 -1.666 7 3.367993384980817,11 18 7 -6.394,6 -12 13 -7)))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTIPOLYGON ZM (((10 13 5.4 14,15.351 -16 -20 10.6,-0.937 7.476 11.6 -8,1.21 17.6 -12 -3,10 13 5.4 14)),((-19.7 14 -6.6 -7,14 2 5.895860030532308 -2,-12 -9 3.0 11,3 -1 20 0,15 -5.267 16.829 -18.5,-19.7 14 -6.6 -7)),((6 -12 13 -7,2.789583475524896 -18.562103313313614 -5 -4,1 0 17 -13.1,5 -6 9.366752746225416 19,0 -1.666 7 3.367993384980817,11 18 7 -6.394,6 -12 13 -7)))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON ZM (((10 13 5.4 14,15.351 -16 -20 10.6,-0.937 7.476 11.6 -8,1.21 17.6 -12 -3,10 13 5.4 14)),((-19.7 14 -6.6 -7,14 2 5.895860030532308 -2,-12 -9 3.0 11,3 -1 20 0,15 -5.267 16.829 -18.5,-19.7 14 -6.6 -7)),((6 -12 13 -7,2.789583475524896 -18.562103313313614 -5 -4,1 0 17 -13.1,5 -6 9.366752746225416 19,0 -1.666 7 3.367993384980817,11 18 7 -6.394,6 -12 13 -7)))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON ZM (((10 13 5.4 14,15.351 -16 -20 10.6,-0.937 7.476 11.6 -8,1.21 17.6 -12 -3,10 13 5.4 14)),((-19.7 14 -6.6 -7,14 2 5.895860030532308 -2,-12 -9 3.0 11,3 -1 20 0,15 -5.267 16.829 -18.5,-19.7 14 -6.6 -7)),((6 -12 13 -7,2.789583475524896 -18.562103313313614 -5 -4,1 0 17 -13.1,5 -6 9.366752746225416 19,0 -1.666 7 3.367993384980817,11 18 7 -6.394,6 -12 13 -7)))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON ZM (((10 13 5.4 14,15.351 -16 -20 10.6,-0.937 7.476 11.6 -8,1.21 17.6 -12 -3,10 13 5.4 14)),((-19.7 14 -6.6 -7,14 2 5.895860030532308 -2,-12 -9 3.0 11,3 -1 20 0,15 -5.267 16.829 -18.5,-19.7 14 -6.6 -7)),((6 -12 13 -7,2.789583475524896 -18.562103313313614 -5 -4,1 0 17 -13.1,5 -6 9.366752746225416 19,0 -1.666 7 3.367993384980817,11 18 7 -6.394,6 -12 13 -7)))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON ZM (((10 13 5.4 14,15.351 -16 -20 10.6,-0.937 7.476 11.6 -8,1.21 17.6 -12 -3,10 13 5.4 14)),((-19.7 14 -6.6 -7,14 2 5.895860030532308 -2,-12 -9 3.0 11,3 -1 20 0,15 -5.267 16.829 -18.5,-19.7 14 -6.6 -7)),((6 -12 13 -7,2.789583475524896 -18.562103313313614 -5 -4,1 0 17 -13.1,5 -6 9.366752746225416 19,0 -1.666 7 3.367993384980817,11 18 7 -6.394,6 -12 13 -7)))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTIPOLYGON ZM (((10 13 5.4 14,15.351 -16 -20 10.6,-0.937 7.476 11.6 -8,1.21 17.6 -12 -3,10 13 5.4 14)),((-19.7 14 -6.6 -7,14 2 5.895860030532308 -2,-12 -9 3.0 11,3 -1 20 0,15 -5.267 16.829 -18.5,-19.7 14 -6.6 -7)),((6 -12 13 -7,2.789583475524896 -18.562103313313614 -5 -4,1 0 17 -13.1,5 -6 9.366752746225416 19,0 -1.666 7 3.367993384980817,11 18 7 -6.394,6 -12 13 -7)))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT ZM (17 12 20 7)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT ZM (17 12 20 7)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT ZM (17 12 20 7)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT ZM (17 12 20 7)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT ZM (17 12 20 7)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (17 12 20 7)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (17 12 20 7)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (17 12 20 7)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (17 12 20 7)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT ZM (17 12 20 7)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT ZM (17 12 20 7)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT ZM (17 12 20 7)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT ZM (17 12 20 7)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POINT ZM (17 12 20 7)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POINT ZM (17 12 20 7)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POINT ZM (17 12 20 7)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POINT ZM (17 12 20 7)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (17 12 20 7)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POINT ZM (17 12 20 7)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (17 12 20 7)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (17 12 20 7)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (17 12 20 7)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (17 12 20 7)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT ZM (17 12 20 7)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT (-20 12)'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT (-20 12)'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('POINT (-20 12)'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT (-20 12)'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('POINT (-20 12)'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT (-20 12)'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT (-20 12)'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT (-20 12)'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT (-20 12)'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('POINT (-20 12)'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT (-20 12)'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT (-20 12)'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('POINT (-20 12)'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('POINT (-20 12)'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('POINT (-20 12)'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('POINT (-20 12)'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('POINT (-20 12)'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT (-20 12)'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('POINT (-20 12)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT (-20 12)'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT (-20 12)'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT (-20 12)'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT (-20 12)'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('POINT (-20 12)'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING M ((-20 -14 -19,-17.815220571358196 12.9 -14,-9 7 0,-6.691491521410491 6.8 -11,-14 18 -2,18 -3.677292760695607 -4,14 -11 -7.5))'::geometry,2,0.5,0,-1,3,0,0,0,1,7,-2,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING M ((-20 -14 -19,-17.815220571358196 12.9 -14,-9 7 0,-6.691491521410491 6.8 -11,-14 18 -2,18 -3.677292760695607 -4,14 -11 -7.5))'::geometry,1,2,3,4,5,6,7,8,9,10,11,12) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine('MULTILINESTRING M ((-20 -14 -19,-17.815220571358196 12.9 -14,-9 7 0,-6.691491521410491 6.8 -11,-14 18 -2,18 -3.677292760695607 -4,14 -11 -7.5))'::geometry,0.1,0.2,0.3,0.4,0.5,0.6) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTILINESTRING M ((-20 -14 -19,-17.815220571358196 12.9 -14,-9 7 0,-6.691491521410491 6.8 -11,-14 18 -2,18 -3.677292760695607 -4,14 -11 -7.5))'::geometry,1.5,-2) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('MULTILINESTRING M ((-20 -14 -19,-17.815220571358196 12.9 -14,-9 7 0,-6.691491521410491 6.8 -11,-14 18 -2,18 -3.677292760695607 -4,14 -11 -7.5))'::geometry,1,2,3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING M ((-20 -14 -19,-17.815220571358196 12.9 -14,-9 7 0,-6.691491521410491 6.8 -11,-14 18 -2,18 -3.677292760695607 -4,14 -11 -7.5))'::geometry,2,-3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING M ((-20 -14 -19,-17.815220571358196 12.9 -14,-9 7 0,-6.691491521410491 6.8 -11,-14 18 -2,18 -3.677292760695607 -4,14 -11 -7.5))'::geometry,0.5,0.25,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING M ((-20 -14 -19,-17.815220571358196 12.9 -14,-9 7 0,-6.691491521410491 6.8 -11,-14 18 -2,18 -3.677292760695607 -4,14 -11 -7.5))'::geometry,'POINT ZM (2 3 4 5)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING M ((-20 -14 -19,-17.815220571358196 12.9 -14,-9 7 0,-6.691491521410491 6.8 -11,-14 18 -2,18 -3.677292760695607 -4,14 -11 -7.5))'::geometry,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('MULTILINESTRING M ((-20 -14 -19,-17.815220571358196 12.9 -14,-9 7 0,-6.691491521410491 6.8 -11,-14 18 -2,18 -3.677292760695607 -4,14 -11 -7.5))'::geometry,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING M ((-20 -14 -19,-17.815220571358196 12.9 -14,-9 7 0,-6.691491521410491 6.8 -11,-14 18 -2,18 -3.677292760695607 -4,14 -11 -7.5))'::geometry,0.7) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING M ((-20 -14 -19,-17.815220571358196 12.9 -14,-9 7 0,-6.691491521410491 6.8 -11,-14 18 -2,18 -3.677292760695607 -4,14 -11 -7.5))'::geometry,pi()/2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Rotate('MULTILINESTRING M ((-20 -14 -19,-17.815220571358196 12.9 -14,-9 7 0,-6.691491521410491 6.8 -11,-14 18 -2,18 -3.677292760695607 -4,14 -11 -7.5))'::geometry,1.1,'POINT(2 -1)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateX('MULTILINESTRING M ((-20 -14 -19,-17.815220571358196 12.9 -14,-9 7 0,-6.691491521410491 6.8 -11,-14 18 -2,18 -3.677292760695607 -4,14 -11 -7.5))'::geometry,0.3) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateY('MULTILINESTRING M ((-20 -14 -19,-17.815220571358196 12.9 -14,-9 7 0,-6.691491521410491 6.8 -11,-14 18 -2,18 -3.677292760695607 -4,14 -11 -7.5))'::geometry,0.4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_RotateZ('MULTILINESTRING M ((-20 -14 -19,-17.815220571358196 12.9 -14,-9 7 0,-6.691491521410491 6.8 -11,-14 18 -2,18 -3.677292760695607 -4,14 -11 -7.5))'::geometry,0.5) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_TransScale('MULTILINESTRING M ((-20 -14 -19,-17.815220571358196 12.9 -14,-9 7 0,-6.691491521410491 6.8 -11,-14 18 -2,18 -3.677292760695607 -4,14 -11 -7.5))'::geometry,1,2,3,4) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING M ((-20 -14 -19,-17.815220571358196 12.9 -14,-9 7 0,-6.691491521410491 6.8 -11,-14 18 -2,18 -3.677292760695607 -4,14 -11 -7.5))'::geometry,'xy') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_ShiftLongitude('MULTILINESTRING M ((-20 -14 -19,-17.815220571358196 12.9 -14,-9 7 0,-6.691491521410491 6.8 -11,-14 18 -2,18 -3.677292760695607 -4,14 -11 -7.5))'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING M ((-20 -14 -19,-17.815220571358196 12.9 -14,-9 7 0,-6.691491521410491 6.8 -11,-14 18 -2,18 -3.677292760695607 -4,14 -11 -7.5))'::geometry,'yz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING M ((-20 -14 -19,-17.815220571358196 12.9 -14,-9 7 0,-6.691491521410491 6.8 -11,-14 18 -2,18 -3.677292760695607 -4,14 -11 -7.5))'::geometry,'XM') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING M ((-20 -14 -19,-17.815220571358196 12.9 -14,-9 7 0,-6.691491521410491 6.8 -11,-14 18 -2,18 -3.677292760695607 -4,14 -11 -7.5))'::geometry,'zm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING M ((-20 -14 -19,-17.815220571358196 12.9 -14,-9 7 0,-6.691491521410491 6.8 -11,-14 18 -2,18 -3.677292760695607 -4,14 -11 -7.5))'::geometry,'xx') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('MULTILINESTRING M ((-20 -14 -19,-17.815220571358196 12.9 -14,-9 7 0,-6.691491521410491 6.8 -11,-14 18 -2,18 -3.677292760695607 -4,14 -11 -7.5))'::geometry,'mm') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,1 1)'::geometry,'x') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,1 1)'::geometry,'xyz') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,1 1)'::geometry,'ax') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,1 1)'::geometry,'xq') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_SwapOrdinates('LINESTRING(0 0,1 1)'::geometry,'') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0 0,1 1)'::geometry,'LINESTRING(1 1,2 2)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0 0,1 1)'::geometry,'POINT(1 1)'::geometry,'LINESTRING(1 1,2 2)'::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0 0,1 1)'::geometry,'POINT(2 2)'::geometry,NULL::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0 0,1 1)'::geometry,NULL::geometry) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Affine(NULL::geometry,1,0,0,1,0,0) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING(0 0,1 1)'::geometry,NULL,1) AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Translate('LINESTRING(0 0,1 1)'::geometry,'NaN','Infinity') AS g OFFSET 0) q
SELECT g::text, ST_MemSize(g) FROM (SELECT ST_Scale('LINESTRING(0 0,1 1)'::geometry,1e308,1e308) AS g OFFSET 0) q
SELECT ST_Affine('LINESTRING(0 0,1 1)'::geometry,1,0,0,1,1,1) && 'POINT(1 1)'::geometry, ST_Affine('LINESTRING(0 0,1 1)'::geometry,1,0,0,1,10,10) && 'POINT(10 10)'::geometry
