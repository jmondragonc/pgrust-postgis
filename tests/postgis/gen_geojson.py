#!/usr/bin/env python3
"""Regenera tests/postgis/cases/geojson_*.sql.

ST_AsGeoJSON (opciones, precisión, SRID), ST_GeomFromGeoJSON (texto, json, jsonb),
casts a json/jsonb y casos de error del analizador. Una consulta por línea.
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import gen_accessors as ga  # noqa: E402  (reutiliza GEOMS y ayudantes)

OUT = ga.OUT
q = ga.q
g = ga.g
write = ga.write

GEOMS = ga.GEOMS
SRIDS = [None, 4326, 3857, 32718]

# ----------------------------------------------------------------------------
# Salida
# ----------------------------------------------------------------------------
out = []
for w in GEOMS:
    for s in SRIDS:
        out.append("SELECT ST_AsGeoJSON(%s)" % g(w, s))
out.append("SELECT ST_AsGeoJSON(%s)" % g("POINT(1 2)", 999999))
out.append("SELECT ST_AsGeoJSON(%s, 9, 2)" % g("POINT(1 2)", 999999))
out.append("SELECT ST_AsGeoJSON(%s, 9, 8)" % g("POINT(1 2)", 999999))
out.append("SELECT ST_AsGeoJSON(%s, 9, 0)" % g("POINT(1 2)", 999999))
write("geojson_out_default.sql", out)

out = []
sub = GEOMS[::2]
for w in sub:
    for s in (None, 4326, 3857):
        for opt in range(0, 16):
            out.append("SELECT ST_AsGeoJSON(%s, 9, %d)" % (g(w, s), opt))
write("geojson_out_options.sql", out)

out = []
sub = GEOMS[::3]
for w in sub:
    for p in (0, 1, 3, 6, 9, 15, 17, 20, -1, -5, 100):
        out.append("SELECT ST_AsGeoJSON(%s, %d)" % (g(w), p))
        out.append("SELECT ST_AsGeoJSON(%s, %d, 1)" % (g(w), p))
write("geojson_out_precision.sql", out)

NUMS = [
    "0", "-0", "0.1", "0.5", "1", "-1", "1.5", "123456789.123456789", "0.000001", "0.0000001", "1e-7",
    "1e-10", "1e15", "1e16", "-1e15", "123456789012345.6", "1234567890123456.7", "1e300", "-1e300",
    "0.30000000000000004", "2.5e-5", "100", "1000000", "99999999999999.99", "0.1234567890123456789",
    "5e-324", "1.7976931348623157e308", "3.141592653589793", "-77.0428", "-12.0464", "0.999999999",
    "0.9999999999", "9.9999999995", "0.00001", "12345.6789e-3",
]
out = []
for n in NUMS:
    for p in (0, 3, 9, 15):
        out.append("SELECT ST_AsGeoJSON(ST_MakePoint(%s, %s), %d)" % (n, n, p))
        out.append("SELECT ST_AsGeoJSON(ST_MakePoint(%s, 1, %s), %d, 1)" % (n, n, p))
write("geojson_out_numbers.sql", out)

out = []
for w in ("POINT(1 2)", "LINESTRING(0 0,1 1)", "POLYGON((0 0,1 0,1 1,0 0))", "MULTIPOINT(1 2,3 4)"):
    out.append("SELECT ST_AsGeoJSON('%s')" % w)
    out.append("SELECT ST_AsGeoJSON('SRID=4326;%s')" % w)
    out.append("SELECT ST_AsGeoJSON('SRID=3857;%s')" % w)
    out.append("SELECT ST_AsGeoJSON(%s)::json" % g(w))
    out.append("SELECT ST_AsGeoJSON(%s)::jsonb" % g(w))
    out.append("SELECT %s::json" % g(w))
    out.append("SELECT %s::jsonb" % g(w))
    out.append("SELECT %s::json" % g(w, 4326))
    out.append("SELECT %s::jsonb" % g(w, 3857))
    out.append("SELECT %s::json" % g(w, 999999))
out.append("SELECT ST_AsGeoJSON(NULL::geometry)")
out.append("SELECT ST_AsGeoJSON(%s, NULL)" % g("POINT(1 2)"))
out.append("SELECT ST_AsGeoJSON(%s, 3, NULL)" % g("POINT(1 2)"))
out.append("SELECT ST_AsGeoJSON(%s, maxdecimaldigits => 2, options => 1)" % g("POINT(1.2345 2)"))
out.append("SELECT ST_AsGeoJSON(%s, options => 5)" % g("SRID=4326;POINT(1.2345 2)"))
out.append("SELECT ST_AsGeoJSON(%s, options => 4)" % g("SRID=4326;POINT(1.2345 2)"))
out.append("SELECT ST_AsGeoJSON(%s, options => 4)" % g("SRID=3857;POINT(1.2345 2)"))
write("geojson_out_misc.sql", out)

# ----------------------------------------------------------------------------
# Entrada
# ----------------------------------------------------------------------------
GJ = [
    '{"type":"Point","coordinates":[1,2]}',
    '{"type":"Point","coordinates":[1,2,3]}',
    '{"type":"Point","coordinates":[1,2,3,4]}',
    '{"type":"Point","coordinates":[]}',
    '{"type":"Point","coordinates":[1]}',
    '{"type":"Point","coordinates":1}',
    '{"type":"Point","coordinates":[[1,2]]}',
    '{"type":"Point","coordinates":null}',
    '{"type":"Point"}',
    '{"type":"point","coordinates":[1,2]}',
    '{"TYPE":"POINT","COORDINATES":[1,2]}',
    '{"Type":"Point","Coordinates":[1.5,-2.25]}',
    '{"type":"Point","coordinates":[1e2,2.5E-1]}',
    '{"type":"Point","coordinates":[1E+2,2e+1]}',
    '{"type":"Point","coordinates":[-0,0]}',
    '{"type":"Point","coordinates":[-0.0,0.0]}',
    '{"type":"Point","coordinates":[0.1,0.7]}',
    '{"type":"Point","coordinates":[123456789.123456789,0.000000001]}',
    '{"type":"Point","coordinates":[9223372036854775807,9223372036854775808]}',
    '{"type":"Point","coordinates":[-9223372036854775808,-9223372036854775809]}',
    '{"type":"Point","coordinates":[1e400,-1e400]}',
    '{"type":"Point","coordinates":["1","2"]}',
    '{"type":"Point","coordinates":["1.5abc","  2.5"]}',
    '{"type":"Point","coordinates":["abc","0x10"]}',
    '{"type":"Point","coordinates":["inf","-infinity"]}',
    '{"type":"Point","coordinates":["nan","1e2"]}',
    '{"type":"Point","coordinates":[true,false]}',
    '{"type":"Point","coordinates":[null,null]}',
    '{"type":"Point","coordinates":[{},[]]}',
    '{"type":"Point","coordinates":[1,2,"3"]}',
    '{"type":"Point","coordinates":[1,2,null]}',
    '{"type":"Point","coordinates":[01,02]}',
    '{"type":"Point","coordinates":[1.,2.]}',
    '{"type":"Point","coordinates":[1e,2]}',
    '{"type":"Point","coordinates":[1.5.5,2]}',
    '{"type":"Point","coordinates":[1-2,2]}',
    '{"type":"Point","coordinates":[-,2]}',
    '{"type":"Point","coordinates":[+1,2]}',
    '{"type":"Point","coordinates":[.5,2]}',
    '{"type":"Point","coordinates":[0x10,2]}',
    '{"type":"Point","coordinates":[NaN,Infinity]}',
    '{"type":"Point","coordinates":[-Infinity,nan]}',
    '{"type":"Point","coordinates":[1,2,]}',
    '{"type":"Point","coordinates":[1,2],}',
    '{"type":"Point","coordinates":[1 2]}',
    '{"type":"Point","coordinates":[1,,2]}',
    '{"type":"Point","coordinates":[,1,2]}',
    "{'type':'Point','coordinates':[1,2]}",
    '{"type":"Point",/* c */"coordinates":[1,2]}',
    '/* c */{"type":"Point","coordinates":[1,2]}',
    '{"type":"Point","coordinates":[1,2]} // fin',
    '{"type":"Point","coordinates":[1,2]} basura',
    '{"type":"Point","coordinates":[1,2]}}',
    '{"type":"Point","coordinates":[1,2]} {"x"',
    '  \n\t {"type":"Point","coordinates":[1,2]}  ',
    '{"type":"Point","type":"LineString","coordinates":[1,2]}',
    '{"type":"Point","coordinates":[1,2],"coordinates":[3,4]}',
    '{"type":"Point","coordinates":[1,2],"crs":null}',
    '{"type":"Point","coordinates":[1,2],"crs":{"type":"name","properties":{"name":"EPSG:3857"}}}',
    '{"type":"Point","coordinates":[1,2],"crs":{"type":"name","properties":{"name":"epsg:32718"}}}',
    '{"type":"Point","coordinates":[1,2],"crs":{"type":"name","properties":{"name":"urn:ogc:def:crs:EPSG::3857"}}}',
    '{"type":"Point","coordinates":[1,2],"crs":{"type":"name","properties":{"name":"urn:ogc:def:crs:EPSG:6.6:4326"}}}',
    '{"type":"Point","coordinates":[1,2],"crs":{"type":"name","properties":{"name":"urn:ogc:def:crs:OGC:1.3:CRS84"}}}',
    '{"type":"Point","coordinates":[1,2],"crs":{"type":"name","properties":{"name":"EPSG:999999"}}}',
    '{"type":"Point","coordinates":[1,2],"crs":{"type":"name","properties":{"name":"FOO:1"}}}',
    '{"type":"Point","coordinates":[1,2],"crs":{"type":"name","properties":{"name":"nada"}}}',
    '{"type":"Point","coordinates":[1,2],"crs":{"type":"name","properties":{"name":""}}}',
    '{"type":"Point","coordinates":[1,2],"crs":{"type":"name","properties":{"name":4326}}}',
    '{"type":"Point","coordinates":[1,2],"crs":{"type":"name","properties":{"name":null}}}',
    '{"type":"Point","coordinates":[1,2],"crs":{"type":"name","properties":{"name":["EPSG:3857"]}}}',
    '{"type":"Point","coordinates":[1,2],"crs":{"type":"name","properties":{"name":"EPSG:99999999999"}}}',
    '{"type":"Point","coordinates":[1,2],"crs":{"type":"name","properties":{}}}',
    '{"type":"Point","coordinates":[1,2],"crs":{"type":"name"}}',
    '{"type":"Point","coordinates":[1,2],"crs":{"properties":{"name":"EPSG:3857"}}}',
    '{"type":"Point","coordinates":[1,2],"crs":{}}',
    '{"type":"Point","coordinates":[1,2],"crs":5}',
    '{"type":"Point","coordinates":[1,2],"crs":"EPSG:3857"}',
    '{"type":"Point","coordinates":[1,2],"crs":[]}',
    '{"crs":{"type":"name","properties":{"name":"EPSG:3857"}},"type":"Point","coordinates":[1,2]}',
    '{"type":"Point","coordinates":[1,2],"crs":{"type":"name","properties":{"name":"it'"'"'s EPSG:3857"}}}',
    '{"type":"Point","coordinates":[1,2],"crs":{"type":"name","properties":{"name":"a\\\\b EPSG:3857"}}}',
    '{"type":"LineString","coordinates":[[0,0],[1,1]]}',
    '{"type":"LineString","coordinates":[[0,0,1],[1,1,2]]}',
    '{"type":"LineString","coordinates":[[0,0],[1,1,2]]}',
    '{"type":"LineString","coordinates":[[0,0,5],[1,1]]}',
    '{"type":"LineString","coordinates":[[0,0]]}',
    '{"type":"LineString","coordinates":[]}',
    '{"type":"LineString","coordinates":[[]]}',
    '{"type":"LineString","coordinates":[[],[0,0],[]]}',
    '{"type":"LineString","coordinates":[0,0]}',
    '{"type":"LineString","coordinates":[[0,0],5]}',
    '{"type":"LineString","coordinates":[[0],[1]]}',
    '{"type":"LineString","coordinates":{"a":1}}',
    '{"type":"LineString","coordinates":"x"}',
    '{"type":"Polygon","coordinates":[[[0,0],[1,0],[1,1],[0,0]]]}',
    '{"type":"Polygon","coordinates":[[[0,0],[10,0],[10,10],[0,10],[0,0]],[[2,2],[2,8],[8,8],[8,2],[2,2]]]}',
    '{"type":"Polygon","coordinates":[[[0,0,1],[1,0,1],[1,1,1],[0,0,1]]]}',
    '{"type":"Polygon","coordinates":[[[0,0],[1,0],[1,1],[0,0,3]]]}',
    '{"type":"Polygon","coordinates":[]}',
    '{"type":"Polygon","coordinates":[[]]}',
    '{"type":"Polygon","coordinates":[[],[[0,0],[1,0],[1,1],[0,0]]]}',
    '{"type":"Polygon","coordinates":[[[0,0],[1,0],[1,1],[0,0]],[]]}',
    '{"type":"Polygon","coordinates":[[[0,0],[1,0],[1,1],[0,0]],[],[[0,0],[1,0],[1,1],[0,0]]]}',
    '{"type":"Polygon","coordinates":[[[0,0],[1,0],[1,1]]]}',
    '{"type":"Polygon","coordinates":[[[0,0]]]}',
    '{"type":"Polygon","coordinates":[[0,0]]}',
    '{"type":"Polygon","coordinates":[5]}',
    '{"type":"Polygon","coordinates":[[[0,0],[1,0],[1,1],[0,0]],5]}',
    '{"type":"Polygon","coordinates":5}',
    '{"type":"MultiPoint","coordinates":[[1,2],[3,4]]}',
    '{"type":"MultiPoint","coordinates":[[1,2,3],[3,4]]}',
    '{"type":"MultiPoint","coordinates":[[1,2],[]]}',
    '{"type":"MultiPoint","coordinates":[[]]}',
    '{"type":"MultiPoint","coordinates":[]}',
    '{"type":"MultiPoint","coordinates":[1,2]}',
    '{"type":"MultiPoint","coordinates":[[1],[2]]}',
    '{"type":"MultiLineString","coordinates":[[[0,0],[1,1]],[[2,2],[3,3]]]}',
    '{"type":"MultiLineString","coordinates":[[[0,0,1],[1,1,1]],[[2,2],[3,3]]]}',
    '{"type":"MultiLineString","coordinates":[[]]}',
    '{"type":"MultiLineString","coordinates":[]}',
    '{"type":"MultiLineString","coordinates":[[[0,0],[1,1]],5]}',
    '{"type":"MultiLineString","coordinates":[[[0,0],5]]}',
    '{"type":"MultiLineString","coordinates":[[0,0]]}',
    '{"type":"MultiPolygon","coordinates":[[[[0,0],[1,0],[1,1],[0,0]]],[[[5,5],[6,5],[6,6],[5,5]]]]}',
    '{"type":"MultiPolygon","coordinates":[[[[0,0],[1,0],[1,1],[0,0]],[[0.1,0.1],[0.2,0.1],[0.2,0.2],[0.1,0.1]]]]}',
    '{"type":"MultiPolygon","coordinates":[[[[0,0,2],[1,0,2],[1,1,2],[0,0,2]]]]}',
    '{"type":"MultiPolygon","coordinates":[]}',
    '{"type":"MultiPolygon","coordinates":[[]]}',
    '{"type":"MultiPolygon","coordinates":[[[]]]}',
    '{"type":"MultiPolygon","coordinates":[5]}',
    '{"type":"MultiPolygon","coordinates":[5,[[[0,0],[1,0],[1,1],[0,0]]]]}',
    '{"type":"MultiPolygon","coordinates":[[[[0,0],[1,0],[1,1],[0,0]]],"x"]}',
    '{"type":"MultiPolygon","coordinates":[[5]]}',
    '{"type":"GeometryCollection","geometries":[{"type":"Point","coordinates":[1,2]},{"type":"LineString","coordinates":[[0,0],[1,1]]}]}',
    '{"type":"GeometryCollection","geometries":[{"type":"Point","coordinates":[1,2,3]},{"type":"LineString","coordinates":[[0,0],[1,1]]}]}',
    '{"type":"GeometryCollection","geometries":[]}',
    '{"type":"GeometryCollection","geometries":5}',
    '{"type":"GeometryCollection","geometries":{"a":1}}',
    '{"type":"GeometryCollection","geometries":null}',
    '{"type":"GeometryCollection"}',
    '{"type":"GeometryCollection","geometries":[{"type":"GeometryCollection","geometries":[{"type":"Point","coordinates":[1,2]}]}]}',
    '{"type":"GeometryCollection","geometries":[{"type":"Point","coordinates":[]}]}',
    '{"type":"GeometryCollection","geometries":[{"type":"Foo"}]}',
    '{"type":"GeometryCollection","geometries":[5]}',
    '{"type":"GeometryCollection","geometries":[null]}',
    '{"type":"GeometryCollection","geometries":[{}]}',
    '{"type":"GeometryCollection","geometries":[{"type":"MultiLineString","coordinates":[5]}]}',
    '{"type":"GeometryCollection","geometries":[{"type":"Point","coordinates":[1,2]}],"crs":{"type":"name","properties":{"name":"EPSG:3857"}}}',
    '{"type":"Foo"}',
    '{"type":"Feature","geometry":{"type":"Point","coordinates":[1,2]}}',
    '{"type":"FeatureCollection","features":[]}',
    '{"type":"Topology"}',
    '{"type":5}',
    '{"type":true}',
    '{"type":null}',
    '{"type":["Point"],"coordinates":[1,2]}',
    '{"type":{"a":1},"coordinates":[1,2]}',
    '{"type":""}',
    '{"type":" Point","coordinates":[1,2]}',
    '{"type":"Point\\u0000","coordinates":[1,2]}',
    '{"type":"P\\u006fint","coordinates":[1,2]}',
    '{"type":"Poi\\nnt","coordinates":[1,2]}',
    '{"type":"Poi\\qnt","coordinates":[1,2]}',
    '{"type":"Poi\\u00zznt","coordinates":[1,2]}',
    '{"type":"Point","coordinates":[1,2],"x":"\\ud83d\\ude00"}',
    '{"type":"Point","coordinates":[1,2],"x":"\\ud83d"}',
    '{"type":"Point","coordinates":[1,2],"x":"\\ude00"}',
    '{"coordinates":[1,2]}',
    '{}',
    '[]',
    '[1,2]',
    '"Point"',
    '12',
    '-12',
    '1.5',
    'null',
    'true',
    'false',
    'NaN',
    'nan',
    'Infinity',
    '-Infinity',
    'NULL',
    'TRUE',
    '',
    ' ',
    '\n',
    '{',
    '}',
    '[',
    ']',
    '{"',
    '{"a',
    '{"a"',
    '{"a":',
    '{"a":1',
    '{"a":1,',
    '{"a":1,}',
    '{,}',
    '{"a" 1}',
    '{"a":1 "b":2}',
    '{a:1}',
    '{1:1}',
    '{"a":}',
    '{"a":1}}',
    '[1,2',
    '[1 2]',
    '[1,]',
    '[,]',
    '[,1]',
    '[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[1]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]',
    'nul',
    'nulx',
    'tru',
    'trux',
    'fals',
    'falsx',
    'Na',
    'NaX',
    'Infinit',
    'Infinitx',
    '-Infinit',
    '-',
    '-x',
    '--1',
    '1e',
    '1e+',
    '/',
    '/x',
    '/*',
    '/* x',
    '//',
    '/**/',
    '/**/ 1',
    "'abc'",
    "'abc",
    '"abc',
    '"a\\',
    '"a\\u12',
    '"a\\u12"',
    '@',
    '#',
    '\\',
    '{"type":"Point","coordinates":[1,2]',
    '{"type":"Point","coordinates":[1,2',
    '{"type":"Point","coordinates":[1,',
    '{"type":"Point","coordinates":[1',
    '{"type":"Point","coordinates":[',
    '{"type":"Point","coordinates":',
    '{"type":"Point",',
    '{"type":"Point"',
    '{"type":"Point',
    '{"type":"Po',
    '{"type":"Point","coordinates":[1,2]}x',
    '{"type":"Point","coordinates":[1,2]};',
    '{"type":"Point","coordinates":[1;2]}',
    '{"type":"Point";"coordinates":[1,2]}',
    '{"type":"Point"::"coordinates":[1,2]}',
    '{"type"="Point"}',
    '{"type":"Point","coordinates":[1,2],"a":nul}',
    '{"type":"Point","coordinates":[1,2],"a":tru}',
    '{"type":"Point","coordinates":[1,2],"a":nulx}',
    '{"type":"Point","coordinates":[1,2],"a":[}',
    '{"type":"Point","coordinates":[1,2],"a":{]}',
    '{"type":"Point","coordinates":[1,2],"a":@}',
]

out_hex, out_ewkt = [], []
for j in GJ:
    lit = q(j)
    out_hex.append("SELECT ST_AsHEXEWKB(ST_GeomFromGeoJSON(%s))" % lit)
    out_ewkt.append("SELECT ST_AsEWKT(ST_GeomFromGeoJSON(%s))" % lit)
write("geojson_in_text.sql", out_hex + out_ewkt)

# variantes json / jsonb (el valor debe ser JSON estricto para castear)
STRICT = [
    '{"type":"Point","coordinates":[1,2]}',
    '{"type":"Point","coordinates":[1,2,3]}',
    '{"type":"LineString","coordinates":[[0,0],[1,1]]}',
    '{"type":"Polygon","coordinates":[[[0,0],[1,0],[1,1],[0,0]]]}',
    '{"type":"MultiPoint","coordinates":[[1,2],[3,4]]}',
    '{"type":"GeometryCollection","geometries":[{"type":"Point","coordinates":[1,2]}]}',
    '{"type":"Point","coordinates":[1,2],"crs":{"type":"name","properties":{"name":"EPSG:3857"}}}',
    '{"type":"Point","coordinates":[1.50,2e0]}',
    '{"type":"Point","coordinates":[1,2],"type":"LineString"}',
    '{"TYPE":"Point","coordinates":[1,2]}',
    '{"type":"Foo"}',
    '{}',
    '[]',
    'null',
    '1',
    '"x"',
    '{"coordinates":[1,2],"type":"Point"}',
    '{"type":"Point","coordinates":[1e-7,12345678901234567890]}',
]
out = []
for j in STRICT:
    for t in ("json", "jsonb", "text"):
        out.append("SELECT ST_AsEWKT(ST_GeomFromGeoJSON(%s::%s))" % (q(j), t))
        out.append("SELECT ST_AsHEXEWKB(ST_GeomFromGeoJSON(%s::%s))" % (q(j), t))
out.append("SELECT ST_GeomFromGeoJSON(NULL::text)")
out.append("SELECT ST_GeomFromGeoJSON(NULL::json)")
out.append("SELECT ST_GeomFromGeoJSON(NULL::jsonb)")
out.append("SELECT postgis_libjson_version()")
write("geojson_in_types.sql", out)

# Ida y vuelta
out = []
for w in GEOMS:
    for s in (None, 4326, 3857):
        for opt in (0, 2, 4, 8):
            e = "ST_AsGeoJSON(%s, 15, %d)" % (g(w, s), opt)
            out.append("SELECT ST_AsEWKT(ST_GeomFromGeoJSON(%s))" % e)
            out.append("SELECT ST_AsHEXEWKB(ST_GeomFromGeoJSON(%s))" % e)
write("geojson_roundtrip.sql", out)

# ----------------------------------------------------------------------------
# ST_NumPatches, ST_PatchN, ST_LineFromMultiPoint
# ----------------------------------------------------------------------------
out = []
for w in GEOMS:
    for s in (None, 4326):
        e = g(w, s)
        out.append("SELECT ST_NumPatches(%s)" % e)
        out.append("SELECT ST_LineFromMultiPoint(%s)" % e)
        out.append("SELECT ST_AsHEXEWKB(ST_LineFromMultiPoint(%s))" % e)
        for i in (-1, 0, 1, 2, 3, 4, 5):
            out.append("SELECT ST_AsHEXEWKB(ST_PatchN(%s, %d))" % (e, i))
write("accessors_patches.sql", out)

# ----------------------------------------------------------------------------
# Sobrecargas con text (compatibilidad): los literales sin tipo se resuelven a ellas
# ----------------------------------------------------------------------------
out = []
for w in ("POINT(1 2)", "SRID=4326;POINT(1 2)", "SRID=3857;LINESTRING(0 0,3 4)",
          "POLYGON((0 0,10 0,10 10,0 10,0 0))", "MULTIPOINT(1 2,3 4)"):
    lw = q(w)
    for f in ("ST_AsText", "ST_AsEWKT", "ST_AsGeoJSON", "ST_Area", "ST_Length", "ST_Centroid"):
        out.append("SELECT %s(%s)" % (f, lw))
    out.append("SELECT ST_Distance(%s, 'POINT(5 5)')" % lw)
    out.append("SELECT ST_Intersects(%s, 'POINT(1 2)')" % lw)
    out.append("SELECT ST_Covers(%s, 'POINT(1 2)')" % lw)
    out.append("SELECT ST_CoveredBy('POINT(1 2)', %s)" % lw)
    out.append("SELECT ST_DWithin(%s, 'POINT(5 5)', 100)" % lw)
    out.append("SELECT ST_AsText(ST_Buffer(%s, 1, 2))" % lw)
    out.append("SELECT ST_AsText(ST_Intersection(%s, 'POINT(1 2)'))" % lw)
    out.append("SELECT ST_AsText(ST_ClosestPoint(%s, 'POINT(5 5)'))" % lw)
    out.append("SELECT ST_AsText(ST_ShortestLine(%s, 'POINT(5 5)'))" % lw)
write("text_overloads.sql", out)
