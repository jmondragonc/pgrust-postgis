#!/usr/bin/env python3
"""Genera tests/postgis/cases/medidas_lrs.sql y medidas_lrs_geog.sql
(referencia lineal: interpolar, localizar, recortar, medidas M/Z).

No se mandan al oráculo las llamadas cuyo resultado en C es memoria sin
inicializar: interpolar con repetición sobre una línea de longitud 0 y las
Z/M de puntos interpolados en geography (ver docs/postgis/deviations.md).
"""
import os
import random
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gen_relations3d import OUT  # noqa: E402

R = random.Random(20261223)


def write(name, lines):
    with open(os.path.join(OUT, name), "w") as f:
        f.write("-- generado por gen_medidas*.py\n")
        for line in lines:
            assert "\n" not in line
            f.write(line + "\n")
    print("%-28s %5d" % (name, len(lines)))


def g(w):
    return "'%s'::geometry" % w


def geo(w):
    return "'%s'::geography" % w


def q(expr):
    return "SELECT " + expr


def qt(expr):
    return "SELECT ST_AsEWKT(%s, 17)" % expr


def coord(dims, integer):
    return " ".join(str(R.randint(-4, 6)) if integer else repr(round(R.uniform(-9, 9), R.choice((1, 3, 14))))
                    for _ in range(dims))


TAGS = {"": 2, " Z ": 3, " M ": 3, " ZM ": 4}


def pts(dims, integer, lo=2, hi=6):
    out = [coord(dims, integer) for _ in range(R.randint(lo, hi))]
    if R.random() < .2:
        i = R.randrange(len(out))
        out.insert(i, out[i])
    if R.random() < .1:
        out.append(out[0])
    return out


def rline(tag, integer):
    p = pts(TAGS[tag], integer)
    if len(set(x.split(" ")[0] + " " + x.split(" ")[1] for x in p)) < 2:
        p.append(coord(TAGS[tag], False))
    return "LINESTRING%s(%s)" % (tag or "", ",".join(p))


def rmline(tag, integer):
    parts = []
    for _ in range(R.randint(1, 4)):
        parts.append("(%s)" % ",".join(pts(TAGS[tag], integer)))
    return "MULTILINESTRING%s(%s)" % (tag or "", ",".join(parts))


def ring(tag, integer):
    p = pts(TAGS[tag], integer, 3, 6)
    return "(%s)" % ",".join(p + [p[0]])


def rgeom(tag, integer, depth=0):
    d = TAGS[tag]
    k = R.randint(0, 7 if depth == 0 else 5)
    if k == 0:
        return "POINT%s(%s)" % (tag, coord(d, integer))
    if k == 1:
        return "MULTIPOINT%s(%s)" % (tag, ",".join("(%s)" % coord(d, integer) for _ in range(R.randint(1, 5))))
    if k == 2:
        return rline(tag, integer)
    if k == 3:
        return rmline(tag, integer)
    if k == 4:
        return "POLYGON%s(%s)" % (tag, ",".join(ring(tag, integer) for _ in range(R.randint(1, 2))))
    if k == 5:
        p = [coord(d, integer) for _ in range(3)]
        return "TRIANGLE%s((%s))" % (tag, ",".join(p + [p[0]]))
    if k == 6:
        return "MULTIPOLYGON%s(%s)" % (tag, ",".join("(%s)" % ring(tag, integer) for _ in range(R.randint(1, 3))))
    return "GEOMETRYCOLLECTION%s(%s)" % (tag, ",".join(rgeom(tag, integer, 1) for _ in range(R.randint(1, 3))))


FIXED_LINES = [
    "LINESTRING(0 0,10 0,10 10,20 10)", "LINESTRING Z (0 0 0,10 0 5,10 10 0)", "LINESTRING M (0 0 1,10 0 5,10 10 2)",
    "LINESTRING ZM (0 0 0 1,3 4 12 2,3 4 20 3)", "LINESTRING(1 1,1 1,1 1)", "LINESTRING(0 0,1 1)",
    "SRID=4326;LINESTRING(-77 -12,-76 -11,-75 -12.5)", "LINESTRING(0 0,0 0,2 0,2 0,4 0)",
    "LINESTRING Z (0 0 0,0 0 10)", "LINESTRING(0 0,5 0,0 0)",
]
ODD = [
    "POINT(1 1)", "POLYGON((0 0,1 0,1 1,0 0))", "MULTIPOINT((0 0),(1 1))", "LINESTRING EMPTY", "POINT EMPTY",
    "MULTILINESTRING EMPTY", "GEOMETRYCOLLECTION EMPTY", "POLYGON EMPTY", "GEOMETRYCOLLECTION(LINESTRING(0 0,1 1))",
    "CIRCULARSTRING(0 0,1 1,2 0)",
]
FRACS = ["0", "1", "0.5", "0.25", "0.1", "0.3", "0.333333333333", "0.9999999999999", "1e-3", "0.2", "0.75"]
BADF = ["-0.1", "1.1", "'NaN'", "'Infinity'", "'-Infinity'"]


def geometry_cases():
    out = []
    lines = list(FIXED_LINES)
    for i in range(260):
        lines.append(rline(R.choice(list(TAGS)), i % 3 != 0))
    for n, w in enumerate(lines):
        a = g(w)
        fr = R.sample(FRACS, 3) if n >= len(FIXED_LINES) else FRACS
        degenerate = w == "LINESTRING(1 1,1 1,1 1)" or w == "LINESTRING Z (0 0 0,0 0 10)"
        for f in fr:
            out.append(qt("ST_LineInterpolatePoint(%s, %s)" % (a, f)))
            out.append(qt("ST_3DLineInterpolatePoint(%s, %s)" % (a, f)))
            if not degenerate and f not in ("0",):
                out.append(qt("ST_LineInterpolatePoints(%s, %s)" % (a, f)))
            out.append(qt("ST_LineInterpolatePoints(%s, %s, false)" % (a, f)))
        for _ in range(3):
            x, y = sorted(R.sample(FRACS, 2), key=float)
            out.append(qt("ST_LineSubstring(%s, %s, %s)" % (a, x, y)))
        out.append(qt("ST_LineSubstring(%s, 0.5, 0.5)" % a))
        out.append(qt("ST_LineSubstring(%s, 0, 1)" % a))
        srid = w.split(";")[0] + ";" if ";" in w else ""
        for _ in range(3):
            tag = R.choice(list(TAGS))
            p = g(srid + "POINT%s(%s)" % (tag, coord(TAGS[tag], R.random() < .5)))
            out.append(q("ST_LineLocatePoint(%s, %s)" % (a, p)))
            out.append(q("ST_InterpolatePoint(%s, %s)" % (a, p)))
        out.append(qt("ST_AddMeasure(%s, %s, %s)" % (a, R.randint(-5, 5), R.choice(("10", "0", "-7.5")))))
    # multilíneas
    for i in range(220):
        a = g(rmline(R.choice(list(TAGS)), i % 3 != 0))
        x, y = sorted(R.sample(FRACS, 2), key=float)
        out.append(qt("ST_LineSubstring(%s, %s, %s)" % (a, x, y)))
        out.append(qt("ST_LineSubstring(%s, 0, %s)" % (a, y)))
        out.append(qt("ST_AddMeasure(%s, 1, 9)" % a))
    # localizar y recortar sobre cualquier tipo
    for i in range(1500):
        tag = R.choice((" M ", " M ", " ZM ", " Z ", ""))
        a = g(rgeom(tag, i % 3 != 0))
        lo, hi = R.randint(-4, 6), R.randint(-4, 6)
        if R.random() < .3:
            lo, hi = round(R.uniform(-9, 9), 2), round(R.uniform(-9, 9), 2)
        if "M" in tag:
            out.append(qt("ST_LocateBetween(%s, %s, %s)" % (a, lo, hi)))
            out.append(qt("ST_LocateAlong(%s, %s)" % (a, lo)))
            out.append(qt("ST_LocateAlong(%s, %s, %s)" % (a, hi, R.choice((1, -2.5, 0)))))
            out.append(qt("ST_FilterByM(%s, %s, %s)" % (a, min(lo, hi), max(lo, hi))))
            out.append(qt("ST_FilterByM(%s, %s, NULL, true)" % (a, lo)))
        else:
            out.append(qt("ST_FilterByM(%s, %s)" % (a, lo)))
        if "Z" in tag:
            out.append(qt("ST_LocateBetweenElevations(%s, %s, %s)" % (a, lo, hi)))
        if i % 10 == 0:
            out.append(qt("ST_LocateBetween(%s, %s, %s)" % (a, lo, lo)))
    # errores, vacías, NULL
    for w in ODD + ["SRID=3857;LINESTRING(0 0,1 1)", "POINT M (1 1 1)", "POINT M EMPTY", "LINESTRING M EMPTY",
                    "MULTIPOINT M (EMPTY,1 1 1)", "MULTILINESTRING((0 0,1 1),EMPTY,(2 2,3 3))",
                    "MULTILINESTRING((1 1,1 1))", "POLYGON M ((0 0 0,1 0 1,1 1 2,0 0 3))", "POINT Z (1 1 1)",
                    "POLYGON Z ((0 0 0,4 0 4,4 4 8,0 0 0))", "TIN M (((0 0 0,1 0 1,0 1 2,0 0 0)))",
                    "POLYHEDRALSURFACE Z (((0 0 0,0 1 0,1 1 1,0 0 0)))", "MULTILINESTRING M EMPTY",
                    "GEOMETRYCOLLECTION M EMPTY", "POINT Z EMPTY"]:
        a = g(w)
        out += [qt("ST_LineInterpolatePoint(%s, 0.5)" % a), qt("ST_LineInterpolatePoints(%s, 0.4)" % a),
                qt("ST_3DLineInterpolatePoint(%s, 0.5)" % a), qt("ST_LineSubstring(%s, 0.1, 0.9)" % a),
                q("ST_LineLocatePoint(%s, 'POINT(1 2)')" % a),
                q("ST_LineLocatePoint('LINESTRING(-10 -10,10 10)', %s)" % a),
                qt("ST_AddMeasure(%s, 0, 1)" % a), qt("ST_LocateAlong(%s, 1)" % a),
                qt("ST_LocateBetween(%s, 0, 2)" % a), qt("ST_LocateBetween(%s, 5, 6)" % a),
                qt("ST_LocateBetweenElevations(%s, 0, 2)" % a), q("ST_InterpolatePoint(%s, 'POINT(1 2)')" % a),
                q("ST_InterpolatePoint('LINESTRING M (0 0 1,5 5 2)', %s)" % a), qt("ST_FilterByM(%s, 0, 2)" % a)]
    line = g("LINESTRING M (0 0 0,10 10 10)")
    for f in BADF:
        for fn in ("ST_LineInterpolatePoint", "ST_3DLineInterpolatePoint"):
            out.append(qt("%s(%s, %s)" % (fn, line, f)))
        out.append(qt("ST_LineSubstring(%s, %s, 1)" % (line, f)))
        out.append(qt("ST_LineSubstring(%s, 0, %s)" % (line, f)))
    out += [qt("ST_LineSubstring(%s, 0.6, 0.4)" % line), qt("ST_LineInterpolatePoints(%s, 1e-9)" % line),
            qt("ST_FilterByM(%s, 5, 1)" % line), qt("ST_FilterByM(%s, NULL)" % line),
            qt("ST_FilterByM(NULL, 1)"), qt("ST_FilterByM(%s, 'NaN', 5)" % line),
            qt("ST_LocateBetween(%s, 8, 2)" % line), qt("ST_LocateBetween(%s, 'NaN', 2)" % line),
            qt("ST_LocateAlong(%s, 'NaN')" % line), qt("ST_AddMeasure(%s, 'NaN', 2)" % line),
            qt("ST_AddMeasure(%s, NULL, 2)" % line), qt("ST_LineSubstring('LINESTRING(0 0,1 1)', 0.1, 0.2)"),
            qt("ST_LineInterpolatePoint('LINESTRING(0 0,1 1)', 0.1)"),
            q("ST_LineLocatePoint('LINESTRING(0 0,1 1)', 'POINT(0 1)')"),
            qt("ST_LineInterpolatePoints('LINESTRING(0 0,1 1)', 0.3)"),
            q("ST_LineLocatePoint('SRID=4326;LINESTRING(0 0,1 1)'::geometry, 'SRID=3857;POINT(0 1)'::geometry)"),
            q("ST_InterpolatePoint('SRID=4326;LINESTRING M (0 0 0,1 1 1)'::geometry, 'POINT(0 1)'::geometry)")]
    return out


def lonlat():
    return "%r %r" % (round(R.uniform(-179.9, 179.9), 6), round(R.uniform(-80, 80), 6))


def gline():
    if R.random() < .5:
        x, y = R.uniform(-170, 170), R.uniform(-70, 70)
        p = ["%r %r" % (round(x + R.uniform(-2, 2), 6), round(y + R.uniform(-2, 2), 6))
             for _ in range(R.randint(2, 6))]
    else:
        p = [lonlat() for _ in range(R.randint(2, 4))]
    return "SRID=4326;LINESTRING(%s)" % ",".join(p)


def geography_cases():
    out = []
    lines = [gline() for _ in range(220)] + [
        "SRID=4326;LINESTRING(0 0,10 0,10 10)", "SRID=4326;LINESTRING(179 0,-179 1)", "SRID=4326;LINESTRING(0 89,180 89)",
        "SRID=4269;LINESTRING(-77 -12,-76 -11,-75 -12.5)", "SRID=4326;LINESTRING(1 1,2 2)"]
    for w in lines:
        a = geo(w)
        srid = w.split(";")[0] + ";"
        first = w.split("(")[1].split(",")[0]
        for f in R.sample(FRACS, 3):
            for sph in ("true", "false"):
                out.append(qt("ST_LineInterpolatePoint(%s, %s, %s)" % (a, f, sph)))
                if f != "0" and f != "1e-3":
                    out.append(qt("ST_LineInterpolatePoints(%s, %s, %s)" % (a, f, sph)))
            out.append(qt("ST_LineInterpolatePoints(%s, %s, true, false)" % (a, f)))
        x, y = sorted(R.sample(FRACS, 2), key=float)
        out.append(qt("ST_LineSubstring(%s, %s, %s)" % (a, x, y)))
        out.append(qt("ST_LineSubstring(%s, 0, 1)" % a))
        out.append(qt("ST_LineSubstring(%s, %s, %s)" % (a, x, x)))
        for p in (lonlat(), first, "%s" % lonlat()):
            out.append(q("ST_LineLocatePoint(%s, %s)" % (a, geo(srid + "POINT(%s)" % p))))
            # sin esferoide C usa un radio sin inicializar: no se compara
    for w in ["SRID=4326;POINT(1 1)", "SRID=4326;LINESTRING EMPTY", "SRID=4326;POINT EMPTY",
              "SRID=4326;MULTILINESTRING((0 0,1 1))", "SRID=4326;POLYGON((0 0,1 0,1 1,0 0))"]:
        a = geo(w)
        out += [qt("ST_LineInterpolatePoint(%s, 0.5)" % a), qt("ST_LineInterpolatePoints(%s, 0.5)" % a),
                qt("ST_LineSubstring(%s, 0.1, 0.5)" % a),
                q("ST_LineLocatePoint(%s, 'SRID=4326;POINT(1 2)'::geography)" % a),
                q("ST_LineLocatePoint('SRID=4326;LINESTRING(0 0,1 1)'::geography, %s)" % a)]
    line = geo("SRID=4326;LINESTRING(0 0,10 10)")
    for f in BADF:
        out.append(qt("ST_LineInterpolatePoint(%s, %s)" % (line, f)))
        out.append(qt("ST_LineSubstring(%s, %s, 1)" % (line, f)))
        out.append(qt("ST_LineSubstring(%s, 0, %s)" % (line, f)))
    out += [qt("ST_LineSubstring(%s, 0.6, 0.4)" % line), qt("ST_LineInterpolatePoint(NULL::geography, 0.5)"),
            q("ST_LineLocatePoint(%s, 'SRID=4269;POINT(1 2)'::geography)" % line)]
    return out


if __name__ == "__main__":
    write("medidas_lrs.sql", geometry_cases())
    write("medidas_lrs_geog.sql", geography_cases())
