#!/usr/bin/env python3
"""Regenera tests/postgis/cases/transform_*.sql (ST_Transform y relacionadas).

Una consulta por línea (formato de diff.py). Las salidas geométricas se comparan
en HEXEWKB (bit a bit, sin tolerancia). Cubre: pares de SRID (4326, 3857, 32718
UTM 18S de Lima, 24892 PSAD56 Perú, 4269, 2154, 27700 ...), SRID "mágicos"
(999000+), todas las clases de geometría con Z/M/ZM y vacías, curvas, errores
(SRID inexistente, desconocido, cadenas PROJ inválidas, fuera de dominio),
variantes con texto y con tubería (pipeline).
"""
import itertools
import os

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "cases")


def q(s):
    return "'" + s.replace("'", "''") + "'"


def g(w, srid=None):
    return "ST_GeomFromEWKT(%s)" % q(("SRID=%d;" % srid if srid is not None else "") + w)


def hexo(expr):
    return "SELECT ST_AsHEXEWKB(%s)" % expr


def write(name, lines):
    seen, uniq = set(), []
    for ln in lines:
        if ln not in seen:
            seen.add(ln)
            uniq.append(ln)
    with open(os.path.join(OUT, name), "w") as fh:
        fh.write("-- generado por gen_transform.py\n")
        fh.write("\n".join(uniq) + "\n")
    print("%-26s %5d" % (name, len(uniq)))


# Geometrías en lon/lat (4326), Lima y otras partes del mundo.
GEO4326 = [
    "POINT(-77.03 -12.04)",
    "POINT(0 0)",
    "POINT(-77.0428 -12.0464)",
    "POINT(2.35 48.85)",
    "POINT(-0.12 51.5)",
    "POINT(179.9 -45)",
    "POINT(-179.9 80)",
    "POINT Z (-77.03 -12.04 154.5)",
    "POINT M (-77.03 -12.04 7)",
    "POINT ZM (-77.03 -12.04 154.5 7)",
    "POINT EMPTY",
    "LINESTRING(-77.1 -12.1,-77.0 -12.0,-76.9 -12.05)",
    "LINESTRING Z (-77.1 -12.1 10,-77.0 -12.0 20,-76.9 -12.05 30)",
    "LINESTRING M (-77.1 -12.1 1,-77.0 -12.0 2)",
    "LINESTRING ZM (-77.1 -12.1 10 1,-77.0 -12.0 20 2,-76.9 -12.05 30 3)",
    "LINESTRING EMPTY",
    "POLYGON((-77.06 -12.08,-77.0 -12.08,-77.0 -12.02,-77.06 -12.02,-77.06 -12.08))",
    "POLYGON((-77.06 -12.08,-77.0 -12.08,-77.0 -12.02,-77.06 -12.02,-77.06 -12.08),(-77.05 -12.07,-77.05 -12.05,-77.03 -12.05,-77.03 -12.07,-77.05 -12.07))",
    "POLYGON Z ((-77.06 -12.08 1,-77.0 -12.08 2,-77.0 -12.02 3,-77.06 -12.02 4,-77.06 -12.08 1))",
    "POLYGON EMPTY",
    "MULTIPOINT((-77.03 -12.04),(-77.1 -12.1),(-76.9 -12.0))",
    "MULTIPOINT Z ((-77.03 -12.04 1),(-77.1 -12.1 2))",
    "MULTIPOINT EMPTY",
    "MULTILINESTRING((-77.1 -12.1,-77.0 -12.0),(-77.0 -12.1,-77.1 -12.0))",
    "MULTIPOLYGON(((-77.06 -12.08,-77.0 -12.08,-77.0 -12.02,-77.06 -12.02,-77.06 -12.08)),((-76.9 -12.0,-76.8 -12.0,-76.8 -11.9,-76.9 -11.9,-76.9 -12.0)))",
    "GEOMETRYCOLLECTION(POINT(-77.03 -12.04),LINESTRING(-77.1 -12.1,-77.0 -12.0),POLYGON((-77.06 -12.08,-77.0 -12.08,-77.0 -12.02,-77.06 -12.02,-77.06 -12.08)))",
    "GEOMETRYCOLLECTION(POINT EMPTY,POINT(-77.03 -12.04))",
    "GEOMETRYCOLLECTION EMPTY",
    "CIRCULARSTRING(-77.1 -12.1,-77.0 -12.0,-76.9 -12.1)",
    "COMPOUNDCURVE((-77.1 -12.1,-77.0 -12.0),CIRCULARSTRING(-77.0 -12.0,-76.9 -12.05,-76.8 -12.0))",
    "CURVEPOLYGON(CIRCULARSTRING(-77.1 -12.1,-77.0 -12.0,-76.9 -12.1,-77.0 -12.2,-77.1 -12.1))",
    "MULTICURVE((-77.1 -12.1,-77.0 -12.0),CIRCULARSTRING(-77.0 -12.0,-76.9 -12.05,-76.8 -12.0))",
    "MULTISURFACE(((-77.06 -12.08,-77.0 -12.08,-77.0 -12.02,-77.06 -12.02,-77.06 -12.08)))",
    "TRIANGLE((-77.1 -12.1,-77.0 -12.1,-77.05 -12.0,-77.1 -12.1))",
    "TIN Z (((-77.1 -12.1 0,-77.0 -12.1 0,-77.05 -12.0 0,-77.1 -12.1 0)))",
    "POLYHEDRALSURFACE Z (((-77.1 -12.1 0,-77.0 -12.1 0,-77.0 -12.0 0,-77.1 -12.0 0,-77.1 -12.1 0)),((-77.1 -12.1 0,-77.1 -12.0 0,-77.1 -12.0 1,-77.1 -12.1 1,-77.1 -12.1 0)))",
]
# Un subconjunto representativo para pares de SRID distintos.
SUB = [
    "POINT(-77.03 -12.04)",
    "POINT Z (-77.03 -12.04 154.5)",
    "LINESTRING(-77.1 -12.1,-77.0 -12.0,-76.9 -12.05)",
    "POLYGON((-77.06 -12.08,-77.0 -12.08,-77.0 -12.02,-77.06 -12.02,-77.06 -12.08))",
    "MULTIPOINT((-77.03 -12.04),(-77.1 -12.1))",
    "GEOMETRYCOLLECTION(POINT(-77.03 -12.04),LINESTRING(-77.1 -12.1,-77.0 -12.0))",
    "POINT EMPTY",
]

# ---------------------------------------------------------------------------
# ST_Transform(geometry, integer)
# ---------------------------------------------------------------------------
t_int = []
# 4326 -> varios (todas las clases)
for w in GEO4326:
    for to in [3857, 32718, 24892, 4269, 4248, 4326, 4181, 999000, 999018]:
        t_int.append(hexo("ST_Transform(%s,%d)" % (g(w, 4326), to)))
# ida y vuelta y entre proyectadas
PAIRS = [
    (4326, 3857), (3857, 4326), (4326, 32718), (32718, 4326), (4326, 24892), (24892, 4326),
    (32718, 24892), (24892, 32718), (32718, 3857), (3857, 32718), (4269, 4326), (4326, 4269),
    (4269, 3857), (4326, 32617), (4326, 32633), (4326, 32760), (4326, 2154), (2154, 4326),
    (4326, 27700), (27700, 4326), (4326, 3395), (3395, 4326), (4326, 4978), (4978, 4326),
    (4326, 4979), (4326, 4258), (4258, 4326), (4326, 5389), (4326, 5373), (4326, 4674),
    (4326, 3035), (3035, 4326), (4326, 3978), (4326, 5070), (5070, 4326), (4326, 3112),
    (4326, 2193), (4326, 6933), (6933, 4326), (4326, 3031), (3031, 4326), (4326, 3413),
    (4326, 9001), (4326, 4120), (4326, 4000), (4326, 28992), (28992, 4326), (4326, 31467),
]
for a, b in PAIRS:
    for w in SUB:
        t_int.append(hexo("ST_Transform(%s,%d)" % (g(w, a), b)))
        t_int.append("SELECT ST_AsEWKT(ST_Transform(%s,%d),15)" % (g(w, a), b))
# Coordenadas de otras zonas (mundo) para varios destinos
WORLD = ["POINT(2.35 48.85)", "POINT(-0.12 51.5)", "POINT(139.69 35.69)", "POINT(-74.0 40.7)",
         "POINT(151.2 -33.9)", "POINT(-58.4 -34.6)", "POINT(31.2 30.0)", "POINT(0 0)", "POINT(-180 -85)", "POINT(180 85)",
         "LINESTRING(-10 -10,10 10)"]
for w in WORLD:
    for to in [3857, 32718, 32633, 3035, 2154, 27700, 4269, 3395, 6933, 999001, 999101, 999163, 999061, 999062, 999161, 999162]:
        t_int.append(hexo("ST_Transform(%s,%d)" % (g(w, 4326), to)))
# SRID "mágicos" (proj generado por PostGIS)
for s in [999000, 999001, 999060, 999061, 999062, 999101, 999160, 999161, 999162, 999163, 999200, 999283]:
    for w in ["POINT(-77.03 -12.04)", "POINT(10 50)", "POLYGON((-77.06 -12.08,-77.0 -12.08,-77.0 -12.02,-77.06 -12.02,-77.06 -12.08))"]:
        t_int.append(hexo("ST_Transform(%s,%d)" % (g(w, 4326), s)))
        t_int.append(hexo("ST_Transform(ST_Transform(%s,%d),4326)" % (g(w, 4326), s)))
# errores de SRID
for to in [0, -1, 99999, 999284, 999999, 1000000, 4327, 31467]:
    t_int.append(hexo("ST_Transform(%s,%d)" % (g("POINT(-77.03 -12.04)", 4326), to)))
t_int.append(hexo("ST_Transform(%s,4326)" % g("POINT(-77.03 -12.04)")))
t_int.append(hexo("ST_Transform(%s,3857)" % g("POINT(-77.03 -12.04)")))
t_int.append(hexo("ST_Transform(%s,3857)" % g("POINT EMPTY")))
t_int.append(hexo("ST_Transform(%s,3857)" % g("POINT EMPTY", 99999)))
t_int.append(hexo("ST_Transform(%s,99999)" % g("POINT EMPTY", 4326)))
t_int.append(hexo("ST_Transform(%s,4326)" % g("POINT(-77.03 -12.04)", 4326)))
t_int.append(hexo("ST_Transform(%s,32718)" % g("POINT(-77.03 -12.04)", 99999)))
# fuera de dominio
for w in ["POINT(0 91)", "POINT(0 90)", "POINT(0 -90)", "POINT(181 0)", "POINT(1000 1000)", "POINT(0 89.9999)",
          "LINESTRING(0 0,0 90)", "LINESTRING(0 0,10 91)", "POINT(NaN 0)", "POINT(0 Infinity)",
          "POLYGON((0 0,10 0,10 95,0 0))"]:
    for to in [3857, 32718, 2154, 3395]:
        t_int.append(hexo("ST_Transform(%s,%d)" % (g(w, 4326), to)))
# bbox y serialización: geometrías con caja
t_int.append("SELECT ST_AsEWKT(ST_Transform(%s,3857),3)" % g("LINESTRING(-77.1 -12.1,-77.0 -12.0,-76.9 -12.05)", 4326))
t_int.append("SELECT ST_SRID(ST_Transform(%s,3857))" % g("POINT(-77.03 -12.04)", 4326))
t_int.append("SELECT ST_AsText(ST_Transform(%s,32718),0)" % g("POINT(-77.03 -12.04)", 4326))
write("transform_srid.sql", t_int)

# ---------------------------------------------------------------------------
# Variantes con texto: ST_Transform(g,text), (g,text,text), (g,text,int)
# y postgis_transform_geometry
# ---------------------------------------------------------------------------
t_txt = []
PROJ_STRS = [
    "EPSG:3857", "EPSG:32718", "EPSG:4326", "EPSG:24892", "EPSG:4269", "EPSG:2154",
    "+proj=utm +zone=18 +south +datum=WGS84 +units=m +no_defs",
    "+proj=merc +a=6378137 +b=6378137 +lat_ts=0 +lon_0=0 +x_0=0 +y_0=0 +k=1 +units=m +nadgrids=@null +wktext +no_defs",
    "+proj=longlat +datum=WGS84 +no_defs",
    "+proj=longlat +ellps=GRS80 +no_defs",
    "+proj=laea +lat_0=-12 +lon_0=-77 +x_0=0 +y_0=0 +datum=WGS84 +units=m +no_defs",
    "+proj=lcc +lat_1=-10 +lat_2=-14 +lat_0=-12 +lon_0=-77 +x_0=0 +y_0=0 +datum=WGS84 +units=m +no_defs",
    "+proj=tmerc +lat_0=0 +lon_0=-75 +k=0.9996 +x_0=500000 +y_0=10000000 +datum=WGS84 +units=m +no_defs",
    "+proj=geocent +datum=WGS84 +units=m +no_defs",
    "+proj=sinu +lon_0=0 +x_0=0 +y_0=0 +datum=WGS84 +units=m +no_defs",
    "+proj=robin +lon_0=0 +x_0=0 +y_0=0 +datum=WGS84 +units=m +no_defs",
    "+proj=aea +lat_1=-5 +lat_2=-42 +lat_0=-32 +lon_0=-60 +x_0=0 +y_0=0 +ellps=aust_SA +units=m +no_defs",
    "+proj=stere +lat_0=-90 +lat_ts=-71 +lon_0=0 +k=1 +x_0=0 +y_0=0 +datum=WGS84 +units=m +no_defs",
    "+proj=ortho +lat_0=-12 +lon_0=-77 +datum=WGS84",
    "+proj=eqc +lat_ts=0 +lat_0=0 +lon_0=0 +x_0=0 +y_0=0 +datum=WGS84 +units=m +no_defs",
]
TXT_GEOMS = [
    "POINT(-77.03 -12.04)",
    "POINT Z (-77.03 -12.04 154.5)",
    "LINESTRING(-77.1 -12.1,-77.0 -12.0,-76.9 -12.05)",
    "POLYGON((-77.06 -12.08,-77.0 -12.08,-77.0 -12.02,-77.06 -12.02,-77.06 -12.08))",
    "POINT EMPTY",
]
for w in TXT_GEOMS:
    for to in PROJ_STRS:
        t_txt.append(hexo("ST_Transform(%s,%s)" % (g(w, 4326), q(to))))
        t_txt.append(hexo("ST_Transform(%s,%s,%s)" % (g(w, 4326), q("EPSG:4326"), q(to))))
        t_txt.append(hexo("ST_Transform(%s,%s,%s)" % (g(w), q("+proj=longlat +datum=WGS84 +no_defs"), q(to))))
        t_txt.append(hexo("postgis_transform_geometry(%s,%s,%s,999)" % (g(w, 4326), q("EPSG:4326"), q(to))))
    for to_srid in [4326, 3857, 32718, 24892, 0, 99999, 999000]:
        t_txt.append(hexo("ST_Transform(%s,%s,%d)" % (g(w), q("+proj=longlat +datum=WGS84 +no_defs"), to_srid)))
        t_txt.append(hexo("ST_Transform(%s,%s,%d)" % (g(w), q("EPSG:4326"), to_srid)))
# de proyectado a proyectado con texto
for a in PROJ_STRS[:6]:
    for b in PROJ_STRS[:6]:
        t_txt.append(hexo("ST_Transform(%s,%s,%s)" % (g("POINT(300000 8600000)"), q(a), q(b))))
# SRID de entrada en spatial_ref_sys (la función SQL lee proj4text)
for w in TXT_GEOMS:
    t_txt.append(hexo("ST_Transform(%s,%s)" % (g(w, 32718), q("EPSG:4326"))))
    t_txt.append(hexo("ST_Transform(%s,%s)" % (g(w, 99999), q("EPSG:4326"))))
    t_txt.append(hexo("ST_Transform(%s,%s)" % (g(w), q("EPSG:4326"))))
    t_txt.append(hexo("ST_Transform(%s,%s,32718)" % (g(w, 4326), q("EPSG:32718"))))
# errores de cadenas
for bad in ["", "foo", "+proj=nonexistent", "EPSG:999999", "EPSG:abc", "+proj=utm", "+proj=utm +zone=99",
            "PROJCS[\"bad\"]", "+init=epsg:4326", "ESRI:102100", "urn:ogc:def:crs:EPSG::3857", "WGS84",
            "+proj=longlat +datum=WGS84 +towgs84=1,2,3 +no_defs", "'", "EPSG:4326+5773"]:
    t_txt.append(hexo("ST_Transform(%s,%s)" % (g("POINT(-77.03 -12.04)", 4326), q(bad))))
    t_txt.append(hexo("ST_Transform(%s,%s,%s)" % (g("POINT(-77.03 -12.04)"), q(bad), q("EPSG:4326"))))
    t_txt.append(hexo("ST_Transform(%s,%s,%s)" % (g("POINT(-77.03 -12.04)"), q("EPSG:4326"), q(bad))))
    t_txt.append(hexo("ST_Transform(%s,%s,%s)" % (g("POINT EMPTY"), q(bad), q("EPSG:4326"))))
t_txt.append(hexo("ST_Transform(%s,%s,%s)" % (g("POINT(1 1)"), q("EPSG:4326"), q("EPSG:4326"))))
t_txt.append(hexo("ST_Transform(%s,%s,%s)" % (g("POINT(1 1)", 4326), q("+proj=longlat +datum=WGS84"), q("+proj=longlat +datum=WGS84"))))
write("transform_text.sql", t_txt)

# ---------------------------------------------------------------------------
# Tuberías (pipeline)
# ---------------------------------------------------------------------------
t_pipe = []
PIPES = [
    "+proj=pipeline +step +proj=utm +zone=18 +south +ellps=WGS84",
    "+proj=pipeline +step +proj=unitconvert +xy_in=deg +xy_out=rad +step +proj=utm +zone=18 +south +ellps=WGS84",
    "+proj=pipeline +step +proj=axisswap +order=2,1 +step +proj=unitconvert +xy_in=deg +xy_out=rad +step +proj=merc +ellps=WGS84",
    "+proj=pipeline +step +proj=unitconvert +xy_in=deg +xy_out=rad +step +proj=cart +ellps=WGS84",
    "+proj=pipeline +step +proj=unitconvert +xy_in=deg +xy_out=rad +step +proj=push +v_3 +step +proj=cart +ellps=WGS84 +step +proj=helmert +x=-1 +y=2 +z=-3 +step +inv +proj=cart +ellps=intl +step +proj=pop +v_3",
    "+proj=helmert +x=10 +y=-20 +z=30",
    "+proj=affine +xoff=100 +yoff=200",
    "+proj=affine +s11=2 +s22=3",
    "+proj=noop",
    "+proj=utm +zone=18 +south +ellps=WGS84",
    "+proj=merc +ellps=WGS84",
    "+proj=pipeline +step +proj=unitconvert +xy_in=deg +xy_out=rad +step +proj=lcc +lat_1=-10 +lat_2=-14 +lat_0=-12 +lon_0=-77 +ellps=GRS80",
]
for w in ["POINT(-77.03 -12.04)", "POINT Z (-77.03 -12.04 154.5)", "POINT ZM (-77.03 -12.04 154.5 3)",
          "LINESTRING(-77.1 -12.1,-77.0 -12.0,-76.9 -12.05)",
          "POLYGON((-77.06 -12.08,-77.0 -12.08,-77.0 -12.02,-77.06 -12.02,-77.06 -12.08))",
          "POINT EMPTY", "GEOMETRYCOLLECTION(POINT(-77.03 -12.04),LINESTRING(-77.1 -12.1,-77.0 -12.0))",
          "MULTIPOINT((-77.03 -12.04),(-77.1 -12.1))"]:
    for p in PIPES:
        for fn in ["ST_TransformPipeline", "ST_InverseTransformPipeline"]:
            t_pipe.append(hexo("%s(%s,%s)" % (fn, g(w, 4326), q(p))))
            t_pipe.append(hexo("%s(%s,%s,3857)" % (fn, g(w, 4326), q(p))))
        t_pipe.append(hexo("postgis_transform_pipeline_geometry(%s,%s,true,32718)" % (g(w), q(p))))
        t_pipe.append(hexo("postgis_transform_pipeline_geometry(%s,%s,false,32718)" % (g(w), q(p))))
for bad in ["", "foo", "+proj=pipeline", "+proj=pipeline +step", "+proj=nonexistent", "EPSG:3857", "EPSG:4326",
            "+proj=longlat +datum=WGS84", "+proj=pipeline +step +proj=utm", "+proj=pipeline +step +proj=utm +zone=99",
            "+proj=pipeline +step +proj=unitconvert +xy_in=deg +xy_out=rad +step +proj=merc +ellps=WGS84 +step +proj=foo"]:
    t_pipe.append(hexo("ST_TransformPipeline(%s,%s)" % (g("POINT(-77.03 -12.04)", 4326), q(bad))))
    t_pipe.append(hexo("ST_InverseTransformPipeline(%s,%s)" % (g("POINT(-77.03 -12.04)", 4326), q(bad))))
    t_pipe.append(hexo("ST_TransformPipeline(%s,%s)" % (g("POINT EMPTY", 4326), q(bad))))
t_pipe.append(hexo("ST_TransformPipeline(%s,%s,0)" % (g("POINT(1 1)", 4326), q("+proj=noop"))))
t_pipe.append(hexo("ST_TransformPipeline(%s,%s,-5)" % (g("POINT(1 1)", 4326), q("+proj=noop"))))
t_pipe.append(hexo("ST_TransformPipeline(%s,%s,2000000)" % (g("POINT(1 1)", 4326), q("+proj=noop"))))
write("transform_pipeline.sql", t_pipe)

# ---------------------------------------------------------------------------
# Versión de PROJ y consultas encadenadas
# ---------------------------------------------------------------------------
t_misc = [
    "SELECT postgis_proj_version()",
    "SELECT postgis_proj_compiled_version()",
    # varias llamadas en la misma sentencia (caché de proyecciones)
    "SELECT ST_AsHEXEWKB(ST_Transform(ST_Transform(ST_Transform(%s,3857),32718),4326))" % g("POINT(-77.03 -12.04)", 4326),
    "SELECT count(*), sum(ST_X(ST_Transform(ST_SetSRID(ST_Point(-77+i*0.01,-12),4326),32718))) FROM generate_series(1,200) i",
    "SELECT sum(ST_NPoints(ST_Transform(ST_Buffer(ST_SetSRID(ST_Point(-77.03+i*0.001,-12.04),4326),0.01),32718))) FROM generate_series(1,60) i",
    "SELECT ST_AsText(ST_Transform(ST_SetSRID(ST_Point(-77.03,-12.04),4326),srid),0) FROM (VALUES (32718),(3857),(24892),(4269)) v(srid) ORDER BY srid",
    "SELECT ST_X(ST_Transform(ST_SetSRID(ST_Point(-77.03,-12.04),4326),32718)) = ST_X(ST_Transform(ST_SetSRID(ST_Point(-77.03,-12.04),4326),32718))",
    # error y recuperación en la misma sentencia
    "SELECT ST_AsHEXEWKB(ST_Transform(%s,99999))" % g("POINT(1 1)", 4326),
    "SELECT ST_AsHEXEWKB(ST_Transform(%s,3857))" % g("POINT(1 1)", 4326),
    # tabla temporal con spatial_ref_sys modificada
    "CREATE TEMP TABLE _t AS SELECT 1 AS x; SELECT ST_AsHEXEWKB(ST_Transform(%s,3857))" % g("POINT(-77.03 -12.04)", 4326),
    # ST_Transform dentro de una función SQL / WITH
    "WITH p AS (SELECT %s AS geom) SELECT ST_AsHEXEWKB(ST_Transform(geom,32718)) FROM p" % g("POINT(-77.03 -12.04)", 4326),
    "SELECT ST_Distance(ST_Transform(%s,32718),ST_Transform(%s,32718))" % (g("POINT(-77.03 -12.04)", 4326), g("POINT(-77.1 -12.1)", 4326)),
    "SELECT ST_Area(ST_Transform(%s,32718))" % g("POLYGON((-77.06 -12.08,-77.0 -12.08,-77.0 -12.02,-77.06 -12.02,-77.06 -12.08))", 4326),
    "SELECT ST_Length(ST_Transform(%s,32718))" % g("LINESTRING(-77.1 -12.1,-77.0 -12.0,-76.9 -12.05)", 4326),
    "SELECT ST_Intersects(ST_Transform(%s,32718),ST_Transform(%s,32718))" % (g("POINT(-77.03 -12.04)", 4326), g("POLYGON((-77.06 -12.08,-77.0 -12.08,-77.0 -12.02,-77.06 -12.02,-77.06 -12.08))", 4326)),
    "SELECT ST_AsEWKT(ST_Transform(ST_Buffer(ST_Transform(%s,32718),500),4326),6)" % g("POINT(-77.03 -12.04)", 4326),
    "SELECT ST_AsHEXEWKB(ST_Transform(ST_Buffer(ST_Transform(%s,32718),500),4326))" % g("POINT(-77.03 -12.04)", 4326),
]
write("transform_misc.sql", t_misc)
