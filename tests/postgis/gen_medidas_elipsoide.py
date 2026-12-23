#!/usr/bin/env python3
"""Genera medidas_elipsoide.sql (spheroid, ST_DistanceSphere,
ST_DistanceSpheroid, ST_LengthSpheroid, ST_Length2DSpheroid) y
medidas_tray.sql (CPA, trayectorias, `<<->>` y `|=|`, también con índice).

No se mandan al oráculo nombres de esferoide de más de 17 caracteres guardados
en tabla, ni `<<->>` entre geometrías con M cuando alguna está vacía (C se
cae).
"""
import os
import random
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gen_medidas_lrs import TAGS, coord, g, q, qt, rgeom, rline, write  # noqa: E402

R = random.Random(20261225)

SPHS = [
    'SPHEROID["GRS_1980",6378137,298.257222101]', 'SPHEROID["WGS 84",6378137,298.257223563]',
    'SPHEROID("Clarke",6378206.4,294.978698213898)', 'SPHEROID["esfera",6371000,0]',
    'SPHEROID["x",1000,3]',
]


def sph(s):
    return "'%s'::spheroid" % s


def ll():
    return "%r %r" % (round(R.uniform(-179, 179), 5), round(R.uniform(-85, 85), 5))


def lgeom(depth=0):
    def pts(n):
        x, y = R.uniform(-170, 170), R.uniform(-70, 70)
        return ["%r %r" % (round(x + R.uniform(-5, 5), 5), round(y + R.uniform(-5, 5), 5)) for _ in range(n)]

    def line():
        return "(%s)" % ",".join(pts(R.randint(2, 5)))

    def poly():
        p = pts(R.randint(3, 5))
        return "((%s))" % ",".join(p + [p[0]])

    k = R.randint(0, 6 if depth == 0 else 5)
    if k == 0:
        return "POINT(%s)" % ll()
    if k == 1:
        return "LINESTRING%s" % line()
    if k == 2:
        return "POLYGON%s" % poly()
    if k == 3:
        return "MULTIPOINT(%s)" % ",".join("(%s)" % ll() for _ in range(R.randint(1, 4)))
    if k == 4:
        return "MULTILINESTRING(%s)" % ",".join(line() for _ in range(R.randint(1, 3)))
    if k == 5:
        return "MULTIPOLYGON(%s)" % ",".join(poly() for _ in range(R.randint(1, 3)))
    return "GEOMETRYCOLLECTION(%s)" % ",".join(lgeom(1) for _ in range(R.randint(1, 3)))


def ellipsoid():
    out = []
    for s in SPHS + [
        'SPHEROID["ABCDEFGHIJKLMNOPQ",1,2]', 'SPHEROID["a", 6378137, 298]', 'SPHEROID["a",-1,1e-3]',
        'SPHEROID["a",1e300,2]', 'SPHEROID["a",nan,inf]', 'SPHEROID["a",123456789012345678,3]',
        'SPHEROID["a",0.0000123456789,3]', 'SPHEROID["a",1,3', 'SPHEROID["a",1,3)junk',
    ]:
        out.append(q(sph(s)))
    for bad in ["", "spheroid", "SPHEROID", " SPHEROID[\"a\",1,2]", "SPHEROID[\"\",1,2]", "SPHEROID[\"a\",1]",
                "SPHEROID[\"a\" ,1,2]", "SPHEROID[\"ABCDEFGHIJKLMNOPQRSTUVWXYZ\",1,2]", "SPHEROID{\"a\",1,2}",
                "SPHEROID[\"a\",x,2]"]:
        out.append(q(sph(bad)))
    for i in range(700):
        a, b = lgeom(), lgeom()
        x, y = g(a), g(b)
        s = sph(R.choice(SPHS[:4]))
        out.append(q("ST_DistanceSpheroid(%s, %s)" % (x, y)))
        out.append(q("ST_DistanceSpheroid(%s, %s, %s)" % (x, y, s)))
        out.append(q("ST_DistanceSphere(%s, %s)" % (x, y)))
        out.append(q("ST_DistanceSphere(%s, %s, %s)" % (x, y, R.choice(("6371008", "1", "6378137", "1234.5")))))
    for i in range(500):
        w = lgeom() if i % 2 else rgeom(R.choice(("", " Z ", " M ", " ZM ")), i % 3 != 0)
        s = sph(R.choice(SPHS))
        out.append(q("ST_LengthSpheroid(%s, %s)" % (g(w), s)))
        out.append(q("ST_Length2DSpheroid(%s, %s)" % (g(w), s)))
    odd = ["POINT EMPTY", "LINESTRING EMPTY", "POLYGON EMPTY", "MULTIPOINT EMPTY", "GEOMETRYCOLLECTION EMPTY",
           "TRIANGLE((0 0,1 0,0 1,0 0))", "CIRCULARSTRING(0 0,1 1,2 0)", "POINT(200 100)", "LINESTRING(0 0,200 95)",
           "POINT Z (1 1 500)", "SRID=4326;POINT(1 1)", "MULTIPOINT((1 1),EMPTY)", "POINT(0 0)",
           "TIN(((0 0,1 0,0 1,0 0)))"]
    s = sph(SPHS[0])
    for w in odd:
        p = g("POINT(3 4)")
        out += [q("ST_DistanceSpheroid(%s, %s)" % (g(w), p)), q("ST_DistanceSpheroid(%s, %s)" % (p, g(w))),
                q("ST_DistanceSphere(%s, %s)" % (g(w), p)), q("ST_DistanceSphere(%s, %s, 100)" % (g(w), p)),
                q("ST_LengthSpheroid(%s, %s)" % (g(w), s)), q("ST_Length2DSpheroid(%s, %s)" % (g(w), s))]
    p = g("POINT(3 4)")
    for r in ("0", "-5", "'NaN'", "'Infinity'", "NULL"):
        out.append(q("ST_DistanceSphere(%s, %s, %s)" % (p, g("POINT(5 6)"), r)))
    out.append(q("ST_DistanceSphere('SRID=4269;POINT(1 1)'::geometry, 'SRID=4326;POINT(2 2)'::geometry, 10)"))
    out.append(q("ST_DistanceSpheroid('SRID=4269;POINT(1 1)'::geometry, 'SRID=4326;POINT(2 2)'::geometry)"))
    return out


def track(tag, integer, n=None):
    """Línea con M creciente."""
    n = n or R.randint(2, 6)
    m = R.randint(-3, 3)
    pts = []
    for _ in range(n):
        xyz = coord(3 if "Z" in tag else 2, integer)
        pts.append("%s %s" % (xyz, m))
        m += R.randint(1, 4) if integer else round(R.uniform(0.1, 3), 3)
    return "LINESTRING%s(%s)" % (tag, ",".join(pts))


def trajectories():
    out = []
    fns2 = ("ST_ClosestPointOfApproach", "ST_DistanceCPA")
    for i in range(700):
        integer = i % 3 != 0
        ta, tb = R.choice((" M ", " ZM ")), R.choice((" M ", " ZM "))
        a, b = g(track(ta, integer)), g(track(tb, integer))
        if i % 9 == 0:
            a, b = g(rline(ta, integer)), g(rline(tb, integer))
        for f in fns2:
            out.append(q("%s(%s, %s)" % (f, a, b)))
        out.append(q("ST_CPAWithin(%s, %s, %s)" % (a, b, R.choice(("0", "1", "3", "10", "-2")))))
        out.append(q("%s |=| %s" % (a, b)))
        out.append(q("ST_IsValidTrajectory(%s)" % a))
    odd = ["LINESTRING M (0 0 0,1 1 1)", "LINESTRING M (0 0 5,1 1 6)", "LINESTRING M (0 0 1,1 1 2)",
           "LINESTRING M (0 0 0,1 1 0)", "LINESTRING M (0 0 2,1 1 1)", "LINESTRING M (0 0 1)", "LINESTRING M EMPTY",
           "LINESTRING(0 0,1 1)", "LINESTRING Z (0 0 0,1 1 1)", "POINT M (1 1 1)", "POINT(1 1)",
           "MULTILINESTRING M ((0 0 0,1 1 1))", "POINT EMPTY", "LINESTRING M (0 0 1.5,1 1 1.5)"]
    base = "LINESTRING M (0 1 0,1 0 1)"
    for w in odd:
        for a, b in ((w, base), (base, w), (w, w)):
            for f in fns2:
                out.append(q("%s(%s, %s)" % (f, g(a), g(b))))
            out.append(q("ST_CPAWithin(%s, %s, 2)" % (g(a), g(b))))
        out.append(q("ST_IsValidTrajectory(%s)" % g(w)))
    # <<->>
    for i in range(1200):
        tag = R.choice(("", " Z ", " M ", " ZM "))
        other = tag if R.random() < .7 else R.choice(("", " Z ", " M ", " ZM "))
        out.append(q("%s <<->> %s" % (g(rgeom(tag, i % 3 != 0)), g(rgeom(other, i % 3 != 0)))))
    for w in ["POINT EMPTY", "LINESTRING EMPTY", "POLYGON Z EMPTY", "CIRCULARSTRING(0 0,1 1,2 0)"]:
        out.append(q("%s <<->> %s" % (g(w), g("POINT(1 1)"))))
        out.append(q("%s <<->> %s" % (g("POINT Z (1 1 1)"), g(w))))
    # índice ND: KNN
    def table(rows):
        vals = ",".join("(%d, %s)" % (i, g(w)) for i, w in enumerate(rows))
        return ("CREATE TEMP TABLE t(id int, g geometry); INSERT INTO t VALUES %s; "
                "CREATE INDEX ON t USING gist (g gist_geometry_ops_nd); SET enable_seqscan = off; " % vals)

    for i in range(20):
        rows = [track(" ZM ", True, R.randint(2, 4)) for _ in range(250)]
        query = g(track(" ZM ", True, 3))
        out.append(table(rows) + "SELECT id, g |=| %s FROM t ORDER BY g |=| %s, id LIMIT 8" % (query, query))
        out.append(table(rows) + "SELECT id, g <<->> %s FROM t ORDER BY g <<->> %s, id LIMIT 8" % (query, query))
    return out


if __name__ == "__main__":
    write("medidas_elipsoide.sql", ellipsoid())
    write("medidas_tray.sql", trajectories())
