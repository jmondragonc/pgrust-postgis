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


if __name__ == "__main__":
    afin()
    wrapx()
