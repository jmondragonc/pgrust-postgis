#!/usr/bin/env python3
"""Genera tests/postgis/cases/fmt_{twkb,geohash,polyline,latlon}.sql.

TWKB (salida con todas las opciones, ida y vuelta, entradas binarias
truncadas o alteradas), GeoHash (geometry y geography), polilínea codificada
y ST_AsLatLonText. Semilla fija.
"""
import os
import random

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "cases")
RND = random.Random(778899)

CATALOG = [
    "POINT EMPTY", "POINT(0 0)", "POINT(1.5 -2.5)", "POINT Z (1 2 3)", "POINT M (1 2 3)", "POINT ZM (1 2 3 4)",
    "POINT(-179.9999999 89.9999999)", "POINT(123456789.123456 -987654321.5)",
    "LINESTRING EMPTY", "LINESTRING(0 0,1 1)", "LINESTRING(0 0,0 0)", "LINESTRING(0 0,0 0,0 0,0.1 0.1)",
    "LINESTRING Z (0 0 0,10.55 20.45 30.35,10.55 20.45 30.35)", "LINESTRING M (1 1 1,2 2 2)",
    "LINESTRING ZM (1 1 1 1,2 2 2 2)",
    "LINESTRING(%s)" % ",".join("%d %d" % (i, i % 3) for i in range(200)),
    "LINESTRING(%s)" % ",".join("0 0" for i in range(130)),
    "POLYGON EMPTY", "POLYGON((0 0,4 0,4 4,0 4,0 0))", "POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))",
    "POLYGON((0 0,0.001 0,0.001 0.001,0 0))", "POLYGON Z ((0 0 1,4 0 2,4 4 3,0 0 1))",
    "MULTIPOINT EMPTY", "MULTIPOINT((0 0),(1 1))", "MULTIPOINT((0 0),EMPTY,(1 1))", "MULTIPOINT(EMPTY)",
    "MULTIPOINT Z ((1 2 3),(4 5 6))",
    "MULTILINESTRING EMPTY", "MULTILINESTRING((0 0,1 1),(2 2,3 3))", "MULTILINESTRING((0 0,1 1),EMPTY)",
    "MULTIPOLYGON EMPTY", "MULTIPOLYGON(((0 0,1 0,1 1,0 0)),((5 5,6 5,6 6,5 5)))",
    "MULTIPOLYGON(EMPTY,((5 5,6 5,6 6,5 5)))",
    "GEOMETRYCOLLECTION EMPTY", "GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(2 2,3 3),POLYGON((0 0,1 0,1 1,0 0)))",
    "GEOMETRYCOLLECTION(POINT EMPTY,LINESTRING EMPTY)",
    "GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(MULTIPOINT((1 1),(2 2))),POINT(5 5))",
    "GEOMETRYCOLLECTION Z (POINT Z (1 1 1),MULTILINESTRING Z ((0 0 0,1 1 1)))",
    "TRIANGLE((0 0,0 3,3 0,0 0))", "TIN(((0 0,0 3,3 0,0 0)),((3 3,0 3,3 0,3 3)))",
    "CIRCULARSTRING(0 0,1 1,2 0)", "COMPOUNDCURVE((0 0,1 1),(1 1,2 2))",
    "CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0))",
    "POLYHEDRALSURFACE(((0 0,0 1,1 0,0 0)))",
]


def q(s):
    return "'%s'" % s.replace("'", "''")


def geom(w, srid=None):
    return "%s::geometry" % q(("SRID=%d;" % srid if srid else "") + w)


def num(hi=180.0):
    k = RND.randint(0, 3)
    if k == 0:
        return str(RND.randint(-int(hi), int(hi)))
    return repr(round(RND.uniform(-hi, hi), RND.choice((1, 4, 6, 9, 13))))


def rnd_wkt(dims=None, hi=180.0):
    dims = dims or RND.choice(["", "", "Z", "M", "ZM"])
    n = 2 + len(dims)

    def p():
        return " ".join(num(hi if i < 2 else 1000.0) for i in range(n))

    def seq(k):
        return ",".join(p() for _ in range(k))

    def ring():
        pts = [p() for _ in range(RND.randint(3, 6))]
        return "(%s)" % ",".join(pts + [pts[0]])

    tag = " %s " % dims if dims else ""
    t = RND.randint(0, 6)
    if t == 0:
        return "POINT%s(%s)" % (tag, p())
    if t == 1:
        return "LINESTRING%s(%s)" % (tag, seq(RND.randint(2, 12)))
    if t == 2:
        return "POLYGON%s(%s)" % (tag, ",".join(ring() for _ in range(RND.randint(1, 3))))
    if t == 3:
        return "MULTIPOINT%s(%s)" % (tag, ",".join("(%s)" % p() for _ in range(RND.randint(1, 5))))
    if t == 4:
        return "MULTILINESTRING%s(%s)" % (tag, ",".join("(%s)" % seq(RND.randint(2, 5)) for _ in range(3)))
    if t == 5:
        return "MULTIPOLYGON%s(%s)" % (tag, ",".join("(%s)" % ring() for _ in range(2)))
    return "GEOMETRYCOLLECTION%s(POINT%s(%s),LINESTRING%s(%s))" % (tag, tag, p(), tag, seq(3))


def arg(v):
    return "NULL" if v is None else str(v).lower() if isinstance(v, bool) else str(v)


def gen_twkb():
    out = []
    for w in CATALOG:
        g = geom(w)
        out.append("SELECT ST_AsTWKB(%s);" % g)
        for a in ("5", "-2", "2,1,1,true,true", "7,7,7,false,true", "0,0,0,true,false"):
            out.append("SELECT ST_AsTWKB(%s, %s);" % (g, a))
        for a in ("", ",4", ",3,2,2,true,true"):
            out.append("SELECT ST_GeomFromTWKB(ST_AsTWKB(%s%s));" % (g, a))
            out.append("SELECT ST_GeomFromTWKB(ST_AsTWKB(%s%s))::box3d, ST_MemSize(ST_GeomFromTWKB(ST_AsTWKB(%s%s)));"
                       % (g, a, g, a))
    for a in ("8", "-8", "NULL", "300", "-300", "0,8", "0,-1", "0,0,8", "0,0,-1", "NULL,NULL,NULL,NULL,NULL"):
        for w in ("POINT ZM (1 2 3 4)", "POINT(1 2)", "LINESTRING M (1 2 3,4 5 6)"):
            out.append("SELECT ST_AsTWKB(%s, %s);" % (geom(w), a))
    for srid in (4326, 3857, 32718, 4269, 4267, 999999):
        out.append("SELECT ST_AsTWKB(%s);" % geom("POINT(-77.123456789 -12.5)", srid))
        out.append("SELECT ST_AsTWKB(%s, 2);" % geom("POINT(-77.123456789 -12.5)", srid))
    out.append("SELECT ST_AsTWKB(NULL::geometry);")
    for _ in range(600):
        a = [RND.choice([None, -3, 0, 1, 2, 5, 7]), RND.choice([None, 0, 3, 7]), RND.choice([None, 0, 3, 7]),
             RND.choice([None, True, False]), RND.choice([None, True, False])]
        a = a[: RND.randint(0, 5)]
        w = rnd_wkt()
        call = "ST_AsTWKB(%s)" % ", ".join([geom(w)] + [arg(v) for v in a])
        out.append("SELECT %s;" % call)
        if RND.random() < 0.5:
            out.append("SELECT ST_AsEWKT(ST_GeomFromTWKB(%s)), ST_GeomFromTWKB(%s);" % (call, call))
    # arreglo + identificadores
    groups = [
        ["POINT(1 1)", "POINT(2 2)"], ["LINESTRING(0 0,1 1)", "LINESTRING(2 2,3 3)"],
        ["POLYGON((0 0,1 0,1 1,0 0))", "POLYGON EMPTY"], ["POINT(1 1)", "LINESTRING(2 2,3 3)"],
        ["POINT(1 1)", "POINT EMPTY"], ["POINT EMPTY", "POINT EMPTY"], ["MULTIPOINT((1 1))", "MULTIPOINT((2 2))"],
        ["TRIANGLE((0 0,0 3,3 0,0 0))"], ["CIRCULARSTRING(0 0,1 1,2 0)"], ["POINT Z (1 1 1)", "POINT Z (2 2 2)"],
        ["POINT Z (1 1 1)", "POINT(2 2)"], ["GEOMETRYCOLLECTION(POINT(1 1))", "POINT(3 3)"], ["LINESTRING EMPTY"],
    ]
    for gs in groups:
        arr = "ARRAY[%s]" % ",".join(geom(w) for w in gs)
        ids = "ARRAY[%s]::bigint[]" % ",".join(str(100 - 7 * i) for i in range(len(gs)))
        out.append("SELECT ST_AsTWKB(%s, %s);" % (arr, ids))
        out.append("SELECT ST_AsTWKB(%s, %s, 2, 1, 1, true, true);" % (arr, ids))
        out.append("SELECT ST_GeomFromTWKB(ST_AsTWKB(%s, %s, 3, NULL, NULL, false, true));" % (arr, ids))
    out.append("SELECT ST_AsTWKB(ARRAY[%s, NULL, %s], ARRAY[1,2,3]::bigint[]);" % (geom("POINT(1 1)"), geom("POINT(2 2)")))
    out.append("SELECT ST_AsTWKB(ARRAY[%s, %s], ARRAY[NULL,9223372036854775807]::bigint[]);"
               % (geom("POINT(1 1)", 4326), geom("POINT(2 2)", 4326)))
    out.append("SELECT ST_AsTWKB(ARRAY[NULL::geometry], ARRAY[1]::bigint[]);")
    out.append("SELECT ST_AsTWKB(ARRAY[]::geometry[], ARRAY[]::bigint[]);")
    out.append("SELECT ST_AsTWKB(ARRAY[%s], ARRAY[1,2]::bigint[]);" % geom("POINT(1 1)"))
    out.append("SELECT ST_AsTWKB(NULL::geometry[], ARRAY[1]::bigint[]);")
    out.append("SELECT ST_AsTWKB(ARRAY[%s], NULL::bigint[]);" % geom("POINT(1 1)"))
    # entradas binarias truncadas y alteradas (nunca anillos ni conteos enormes)
    blobs = [
        "", "01", "0100", "010002", "01000204", "0110", "0210", "0200", "020000", "02000102", "0300", "030000",
        "03000100", "0300010102 02", "0300010402020000", "04000200", "0700020100020201000404", "0800", "0900",
        "010802", "01080300020406", "01087f00020406", "e1000204", "11000204", "f1000204", "01010204040602040204",
        "01020204 04", "0104010204", "04040201020204 0202", "0200 0102 0202", "0208030202020202020202",
        "01030504000400020 4", "011302000204", "0312 00", "01080102040680",
    ]
    for b in blobs:
        h = b.replace(" ", "")
        if len(h) % 2:
            continue
        out.append("SELECT ST_AsEWKT(ST_GeomFromTWKB('\\x%s'::bytea)), ST_GeomFromTWKB('\\x%s'::bytea);" % (h, h))
    out.append("SELECT ST_GeomFromTWKB(NULL);")
    return out


def gen_geohash():
    out = []
    pts = ["POINT(0 0)", "POINT(-126 48)", "POINT(-126.000000001 48.999999999)", "POINT(180 90)",
           "POINT(-180 -90)", "POINT(181 0)", "POINT(0 -91)", "POINT EMPTY",
           "LINESTRING(-126 48,-126.1 48.1)", "LINESTRING(-180 -90,180 90)", "LINESTRING(1 1,1 1)",
           "POLYGON((10.1 10.1,10.2 10.1,10.2 10.2,10.1 10.1))", "MULTIPOINT((23 41),(23.0001 41.0001))",
           "GEOMETRYCOLLECTION EMPTY", "LINESTRING(1e300 0,0 0)", "CIRCULARSTRING(0 0,1 1,2 0)",
           "POINT Z (5 6 7)", "LINESTRING(90 45,90.0000001 45.0000001)"]
    for w in pts:
        for g in (geom(w), geom(w, 4326), "%s::geography" % q(w)):
            out.append("SELECT ST_GeoHash(%s);" % g)
            out.append("SELECT ST_GeoHash(%s, %d);" % (g, RND.randint(1, 25)))
        for a in ("0", "-1", "1", "100", "NULL"):
            out.append("SELECT ST_GeoHash(%s, %s);" % (geom(w), a))
    out.append("SELECT ST_GeoHash(%s);" % geom("POINT(1000 0)", 3857))
    out.append("SELECT ST_GeoHash(%s, 10);" % geom("POINT(10 10)", 3857))
    for _ in range(400):
        x, y = RND.uniform(-180, 180), RND.uniform(-90, 90)
        d = 10.0 ** RND.randint(-10, 1)
        w = RND.choice(["POINT(%r %r)" % (x, y),
                        "LINESTRING(%r %r,%r %r)" % (x, y, max(-180, x - d), max(-90, y - d))])
        out.append("SELECT ST_GeoHash(%s);" % geom(w))
        out.append("SELECT ST_GeoHash(%s::geography, %d);" % (q(w), RND.randint(0, 22)))
    base = "0123456789bcdefghjkmnpqrstuvwxyz"
    hashes = ["", "9qqj7nmxncgyy4d0dbxqz0", "c0w8n9fz", "S000", "a", "9qa", "u4pruydqqvj", "zzzzzzzzzzzz", "0",
              " 9q", "9q ", "ñ", "ezs42"]
    hashes += ["".join(RND.choice(base) for _ in range(RND.randint(1, 24))) for _ in range(120)]
    for h in hashes:
        for f in ("ST_Box2dFromGeoHash", "ST_PointFromGeoHash", "ST_GeomFromGeoHash"):
            out.append("SELECT %s(%s);" % (f, q(h)))
        out.append("SELECT ST_Box2dFromGeoHash(%s, %d);" % (q(h), RND.randint(-2, 15)))
        out.append("SELECT ST_AsEWKT(ST_PointFromGeoHash(%s, %d));" % (q(h), RND.randint(-2, 15)))
        out.append("SELECT ST_AsEWKT(ST_GeomFromGeoHash(%s, %d));" % (q(h), RND.randint(0, 15)))
    for f in ("ST_Box2dFromGeoHash", "ST_PointFromGeoHash", "ST_GeomFromGeoHash"):
        out.append("SELECT %s(NULL);" % f)
        out.append("SELECT %s('9qq', NULL);" % f)
    return out


def gen_polyline():
    out = []
    for w in CATALOG:
        out.append("SELECT ST_AsEncodedPolyline(%s);" % geom(w, 4326))
        out.append("SELECT ST_AsEncodedPolyline(%s, 7);" % geom(w, 4326))
    for p in ("0", "1", "3", "5", "6", "-1", "9", "12", "30", "NULL"):
        g = geom("LINESTRING(-120.2 38.5,-120.95 40.7,-126.453 43.252)", 4326)
        out.append("SELECT ST_AsEncodedPolyline(%s, %s);" % (g, p))
        out.append("SELECT ST_AsEWKT(ST_LineFromEncodedPolyline('_p~iF~ps|U_ulLnnqC_mqNvxq`@', %s));" % p)
    for srid in (None, 3857, 4269):
        out.append("SELECT ST_AsEncodedPolyline(%s);" % geom("LINESTRING(0 0,1 1)", srid))
    for _ in range(300):
        pts = ",".join("%s %s" % (num(180), num(90)) for _ in range(RND.randint(2, 15)))
        prec = RND.choice([5, 5, 6, 7, 3])
        g = geom("LINESTRING(%s)" % pts, 4326)
        out.append("SELECT ST_AsEncodedPolyline(%s, %d);" % (g, prec))
        e = "ST_AsEncodedPolyline(%s, %d)" % (g, prec)
        out.append("SELECT ST_LineFromEncodedPolyline(%s, %d)::box2d, ST_LineFromEncodedPolyline(%s, %d);"
                   % (e, prec, e, prec))
    # textos arbitrarios bien terminados (el último trozo cierra el número)
    for _ in range(200):
        chunks = []
        for _ in range(RND.randint(1, 4) * 2):
            chunks.append("".join(chr(RND.randint(95, 126)) for _ in range(RND.randint(0, 4)))
                          + chr(RND.randint(63, 94)))
        out.append("SELECT ST_AsEWKT(ST_LineFromEncodedPolyline(%s));" % q("".join(chunks)))
    for t in ("", "??", "????", "_p~iF~ps|U"):
        out.append("SELECT ST_LineFromEncodedPolyline(%s), ST_LineFromEncodedPolyline(%s)::box2d;" % (q(t), q(t)))
    out.append("SELECT ST_LineFromEncodedPolyline(NULL);")
    out.append("SELECT ST_AsEncodedPolyline(NULL);")
    return out


FORMATS = [
    "", "D°M'S.SSS\"C", "D°M.MMM'C", "D.DDDDDD°C", "DD MM SS", "DDD°MM'SS.SSSS\"", "D", "DD.D", "C D M S",
    "D degrees, M minutes, S seconds to the C", "D°M'S\"", "M", "S", "DS", "D S", "D D", "D M M", "D M S S",
    "C D C", "D.M.S", "...D", "x.y D", "D C", "CD", "DC", "DDDDDDDDDD.DDDDDDDDDD", "D.M", "D. M. S.",
    "Dé M° S€ C", "D é", "é", "D €x", "D MM.MMMMM S", "DM", "DMS", "DMSC", "MD", "SMD", "abc", "D.DD.D",
    "D°M'S.S\"C ", "ñDñ",
]


def gen_latlon():
    out = []
    pts = ["POINT(0 0)", "POINT(-3.2342342 -2.32498)", "POINT(-302.2342342 -792.32498)", "POINT(100 91)",
           "POINT(100 -91)", "POINT(0 270)", "POINT(0 -270.5)", "POINT(540 45)", "POINT(-180 -90)",
           "POINT(180 90)", "POINT(59.9999999 29.9999999)", "POINT(-0.0000001 -0.0000001)", "POINT(1.5 2.25)",
           "POINT Z (1 2 3)", "POINT(10000000 5)"]
    for w in pts:
        out.append("SELECT ST_AsLatLonText(%s);" % geom(w))
        for f in FORMATS:
            out.append("SELECT ST_AsLatLonText(%s, %s);" % (geom(w), q(f)))
    for _ in range(600):
        w = "POINT(%s %s)" % (num(500), num(400))
        f = RND.choice(["D°M'S.SSS\"C", "D°M'S\"C", "D M.M C", "D.DDD", "DD°MM'SS\"C", "D M S.SSSSSS", "D M S.S"])
        out.append("SELECT ST_AsLatLonText(%s, %s);" % (geom(w), q(f)))
    for w in ("POINT EMPTY", "LINESTRING(0 0,1 1)", "MULTIPOINT((0 0))", "POINT(NaN 0)", "POINT(0 Infinity)",
              "POINT Z (0 0 NaN)", "POINT M (0 0 Infinity)", "GEOMETRYCOLLECTION EMPTY"):
        out.append("SELECT ST_AsLatLonText(%s);" % geom(w))
    for f in ("D" * 1025, "x" * 1100, "D" * 1023, "D M" + "M" * 1100):
        out.append("SELECT ST_AsLatLonText(%s, %s);" % (geom("POINT(1 2)"), q(f)))
    out.append("SELECT ST_AsLatLonText(NULL::geometry);")
    out.append("SELECT ST_AsLatLonText(%s, NULL);" % geom("POINT(1 2)"))
    return out


def write(name, lines):
    with open(os.path.join(OUT, name), "w") as f:
        f.write("-- generado por gen_compact.py\n")
        for ln in lines:
            assert "\n" not in ln
            f.write(ln + "\n")
    print("%-28s %5d" % (name, len(lines)))


write("fmt_twkb.sql", gen_twkb())
write("fmt_geohash.sql", gen_geohash())
write("fmt_polyline.sql", gen_polyline())
write("fmt_latlon.sql", gen_latlon())
