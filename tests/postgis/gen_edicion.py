#!/usr/bin/env python3
"""Genera tests/postgis/cases/edicion_*.sql (una consulta por línea).

Familia «edición, transformaciones afines e información»: catálogo de todos los
tipos (con vacíos, Z/M, SRID y curvas), geometrías pseudoaleatorias (semilla
fija), NULL, errores y argumentos límite. De cada geometría devuelta se compara
el EWKB (texto) y `ST_MemSize` (delata si lleva caja).
"""
import os
import random

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "cases")

SQUARE = "0 0,0 4,4 4,4 0,0 0"
HOLE = "1 1,2 1,2 2,1 2,1 1"

GEOMS = [
    "POINT EMPTY", "POINT(0 0)", "POINT(-170 10)", "POINT(190 -5)", "POINT Z (1 2 3)", "POINT M (4 5 6)",
    "POINT ZM (-1 -2 -3 -4)", "SRID=4326;POINT(181 45)", "POINT(1e300 -1e-300)", "POINT(10 10)",
    "MULTIPOINT EMPTY", "MULTIPOINT((0 0))", "MULTIPOINT((0 0),EMPTY,(5 5))", "MULTIPOINT Z ((-1 0 1),(200 1 2))",
    "LINESTRING EMPTY", "LINESTRING(0 0,1 1)", "LINESTRING(0 0,1 1,2 0)", "LINESTRING(-10 0,10 0,10 10,-10 10)",
    "LINESTRING Z (0 0 1,5 5 2,10 0 3)", "LINESTRING M (0 0 7,3 0 8,3 3 9)", "LINESTRING ZM (0 0 1 2,3 4 5 6)",
    "SRID=4326;LINESTRING(170 0,190 10,200 0)", "LINESTRING(0 0,0 0)", "LINESTRING(0 0,10 0,10 10,0 10,0 0)",
    "LINESTRING(0.1 0.2,0.3 0.4,0.5 0.1)", "LINESTRING(5 0,5 10)",
    "MULTILINESTRING EMPTY", "MULTILINESTRING((0 0,1 1))", "MULTILINESTRING((0 0,3 3),(5 5,6 6,7 5))",
    "MULTILINESTRING(EMPTY,(1 1,8 8))",
    "POLYGON EMPTY", "POLYGON((%s))" % SQUARE, "POLYGON((%s),(%s))" % (SQUARE, HOLE),
    "POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,2 1,1 1))",
    "POLYGON Z ((0 0 1,0 4 2,4 4 3,4 0 4,0 0 1))", "SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))",
    "POLYGON((0 0,10 0,10 10,8 10,8 2,2 2,2 10,0 10,0 0))",
    "MULTIPOLYGON EMPTY", "MULTIPOLYGON(((%s)),((10 10,10 12,12 12,12 10,10 10)))" % SQUARE,
    "MULTIPOLYGON(EMPTY,((0 0,1 0,1 1,0 0)))",
    "TRIANGLE((0 0,0 3,3 0,0 0))", "TRIANGLE((0 0,3 0,0 3,0 0))", "TRIANGLE EMPTY",
    "TIN(((0 0,0 1,1 0,0 0)),((1 0,0 1,1 1,1 0)))", "TIN EMPTY",
    "POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 0,1 0 0,0 0 0)),((0 0 0,0 0 1,0 1 1,0 1 0,0 0 0)))",
    "POLYHEDRALSURFACE EMPTY",
    "GEOMETRYCOLLECTION EMPTY", "GEOMETRYCOLLECTION(POINT(1 1),LINESTRING(0 0,9 9),POLYGON((%s)))" % SQUARE,
    "GEOMETRYCOLLECTION(POINT EMPTY,MULTIPOINT((3 3)),GEOMETRYCOLLECTION(LINESTRING(0 0,8 1,9 9)))",
    "GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)",
    "CIRCULARSTRING(0 0,1 1,2 0)", "CIRCULARSTRING EMPTY", "COMPOUNDCURVE(CIRCULARSTRING(0 0,1 1,2 0),(2 0,3 0,4 4))",
    "COMPOUNDCURVE((0 0,1 1),(1 1,2 2))", "CURVEPOLYGON(CIRCULARSTRING(0 0,4 0,4 4,0 4,0 0),(1 1,2 1,2 2,1 1))",
    "CURVEPOLYGON((0 0,0 5,5 5,0 0))", "MULTICURVE((0 0,5 5),CIRCULARSTRING(4 0,4 4,8 4))",
    "MULTISURFACE(((0 0,0 1,1 1,0 0)),CURVEPOLYGON(CIRCULARSTRING(3 3,4 4,5 3,4 2,3 3)))",
]


def q(s):
    return "'%s'::geometry" % s


def show(expr):
    return "SELECT g::text, ST_MemSize(g) FROM (SELECT %s AS g OFFSET 0) q" % expr


def write(name, lines):
    with open(os.path.join(OUT, name), "w") as f:
        f.write("-- generado por gen_edicion.py\n")
        for l in lines:
            assert "\n" not in l
            f.write(l + "\n")
    print("%-28s %5d" % (name, len(lines)))


def rnd_coords(r, n, dims, lo=-20, hi=20):
    def c():
        return str(r.randint(lo, hi)) if r.random() < 0.6 else repr(round(r.uniform(lo, hi), r.choice((1, 3, 15))))
    return [" ".join(c() for _ in range(dims)) for _ in range(n)]


def rnd_geom(r, lo=-20, hi=20):
    tag, dims = r.choice((("", 2), ("", 2), (" Z", 3), (" M", 3), (" ZM", 4)))
    k = r.randint(0, 6)
    p = lambda n: rnd_coords(r, n, dims, lo, hi)

    def ring():
        a = p(r.randint(3, 6))
        return "(%s)" % ",".join(a + [a[0]])

    def line():
        return "(%s)" % ",".join(p(r.randint(2, 7)))
    if k == 0:
        return "POINT%s (%s)" % (tag, p(1)[0])
    if k == 1:
        return "LINESTRING%s %s" % (tag, line())
    if k == 2:
        return "POLYGON%s (%s)" % (tag, ",".join(ring() for _ in range(r.randint(1, 3))))
    if k == 3:
        return "MULTIPOINT%s (%s)" % (tag, ",".join("(%s)" % x for x in p(r.randint(1, 5))))
    if k == 4:
        return "MULTILINESTRING%s (%s)" % (tag, ",".join(line() for _ in range(r.randint(1, 3))))
    if k == 5:
        return "MULTIPOLYGON%s (%s)" % (tag, ",".join("(%s)" % ring() for _ in range(r.randint(1, 3))))
    return "GEOMETRYCOLLECTION%s (POINT%s (%s),LINESTRING%s %s)" % (tag, tag, p(1)[0], tag, line())


def rnd_simple_line(r):
    n = r.randint(2, 6)
    xs = sorted(r.sample(range(-20, 21), n))
    if r.random() < 0.5:
        xs.reverse()
    return "LINESTRING(%s)" % ",".join("%d %d" % (x, r.randint(-9, 9)) for x in xs)


def rnd_convex(r):
    x, y = r.randint(-15, 5), r.randint(-9, 9)
    w, h = r.randint(1, 15), r.randint(1, 8)
    return "POLYGON((%d %d,%d %d,%d %d,%d %d,%d %d))" % (x, y, x + w, y, x + w + 1, y + h, x, y + h, x, y)


def afin():
    r = random.Random(20261)
    geoms = GEOMS + [rnd_geom(r) for _ in range(60)]
    out = []
    for g in geoms:
        a = q(g)
        out += [show(e % a) for e in (
            "ST_Affine(%s,2,0.5,0,-1,3,0,0,0,1,7,-2,0)",
            "ST_Affine(%s,1,2,3,4,5,6,7,8,9,10,11,12)",
            "ST_Affine(%s,0.1,0.2,0.3,0.4,0.5,0.6)",
            "ST_Translate(%s,1.5,-2)", "ST_Translate(%s,1,2,3)",
            "ST_Scale(%s,2,-3)", "ST_Scale(%s,0.5,0.25,4)",
            "ST_Scale(%s,'POINT ZM (2 3 4 5)'::geometry)",
            "ST_Scale(%s,'POINT M (2 3 5)'::geometry,'SRID=4326;POINT(1 1)'::geometry)",
            "ST_Scale(%s,'POINT(2 3)'::geometry,'POINT Z (1 1 1)'::geometry)",
            "ST_Rotate(%s,0.7)", "ST_Rotate(%s,pi()/2,3,4)", "ST_Rotate(%s,1.1,'POINT(2 -1)'::geometry)",
            "ST_RotateX(%s,0.3)", "ST_RotateY(%s,0.4)", "ST_RotateZ(%s,0.5)",
            "ST_TransScale(%s,1,2,3,4)", "ST_SwapOrdinates(%s,'xy')", "ST_ShiftLongitude(%s)",
        )]
        out += [show("ST_SwapOrdinates(%s,'%s')" % (a, o)) for o in ("yz", "XM", "zm", "xx", "mm")]
    bad = q("LINESTRING(0 0,1 1)")
    out += [
        show("ST_SwapOrdinates(%s,'x')" % bad), show("ST_SwapOrdinates(%s,'xyz')" % bad),
        show("ST_SwapOrdinates(%s,'ax')" % bad), show("ST_SwapOrdinates(%s,'xq')" % bad),
        show("ST_SwapOrdinates(%s,'')" % bad),
        show("ST_Scale(%s,'LINESTRING(1 1,2 2)'::geometry)" % bad),
        show("ST_Scale(%s,'POINT(1 1)'::geometry,'LINESTRING(1 1,2 2)'::geometry)" % bad),
        show("ST_Scale(%s,'POINT(2 2)'::geometry,NULL::geometry)" % bad),
        show("ST_Scale(%s,NULL::geometry)" % bad), show("ST_Affine(NULL::geometry,1,0,0,1,0,0)"),
        show("ST_Translate(%s,NULL,1)" % bad), show("ST_Translate(%s,'NaN','Infinity')" % bad),
        show("ST_Scale(%s,1e308,1e308)" % bad),
        "SELECT ST_Affine(%s,1,0,0,1,1,1) && 'POINT(1 1)'::geometry, ST_Affine(%s,1,0,0,1,10,10) && 'POINT(10 10)'::geometry" % (bad, bad),
    ]
    write("edicion_afin.sql", out)


def wrapx():
    r = random.Random(20262)
    out = []
    geoms = [g for g in GEOMS]
    for g in geoms:
        for cut, move in ((0, 360), (2, -10), (5, 0), (100, 20), (-100, -20), (1, 10), (4, -4)):
            out.append(show("ST_WrapX(%s,%s,%s)" % (q(g), cut, move)))
    for _ in range(500):
        k = r.randint(0, 4)
        if k == 0:
            g = rnd_simple_line(r)
        elif k == 1:
            g = rnd_convex(r)
        elif k == 2:
            g = "MULTILINESTRING(%s,%s)" % (rnd_simple_line(r)[10:], rnd_simple_line(r)[10:])
        elif k == 3:
            g = "GEOMETRYCOLLECTION(%s,%s,POINT(%d 1))" % (rnd_simple_line(r), rnd_convex(r), r.randint(-20, 20))
        else:
            g = rnd_geom(r)
        if r.random() < 0.3:
            g = "SRID=4326;" + g
        cut = r.choice((0, 1, -3, 5.5, 10))
        move = r.choice((-30, -7.5, 7.5, 30, 360))
        e = "ST_WrapX(%s,%s,%s)" % (q(g), cut, move)
        out.append(show(e))
        out.append("SELECT g && 'POINT(%d 0)'::geometry, g && 'POINT(%d 3)'::geometry FROM (SELECT %s AS g OFFSET 0) q"
                   % (r.randint(-30, 30), r.randint(-30, 30), e))
    out += [show("ST_WrapX(%s,0,NULL)" % q("POINT(1 1)")),
            show("ST_WrapX(%s,'NaN',1)" % q("POINT(1 1)")),
            show("ST_WrapX(%s,0,'NaN')" % q("POINT(1 1)")),
            show("ST_WrapX(%s,1,1)" % q("LINESTRING(1 0,1 5)")),
            show("ST_WrapX(%s,2,-1)" % q("POLYGON((0 0,4 4,4 0,0 4,0 0))"))]
    write("edicion_wrapx.sql", out)


def edit():
    r = random.Random(20263)
    geoms = GEOMS + [rnd_geom(r) for _ in range(60)]
    geoms += ["SRID=4326;" + g for g in GEOMS[14:30]]
    out = []
    one = (
        "ST_ForceRHR(%s)", "ST_ForcePolygonCW(%s)", "ST_ForcePolygonCCW(%s)", "ST_ForceSFS(%s)",
        "ST_ForceSFS(%s,'1.2')", "ST_ForceSFS(%s,'1.1')", "ST_ForceCurve(%s)", "ST_Points(%s)",
        "ST_CurveN(%s,1)", "ST_CurveN(%s,2)", "ST_CurveN(%s,0)", "ST_Segmentize(%s,0.9)",
        "ST_Segmentize(%s,4)", "ST_Segmentize(%s,1e300)", "ST_QuantizeCoordinates(%s,1)",
        "ST_QuantizeCoordinates(%s,-2,3)", "ST_QuantizeCoordinates(%s,7,NULL,2,0)",
        "ST_QuantizeCoordinates(%s,40)",
    )
    for g in geoms:
        a = q(g)
        out += [show(e % a) for e in one]
        out += ["SELECT %s" % (e % a) for e in (
            "ST_IsPolygonCW(%s)", "ST_IsPolygonCCW(%s)", "ST_HasArc(%s)", "ST_NumCurves(%s)", "ST_Summary(%s)")]
    for g in geoms[:40]:
        out.append("SELECT ST_Summary('%s'::geography)" % g)

    lines = [g for g in geoms if "LINESTRING" in g.split("(")[0] and not g.startswith("MULTI")]
    lines += ["LINESTRING(0 0,1 1,2 2)", "SRID=4326;LINESTRING M (0 0 1,1 1 2,2 2 3,3 3 4)"]
    pts = ["POINT(7 8)", "POINT Z (7 8 9)", "POINT M (7 8 9)", "POINT ZM (7 8 9 10)", "POINT EMPTY",
           "SRID=4326;POINT(1 1)"]
    for l in lines:
        a = q(l)
        for p in pts:
            b = q(p)
            out.append(show("ST_AddPoint(%s,%s)" % (a, b)))
            for w in (-2, -1, 0, 1, 3, 100):
                out.append(show("ST_AddPoint(%s,%s,%d)" % (a, b, w)))
            for w in (-5, -2, -1, 0, 1, 100):
                out.append(show("ST_SetPoint(%s,%d,%s)" % (a, w, b)))
        for w in (-1, 0, 1, 2, 3, 100):
            out.append(show("ST_RemovePoint(%s,%d)" % (a, w)))
    for g in geoms[::5]:
        out += [show("ST_AddPoint(%s,'POINT(1 1)')" % q(g)), show("ST_AddPoint('LINESTRING(0 0,1 1)',%s)" % q(g)),
                show("ST_RemovePoint(%s,0)" % q(g)), show("ST_SetPoint(%s,0,'POINT(1 1)')" % q(g)),
                show("ST_SetPoint('LINESTRING(0 0,1 1)',0,%s)" % q(g)),
                show("ST_Scroll(%s,'POINT(0 0)')" % q(g))]

    rings = ["LINESTRING(0 0,1 0,1 1,0 1,0 0)", "LINESTRING Z (0 0 1,1 0 2,1 1 3,0 0 1)",
             "LINESTRING M (0 0 1,1 0 2,1 1 3,0 0 1)", "LINESTRING ZM (0 0 1 2,1 0 2 3,1 1 3 4,0 0 1 2)",
             "SRID=4326;LINESTRING(0 0,5 0,5 5,0 0)", "LINESTRING(0 0,1 1)", "LINESTRING(0 0,0 0)",
             "LINESTRING EMPTY"]
    for l in rings:
        for p in ("POINT(0 0)", "POINT(1 0)", "POINT(1 1)", "POINT Z (1 0 2)", "POINT Z (1 1 3)", "POINT M (1 0 2)",
                  "POINT M (1 0 0)", "POINT ZM (1 0 2 3)", "POINT(9 9)", "POINT EMPTY", "LINESTRING(0 0,1 1)"):
            out.append(show("ST_Scroll(%s,%s)" % (q(l), q(p))))

    for a in ("1,2,3", "'NaN','Infinity',0", "1e308,-1e308,1e-320", "NULL,1,1"):
        out.append(show("ST_MakePointM(%s)" % a))
    line = q("LINESTRING(0 0,10 0)")
    for d in ("0", "-1", "'NaN'", "3", "2.5", "NULL", "1e-12"):
        out.append(show("ST_Segmentize(%s,%s)" % (line, d)))
        out.append(show("ST_Segmentize(%s,%s)" % (q("POINT(1 1)"), d)))
        if d != "1e-12":
            out.append(show("ST_Segmentize(%s,%s)" % (q("LINESTRING EMPTY"), d)))
    out += [show("ST_QuantizeCoordinates(NULL::geometry,1)"), show("ST_QuantizeCoordinates(%s,NULL)" % line),
            show("ST_QuantizeCoordinates(%s,2147483647)" % line), show("ST_QuantizeCoordinates(%s,-2147483648)" % line),
            show("ST_QuantizeCoordinates(%s,3)" % q("LINESTRING(0.123456789 -9.87654321,1e-30 1e30,'NaN' 'Infinity')")),
            show("ST_Points(NULL)"), "SELECT ST_Summary(NULL::geometry)"]
    write("edicion_edit.sql", out)


def simplify():
    r = random.Random(20264)
    geoms = GEOMS + [rnd_geom(r) for _ in range(150)]
    out = []
    for g in geoms:
        a = q(g)
        out += [show(e % a) for e in (
            "ST_ChaikinSmoothing(%s)", "ST_ChaikinSmoothing(%s,2,true)", "ST_ChaikinSmoothing(%s,3,false)",
            "ST_SimplifyVW(%s,0)", "ST_SimplifyVW(%s,5)", "ST_SimplifyVW(%s,60)", "ST_SimplifyVW(%s,1e20)",
            "ST_RemoveSmallParts(%s,3,3)", "ST_RemoveSmallParts(%s,15,0)", "ST_RemoveSmallParts(%s,0,25)",
            "ST_RemoveIrrelevantPointsForView(%s,'BOX(-5 -5,5 5)'::box2d)",
            "ST_RemoveIrrelevantPointsForView(%s,'BOX(-5 -5,5 5)'::box2d,true)",
            "ST_RemoveIrrelevantPointsForView(%s,'BOX(2 1,12 3)'::box2d)",
            "ST_RemoveIrrelevantPointsForView(%s,'BOX(2 1,12 3)'::box2d,true)",
            "ST_RemoveIrrelevantPointsForView(%s,'BOX(100 100,101 101)'::box2d,true)",
        )]
        # ST_SetEffectiveArea con M nueva: en C las partes demasiado cortas
        # quedan sin M dentro de una colección (memoria corrupta).
        if not g.startswith(("MULTILINESTRING", "GEOMETRYCOLLECTION")):
            out += [show("ST_SetEffectiveArea(%s)" % a), show("ST_SetEffectiveArea(%s,5)" % a)]
        out.append(show("ST_SetEffectiveArea(%s,5,0)" % a))
    # anillos y líneas largas alrededor de la vista
    for i in range(1500):
        kind = r.choice(("LINESTRING", "POLYGON", "MULTILINESTRING", "MULTIPOLYGON"))

        def pts(closed):
            v = ["%d %d" % (r.choice((-9, -5, -2, 0, 2, 5, 9)), r.choice((-9, -5, -2, 0, 2, 5, 9)))
                 for _ in range(r.randint(3, 10))]
            if closed:
                v.append(v[0])
            return "(%s)" % ",".join(v)
        if kind == "LINESTRING":
            g = kind + pts(False)
        elif kind == "POLYGON":
            g = "%s(%s)" % (kind, ",".join(pts(True) for _ in range(r.randint(1, 3))))
        elif kind == "MULTILINESTRING":
            g = "%s(%s)" % (kind, ",".join(pts(False) for _ in range(r.randint(1, 3))))
        else:
            g = "%s(%s)" % (kind, ",".join("(%s)" % pts(True) for _ in range(r.randint(1, 3))))
        a = q(g)
        out.append(show("ST_RemoveIrrelevantPointsForView(%s,'BOX(-3 -3,3 3)'::box2d,%s)"
                        % (a, r.choice(("true", "false")))))
        k = i % 3
        if k == 0:
            out.append(show("ST_SimplifyVW(%s,%d)" % (a, r.randint(0, 40))))
        elif k == 1 and kind != "MULTILINESTRING":
            out.append(show("ST_SetEffectiveArea(%s,%d)" % (a, r.randint(-1, 40))))
        else:
            out.append(show("ST_ChaikinSmoothing(%s,%d,%s)" % (a, r.randint(1, 3), r.choice(("true", "false")))))
    line = q("LINESTRING(0 0,1 5,2 0,3 5,4 0)")
    for n in ("0", "6", "-1", "NULL", "5"):
        out.append(show("ST_ChaikinSmoothing(%s,%s)" % (line, n)))
        out.append(show("ST_ChaikinSmoothing(%s,%s)" % (q("POINT(1 1)"), n)))
    out += [show("ST_RemoveSmallParts(%s,NULL,1)" % line), show("ST_RemoveSmallParts(%s,-1,-1)" % line),
            show("ST_RemoveIrrelevantPointsForView(%s,NULL)" % line),
            show("ST_SimplifyVW(%s,NULL)" % line), show("ST_SetEffectiveArea(%s,'NaN')" % line)]
    write("edicion_simplify.sql", out)


def grid():
    r = random.Random(20261222)
    out = []
    for z in (0, 1, 2, 3, 10, 30, 31, 32, -1):
        for x, y in ((0, 0), (1, 1), (-1, 0), (0, -1), (3, 7), (2**31 - 1, 0)):
            out.append(show("ST_TileEnvelope(%d,%d,%d)" % (z, x, y)))
    for _ in range(150):
        z = r.randint(0, 30)
        x, y = r.randrange(2**z), r.randrange(2**z)
        out.append(show("ST_TileEnvelope(%d,%d,%d)" % (z, x, y)))
    bounds = ["SRID=4326;LINESTRING(-180 -90,180 90)", "LINESTRING(0 0,100 100)", "POINT(1 1)", "POINT EMPTY",
              "LINESTRING(0 0,0 10)", "SRID=3857;POLYGON((-5 -5,5 -5,5 5,-5 5,-5 -5))", "LINESTRING EMPTY"]
    for b in bounds:
        for m in ("0.0", "0.1", "-0.1", "-0.5", "-0.6", "2", "'NaN'"):
            out.append(show("ST_TileEnvelope(2,1,3,%s,%s)" % (q(b), m)))
            out.append(show("ST_TileEnvelope(0,0,0,%s,%s)" % (q(b), m)))
    out.append(show("ST_TileEnvelope(1,NULL,1)"))
    origins = ["POINT(0 0)", "POINT(10.5 -3.25)", "SRID=4326;POINT(1 1)", "POINT Z (1 2 3)", "POINT EMPTY",
               "LINESTRING(0 0,1 1)"]
    sizes = ["1", "0.5", "10", "0", "-1", "1e300", "'NaN'", "1e-300"]
    for fn in ("ST_Square", "ST_Hexagon"):
        for s in sizes:
            for i, j in ((0, 0), (1, 1), (-3, 2), (2, -5), (2147483647, -2147483648)):
                out.append(show("%s(%s,%d,%d)" % (fn, s, i, j)))
        for o in origins:
            out.append(show("%s(2,1,3,%s)" % (fn, q(o))))
        for _ in range(100):
            out.append(show("%s(%r,%d,%d,%s)" % (fn, round(r.uniform(0.001, 1000), r.choice((1, 3, 12))),
                            r.randint(-1000, 1000), r.randint(-1000, 1000),
                            q("POINT(%r %r)" % (r.uniform(-500, 500), r.uniform(-500, 500))))))
        out.append(show("%s(NULL,0,0)" % fn))
    for fn in ("ST_SquareGrid", "ST_HexagonGrid"):
        def g(size, b):
            out.append("SELECT i, j, geom::text, ST_MemSize(geom) FROM %s(%s,%s)" % (fn, size, b))
        for b in GEOMS:
            g("2.5", q(b))
        for s in ("0", "-1", "1e300", "'NaN'", "3", "100", "NULL"):
            g(s, q("SRID=3857;LINESTRING(-7 -3,11 9)"))
        for _ in range(60):
            g(repr(round(r.uniform(0.7, 6), 3)), q(rnd_geom(r)))
        out.append("SELECT count(*) FROM %s(0.5,%s) g" % (fn, q("LINESTRING(0 0,30 40)")))
        out.append("SELECT i, j FROM %s(1,%s) LIMIT 3" % (fn, q("LINESTRING(0 0,1000 1000)")))
    for g in GEOMS:
        out.append("SELECT _ST_SortableHash(%s)" % q(g))
    for _ in range(400):
        out.append("SELECT _ST_SortableHash(%s)" % q(rnd_geom(r, -200, 200)))
    for srid in (4326, 3857):
        for c in ("0 0", "-180 -90", "180 90", "200 100", "20037508 -20037508", "1e300 -1e300", "1 NaN"):
            out.append("SELECT _ST_SortableHash(%s)" % q("SRID=%d;POINT(%s)" % (srid, c)))
    out.append("SELECT _ST_SortableHash(NULL::geometry)")
    write("edicion_grid.sql", out)


def casts():
    r = random.Random(20261223)
    out = []
    geoms = GEOMS + [rnd_geom(r) for _ in range(120)]
    for g in geoms:
        a = q(g)
        for t in ("point", "path", "polygon", "box", "box3d::box"):
            out.append("SELECT (%s::%s)::text" % (a, t))
        out.append("SELECT ST_AsHEXEWKB(postgis_addbbox(%s)), ST_MemSize(postgis_addbbox(%s))" % (a, a))
        out.append("SELECT ST_AsHEXEWKB(postgis_dropbbox(%s)), ST_MemSize(postgis_dropbbox(%s))" % (a, a))
        out.append("SELECT postgis_hasbbox(%s), postgis_hasbbox(postgis_addbbox(%s)), "
                   "postgis_hasbbox(postgis_dropbbox(%s))" % (a, a, a))
    natives = ["'(1,2)'::point", "'(-0,1e300)'::point", "'(NaN,Infinity)'::point",
               "'((0,0),(1,1),(1,1),(2,0))'::path", "'[(0,0),(1,1)]'::path", "'((1,1))'::path",
               "'((0,0),(1,1),(1,0))'::polygon", "'((0,0),(0,0),(4,4),(4,0),(0,0))'::polygon", "'((1,1))'::polygon",
               "'((-0,0),(1,1),(0,0))'::polygon"]
    for _ in range(60):
        pts = ",".join("(%d,%d)" % (r.randint(-3, 3), r.randint(-3, 3)) for _ in range(r.randint(1, 6)))
        natives += ["'(%s)'::path" % pts, "'(%s)'::polygon" % pts]
    for n in natives:
        out.append(show("%s::geometry" % n))
    for t in ("point", "path", "polygon", "box"):
        out.append("SELECT NULL::geometry::%s" % t)
    three = [g for g in GEOMS] + [rnd_geom(r, -6, 6) for _ in range(60)]
    boxes = ["LINESTRING(0 0,4 4)", "LINESTRING Z (0 0 0,4 4 4)", "LINESTRING(1 1,2 2)", "LINESTRING Z (1 1 1,2 2 2)",
             "POINT Z (4 4 4)", "LINESTRING Z (0 0 0,4 4 4.0000001)", "POINT(1e300 -1e300)", "POINT EMPTY"]
    for i, g in enumerate(three):
        for b in (boxes[i % len(boxes)], boxes[(i + 3) % len(boxes)], g):
            for f in ("geometry_overlaps_3d", "geometry_contains_3d", "geometry_contained_3d", "geometry_same_3d"):
                out.append("SELECT %s(%s,%s)" % (f, q(g), q(b)))
    geog = ["POINT EMPTY", "POINT(0 0)", "POINT(1 1)", "POINT(1 1.000001)", "LINESTRING(0 0,1 1)", "POINT(-170 10)",
            "POLYGON((0 0,0 1,1 1,0 0))", "MULTIPOINT((0 0),(1 1))", "LINESTRING EMPTY", "POINT Z (0 0 1)",
            "GEOMETRYCOLLECTION EMPTY", "SRID=4269;POINT(0 0)"]
    for a in geog:
        for b in geog:
            for f in ("lt", "le", "eq", "ge", "gt", "cmp"):
                out.append("SELECT geography_%s('%s'::geography,'%s'::geography)" % (f, a, b))
    vals = ",".join("('%s'::geography)" % g for g in geog[:11])
    out.append("SELECT string_agg(ST_AsText(g), ';' ORDER BY g) FROM (VALUES %s) v(g)" % vals)
    out.append("SELECT count(*) FROM (SELECT DISTINCT g FROM (VALUES %s,%s) v(g)) d" % (vals, vals))
    write("edicion_casts.sql", out)


def catalogo():
    out = []
    for f in ("version", "lib_version", "liblwgeom_version", "lib_revision", "lib_build_date", "scripts_installed",
              "scripts_released", "scripts_build_date", "svn_version", "geos_version", "geos_compiled_version",
              "libjson_version", "proj_version", "proj_compiled_version"):
        out.append("SELECT postgis_%s()" % f)
    out.append("SELECT _postgis_scripts_pgsql_version()")
    for g in GEOMS:
        out.append(show("postgis_noop(%s)" % q(g)))
        out.append(show("postgis_geos_noop(%s)" % q(g)))
    codes = [("EPSG", c) for c in ("4326", "3857", "4269", "32718", "2000", "3035", "5773", "7415", "4978", "nope",
                                   "", "99999999")]
    codes += [("ESRI", "102100"), ("ESRI", "54009"), ("IAU_2015", "49900"), ("epsg", "4326"), ("NOPE", "1")]
    for a, c in codes:
        out.append("SELECT * FROM postgis_srs('%s','%s')" % (a, c))
    for a in ("EPSG", "ESRI", "IAU_2015", "OGC", "NOPE", ""):
        out.append("SELECT count(*), md5(string_agg(c, ',')) FROM postgis_srs_codes('%s') c" % a)
    out.append("SELECT * FROM postgis_srs_codes('EPSG') LIMIT 5")
    out.append("SELECT count(*), md5(string_agg(t::text, ',')) FROM postgis_srs_all() t")
    for b in ("POINT(-77 -12)", "LINESTRING(-77 -12,-76 -11)", "POLYGON((2 48,3 48,3 49,2 49,2 48))",
              "POINT(0 0)", "POINT(179 -17)", "LINESTRING(-180 -90,180 90)"):
        out.append("SELECT auth_srid, ST_AsText(point_sw), ST_AsText(point_ne), md5(srtext || proj4text || srname) "
                   "FROM postgis_srs_search('SRID=4326;%s')" % b)
    out.append("SELECT count(*), md5(string_agg(auth_srid, ',')) FROM postgis_srs_search("
               "'SRID=3857;POINT(-8571600 -1348000)')")
    out.append("SELECT count(*), md5(string_agg(auth_srid, ',')) FROM postgis_srs_search("
               "'SRID=4326;POINT(-77 -12)','ESRI')")
    out.append("SELECT get_proj4_from_srid(4326), get_proj4_from_srid(3857), get_proj4_from_srid(0), "
               "get_proj4_from_srid(123456)")
    write("edicion_catalogo.sql", out)


if __name__ == "__main__":
    casts()
    catalogo()
    grid()
    afin()
    wrapx()
    edit()
    simplify()
