#!/usr/bin/env python3
"""Regenera tests/postgis/cases/*.sql (una consulta por línea).

Los casos se escriben a mano en las listas de abajo y se expanden contra una
batería de funciones. Se versionan los .sql generados; este script documenta
de dónde salen.
"""
import itertools
import os
import re
import struct

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "cases")


def q(s):
    return "'" + s.replace("'", "''") + "'"


# Casos que no se pueden comparar (ver docs/postgis/deviations.md):
#  - tumban el backend de PostGIS 3.6.4 de referencia (comportamiento indefinido);
#  - llaman a funciones de salida cstring directamente (limitación del núcleo);
#  - usan GeoJSON u operadores que esta etapa no implementa.
EXCLUDE = [
    r"SRID=\d+;?'",
    r"SRID=\d+ POINT",
    r"geometry\(PolyhedralSurface[ZMzm]*\)(?!.*POLYHEDRALSURFACE)",
    r"\bgeometry_out\(",
    r"\bgeometry_typmod_out\(",
    r"'\{",
    r"::geometry = ",
]
EXCLUDE_RE = [re.compile(x) for x in EXCLUDE]


def excluded(ln):
    return any(r.search(ln) for r in EXCLUDE_RE)


def write(name, lines):
    seen = set()
    uniq = []
    for ln in lines:
        if excluded(ln):
            continue
        if ln not in seen:
            seen.add(ln)
            uniq.append(ln)
    with open(os.path.join(OUT, name), "w") as fh:
        fh.write("-- generado por gen_cases.py\n")
        fh.write("\n".join(uniq) + "\n")
    print("%-22s %5d" % (name, len(uniq)))


# --------------------------------------------------------------------------
# WKT de entrada (válidos)
# --------------------------------------------------------------------------
VALID_WKT = [
    # puntos
    "POINT(0 0)", "POINT(1 2)", "POINT(-1 -2)", "POINT(1.5 2.5)", "POINT Z (1 2 3)", "POINT M (1 2 3)",
    "POINT ZM (1 2 3 4)", "POINT(1 2 3)", "POINT(1 2 3 4)", "POINTZ(1 2 3)", "POINTM(1 2 3)", "POINTZM(1 2 3 4)",
    "POINT EMPTY", "POINT Z EMPTY", "POINT M EMPTY", "POINT ZM EMPTY", "POINTM EMPTY",
    "point(1 2)", "Point(1 2)", "pOiNt ( 1   2 )", "POINT\t(1\n2)", "  POINT(1 2)  ",
    "POINT(1e0 2E0)", "POINT(1e5 2e-5)", "POINT(.5 .25)", "POINT(5. 6.)", "POINT(-0 0)", "POINT(0 -0)",
    "POINT(1e15 1e-9)", "POINT(1e16 -1e16)", "POINT(1e-8 -1e-8)", "POINT(1.0000000001e-8 1)",
    "POINT(0.1 0.2)", "POINT(0.30000000000000004 0.1)", "POINT(123456789012345678 1)",
    "POINT(1.7976931348623157e308 -1.7976931348623157e308)", "POINT(5e-324 1)", "POINT(2.2250738585072014e-308 1)",
    "POINT(NaN NaN)", "POINT(nan nan)", "POINT(1 NaN)", "POINT(1 2 NaN)",
    "POINT(100000000000000 1)", "POINT(999999999999999 1)", "POINT(1000000000000000 1)",
    "POINT(0.000000011 1)", "POINT(0.00000001 1)", "POINT(0.0000000099 1)",
    "POINT(123456.789 0.000123)", "POINT(3.141592653589793 2.718281828459045)",
    "POINT(0.1234567890123456789 1)", "POINT(1.1 -1.1)", "POINT(100 200)",
    "POINT(1e22 1e21)", "POINT(123456789.123456789 1)", "POINT(4.35e-7 1)",
    "SRID=4326;POINT(1 2)", "SRID=0;POINT(1 2)", "SRID=-1;POINT(1 2)", "SRID=1;POINT Z (1 2 3)",
    "SRID=999999;POINT(1 2)", "SRID=1000000;POINT(1 2)", "SRID=2000000;POINT(1 2)", "SRID=998999;POINT(1 2)",
    "SRID=4326;POINT EMPTY", "srid=3857;point(0 0)",
    # líneas
    "LINESTRING(0 0,1 1)", "LINESTRING(0 0, 1 1, 2 2)", "LINESTRING Z (0 0 0,1 1 1)", "LINESTRING M (0 0 0,1 1 1)",
    "LINESTRING ZM (0 0 0 0,1 1 1 1)", "LINESTRING(0 0 0,1 1 1)", "LINESTRING(0 0 0 0,1 1 1 1)",
    "LINESTRING EMPTY", "LINESTRING Z EMPTY", "LINESTRING M EMPTY", "LINESTRING ZM EMPTY",
    "LINESTRING(0 0,0 0)", "LINESTRING(0 0,1 1,0 0)", "LINESTRING(1e-9 1e-9,1e9 1e9)",
    "LINESTRING(-100 -100,100 100,-100 100)", "LINESTRING(0.1 0.1,0.2 0.2,0.3 0.3,0.4 0.4)",
    "SRID=4326;LINESTRING(0 0,1 1)", "LINESTRINGM(0 0 1,1 1 2)",
    # polígonos
    "POLYGON((0 0,1 0,1 1,0 1,0 0))", "POLYGON((0 0,10 0,10 10,0 10,0 0),(2 2,2 8,8 8,8 2,2 2))",
    "POLYGON Z ((0 0 0,1 0 0,1 1 0,0 0 0))", "POLYGON M ((0 0 0,1 0 1,1 1 2,0 0 0))",
    "POLYGON ZM ((0 0 0 0,1 0 0 1,1 1 0 2,0 0 0 0))", "POLYGON((0 0 0,1 0 0,1 1 0,0 0 0))",
    "POLYGON EMPTY", "POLYGON Z EMPTY", "POLYGON M EMPTY", "POLYGON ZM EMPTY",
    "POLYGON((0 0,1 0,1 1,0 0))", "POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,1 1),(2.5 2.5,2.5 3,3 3,2.5 2.5))",
    "SRID=4326;POLYGON((0 0,1 0,1 1,0 1,0 0))", "POLYGON((-180 -90,180 -90,180 90,-180 90,-180 -90))",
    "POLYGON((0 0,1e6 0,1e6 1e6,0 1e6,0 0))",
    # multipunto (todas las formas)
    "MULTIPOINT((0 0),(1 1))", "MULTIPOINT(0 0,1 1)", "MULTIPOINT((0 0))", "MULTIPOINT(0 0)",
    "MULTIPOINT EMPTY", "MULTIPOINT Z EMPTY", "MULTIPOINT Z ((0 0 0),(1 1 1))", "MULTIPOINT Z (0 0 0,1 1 1)",
    "MULTIPOINT M ((0 0 0),(1 1 1))", "MULTIPOINT ZM ((0 0 0 0),(1 1 1 1))", "MULTIPOINT((0 0 0),(1 1 1))",
    "MULTIPOINT(EMPTY,(1 1))", "MULTIPOINT((0 0),EMPTY)", "MULTIPOINT(EMPTY)", "MULTIPOINT(EMPTY,EMPTY)",
    "MULTIPOINT((1 2),(3 4),(5 6))", "SRID=4326;MULTIPOINT((0 0),(1 1))", "MULTIPOINT(1 2, 3 4)",
    # multilínea
    "MULTILINESTRING((0 0,1 1),(2 2,3 3))", "MULTILINESTRING((0 0,1 1))", "MULTILINESTRING EMPTY",
    "MULTILINESTRING Z ((0 0 0,1 1 1))", "MULTILINESTRING M ((0 0 0,1 1 1),(2 2 2,3 3 3))",
    "MULTILINESTRING ZM ((0 0 0 0,1 1 1 1))", "MULTILINESTRING((0 0,1 1),EMPTY)", "MULTILINESTRING(EMPTY)",
    "MULTILINESTRING((0 0,1 1,2 2),(5 5,6 6,7 7))", "SRID=4326;MULTILINESTRING((0 0,1 1))",
    # multipolígono
    "MULTIPOLYGON(((0 0,1 0,1 1,0 1,0 0)))", "MULTIPOLYGON(((0 0,1 0,1 1,0 1,0 0)),((2 2,3 2,3 3,2 3,2 2)))",
    "MULTIPOLYGON EMPTY", "MULTIPOLYGON Z (((0 0 0,1 0 0,1 1 0,0 0 0)))", "MULTIPOLYGON M (((0 0 0,1 0 0,1 1 0,0 0 0)))",
    "MULTIPOLYGON(((0 0,10 0,10 10,0 10,0 0),(2 2,2 8,8 8,8 2,2 2)))", "MULTIPOLYGON(EMPTY)",
    "MULTIPOLYGON(((0 0,1 0,1 1,0 0)),EMPTY)", "SRID=4326;MULTIPOLYGON(((0 0,1 0,1 1,0 0)))",
    # colecciones
    "GEOMETRYCOLLECTION EMPTY", "GEOMETRYCOLLECTION Z EMPTY", "GEOMETRYCOLLECTION M EMPTY", "GEOMETRYCOLLECTION ZM EMPTY",
    "GEOMETRYCOLLECTION(POINT(0 0))", "GEOMETRYCOLLECTION(POINT(0 0),LINESTRING(0 0,1 1))",
    "GEOMETRYCOLLECTION(POINT(0 0),LINESTRING(0 0,1 1),POLYGON((0 0,1 0,1 1,0 0)))",
    "GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 1)),POINT(2 2))",
    "GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 1))))",
    "GEOMETRYCOLLECTION(POINT EMPTY)", "GEOMETRYCOLLECTION(POINT EMPTY,LINESTRING EMPTY,POLYGON EMPTY)",
    "GEOMETRYCOLLECTION(MULTIPOINT((0 0),(1 1)),MULTILINESTRING((0 0,1 1)),MULTIPOLYGON(((0 0,1 0,1 1,0 0))))",
    "GEOMETRYCOLLECTION Z (POINT Z (1 2 3),LINESTRING Z (0 0 0,1 1 1))", "GEOMETRYCOLLECTION(POINT Z (1 2 3))",
    "GEOMETRYCOLLECTION M (POINT M (1 2 3))", "GEOMETRYCOLLECTION ZM (POINT ZM (1 2 3 4))",
    "GEOMETRYCOLLECTION Z (POINT EMPTY,POINT Z (1 2 3))", "SRID=4326;GEOMETRYCOLLECTION(POINT(1 2),LINESTRING(0 0,1 1))",
    "GEOMETRYCOLLECTION(POINT(1 2),POINT Z (1 2 3))",
    # curvas
    "CIRCULARSTRING(0 0,1 1,2 0)", "CIRCULARSTRING(0 0,1 1,2 0,3 -1,4 0)", "CIRCULARSTRING EMPTY", "CIRCULARSTRING Z (0 0 0,1 1 1,2 0 2)",
    "CIRCULARSTRING M (0 0 0,1 1 1,2 0 2)", "CIRCULARSTRING ZM (0 0 0 0,1 1 1 1,2 0 2 2)", "CIRCULARSTRING(0 0,1 1,0 0)",
    "CIRCULARSTRING(1 0,0 1,-1 0,0 -1,1 0)", "CIRCULARSTRING(0 0,2 0,1 1)", "CIRCULARSTRING(0 0,1 1,2 2)",
    "COMPOUNDCURVE((0 0,1 1),CIRCULARSTRING(1 1,2 0,3 1))", "COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0))",
    "COMPOUNDCURVE EMPTY", "COMPOUNDCURVE Z ((0 0 0,1 1 1))", "COMPOUNDCURVE(LINESTRING(0 0,1 1),CIRCULARSTRING(1 1,2 0,3 1))",
    "COMPOUNDCURVE((0 0,1 1),(1 1,2 2))", "COMPOUNDCURVE M ((0 0 0,1 1 1),(1 1 1,2 2 2))",
    "CURVEPOLYGON(CIRCULARSTRING(0 0,1 1,2 0,1 -1,0 0))", "CURVEPOLYGON((0 0,1 0,1 1,0 1,0 0))",
    "CURVEPOLYGON EMPTY", "CURVEPOLYGON(COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,0 0)))",
    "CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,3 3,3 1,1 1))", "CURVEPOLYGON Z (CIRCULARSTRING(0 0 0,1 1 1,2 0 2,1 -1 3,0 0 0))",
    "MULTICURVE((0 0,1 1),CIRCULARSTRING(0 0,1 1,2 0))", "MULTICURVE EMPTY", "MULTICURVE((0 0,1 1))",
    "MULTICURVE(COMPOUNDCURVE((0 0,1 1),CIRCULARSTRING(1 1,2 0,3 1)),(5 5,6 6))", "MULTICURVE Z ((0 0 0,1 1 1))",
    "MULTISURFACE(((0 0,1 0,1 1,0 0)))", "MULTISURFACE EMPTY", "MULTISURFACE(CURVEPOLYGON(CIRCULARSTRING(0 0,1 1,2 0,1 -1,0 0)))",
    "MULTISURFACE(((0 0,1 0,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(0 0,1 1,2 0,1 -1,0 0)))",
    "MULTISURFACE(POLYGON((0 0,1 0,1 1,0 0)))", "MULTISURFACE Z (((0 0 0,1 0 0,1 1 0,0 0 0)))",
    # superficies
    "TRIANGLE((0 0,1 0,0 1,0 0))", "TRIANGLE Z ((0 0 0,1 0 0,0 1 0,0 0 0))", "TRIANGLE EMPTY", "TRIANGLE M ((0 0 0,1 0 1,0 1 2,0 0 0))",
    "TRIANGLE ZM ((0 0 0 0,1 0 0 1,0 1 0 2,0 0 0 0))", "TRIANGLE((0 0 0,1 0 0,0 1 0,0 0 0))",
    "TIN(((0 0,1 0,0 1,0 0)))", "TIN(((0 0,1 0,0 1,0 0)),((1 0,1 1,0 1,1 0)))", "TIN EMPTY", "TIN Z (((0 0 0,1 0 0,0 1 0,0 0 0)))",
    "TIN(((0 0 0,1 0 0,0 1 0,0 0 0)))", "TIN M (((0 0 0,1 0 1,0 1 2,0 0 0)))",
    "POLYHEDRALSURFACE(((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)))", "POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)))",
    "POLYHEDRALSURFACE EMPTY", "POLYHEDRALSURFACE(((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)),((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)))",
    "POLYHEDRALSURFACE Z (((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)),((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,1 0 0,1 0 1,0 0 1,0 0 0)))",
]

# WKT inválidos (errores)
INVALID_WKT = [
    "", " ", "POINT", "POINT(", "POINT()", "POINT(1)", "POINT(1 2 3 4 5)", "POINT(a b)", "POINT(1 2", "POINT 1 2)",
    "POINT(1,2)", "POINT((1 2))", "POINT(1 2),(3 4)", "POINT(1 2) extra", "POINT(1 2)POINT(3 4)", "POINTS(1 2)", "PONT(1 2)",
    "LINESTRING(0 0)", "LINESTRING(0 0,)", "LINESTRING(0 0 0,1 1)", "LINESTRING(0 0,1 1 1)", "LINESTRING Z (0 0,1 1)",
    "LINESTRING M (0 0 0 0,1 1 1 1)", "LINESTRING ZM (0 0 0,1 1 1)", "LINESTRING((0 0,1 1))", "LINESTRING EMPTY EMPTY",
    "POLYGON((0 0,1 1))", "POLYGON((0 0,1 0,1 1,0 1))", "POLYGON((0 0,1 0,1 1,0 0),(0 0,1 1))", "POLYGON((0 0,1 0,1 1,0 1,0 0)",
    "POLYGON(0 0,1 0,1 1,0 0)", "POLYGON((0 0,1 0,1 1,0 0),(0 0 0,1 0 0,1 1 0,0 0 0))", "POLYGON Z ((0 0,1 0,1 1,0 0))",
    "POLYGON((0 0 1,1 0 2,1 1 3,0 0 4))", "POLYGON((0 0,1 0,1 1,0 0),)",
    "MULTIPOINT((0 0),(1 1)", "MULTIPOINT((0 0 0),(1 1))", "MULTIPOINT(((0 0)))", "MULTIPOINT(0 0 0,1 1)",
    "MULTILINESTRING((0 0))", "MULTILINESTRING(0 0,1 1)", "MULTIPOLYGON((0 0,1 1))", "MULTIPOLYGON(((0 0,1 1)))",
    "GEOMETRYCOLLECTION(POINT(0 0),)", "GEOMETRYCOLLECTION(POINT Z (0 0 0),POINT(1 1))", "GEOMETRYCOLLECTION Z (POINT(0 0))",
    "GEOMETRYCOLLECTION(1 2)", "GEOMETRYCOLLECTION(SRID=4326;POINT(1 2))",
    "CIRCULARSTRING(0 0,1 1)", "CIRCULARSTRING(0 0,1 1,2 0,3 3)", "CIRCULARSTRING(0 0)",
    "COMPOUNDCURVE((0 0,1 1),(2 2,3 3))", "COMPOUNDCURVE(EMPTY)", "COMPOUNDCURVE((0 0,1 1),EMPTY)", "COMPOUNDCURVE(POINT(0 0))",
    "CURVEPOLYGON((0 0,1 1))", "CURVEPOLYGON((0 0,1 0,1 1,0 1))", "CURVEPOLYGON(POINT(0 0))", "CURVEPOLYGON(CIRCULARSTRING(0 0,1 1,2 0))",
    "MULTICURVE(POINT(0 0))", "MULTISURFACE(POINT(0 0))", "MULTISURFACE((0 0,1 1))",
    "TRIANGLE((0 0,1 0,0 1))", "TRIANGLE((0 0,1 0,0 1,1 1))", "TRIANGLE((0 0,1 0,0 1,1 1,0 0))", "TIN(((0 0,1 0,0 1,0 0)),((0 0,1 1)))",
    "TIN(((0 0 0,1 0 0,0 1 0,1 1 1)))", "POLYHEDRALSURFACE(((0 0,1 0,1 1,0 0)))", "POLYHEDRALSURFACE Z (((0 0 0,1 0 0,1 1 0,0 0 1)))",
    "SRID=4326", "SRID=4326;", "SRID=abc;POINT(1 2)", "SRID=4326 POINT(1 2)", "SRID=4326;SRID=4326;POINT(1 2)", "SRID=;POINT(1 2)",
    "POINT(1 2);", ";", "POINT(1 2)--", "(1 2)", "1 2", "EMPTY", "Z", "POINT Z", "POINT Z Z (1 2 3)", "POINT ZZ (1 2 3)",
    "POINT(1 2) POINT(3 4)", "POINT(1e 2)", "POINT(1e+ 2)", "POINT(1.2.3 4)", "POINT(--1 2)", "POINT(+1 2)", "POINT(0x10 2)",
    "POINT(inf 2)", "POINT(Infinity 2)", "POINT(1 2) ", "POINT(1 2)\t", "POINT(1 2)\n", "POINT(1 2)#", "POINT(1 2)$", "'POINT(1 2)'",
    "POINT(1 é)", "{\"type\":\"Point\",\"coordinates\":[1,2]}", "{", "0", "00", "0101", "0101000000", "01010000000000000000000000",
    "GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 1))", "MULTIPOINT(1 2,3)", "LINESTRING(1 2 3,4 5)", "POLYGON EMPTY EMPTY",
    "POINT EMPTY(1 2)", "POINT(NaN)", "LINESTRING(NaN NaN,NaN NaN)", "POINT(1 2 3 4 5 6)", "POINT 2 (1 2)", "POINT MZ (1 2 3 4)",
]

BASE_FUNCS = [
    "ST_AsText({g})", "ST_AsEWKT({g})", "{g}::geometry", "ST_AsBinary({g})", "ST_AsEWKB({g})", "ST_AsBinary({g},'XDR')",
    "ST_AsBinary({g},'NDR')", "ST_AsEWKB({g},'XDR')", "ST_AsHEXEWKB({g})", "ST_AsHEXEWKB({g},'xdr')", "GeometryType({g})",
    "ST_GeometryType({g})", "ST_NPoints({g})", "ST_IsEmpty({g})", "ST_MemSize({g})", "ST_SRID({g})",
    "ST_AsText(ST_GeomFromEWKB(ST_AsEWKB({g})))", "ST_AsEWKT(ST_GeomFromEWKB(ST_AsEWKB({g},'XDR')))",
    "ST_AsEWKT(ST_GeomFromEWKT(ST_AsEWKT({g})))", "ST_AsEWKT({g}::geometry::text::geometry)", "ST_AsEWKT(ST_GeomFromWKB(ST_AsBinary({g})))",
    "ST_AsEWKT(ST_GeomFromEWKB(ST_AsBinary({g})))", "{g}::geometry::bytea", "ST_AsEWKT({g}::geometry::bytea::geometry)",
    "geometry_send({g}::geometry)", "ST_AsText({g},0)", "ST_AsText({g},3)", "ST_AsEWKT({g},1)", "ST_AsText(ST_SetSRID({g},4326))",
    "ST_AsEWKT(ST_SetSRID({g},0))", "ST_AsEWKT(ST_SetSRID({g},-5))", "ST_AsEWKT(ST_SetSRID({g},2000000))",
    "ST_SRID(ST_SetSRID({g},999999))", "ST_SRID(ST_SetSRID({g},1000001))", "ST_X({g})", "ST_Y({g})", "ST_Z({g})", "ST_M({g})",
]


def wkt_cases():
    lines = []
    for w in VALID_WKT:
        g = "%s::geometry" % q(w)
        for f in BASE_FUNCS:
            lines.append("SELECT " + f.format(g=g))
        # constructores textuales
        lines.append("SELECT ST_AsEWKT(ST_GeomFromText(%s))" % q(w))
        lines.append("SELECT ST_AsEWKT(ST_GeomFromText(%s,4326))" % q(w))
        lines.append("SELECT ST_AsEWKT(ST_GeomFromEWKT(%s))" % q(w))
        lines.append("SELECT ST_AsEWKT(ST_GeometryFromText(%s))" % q(w))
        lines.append("SELECT ST_AsEWKT(ST_WKTToSQL(%s))" % q(w))
        lines.append("SELECT ST_AsEWKT(%s::text::geometry)" % q(w))
    return lines


def invalid_wkt_cases():
    lines = []
    for w in INVALID_WKT:
        lines.append("SELECT %s::geometry" % q(w))
        lines.append("SELECT ST_GeomFromText(%s)" % q(w))
        lines.append("SELECT ST_GeomFromEWKT(%s)" % q(w))
    return lines


# --------------------------------------------------------------------------
# Números
# --------------------------------------------------------------------------
NUMBERS = [
    "0", "-0", "1", "-1", "0.5", "-0.5", "0.1", "0.2", "0.3", "0.30000000000000004", "1e-8", "1.0000000001e-8", "9.99999e-9", "1e-9",
    "1e-10", "1e-15", "1e-300", "5e-324", "2.2250738585072014e-308", "1e15", "9.99999999999999e14", "999999999999999", "1000000000000000",
    "1e16", "1e17", "1e22", "1e100", "1e300", "1.7976931348623157e308", "-1.7976931348623157e308", "123456789", "123456789.123456789",
    "0.123456789012345678", "1.23456789012345678e5", "12345678901234567", "0.000123456", "0.0000123456", "3.141592653589793",
    "2.718281828459045", "1.1", "2.2", "3.3", "4.4", "5.5", "6.6", "7.7", "8.8", "9.9", "0.7", "0.07", "0.007", "1.005", "2.675",
    "1.4999999999999999", "0.49999999999999994", "100", "1000", "10000", "123.456", "-123.456", "4294967296", "9007199254740993",
    "1e-5", "1e-6", "1e-7", "12345.6789e-3", "0.00001234", "1.5e-8", "-1.5e-8", "2.5e15", "1.5e300", "6.02214076e23", "1.0e-8",
    "99999999.99999999", "0.99999999999999999", "0.9999999999999999", "9.999999999999999", "99999.99999999999", "1.2345678901234567e-7",
    "'NaN'::float8", "'Infinity'::float8", "'-Infinity'::float8", "'-0'::float8",
]
PRECS = [0, 1, 2, 3, 5, 8, 10, 12, 15, 16, 17, 20, 30, -1, -5]


def number_cases():
    lines = []
    for n in NUMBERS:
        e = n if n.startswith("'") else "%s::float8" % n
        lines.append("SELECT ST_AsText(ST_MakePoint(%s, 1))" % e)
        lines.append("SELECT ST_AsEWKT(ST_MakePoint(1, %s))" % e)
        lines.append("SELECT ST_AsText(ST_MakePoint(%s, %s, %s))" % (e, e, e))
        lines.append("SELECT ST_AsHEXEWKB(ST_MakePoint(%s, %s))" % (e, e))
        lines.append("SELECT ST_AsBinary(ST_MakePoint(%s, 2),'XDR')" % e)
        for p in PRECS:
            lines.append("SELECT ST_AsText(ST_MakePoint(%s, -%s), %d)" % (e, e if not e.startswith("'") else "1::float8", p))
        # línea con el mismo número y vía texto
        lines.append("SELECT ST_AsText(ST_GeomFromText('POINT(%s 0)'))" % n.strip("'") if not n.startswith("'") else "SELECT 1")
    return lines


# --------------------------------------------------------------------------
# EWKB / WKB de entrada construido a mano
# --------------------------------------------------------------------------

def hx(b):
    return b.hex().upper()


def wkb(order, typ, payload):
    e = "<" if order == "ndr" else ">"
    return bytes([1 if order == "ndr" else 0]) + struct.pack(e + "I", typ) + payload


def dbl(order, *v):
    e = "<" if order == "ndr" else ">"
    return b"".join(struct.pack(e + "d", x) for x in v)


def u32(order, v):
    return struct.pack("<I" if order == "ndr" else ">I", v)


def ewkb_cases():
    lines = []
    for o in ("ndr", "xdr"):
        pt = wkb(o, 1, dbl(o, 1, 2))
        lines += hexcases(pt)
        lines += hexcases(wkb(o, 0x20000001, u32(o, 4326) + dbl(o, 1, 2)))
        lines += hexcases(wkb(o, 0x80000001, dbl(o, 1, 2, 3)))
        lines += hexcases(wkb(o, 0x40000001, dbl(o, 1, 2, 3)))
        lines += hexcases(wkb(o, 0xC0000001, dbl(o, 1, 2, 3, 4)))
        lines += hexcases(wkb(o, 0xE0000001, u32(o, 3857) + dbl(o, 1, 2, 3, 4)))
        lines += hexcases(wkb(o, 1001, dbl(o, 1, 2, 3)))
        lines += hexcases(wkb(o, 2001, dbl(o, 1, 2, 3)))
        lines += hexcases(wkb(o, 3001, dbl(o, 1, 2, 3, 4)))
        lines += hexcases(wkb(o, 1, dbl(o, float("nan"), float("nan"))))  # POINT EMPTY
        lines += hexcases(wkb(o, 0x80000001, dbl(o, float("nan"), float("nan"), float("nan"))))
        lines += hexcases(wkb(o, 1, dbl(o, float("nan"), 1)))
        ln = wkb(o, 2, u32(o, 2) + dbl(o, 0, 0, 1, 1))
        lines += hexcases(ln)
        lines += hexcases(wkb(o, 2, u32(o, 0)))
        lines += hexcases(wkb(o, 2, u32(o, 1) + dbl(o, 0, 0)))
        lines += hexcases(wkb(o, 0x20000002, u32(o, 4326) + u32(o, 3) + dbl(o, 0, 0, 1, 1, 2, 2)))
        lines += hexcases(wkb(o, 1002, u32(o, 2) + dbl(o, 0, 0, 0, 1, 1, 1)))
        ring = u32(o, 5) + dbl(o, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0)
        lines += hexcases(wkb(o, 3, u32(o, 1) + ring))
        lines += hexcases(wkb(o, 3, u32(o, 0)))
        lines += hexcases(wkb(o, 3, u32(o, 2) + ring + ring))
        lines += hexcases(wkb(o, 0x20000003, u32(o, 4326) + u32(o, 1) + ring))
        bad_ring = u32(o, 4) + dbl(o, 0, 0, 1, 0, 1, 1, 0, 1)
        lines += hexcases(wkb(o, 3, u32(o, 1) + bad_ring))
        short_ring = u32(o, 3) + dbl(o, 0, 0, 1, 0, 0, 0)
        lines += hexcases(wkb(o, 3, u32(o, 1) + short_ring))
        lines += hexcases(wkb(o, 3, u32(o, 2) + ring + u32(o, 0)))
        sub = wkb(o, 1, dbl(o, 1, 2)) + wkb(o, 1, dbl(o, 3, 4))
        lines += hexcases(wkb(o, 4, u32(o, 2) + sub))
        lines += hexcases(wkb(o, 4, u32(o, 0)))
        lines += hexcases(wkb(o, 0x20000004, u32(o, 4326) + u32(o, 2) + sub))
        lines += hexcases(wkb(o, 4, u32(o, 1) + wkb(o, 1, dbl(o, float("nan"), float("nan")))))
        lines += hexcases(wkb(o, 5, u32(o, 1) + ln))
        lines += hexcases(wkb(o, 6, u32(o, 1) + wkb(o, 3, u32(o, 1) + ring)))
        lines += hexcases(wkb(o, 7, u32(o, 2) + wkb(o, 1, dbl(o, 1, 2)) + ln))
        lines += hexcases(wkb(o, 7, u32(o, 0)))
        lines += hexcases(wkb(o, 7, u32(o, 1) + wkb(o, 7, u32(o, 1) + wkb(o, 1, dbl(o, 1, 2)))))
        lines += hexcases(wkb(o, 0x20000007, u32(o, 4326) + u32(o, 1) + wkb(o, 0x20000001, u32(o, 4326) + dbl(o, 1, 2))))
        lines += hexcases(wkb(o, 8, u32(o, 3) + dbl(o, 0, 0, 1, 1, 2, 0)))
        lines += hexcases(wkb(o, 8, u32(o, 2) + dbl(o, 0, 0, 1, 1)))
        lines += hexcases(wkb(o, 8, u32(o, 4) + dbl(o, 0, 0, 1, 1, 2, 0, 3, 3)))
        lines += hexcases(wkb(o, 9, u32(o, 2) + wkb(o, 2, u32(o, 2) + dbl(o, 0, 0, 1, 1)) + wkb(o, 8, u32(o, 3) + dbl(o, 1, 1, 2, 0, 3, 1))))
        lines += hexcases(wkb(o, 10, u32(o, 1) + wkb(o, 8, u32(o, 5) + dbl(o, 0, 0, 1, 1, 2, 0, 1, -1, 0, 0))))
        lines += hexcases(wkb(o, 10, u32(o, 1) + wkb(o, 1, dbl(o, 1, 2))))
        lines += hexcases(wkb(o, 11, u32(o, 1) + ln))
        lines += hexcases(wkb(o, 12, u32(o, 1) + wkb(o, 3, u32(o, 1) + ring)))
        lines += hexcases(wkb(o, 12, u32(o, 1) + ln))
        tri = wkb(o, 17, u32(o, 1) + u32(o, 4) + dbl(o, 0, 0, 1, 0, 0, 1, 0, 0))
        lines += hexcases(tri)
        lines += hexcases(wkb(o, 17, u32(o, 0)))
        lines += hexcases(wkb(o, 17, u32(o, 2) + ring))
        lines += hexcases(wkb(o, 16, u32(o, 1) + tri))
        lines += hexcases(wkb(o, 16, u32(o, 1) + ln))
        pol = wkb(o, 3, u32(o, 1) + ring)
        lines += hexcases(wkb(o, 15, u32(o, 1) + pol))
        zring = u32(o, 4) + dbl(o, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)
        lines += hexcases(wkb(o, 1015, u32(o, 1) + wkb(o, 1003, u32(o, 1) + zring)))
        # errores de estructura
        lines += hexcases(wkb(o, 4000, b""))
        lines += hexcases(wkb(o, 18, b""))
        lines += hexcases(wkb(o, 0, b""))
        lines += hexcases(wkb(o, 13, u32(o, 0)))
        lines += hexcases(wkb(o, 14, u32(o, 0)))
        lines += hexcases(wkb(o, 1, dbl(o, 1)))
        lines += hexcases(wkb(o, 2, u32(o, 5) + dbl(o, 0, 0, 1, 1)))
        lines += hexcases(wkb(o, 2, u32(o, 0xFFFFFFFF)))
        lines += hexcases(wkb(o, 2, u32(o, 0x10000000)))
        lines += hexcases(wkb(o, 7, u32(o, 0xFFFFFFFF)))
        lines += hexcases(wkb(o, 3, u32(o, 0xFFFFFFFF)))
        lines += hexcases(pt + b"\x00")
        lines += hexcases(pt[:-1])
        lines += hexcases(b"\x02" + pt[1:])
        lines += hexcases(b"")
        lines += hexcases(b"\x01")
    return lines


def hexcases(b):
    h = hx(b)
    out = []
    lit = "decode(%s,'hex')" % q(h)
    out.append("SELECT ST_AsEWKT(ST_GeomFromEWKB(%s))" % lit)
    out.append("SELECT ST_AsEWKT(ST_GeomFromEWKB(%s,4326))" % lit)
    out.append("SELECT ST_AsEWKT(ST_GeomFromWKB(%s))" % lit)
    out.append("SELECT ST_AsEWKT(ST_GeomFromWKB(%s,3857))" % lit)
    out.append("SELECT ST_AsHEXEWKB(ST_GeomFromEWKB(%s))" % lit)
    out.append("SELECT ST_AsEWKT(%s::geometry)" % q(h))
    out.append("SELECT %s::geometry" % q(h))
    out.append("SELECT ST_AsEWKT(%s::geometry)" % q("SRID=1234;" + h))
    out.append("SELECT ST_AsText(%s::bytea::geometry)" % q("\\x" + h))
    return out


def hex_text_cases():
    lines = []
    for s in ["0", "00", "0G", "01g", "0101000000", "010100000000000000000000", "01010000000000000000000000000000000000F03F",
              "0101000000000000000000F03F000000000000F03F", "0101000000000000000000f03f000000000000f03f",
              "0101000020E6100000000000000000F03F000000000000F03F", "000000000140000000000000004000000000000000",
              "SRID=4326;0101000000000000000000F03F000000000000F03F", "SRID=4326;0101000020E6100000000000000000F03F000000000000F03F",
              "SRID=;0101000000000000000000F03F000000000000F03F", "SRID=abc;0101000000000000000000F03F000000000000F03F",
              "srid=99;0101000000000000000000F03F000000000000F03F", "SRID=4326;;0101", "SRID=4326;0",
              "0101000000000000000000F03F000000000000F03F00", "0101000000000000000000F03F000000000000F03F0", "0 1"]:
        lines.append("SELECT %s::geometry" % q(s))
        lines.append("SELECT ST_AsEWKT(%s::geometry)" % q(s))
    return lines


# --------------------------------------------------------------------------
# Typmod
# --------------------------------------------------------------------------
TYPMODS = ["geometry", "geometry(Point)", "geometry(PointZ)", "geometry(PointM)", "geometry(PointZM)", "geometry(Point,4326)",
           "geometry(PointZ,4326)", "geometry(LineString)", "geometry(LineString,3857)", "geometry(Polygon)", "geometry(Polygon,4326)",
           "geometry(MultiPoint)", "geometry(MultiLineString)", "geometry(MultiPolygon)", "geometry(MultiPolygon,4326)", "geometry(GeometryCollection)",
           "geometry(GeometryCollectionZ)", "geometry(Geometry)", "geometry(Geometry,4326)", "geometry(GeometryZ)", "geometry(GeometryM)",
           "geometry(GeometryZM,4326)", "geometry(CircularString)", "geometry(CompoundCurve)", "geometry(CurvePolygon)", "geometry(MultiCurve)",
           "geometry(MultiSurface)", "geometry(PolyhedralSurface)", "geometry(PolyhedralSurfaceZ)", "geometry(Triangle)", "geometry(Tin)",
           "geometry(TinZ)", "geometry(point)", "geometry(POINT)", "geometry(Point,0)", "geometry(Point,999999)", "geometry(Point,1000000)",
           "geometry(Point,-1)", "geometry(Point,4326,1)", "geometry(MultiLineStringM)", "geometry(MultiPointZM)", "geometry(LineStringZ,4326)",
           "geometry(PolygonM)", "geometry(  Point  )", "geometry(Point , 4326)", "geometry(Point,'4326')"]
TYPMOD_ERR = ["geometry(Foo)", "geometry(Point,abc)", "geometry(Point,99999999999)", "geometry(Point,4326x)", "geometry(Point,)", "geometry(Point Z)",
              "geometry(Pointz)", "geometry(Point,4326,Z)", "geometry(Geography)", "geometry(0)", "geometry(PointZMM)", "geometry(MultiGeometry)",
              "geometry(Point,1.5)", "geometry(Point,+4326)", "geometry(Point,-4326)", "geometry(Point,0x10)", "geometry(Point,2147483648)",
              "geometry(Point,-2147483649)", "geometry(,4326)"]
TM_GEOMS = ["POINT(1 2)", "SRID=4326;POINT(1 2)", "SRID=3857;POINT(1 2)", "POINT Z (1 2 3)", "SRID=4326;POINT Z (1 2 3)", "POINT M (1 2 3)",
            "POINT ZM (1 2 3 4)", "POINT EMPTY", "LINESTRING(0 0,1 1)", "SRID=4326;LINESTRING(0 0,1 1)", "POLYGON((0 0,1 0,1 1,0 0))",
            "SRID=4326;POLYGON((0 0,1 0,1 1,0 0))", "MULTIPOINT((0 0),(1 1))", "MULTIPOINT EMPTY", "MULTIPOINT Z EMPTY", "MULTILINESTRING((0 0,1 1))",
            "MULTIPOLYGON(((0 0,1 0,1 1,0 0)))", "SRID=4326;MULTIPOLYGON(((0 0,1 0,1 1,0 0)))", "GEOMETRYCOLLECTION(POINT(0 0))",
            "GEOMETRYCOLLECTION EMPTY", "GEOMETRYCOLLECTION Z EMPTY", "CIRCULARSTRING(0 0,1 1,2 0)", "COMPOUNDCURVE((0 0,1 1))",
            "CURVEPOLYGON(CIRCULARSTRING(0 0,1 1,2 0,1 -1,0 0))", "MULTICURVE((0 0,1 1))", "MULTISURFACE(((0 0,1 0,1 1,0 0)))",
            "TRIANGLE((0 0,1 0,0 1,0 0))", "TIN(((0 0,1 0,0 1,0 0)))", "POLYHEDRALSURFACE(((0 0 0,0 1 0,1 1 0,0 0 0)))", "POINT EMPTY",
            "LINESTRING EMPTY", "POLYGON EMPTY", "LINESTRING Z (0 0 0,1 1 1)", "MULTIPOINT Z ((0 0 0))"]


def typmod_cases():
    lines = []
    for t in TYPMODS:
        for g in TM_GEOMS:
            lines.append("SELECT ST_AsEWKT(%s::%s)" % (q(g), t))
        lines.append("SELECT ST_AsEWKT(ST_GeomFromEWKT(%s)::%s)" % (q("SRID=4326;POINT(1 2)"), t))
    for t in TYPMOD_ERR:
        lines.append("SELECT 'POINT(1 2)'::%s" % t)
        lines.append("SELECT NULL::%s" % t)
    # columnas con typmod: INSERT / UPDATE / COPY-like
    for t in TYPMODS[:30]:
        lines.append("CREATE TEMP TABLE t(g %s); INSERT INTO t VALUES ('POINT(1 2)'); SELECT ST_AsEWKT(g), pg_typeof(g) FROM t" % t)
        lines.append("CREATE TEMP TABLE t(g %s); INSERT INTO t VALUES ('SRID=4326;MULTIPOINT((1 2))'); SELECT ST_AsEWKT(g) FROM t" % t)
        lines.append("CREATE TEMP TABLE t(g %s); INSERT INTO t VALUES (ST_GeomFromText('POINT Z (1 2 3)', 4326)); SELECT ST_AsEWKT(g) FROM t" % t)
        lines.append("CREATE TEMP TABLE t(g %s); INSERT INTO t VALUES (ST_GeomFromText('LINESTRING(0 0,1 1)', 3857)); SELECT ST_AsEWKT(g) FROM t" % t)
        lines.append("CREATE TEMP TABLE t(g %s); INSERT INTO t VALUES ('POINT EMPTY'),('MULTIPOINT EMPTY'); SELECT ST_AsEWKT(g) FROM t" % t)
    # funciones de typmod
    for tm in [-1, 0, 1, 2, 3, 4, 8, 12, 16, 4 * 256 + 4, 4326 * 256 + 4, 4326 * 256 + 7, 4326 * 256, 999999 * 256, 5 * 256 + 2, 0x10000000, 0x0FFFFF00, 1 << 28, 7 << 2, 63 << 2, 63 << 2 | 3, 4326 * 256 + 63 * 4 + 3]:
        lines.append("SELECT geometry_typmod_out(%d)" % tm)
        lines.append("SELECT postgis_typmod_dims(%d), postgis_typmod_srid(%d), postgis_typmod_type(%d)" % (tm, tm, tm))
    for t in TYPMODS:
        lines.append("SELECT format_type(oid, NULL) FROM pg_type WHERE typname='geometry' AND typnamespace='public'::regnamespace OR false LIMIT 1")
        lines.append("CREATE TEMP TABLE t(g %s); SELECT format_type(atttypid, atttypmod), postgis_typmod_dims(atttypmod), postgis_typmod_srid(atttypmod), postgis_typmod_type(atttypmod) FROM pg_attribute WHERE attrelid='t'::regclass AND attname='g'" % t)
    lines += ["SELECT geometry_typmod_in(NULL)", "SELECT geometry_typmod_in(ARRAY['Point']::cstring[])",
              "SELECT geometry_typmod_in(ARRAY['Point','4326']::cstring[])", "SELECT geometry_typmod_in(ARRAY['Point','4326','x']::cstring[])",
              "SELECT geometry_typmod_in(ARRAY[]::cstring[])", "SELECT geometry_typmod_in(ARRAY['Point',NULL]::cstring[])",
              "SELECT geometry_typmod_in(ARRAY[['Point'],['Z']]::cstring[])", "SELECT geometry_typmod_in(ARRAY['Point']::text[]::cstring[])",
              "SELECT geometry_typmod_in(ARRAY['Point','12.5']::cstring[])", "SELECT geometry_typmod_in(ARRAY['Point',' 12']::cstring[])",
              "SELECT geometry_typmod_in(ARRAY['Point','12 ']::cstring[])", "SELECT geometry_typmod_in(ARRAY[' point ']::cstring[])"]
    # cast explícito con los 3 argumentos
    for g in TM_GEOMS[:12]:
        for tm in (-1, 4 * 256 + 4, 4326 * 256 + 4, 4326 * 256 + 5 * 4, 4326 * 256 + 4 * 1):
            lines.append("SELECT ST_AsEWKT(geometry(%s::geometry, %d, true))" % (q(g), tm))
            lines.append("SELECT ST_AsEWKT(geometry(%s::geometry, %d, false))" % (q(g), tm))
    return lines


# --------------------------------------------------------------------------
# Constructores y accesores
# --------------------------------------------------------------------------

def ctor_cases():
    lines = []
    vals = ["0", "1", "-1", "1.5", "1e10", "-0.0", "'NaN'", "'Infinity'", "'-Infinity'", "123456.789"]
    for a, b in itertools.product(vals, vals):
        lines.append("SELECT ST_AsEWKT(ST_MakePoint(%s::float8,%s::float8))" % (a, b))
    for a in vals:
        lines.append("SELECT ST_AsEWKT(ST_MakePoint(%s::float8,2,3))" % a)
        lines.append("SELECT ST_AsEWKT(ST_MakePoint(%s::float8,2,3,4))" % a)
        lines.append("SELECT ST_AsEWKT(ST_Point(%s::float8,2))" % a)
        lines.append("SELECT ST_AsEWKT(ST_Point(%s::float8,2,4326))" % a)
        lines.append("SELECT ST_AsEWKT(ST_PointZ(%s::float8,2,3))" % a)
        lines.append("SELECT ST_AsEWKT(ST_PointZ(%s::float8,2,3,4326))" % a)
        lines.append("SELECT ST_AsEWKT(ST_PointM(%s::float8,2,3))" % a)
        lines.append("SELECT ST_AsEWKT(ST_PointM(%s::float8,2,3,3857))" % a)
        lines.append("SELECT ST_AsEWKT(ST_PointZM(%s::float8,2,3,4))" % a)
        lines.append("SELECT ST_AsEWKT(ST_PointZM(%s::float8,2,3,4,32633))" % a)
    for s in [0, 1, 4326, 999999, 1000000, 1000001, 2000000, 2097151, 2097152, 4194304, -1, -4326, 998999, 999000, 2147483647, -2147483648]:
        lines.append("SELECT ST_SRID(ST_Point(1,2,%d))" % s)
        lines.append("SELECT ST_SRID(ST_SetSRID(ST_MakePoint(1,2),%d))" % s)
        lines.append("SELECT ST_AsEWKT(ST_SetSRID(ST_MakePoint(1,2),%d))" % s)
        lines.append("SELECT ST_AsEWKT(ST_GeomFromText('POINT(1 2)',%d))" % s)
        lines.append("SELECT ST_AsEWKT(ST_GeomFromEWKT('SRID=%d;POINT(1 2)'))" % s)
        lines.append("SELECT ST_AsHEXEWKB(ST_Point(1,2,%d))" % s)
        lines.append("SELECT ST_SRID(ST_PointZ(1,2,3,%d))" % s)
    # accesores sobre no puntos
    for w in ["LINESTRING(0 0,1 1)", "POLYGON((0 0,1 0,1 1,0 0))", "MULTIPOINT((0 0))", "GEOMETRYCOLLECTION(POINT(1 2))", "POINT EMPTY",
              "POINT Z EMPTY", "POINT M EMPTY", "LINESTRING EMPTY"]:
        for f in ("ST_X", "ST_Y", "ST_Z", "ST_M"):
            lines.append("SELECT %s(%s::geometry)" % (f, q(w)))
    for w in ["POINT(1 2)", "POINT Z (1 2 3)", "POINT M (1 2 3)", "POINT ZM (1 2 3 4)", "POINT(-0 -0)", "POINT(1e300 -1e-300)"]:
        for f in ("ST_X", "ST_Y", "ST_Z", "ST_M", "ST_NPoints", "ST_MemSize", "GeometryType", "ST_GeometryType"):
            lines.append("SELECT %s(%s::geometry)" % (f, q(w)))
    # NPoints / IsEmpty en colecciones anidadas vacías o no
    for w in ["GEOMETRYCOLLECTION(POINT EMPTY,GEOMETRYCOLLECTION EMPTY)", "GEOMETRYCOLLECTION(POINT EMPTY,POINT(1 1))",
              "GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT EMPTY))", "MULTIPOINT(EMPTY,EMPTY)", "MULTIPOLYGON(EMPTY,EMPTY)",
              "POLYGON((0 0,1 0,1 1,0 0))", "COMPOUNDCURVE((0 0,1 1),(1 1,2 2))", "CIRCULARSTRING(0 0,1 1,2 0,3 3,4 0)",
              "CURVEPOLYGON(CIRCULARSTRING(0 0,1 1,2 0,1 -1,0 0))", "TIN(((0 0,1 0,0 1,0 0)),((1 0,1 1,0 1,1 0)))"]:
        for f in ("ST_NPoints", "ST_IsEmpty", "ST_MemSize", "ST_AsEWKT", "ST_AsHEXEWKB", "GeometryType"):
            lines.append("SELECT %s(%s::geometry)" % (f, q(w)))
    # tipos de datos y operadores del catálogo
    lines += ["SELECT pg_typeof('POINT(1 2)'::geometry)", "SELECT 'POINT(1 2)'::geometry IS NULL", "SELECT NULL::geometry",
              "SELECT ST_AsText(NULL::geometry)", "SELECT ST_MakePoint(NULL, 1)", "SELECT ST_X(NULL::geometry)",
              "SELECT typname, typlen, typalign, typstorage, typdelim FROM pg_type WHERE typname = 'geometry'",
              "SELECT count(*) FROM spatial_ref_sys", "SELECT srid, auth_name, auth_srid FROM spatial_ref_sys WHERE srid IN (4326, 3857, 32633, 2154) ORDER BY srid",
              "SELECT srtext FROM spatial_ref_sys WHERE srid = 4326", "SELECT proj4text FROM spatial_ref_sys WHERE srid = 3857",
              "SELECT min(srid), max(srid), count(DISTINCT auth_name) FROM spatial_ref_sys",
              "SELECT md5(string_agg(srtext || proj4text || coalesce(auth_name,'') || srid::text, ',' ORDER BY srid)) FROM spatial_ref_sys",
              "SELECT 'POINT(1 2)'::geometry::text", "SELECT ('POINT(1 2)'::geometry)::bytea", "SELECT ('POINT(1 2)'::text)::geometry",
              "SELECT '\\x0101000000000000000000f03f000000000000f03f'::bytea::geometry", "SELECT ST_AsText('POINT(1 2)')",
              "SELECT ST_AsText(ARRAY['POINT(1 2)']::text[]::geometry[])", "SELECT 'POINT(1 2)'::geometry = 'POINT(1 2)'::geometry"]
    return lines


# --------------------------------------------------------------------------
# GSERIALIZED: bbox y redondeo a float32
# --------------------------------------------------------------------------

def gser_cases():
    lines = []
    coords = ["0", "1", "-1", "0.1", "0.2", "0.3", "1e-8", "1e-30", "1e-40", "1e-46", "1e-50", "5e-324", "1e8", "16777217", "16777216.5",
              "123456789.123456789", "3.4028234663852886e38", "3.4028235677973366e38", "3.5e38", "1e39", "1e100", "1e308", "-1e308",
              "-3.4028234663852886e38", "-3.5e38", "1.17549435e-38", "1.1754943e-38", "1.4e-45", "7e-46", "0.1e-45",
              "1.00000001", "1.0000001", "1.00000011920928955", "0.3333333333333333", "2.7182818284590452", "100000.00001"]
    for c in coords:
        e = "%s::float8" % c
        lines.append("SELECT ST_AsHEXEWKB(ST_GeomFromEWKT('LINESTRING(0 0, %s 1, 1 %s)'))" % (c, c))
        lines.append("SELECT ST_AsHEXEWKB(ST_GeomFromEWKT('POLYGON((0 0, %s 0, %s %s, 0 %s, 0 0))'))" % (c, c, c, c))
        lines.append("SELECT ST_AsHEXEWKB(ST_GeomFromEWKT('MULTIPOINT((%s 1),(1 %s))'))" % (c, c))
        lines.append("SELECT ST_AsHEXEWKB(ST_GeomFromEWKT('LINESTRING Z (0 0 0, %s 1 %s, 1 %s -1)'))" % (c, c, c))
        lines.append("SELECT ST_AsHEXEWKB(ST_GeomFromEWKT('LINESTRING M (0 0 0, %s 1 %s, 1 %s -1)'))" % (c, c, c))
        lines.append("SELECT ST_AsHEXEWKB(ST_GeomFromEWKT('LINESTRING ZM (0 0 0 0, %s 1 %s -%s, 1 %s -1 %s)'))" % (c, c, c, c, c))
        lines.append("SELECT ST_AsHEXEWKB(ST_GeomFromEWKT('GEOMETRYCOLLECTION(POINT(%s 1),LINESTRING(0 0,1 1,%s 2))'))" % (c, c))
        lines.append("SELECT ST_AsHEXEWKB(ST_GeomFromEWKT('MULTILINESTRING((0 0,%s 1))'))" % c)
        lines.append("SELECT ST_AsHEXEWKB(ST_GeomFromEWKT('CIRCULARSTRING(0 0,%s 1,2 0)'))" % c)
        lines.append("SELECT ST_MemSize(ST_GeomFromEWKT('LINESTRING(0 0, %s 1, 1 %s)'))" % (c, c))
    # reglas de bbox por tipo
    for w in ["POINT(1 2)", "LINESTRING(0 0,1 1)", "LINESTRING(0 0,1 1,2 2)", "MULTIPOINT((0 0))", "MULTIPOINT((0 0),(1 1))", "MULTILINESTRING((0 0,1 1))",
              "MULTILINESTRING((0 0,1 1,2 2))", "MULTILINESTRING((0 0,1 1),(2 2,3 3))", "POLYGON((0 0,1 0,1 1,0 0))", "GEOMETRYCOLLECTION(POINT(1 1))",
              "GEOMETRYCOLLECTION EMPTY", "POLYGON EMPTY", "LINESTRING EMPTY", "MULTIPOINT EMPTY", "POINT EMPTY", "CIRCULARSTRING(0 0,1 1,2 0)",
              "CIRCULARSTRING(0 0,1 1,0 0)", "CIRCULARSTRING(0 0,0 0,0 0)", "CIRCULARSTRING(0 0,1 1,2 2)", "CIRCULARSTRING(0 0,2 0,0 0)",
              "CIRCULARSTRING(1 0,0 1,-1 0)", "CIRCULARSTRING(1 0,0 1,-1 0,0 -1,1 0)", "CIRCULARSTRING(-1 0,0 -1,1 0)", "CIRCULARSTRING(0 1,1 0,0 -1)",
              "CIRCULARSTRING(1 1,2 3,4 3,5 1,4 -1)", "CIRCULARSTRING Z (0 0 5,1 1 6,2 0 7)", "CIRCULARSTRING M (0 0 5,1 1 6,2 0 7)",
              "CIRCULARSTRING ZM (0 0 5 1,1 1 6 2,2 0 7 3)", "COMPOUNDCURVE((0 0,1 1),CIRCULARSTRING(1 1,2 0,3 1))",
              "CURVEPOLYGON(CIRCULARSTRING(0 0,1 1,2 0,1 -1,0 0))", "MULTICURVE((0 0,1 1),CIRCULARSTRING(0 0,1 1,2 0))",
              "MULTISURFACE(CURVEPOLYGON(CIRCULARSTRING(0 0,1 1,2 0,1 -1,0 0)))", "TRIANGLE((0 0,1 0,0 1,0 0))", "TIN(((0 0,1 0,0 1,0 0)))",
              "POLYHEDRALSURFACE(((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)))", "GEOMETRYCOLLECTION(POINT(1 1),POINT Z (1 1 1))" ]:
        for tr in ("", "Z ", "M ", "ZM "):
            pass
        lines.append("SELECT ST_AsHEXEWKB(%s::geometry)" % q(w))
        lines.append("SELECT ST_AsHEXEWKB(ST_SetSRID(%s::geometry, 4326))" % q(w))
        lines.append("SELECT ST_AsHEXEWKB(ST_SetSRID(%s::geometry, 2097151))" % q(w))
        lines.append("SELECT ST_AsHEXEWKB(ST_SetSRID(%s::geometry, 999999))" % q(w))
        lines.append("SELECT ST_AsEWKT(%s::geometry)" % q(w))
    # (hex del propio EWKB que tiene la bbox almacenada: la ida y vuelta pasa por serialize otra vez)
    lines.append("SELECT ST_AsHEXEWKB(ST_GeomFromEWKB(ST_AsEWKB('LINESTRING(0.1 0.1,0.3 0.3,0.5 0.5)'::geometry)))")
    return lines


def misc_cases():
    lines = []
    lines += ["SELECT ST_AsText('POINT(1 2)'::geometry, NULL)", "SELECT ST_AsText(NULL::geometry, 3)", "SELECT ST_AsBinary('POINT(1 2)'::geometry, NULL)",
              "SELECT ST_AsBinary('POINT(1 2)'::geometry, 'xdr')", "SELECT ST_AsBinary('POINT(1 2)'::geometry, 'XDR')", "SELECT ST_AsBinary('POINT(1 2)'::geometry, 'Xdr')",
              "SELECT ST_AsBinary('POINT(1 2)'::geometry, 'ndr')", "SELECT ST_AsBinary('POINT(1 2)'::geometry, 'foo')", "SELECT ST_AsBinary('POINT(1 2)'::geometry, '')",
              "SELECT ST_AsBinary('POINT(1 2)'::geometry, 'xd')", "SELECT ST_AsBinary('POINT(1 2)'::geometry, 'xdrx')", "SELECT ST_AsEWKB('POINT(1 2)'::geometry, 'xdr')",
              "SELECT ST_AsHEXEWKB('POINT(1 2)'::geometry, 'XDR')", "SELECT ST_AsHEXEWKB('POINT(1 2)'::geometry, 'x')", "SELECT ST_AsBinary('POINT Z (1 2 3)'::geometry)",
              "SELECT ST_AsBinary('POINT M (1 2 3)'::geometry)", "SELECT ST_AsBinary('POINT ZM (1 2 3 4)'::geometry)", "SELECT ST_AsBinary('SRID=4326;POINT(1 2)'::geometry)",
              "SELECT ST_AsEWKB('SRID=4326;POINT(1 2)'::geometry)", "SELECT ST_AsEWKB('SRID=4326;POINT Z (1 2 3)'::geometry)",
              "SELECT ST_AsBinary('POINT EMPTY'::geometry)", "SELECT ST_AsEWKB('POINT EMPTY'::geometry)", "SELECT ST_AsBinary('POINT Z EMPTY'::geometry)",
              "SELECT ST_AsEWKB('POINT Z EMPTY'::geometry)", "SELECT ST_AsEWKB('SRID=4326;POINT EMPTY'::geometry)", "SELECT ST_AsEWKB('SRID=4326;LINESTRING EMPTY'::geometry)",
              "SELECT ST_AsBinary('LINESTRING EMPTY'::geometry)", "SELECT ST_AsBinary('GEOMETRYCOLLECTION(POINT EMPTY)'::geometry)",
              "SELECT ST_AsEWKB('GEOMETRYCOLLECTION(POINT EMPTY)'::geometry)", "SELECT ST_AsEWKB('MULTIPOINT(EMPTY)'::geometry)", "SELECT ST_AsEWKB('MULTIPOINT(EMPTY,(1 1))'::geometry)",
              "SELECT ST_AsBinary('POLYGON EMPTY'::geometry)", "SELECT ST_AsBinary('GEOMETRYCOLLECTION(POLYGON EMPTY)'::geometry)",
              "SELECT ST_AsBinary('POINT(1 2)'::geometry) = ST_AsEWKB('POINT(1 2)'::geometry)",
              "SELECT ST_AsEWKT(ST_GeomFromEWKB(ST_AsEWKB('SRID=4326;GEOMETRYCOLLECTION(POINT(1 2),LINESTRING(0 0,1 1))'::geometry)))",
              "SELECT ST_AsEWKT(ST_GeomFromEWKB(NULL))", "SELECT ST_AsEWKT(ST_GeomFromEWKB(''::bytea))", "SELECT ST_AsEWKT(ST_GeomFromWKB(''::bytea))",
              "SELECT ST_AsEWKT(ST_GeomFromEWKT(NULL))", "SELECT ST_AsEWKT(ST_GeomFromEWKT(''))", "SELECT ST_AsEWKT(ST_GeomFromText(''))",
              "SELECT ST_AsEWKT(ST_GeomFromText('POINT(1 2)', NULL))", "SELECT ST_AsEWKT(ST_GeomFromText('SRID=4326;POINT(1 2)', 3857))",
              "SELECT ST_AsEWKT(ST_GeomFromText('SRID=4326;POINT(1 2)', 0))", "SELECT ST_AsEWKT(ST_GeomFromEWKB(ST_AsEWKB('SRID=4326;POINT(1 2)'::geometry), 3857))",
              "SELECT ST_AsEWKT(ST_GeomFromWKB(ST_AsEWKB('SRID=4326;POINT(1 2)'::geometry), 4326))", "SELECT ST_AsEWKT(ST_GeomFromWKB(ST_AsEWKB('SRID=4326;POINT(1 2)'::geometry), 0))",
              "SELECT ST_AsEWKT(ST_GeomFromWKB(ST_AsBinary('POINT(1 2)'::geometry), 4326))",
              "SELECT ST_AsEWKT('SRID=4326;POINT(1 2)'::geometry::text::geometry)", "SELECT ST_AsEWKT('SRID=4326;POINT(1 2)'::geometry::bytea::geometry)",
              "SELECT geometry_out('POINT(1 2)'::geometry)", "SELECT geometry_in('POINT(1 2)')", "SELECT geometry_in('SRID=4326;POINT(1 2)')",
              "SELECT geometry_in('POINT(1 2')", "SELECT geometry_in('')", "SELECT 'POINT(1 2)'::geometry::text", "SELECT text('POINT(1 2)'::geometry)",
              "SELECT bytea('POINT(1 2)'::geometry)", "SELECT geometry('\\x0101000000000000000000f03f000000000000f03f'::bytea)",
              "SELECT ST_AsText('POINT(1 2)'::geometry, 2147483647)", "SELECT ST_AsText('POINT(1 2)'::geometry, -2147483648)",
              "SELECT ST_AsText('POINT(0.1 1e-9)'::geometry, 100)", "SELECT ST_AsText('POINT(1e-9 1e-9)'::geometry, 5)",
              "SELECT ST_AsText('POINT(1 2)'::geometry, 16)", "SELECT ST_AsText('POINT(1.23456789012345678 2)'::geometry, 17)",
              "SELECT ST_AsText('POINT(1.5 2.5)'::geometry, 0)", "SELECT ST_AsText('POINT(2.5 3.5)'::geometry, 0)", "SELECT ST_AsText('POINT(0.5 -0.5)'::geometry, 0)",
              "SELECT ST_AsText('POINT(0.05 0.15)'::geometry, 1)", "SELECT ST_AsText('POINT(0.25 0.35)'::geometry, 1)", "SELECT ST_AsText('POINT(1.005 1.015)'::geometry, 2)",
              "SELECT ST_AsText('POINT(999999.9999999 1)'::geometry, 3)", "SELECT ST_AsText('POINT(9.9999 1)'::geometry, 2)", "SELECT ST_AsText('POINT(99.5 1)'::geometry, 0)",
              "SELECT ST_AsText('POINT(1e-9 1e15)'::geometry, 3)", "SELECT ST_AsText('POINT(9.99e-9 1.5e15)'::geometry, 1)", "SELECT ST_AsText('POINT(9.5e-9 9.95e15)'::geometry, 0)",
              "SELECT ST_AsText('POINT(9.5e-9 9.95e15)'::geometry, 1)", "SELECT ST_AsText('POINT(1.25e-9 1.25e20)'::geometry, 1)",
              ]
    return lines


def main():
    os.makedirs(OUT, exist_ok=True)
    write("wkt.sql", wkt_cases())
    write("wkt_errors.sql", invalid_wkt_cases())
    write("numbers.sql", number_cases())
    write("ewkb.sql", ewkb_cases())
    write("hex_input.sql", hex_text_cases())
    write("typmod.sql", typmod_cases())
    write("constructors.sql", ctor_cases())
    write("gserialized.sql", gser_cases())
    write("misc.sql", misc_cases())


if __name__ == "__main__":
    main()
