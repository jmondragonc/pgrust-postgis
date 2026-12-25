#!/usr/bin/env python3
"""Casos de entrada GML y KML (semilla fija): xmlin_gml.sql y xmlin_kml.sql.

Ojo con el oráculo: C recorre `xlink:href` sin límite (un ciclo indirecto
desborda la pila) y con un prefijo nulo escribe fuera del búfer del XPath. Aquí
no se generan ciclos indirectos ni xlinks en elementos de namespace por
defecto, y las mutaciones aleatorias solo se aplican a documentos sin xlink.
"""
import os
import random

HERE = os.path.dirname(os.path.abspath(__file__))
R = random.Random(20261222)

NS = ' xmlns:gml="http://www.opengis.net/gml"'
NS32 = ' xmlns:gml="http://www.opengis.net/gml/3.2"'
XL = ' xmlns:xlink="http://www.w3.org/1999/xlink"'


def lit(s):
    s = s.replace("\\", "\\\\").replace("'", "''")
    s = s.replace("\n", "\\n").replace("\t", "\\t").replace("\r", "\\r")
    return "E'%s'" % s


def write(name, lines):
    with open(os.path.join(HERE, "cases", name + ".sql"), "w") as fh:
        fh.write("\n".join(lines) + "\n")
    print(name, len(lines))


def num():
    k = R.randrange(8)
    if k == 0:
        return str(R.randint(-180, 180))
    if k == 1:
        return "%.3f" % R.uniform(-80, 80)
    if k == 2:
        return R.choice(["0", "-0", "1.", "+2", "1e2", "1.5E-3", "-7.25e+1"])
    return "%.6f" % R.uniform(-80, 80)


def pts(n, dim, closed=False):
    out = [[num() for _ in range(dim)] for _ in range(n)]
    if closed:
        out[-1] = list(out[0])
    return out


def data(p, dim, style=None, g="gml:"):
    style = style or R.choice(["posList", "pos", "coordinates", "coord", "pointProperty", "pointRep"])
    d = R.choice(["", ' srsDimension="%d"' % dim]) if dim == 2 else ' srsDimension="3"'
    if style == "posList":
        return "<%sposList%s>%s</%sposList>" % (g, d, " ".join(" ".join(x) for x in p), g)
    if style == "pos":
        return "".join("<%spos%s>%s</%spos>" % (g, d, " ".join(x), g) for x in p)
    if style == "coordinates":
        return "<%scoordinates>%s</%scoordinates>" % (g, " ".join(",".join(x) for x in p), g)
    if style == "coord":
        return "".join(
            "<%scoord>%s</%scoord>" % (g, "".join("<%s%s>%s</%s%s>" % (g, a, v, g, a) for a, v in zip("XYZ", x)), g)
            for x in p)
    return "".join("<%s%s><%sPoint>%s</%sPoint></%s%s>" % (g, style, g, data([x], dim, "pos", g), g, g, style)
                   for x in p)


def el(tag, body, attrs="", g="gml:"):
    return "<%s%s%s>%s</%s%s>" % (g, tag, attrs, body, g, tag)


SRS = ["", ' srsName="EPSG:4326"', ' srsName="urn:ogc:def:crs:EPSG::4326"', ' srsName="EPSG:3857"',
       ' srsName="urn:ogc:def:crs:EPSG:6.6:4269"', ' srsName="http://www.opengis.net/gml/srs/epsg.xml#4326"',
       ' srsName="urn:x-ogc:def:crs:EPSG:6.6:4326"', ' srsName="urn:EPSG:geographicCRS:4326"',
       ' srsName="EPSG:32718"', ' srsName="urn:ogc:def:crs:EPSG::2154"', ' srsName="urn:ogc:def:crs:EPSG::3035"']


def geom(kind, dim, top="", g="gml:", gml2=False, depth=0):
    sr = lambda: R.choice(["", "", "", R.choice(SRS)]) if depth else top

    def ring(inner=False):
        return el("LinearRing", data(pts(R.randint(4, 6), dim, True), dim, None, g), "", g)

    def sub(k):
        return geom(k, dim, "", g, gml2, depth + 1)

    if kind == "Point":
        return el(kind, data(pts(1, dim), dim, R.choice(["pos", "coordinates", "coord"]), g), sr(), g)
    if kind == "LineString":
        return el(kind, data(pts(R.randint(2, 5), dim), dim, None, g), sr(), g)
    if kind == "LinearRing":
        return el(kind, data(pts(R.randint(4, 6), dim, True), dim, None, g), sr(), g)
    if kind in ("Polygon", "PolygonPatch"):
        o, i = ("outerBoundaryIs", "innerBoundaryIs") if gml2 else ("exterior", "interior")
        body = el(o, ring(), "", g) + "".join(el(i, ring(), "", g) for _ in range(R.choice([0, 0, 1, 2])))
        return el(kind, body, sr(), g)
    if kind == "Triangle":
        return el(kind, el("exterior", el("LinearRing", data(pts(4, dim, True), dim, None, g), "", g), "", g), sr(), g)
    if kind == "Curve":
        segs, last = [], pts(1, dim)[0]
        for _ in range(R.randint(1, 3)):
            p = [last] + pts(R.randint(1, 3), dim)
            last = p[-1]
            segs.append(el("LineStringSegment", data(p, dim, R.choice(["posList", "pos", "coordinates"]), g),
                           R.choice(["", ' interpolation="linear"']), g))
        return el(kind, el("segments", "".join(segs), "", g), sr(), g)
    if kind == "Surface":
        return el(kind, el("patches", sub("PolygonPatch"), "", g), sr(), g)
    if kind == "Tin" or kind == "TriangulatedSurface":
        tag = R.choice(["patches", "trianglePatches"])
        return el(kind, el(tag, "".join(sub("Triangle") for _ in range(R.randint(1, 3))), "", g), sr(), g)
    if kind == "PolyhedralSurface":
        return el(kind, el("polygonPatches", "".join(sub("PolygonPatch") for _ in range(R.randint(1, 3))), "", g),
                  sr(), g)
    members = {"MultiPoint": ("pointMember", ["Point"]), "MultiLineString": ("lineStringMember", ["LineString"]),
               "MultiCurve": ("curveMember", ["LineString", "Curve"]), "MultiPolygon": ("polygonMember", ["Polygon"]),
               "MultiSurface": ("surfaceMember", ["Polygon", "Surface"])}
    if kind in members:
        m, ks = members[kind]
        body = "".join(el(m, sub(R.choice(ks)), "", g) for _ in range(R.randint(1, 3)))
        return el(kind, body, sr(), g)
    ms = ["geometryMember", "pointMember", "lineStringMember", "polygonMember"]
    body = ""
    for _ in range(R.randint(1, 3)):
        m = R.choice(ms)
        k = {"pointMember": "Point", "lineStringMember": "LineString", "polygonMember": "Polygon"}.get(m) or R.choice(
            ["Point", "LineString", "Polygon", "MultiPoint", "MultiGeometry" if depth < 2 else "Point"])
        body += el(m, sub(k), "", g)
    return el("MultiGeometry", body, sr(), g)


KINDS = ["Point", "LineString", "LinearRing", "Polygon", "Triangle", "Curve", "Surface", "Tin",
         "TriangulatedSurface", "PolyhedralSurface", "MultiPoint", "MultiLineString", "MultiCurve",
         "MultiPolygon", "MultiSurface", "MultiGeometry"]


def with_ns(doc, ns):
    i = doc.index(">")
    if doc[i - 1] == "/":
        i -= 1
    return doc[:i] + ns + doc[i:]


def pretty(doc):
    return doc.replace("><", ">\n  <")


def q(doc, extra=""):
    return "SELECT ST_AsEWKT(ST_GeomFromGML(%s%s))" % (lit(doc), extra)


def mutate(doc):
    k = R.randrange(9)
    i = R.randrange(len(doc))
    if k == 0:
        return doc[:i] + doc[i + 1:]
    if k == 1:
        return doc[:i] + R.choice(" .,-+eE0x1<>\n\t\"") + doc[i:]
    if k == 2:
        a = doc.find("</", i)
        return doc if a < 0 else doc[:a] + R.choice(["", " ", " 1", ",2", "\n"]) + doc[a:]
    if k == 3:
        a = doc.find(">", i)
        return doc if a < 0 else doc[:a + 1] + R.choice(["", " ", " 1 ", "<!--c-->", "<?p x?>", "<![CDATA[ 3]]>", "<a/>"]) + doc[a + 1:]
    if k == 4:
        return doc.replace(" ", R.choice(["  ", "\n", "\t", ",", ""]), R.choice([1, 2, 1000]))
    if k == 5:
        return doc.replace("gml:", "", R.choice([1, 2, 1000]))
    if k == 6:
        t = R.choice(["pos", "posList", "coordinates", "exterior", "LinearRing", "segments", "patches", "pointMember"])
        u = R.choice(["pos", "posList", "coordinates", "interior", "Point", "other", "pointMembers"])
        return doc.replace("gml:" + t, "gml:" + u)
    if k == 7:
        return doc.replace("srsDimension=\"%d\"" % R.choice([2, 3]), R.choice(['srsDimension="1"', 'srsDimension="4"',
                           'dimension="3"', 'srsDimension="2"', 'srsDimension="3x"', 'srsDimension=""']))
    return doc + R.choice([" ", "x", "<a/>"])


# ------------------------------------------------------------------ GML
L = []
docs = []
for kind in KINDS:
    for dim in (2, 3):
        for v in range(10):
            gml2 = v % 4 == 3 and kind in ("Polygon", "MultiPolygon", "MultiGeometry")
            g = "" if v % 7 == 6 else "gml:"
            top = R.choice(SRS) if v % 2 else ""
            d = geom(kind, dim, top, g, gml2)
            ns = R.choice([NS, NS32, ""]) if g else R.choice(["", ' xmlns="http://www.opengis.net/gml"'])
            d = with_ns(d, ns)
            if v % 3 == 2:
                d = pretty(d)
            docs.append(d)
            L.append(q(d))
for kind in KINDS:
    e = el(kind, "")
    for d in (e, "<gml:%s/>" % kind, "<%s></%s>" % (kind, kind), "<gml:%s> </gml:%s>" % (kind, kind),
              with_ns(e, NS + ' srsName="EPSG:4326"')):
        L.append(q(d))
    L.append(q(e, ", 3857"))
for d in docs[::17]:
    for s in (0, 4326, 32718, -1, 999999, 1000000):
        L.append(q(d, ", %d" % s))
    L.append("SELECT ST_GMLToSQL(%s)" % lit(d))
    L.append("SELECT ST_GMLToSQL(%s, 4269)" % lit(d))
    L.append("SELECT _ST_GeomFromGML(%s, NULL)" % lit(d))
    L.append("SELECT ST_GeomFromGML(%s)" % lit(d))
L += ["SELECT ST_GeomFromGML(NULL)", "SELECT ST_GeomFromGML(NULL, 4326)", "SELECT _ST_GeomFromGML(NULL, 4326)",
      "SELECT ST_GMLToSQL(NULL)", "SELECT ST_GeomFromGML('<gml:Point><gml:pos>1 2</gml:pos></gml:Point>', NULL)"]

# srsName y ejes
NAMES = ["EPSG:4326", "EPSG:3857", "EPSG:0", "EPSG:", "EPSG:999999", "EPSG:4326x", "EPSG:x4326", "EPSG::4326",
         "EPSG: 4326", "epsg:4326", "urn:ogc:def:crs:EPSG:4326", "urn:ogc:def:crs:EPSG::", "urn:ogc:def:crs:OGC:1.3:CRS84",
         "urn:ogc:def:crs:EPSG::4978", "urn:ogc:def:crs:EPSG::2163", "urn:ogc:def:crs:EPSG::31466",
         "urn:ogc:def:crs:EPSG::3006", "urn:ogc:def:crs:EPSG::5514", "urn:ogc:def:crs:EPSG::7405",
         "urn:ogc:def:crs:EPSG::4979", "urn:ogc:def:crs:EPSG::2393", "http://www.opengis.net/gml/srs/epsg.xml#",
         "http://www.opengis.net/gml/srs/epsg.xml#4269", "http://www.opengis.net/def/crs/EPSG/0/4326",
         "http://www.epsg.org/6.11.2/4326", "", "4326", "EPSG:4294971622", "EPSG:99999999999999999999",
         "urn:EPSG:geographicCRS:32718", "urn:x-ogc:def:crs:EPSG:4269"]
for n in NAMES:
    for dim, p in ((2, "-12.5 130.25"), (3, "-12.5 130.25 7")):
        L.append(q('<gml:Point srsName="%s"><gml:pos srsDimension="%d">%s</gml:pos></gml:Point>' % (n, dim, p)))
    L.append(q('<gml:LineString srsName="%s"><gml:coordinates>1,2 3,4</gml:coordinates></gml:LineString>' % n))

# mezcla de SRS (reproyección)
MIX = ["4326", "3857", "4269", "32718"]
pos = {"4326": "-12.05 -77.04", "3857": "-8576000 -1352000", "4269": "-12.1 -77.1", "32718": "278000 8667000"}


def upt(s, style="urn:ogc:def:crs:EPSG::", p=None):
    return '<gml:Point srsName="%s%s"><gml:pos>%s</gml:pos></gml:Point>' % (style, s, p or pos[s])


for a in MIX:
    for b in MIX:
        A = 'srsName="EPSG:%s"' % a
        pa, pb = pos[a], pos[b]
        L.append(q('<gml:LineString %s><gml:pointProperty>%s</gml:pointProperty><gml:pointRep>%s</gml:pointRep></gml:LineString>'
                   % (A, upt(a, "EPSG:"), upt(b, "EPSG:", " ".join(pb.split()[::-1]) if b in ("4326", "4269") else pb))))
        L.append(q('<gml:MultiPoint %s><gml:pointMember>%s</gml:pointMember></gml:MultiPoint>' % (A, upt(b))))
        for k in ("MultiGeometry", "MultiCurve"):
            m = "geometryMember" if k == "MultiGeometry" else "curveMember"
            L.append(q('<gml:%s %s><gml:%s><gml:LineString srsName="urn:ogc:def:crs:EPSG::%s"><gml:posList>%s %s</gml:posList></gml:LineString></gml:%s></gml:%s>'
                       % (k, A, m, b, pb, pb, m, k)))
        ring = " ".join([pb, pb, pb, pb])
        L.append(q('<gml:Polygon srsName="urn:ogc:def:crs:EPSG::%s"><gml:exterior><gml:LinearRing><gml:posList>%s</gml:posList></gml:LinearRing></gml:exterior></gml:Polygon>'
                   % (b, ring), ", %s" % a))
        L.append(q('<gml:Tin %s><gml:patches><gml:Triangle srsName="urn:ogc:def:crs:EPSG::%s"><gml:exterior><gml:LinearRing><gml:posList>%s</gml:posList></gml:LinearRing></gml:exterior></gml:Triangle></gml:patches></gml:Tin>'
                   % (A, b, ring)))
        L.append(q('<gml:MultiSurface %s><gml:surfaceMember><gml:Surface srsName="EPSG:%s"><gml:patches><gml:PolygonPatch><gml:exterior><gml:LinearRing><gml:posList>%s</gml:posList></gml:LinearRing></gml:exterior></gml:PolygonPatch></gml:patches></gml:Surface></gml:surfaceMember></gml:MultiSurface>'
                   % (A, b, ring)))
        L.append(q('<gml:Curve %s><gml:segments><gml:LineStringSegment><gml:posList>%s %s</gml:posList></gml:LineStringSegment></gml:segments></gml:Curve>'
                   % (A, pa, pa)))

# namespaces y atributos calificados
for d in [
    '<g:Point xmlns:g="http://www.opengis.net/gml" g:srsName="EPSG:4326"><g:pos>1 2</g:pos></g:Point>',
    '<g:Point xmlns:g="http://www.opengis.net/gml/3.2" g:srsName="EPSG:4326" srsName="EPSG:3857"><g:pos>1 2</g:pos></g:Point>',
    '<g:Point xmlns:g="http://example.org/x"><g:pos>1 2</g:pos></g:Point>',
    '<gml:Point xmlns:gml="http://example.org/x"><gml:pos>1 2</gml:pos></gml:Point>',
    '<Point xmlns="http://example.org/x" srsName="EPSG:4326"><pos>1 2</pos></Point>',
    '<a xmlns:gml="http://www.opengis.net/gml"><gml:Point><gml:pos>1 2</gml:pos></gml:Point></a>',
    '<gml:Point xmlns:gml="http://www.opengis.net/gml" xmlns:o="urn:o"><o:pos>9 9</o:pos><gml:pos>1 2</gml:pos></gml:Point>',
    '<Point><X:pos xmlns:X="urn:o">1 2</X:pos></Point>',
    '<a:b:Point><pos>1 2</pos></a:b:Point>',
    '<Point xmlns:x="urn:o" x:srsName="EPSG:4326"><pos>1 2</pos></Point>',
    '<?xml version="1.0" encoding="ISO-8859-1"?><Point><pos>1 2</pos></Point>',
    '<?xml version="1.0" encoding="UTF-16"?><Point><pos>1 2</pos></Point>',
    '<?xml version="1.0"?>\n<!-- c -->\n<Point><pos>1 2</pos></Point>',
    '<Point><pos>1 2</pos></Point><Point/>', '<Point><pos>1 2</pos>', 'Point', '', ' ', '<', '<a/>', '<a></a>',
    '<?xml version="1.0"?>', '<Point><pos>&nbsp;1 2</pos></Point>', '<Point><pos>&#49; 2</pos></Point>',
]:
    L.append(q(d))

# números y separadores
NUMS = ["1", "-1", "+1", "1.", ".5", "1.5", "1.e5", "1.5e5", "1e+5", "1e-5", "1E999", "1e", "e1", "--1", "1..2",
        "0x10", "nan", "inf", "1,5", "-", "+", "1-", "1 2", "１", "007", "-0", "1e400", "4.9e-324", "123456789012345678"]
for n in NUMS:
    L.append(q("<Point><pos>%s 2</pos></Point>" % n))
    L.append(q("<Point><pos>2 %s</pos></Point>" % n))
    L.append(q("<Point><coordinates>%s,2</coordinates></Point>" % n))
    L.append(q("<Point><coordinates>2,%s</coordinates></Point>" % n))
    L.append(q("<Point><coord><X>%s</X><Y> %s </Y></coord></Point>" % (n, n)))
    L.append(q("<LineString><posList>%s 2 3 %s</posList></LineString>" % (n, n)))
TEXTS = ["1 2", " 1 2 ", "1  2", "1\n2", "1\t2", "1 2\n", "\n1 2", "1 2 3", "1", "", " ", "1 2 3 4", "a 1 2",
         "1 2 a", "1 2 3 4 5 6", "1 2,3 4", "1,2 3,4", "1,2  3,4", "1,2 3,4 ", "1,2,3 4,5,6", "1,2,3,4", "1,2 3,4,5",
         "1,2,3 4,5", "1,2,", ",1,2", "1,,2", "1, 2", "1 ,2", "1,2 ,3,4", "1,2\n3,4", "x y", ".", "1 2 3 ", "1 2 3\n",
         "1 2\n3 4", "1 2 3 4 ", "1 2 3 4 5", "1 2 3 4 5\n"]
for t in TEXTS:
    for d in ('', ' srsDimension="3"', ' srsDimension="2"'):
        L.append(q("<Point><pos%s>%s</pos></Point>" % (d, t)))
        L.append(q("<LineString><posList%s>%s</posList></LineString>" % (d, t)))
    L.append(q("<LineString><coordinates>%s</coordinates></LineString>" % t))
    L.append(q("<Point><coordinates>%s</coordinates></Point>" % t))
for attrs in ['cs=";"', 'ts=";"', 'decimal=","', 'cs=" " ts=";"', 'cs=";" ts=" " decimal=","', 'cs=";;"', 'ts="1"',
              'cs="."', 'ts=","', 'decimal="x"', 'ts=""', 'cs=""', 'decimal=""', 'decimal="ab"', 'cs="|" ts="#"']:
    for t in ["1,2 3,4", "1;2 3;4", "1,2;3,4", "1,5;2,5 3;4", "1 2;3 4", "1|2#3|4", "1x5,2 3,4", "1,2,3 4,5,6"]:
        L.append(q("<LineString><coordinates %s>%s</coordinates></LineString>" % (attrs, t)))
for a in ["1", "2", "3", "4", "0", "x", "3.9", " 3", "4294967298", ""]:
    for name in ("srsDimension", "dimension"):
        L.append(q('<Point><pos %s="%s">1 2</pos></Point>' % (name, a)))
        L.append(q('<LineString><posList %s="%s">1 2 3 4 5 6</posList></LineString>' % (name, a)))
for body in ["<coord><X>1</X></coord>", "<coord><Y>1</Y></coord>", "<coord><X>1</X><X>2</X><Y>1</Y></coord>",
             "<coord><X>1</X><Y>1</Y><Y>2</Y></coord>", "<coord><X>1</X><Y>1</Y><Z>1</Z><Z>2</Z></coord>",
             "<coord><x>1</x><y>2</y></coord>", "<coord/>", "<pos>1 2</pos><pos>3 4 5</pos>",
             "<pos>1 2</pos><coordinates>3,4,5</coordinates>", "<coordinates/>", "<coordinates></coordinates><pos>1 2</pos>",
             "<pointProperty/>", "<pointProperty><LineString/></pointProperty>", "<pointProperty><Point/></pointProperty>",
             "<pointRep><Point><pos>1 2</pos><pos>3 4</pos></Point></pointRep>", "<other/>"]:
    L.append(q("<LineString>%s</LineString>" % body))
    L.append(q("<LineString><pos>7 8</pos>%s</LineString>" % body))

# estructuras incompletas, miembros en plural, mezclas 2D/3D y tipos cruzados
P = "<Point><pos>1 2</pos></Point>"
P3 = "<Point><pos srsDimension='3'>1 2 3</pos></Point>"
LS = "<LineString><posList>1 2 3 4</posList></LineString>"
RING = "<LinearRing><posList>0 0 0 1 1 1 0 0</posList></LinearRing>"
PG = "<Polygon><exterior>%s</exterior></Polygon>" % RING
for k in ["MultiPoint", "MultiLineString", "MultiCurve", "MultiPolygon", "MultiSurface", "MultiGeometry"]:
    for m in ["pointMember", "pointMembers", "lineStringMember", "curveMember", "curveMembers", "polygonMember",
              "surfaceMember", "surfaceMembers", "geometryMember", "geometryMembers"]:
        for inner in (P, P3, LS, PG, P + P, "", " "):
            L.append(q("<%s><%s>%s</%s></%s>" % (k, m, inner, m, k)))
        L.append(q("<%s>\n<%s>\n%s\n</%s>\n</%s>" % (k, m, P, m, k)))
        L.append(q("<%s><%s/><%s>%s</%s></%s>" % (k, m, m, P, m, k)))
for d in ["<Polygon><interior>%s</interior></Polygon>" % RING, "<Polygon><exterior/></Polygon>",
          "<Polygon><exterior><LinearRing/></exterior></Polygon>",
          "<Polygon><exterior>%s</exterior><exterior>%s</exterior></Polygon>" % (RING, RING.replace("1 1", "2 2")),
          "<Polygon><exterior>%s%s</exterior></Polygon>" % (RING, RING.replace("1 1", "3 3")),
          "<Polygon><exterior><LinearRing><posList>0 0 0 1 1 1 0 1</posList></LinearRing></exterior></Polygon>",
          "<Polygon><exterior><LinearRing><posList srsDimension='3'>0 0 1 0 1 1 1 1 1 0 0 2</posList></LinearRing></exterior></Polygon>",
          "<LinearRing><posList>0 0 0 1 0 0</posList></LinearRing>",
          "<Triangle><exterior><LinearRing><posList>0 0 0 1 1 1 1 0 0 0</posList></LinearRing></exterior></Triangle>",
          "<Triangle interpolation='linear'><exterior>%s</exterior></Triangle>" % RING,
          "<Triangle interpolation='planar'><exterior>%s</exterior></Triangle>" % RING,
          "<Triangle><interior>%s</interior></Triangle>" % RING,
          "<Surface/>", "<Surface><a/></Surface>", "<Surface><patches/></Surface>",
          "<Surface><patches><PolygonPatch><exterior>%s</exterior></PolygonPatch><PolygonPatch/></patches></Surface>" % RING,
          "<Surface><patches><PolygonPatch interpolation='x'/></patches></Surface>",
          "<Surface><patches><PolygonPatch><interior>%s</interior></PolygonPatch></patches></Surface>" % RING,
          "<Surface><patches>\n<PolygonPatch>\n<exterior>\n%s\n</exterior>\n<interior>\n%s\n</interior></PolygonPatch></patches></Surface>" % (RING, RING),
          "<Curve/>", "<Curve><a/></Curve>", "<Curve><segments/></Curve>",
          "<Curve><segments><LineStringSegment interpolation='x'/></segments></Curve>",
          "<Curve><segments><LineStringSegment><posList>1 2</posList></LineStringSegment></segments></Curve>",
          "<Curve><segments><LineStringSegment><posList>1 2 3 4</posList></LineStringSegment><LineStringSegment><posList>3 5 6 6</posList></LineStringSegment></segments></Curve>",
          "<Curve><segments><LineStringSegment><posList>1 2 3 4</posList></LineStringSegment><LineStringSegment><posList srsDimension='3'>3 4 9 6 6 6</posList></LineStringSegment></segments></Curve>",
          "<Tin/>", "<Tin><a/></Tin>", "<Tin><patches><Triangle/></patches></Tin>", "<PolyhedralSurface><a/></PolyhedralSurface>",
          "<PolyhedralSurface><polygonPatches><a/></polygonPatches></PolyhedralSurface>",
          "<MultiGeometry><geometryMember>%s</geometryMember><geometryMember/><geometryMember>%s</geometryMember></MultiGeometry>" % (P, LS),
          "<MultiGeometry><geometryMember>%s</geometryMember><geometryMember>%s</geometryMember></MultiGeometry>" % (P3, P),
          "<MultiGeometry><geometryMember><MultiPoint/></geometryMember></MultiGeometry>",
          "<MultiPoint><pointMember><Point/></pointMember></MultiPoint>",
          "<MultiPoint><pointMember><Point/></pointMember><pointMember>%s</pointMember></MultiPoint>" % P,
          ]:
    L.append(q(d))

# xlink (sin ciclos indirectos ni prefijo nulo)
X = NS + XL


def gx(body):
    return "<gml:MultiGeometry%s>%s</gml:MultiGeometry>" % (X, body)


def gm(body):
    return "<gml:geometryMember>%s</gml:geometryMember>" % body


DEF = gm('<gml:Point gml:id="p1"><gml:pos>1 2</gml:pos></gml:Point>')
for href, typ in [("#p1", "simple"), ("#p2", "simple"), ("p1", "simple"), ("#", "simple"), ("#p1", "extended"),
                  ("", "simple"), ("#p1' or '1'='1", "simple"), ("#a']|//*[@id='", "simple")]:
    ref = '<gml:Point xlink:type="%s" xlink:href="%s"/>' % (typ, href)
    L.append(q(gx(DEF + gm(ref))))
    L.append(q(gx(gm(ref) + DEF)))
    L.append(q('<gml:LineString%s><gml:pointProperty><gml:Point gml:id="p1"><gml:pos>1 2</gml:pos></gml:Point></gml:pointProperty><gml:pointProperty>%s</gml:pointProperty></gml:LineString>' % (X, ref)))
L.append(q(gx(DEF + DEF + gm('<gml:Point xlink:type="simple" xlink:href="#p1"/>'))))
L.append(q(gx(DEF + gm('<gml:Point xlink:href="#p1"><gml:pos>5 5</gml:pos></gml:Point>'))))
# referencia a un ancestro
for d in ['<gml:MultiGeometry%s gml:id="m"><gml:geometryMember><gml:MultiGeometry xlink:type="simple" xlink:href="#m"/></gml:geometryMember></gml:MultiGeometry>' % X,
          '<gml:Point%s gml:id="p" xlink:type="simple" xlink:href="#p"/>' % X]:
    L.append(q(d))
for k, inner in [("LineString", "<gml:posList>1 2 3 4</gml:posList>"),
                 ("LinearRing", "<gml:posList>0 0 0 1 1 1 0 0</gml:posList>"),
                 ("Polygon", "<gml:exterior><gml:LinearRing><gml:posList>0 0 0 1 1 1 0 0</gml:posList></gml:LinearRing></gml:exterior>"),
                 ("Curve", "<gml:segments><gml:LineStringSegment><gml:posList>1 2 3 4</gml:posList></gml:LineStringSegment></gml:segments>"),
                 ("Triangle", "<gml:exterior><gml:LinearRing><gml:posList>0 0 0 1 1 1 0 0</gml:posList></gml:LinearRing></gml:exterior>"),
                 ("Surface", "<gml:patches><gml:PolygonPatch><gml:exterior><gml:LinearRing><gml:posList>0 0 0 1 1 1 0 0</gml:posList></gml:LinearRing></gml:exterior></gml:PolygonPatch></gml:patches>"),
                 ("MultiPoint", "<gml:pointMember><gml:Point><gml:pos>1 2</gml:pos></gml:Point></gml:pointMember>"),
                 ("MultiPolygon", ""), ("MultiLineString", ""), ("MultiCurve", ""), ("MultiSurface", ""),
                 ("PolyhedralSurface", ""), ("Tin", ""), ("MultiGeometry", "")]:
    d = gm('<gml:%s gml:id="g" srsName="EPSG:4326">%s</gml:%s>' % (k, inner, k))
    L.append(q(gx(d + gm('<gml:%s xlink:type="simple" xlink:href="#g"/>' % k))))

# entidades y DTD: nada externo se carga
PT = "<Point><pos>%s</pos></Point>"
for d in [
    '<!DOCTYPE Point [<!ENTITY a "1 2">]>' + PT % "&a;",
    '<!DOCTYPE Point [<!ENTITY a "1"><!ENTITY b "&a; 2">]>' + PT % "&b;",
    '<!DOCTYPE Point [<!ENTITY a "<pos>3 4</pos>">]><Point>&a;</Point>',
    '<!DOCTYPE Point [<!ENTITY a SYSTEM "file:///etc/hostname">]>' + PT % "&a;",
    '<!DOCTYPE Point [<!ENTITY a SYSTEM "file:///etc/hostname">]>' + PT % "1 &a; 2",
    '<!DOCTYPE Point [<!ENTITY a SYSTEM "file:///etc/hostname">]>' + PT % "1 2&a;",
    '<!DOCTYPE Point [<!ENTITY a SYSTEM "http://127.0.0.1:9/x">]>' + PT % "1 2&a;",
    '<!DOCTYPE Point [<!ENTITY % p SYSTEM "file:///etc/hostname"> %p;]>' + PT % "1 2",
    '<!DOCTYPE Point SYSTEM "file:///etc/hostname">' + PT % "1 2",
    '<!DOCTYPE Point SYSTEM "http://127.0.0.1:9/x.dtd">' + PT % "1 2",
    '<!DOCTYPE Point [<!ATTLIST Point srsName CDATA "EPSG:4326">]>' + PT % "1 2",
    '<!DOCTYPE Point [<!ELEMENT Point EMPTY>]>' + PT % "1 2",
    PT % "&indefinida;",
]:
    L.append(q(d))

# anidamiento en el límite de libxml2
for n in (50, 120, 127, 130, 300):
    d = P
    for _ in range(n):
        d = "<MultiGeometry><geometryMember>%s</geometryMember></MultiGeometry>" % d
    L.append(q(d))

# mutaciones aleatorias de documentos válidos (sin xlink)
for d in docs:
    for _ in range(6):
        m = d
        for _ in range(R.choice([1, 1, 2, 3])):
            m = mutate(m)
        L.append(q(m))
write("xmlin_gml", L)

# ------------------------------------------------------------------ KML
KNS = ' xmlns="http://www.opengis.net/kml/2.2"'


def kcoords(p):
    sep = R.choice([" ", " ", "\n", "  "])
    return "<coordinates>%s</coordinates>" % sep.join(",".join(x) for x in p)


def kgeom(kind, dim, depth=0):
    if kind == "Point":
        return "<Point>%s</Point>" % kcoords(pts(1, dim))
    if kind == "LineString":
        return "<LineString>%s</LineString>" % kcoords(pts(R.randint(2, 5), dim))
    if kind == "Polygon":
        def ring():
            return "<LinearRing>%s</LinearRing>" % kcoords(pts(R.randint(4, 6), dim, R.random() < 0.7))
        body = "<outerBoundaryIs>%s</outerBoundaryIs>" % ring()
        body += "".join("<innerBoundaryIs>%s</innerBoundaryIs>" % ring() for _ in range(R.choice([0, 0, 1, 2])))
        return "<Polygon>%s</Polygon>" % body
    n = R.randint(1, 4)
    ks = [R.choice(["Point", "LineString", "Polygon"] + (["MultiGeometry"] if depth < 2 else [])) for _ in range(n)]
    if R.random() < 0.4:
        ks = [ks[0]] * n
    return "<MultiGeometry>%s</MultiGeometry>" % "".join(kgeom(k, dim, depth + 1) for k in ks)


def k(doc):
    return "SELECT ST_AsEWKT(ST_GeomFromKML(%s))" % lit(doc)


L = []
docs = []
for kind in ("Point", "LineString", "Polygon", "MultiGeometry"):
    for dim in (2, 3):
        for v in range(30 if kind == "MultiGeometry" else 12):
            d = kgeom(kind, dim)
            if v % 3 == 1:
                d = with_ns(d, KNS)
            if v % 5 == 4:
                d = pretty(d)
            if v % 7 == 6:
                d = d.replace("</", "</k:").replace("<", "<k:").replace("<k:/", "</")
                d = with_ns(d, ' xmlns:k="http://www.opengis.net/kml/2.2"')
            docs.append(d)
            L.append(k(d))
L += ["SELECT ST_GeomFromKML(NULL)"] + ["SELECT ST_GeomFromKML(%s)" % lit(d) for d in docs[::11]]
for t in TEXTS + ["1,2 3", "1,2,3 4,5", "1,2,3,4", "1 , 2", "1,2,3 ", " 1,2 ", "1,2+3,4", "1,2-3,4", "1,2.5.5",
                  "+inf,2", "-nan,2", "+0x10,2", "-infinity,+nan", "1e999,2", "1e-999,2", "4.9e-324,1", ".,1", "+,1",
                  "-.5,.5", "1,2 3,", "1,2,x", "1,2;3,4", "1,\n2", "1,2,\n3 4,5,6", "1,2a", "a", "1,2 a"]:
    L.append(k("<Point>%s</Point>" % ("<coordinates>%s</coordinates>" % t)))
    L.append(k("<LineString><coordinates>%s</coordinates></LineString>" % t))
RC = "<coordinates>0,0 0,1 1,1 0,0</coordinates>"
for d in ["<Point/>", "<Point></Point>", "<Point> </Point>", "<Point><a/></Point>", "<Point><coordinates/></Point>",
          "<LineString/>", "<Polygon/>", "<MultiGeometry/>", "<MultiGeometry> </MultiGeometry>",
          "<MultiGeometry><a/></MultiGeometry>", "<MultiGeometry><Point/></MultiGeometry>",
          "<MultiGeometry><Point><coordinates>1,2</coordinates></Point><Point/><Point><coordinates>3,4</coordinates></Point></MultiGeometry>",
          "<MultiGeometry><MultiGeometry><MultiGeometry><Point><coordinates>1,2</coordinates></Point></MultiGeometry></MultiGeometry></MultiGeometry>",
          "<Polygon><outerBoundaryIs/></Polygon>", "<Polygon><outerBoundaryIs><LinearRing/></outerBoundaryIs></Polygon>",
          "<Polygon><innerBoundaryIs><LinearRing>%s</LinearRing></innerBoundaryIs></Polygon>" % RC,
          "<Polygon><outerBoundaryIs><LinearRing>%s</LinearRing><LinearRing>%s</LinearRing></outerBoundaryIs></Polygon>" % (RC, RC),
          "<Polygon><outerBoundaryIs><LinearRing><coordinates>0,0 0,1 1,1</coordinates></LinearRing></outerBoundaryIs></Polygon>",
          "<Polygon><outerBoundaryIs><LinearRing><coordinates>0,0,1 0,1,1 1,1,1 0,0,2</coordinates></LinearRing></outerBoundaryIs></Polygon>",
          "<Model/>", "<kml><Point><coordinates>1,2</coordinates></Point></kml>", "", "x", "<a",
          '<Point xmlns="urn:x"><coordinates>1,2</coordinates></Point>',
          '<k:Point xmlns:k="urn:x"><coordinates>1,2</coordinates></k:Point>',
          '<!DOCTYPE Point [<!ENTITY a "1,2">]><Point><coordinates>&a;</coordinates></Point>',
          '<!DOCTYPE Point [<!ENTITY a SYSTEM "file:///etc/hostname">]><Point><coordinates>1,2 &a;</coordinates></Point>',
          "<Point><coordinates><![CDATA[1,2]]></coordinates></Point>",
          "<Point><coordinates>1,<!--x-->2</coordinates></Point>",
          "<Point><extrude>1</extrude><coordinates>1,2</coordinates><coordinates>3,4</coordinates></Point>",
          ]:
    L.append(k(d))
for n in (100, 127, 130, 260):
    d = "<Point><coordinates>1,2</coordinates></Point>"
    for _ in range(n):
        d = "<MultiGeometry>%s</MultiGeometry>" % d
    L.append(k(d))
for d in docs:
    for _ in range(4):
        m = d
        for _ in range(R.choice([1, 1, 2, 3])):
            i = R.randrange(len(m))
            x = R.randrange(5)
            if x == 0:
                m = m[:i] + m[i + 1:]
            elif x == 1:
                m = m[:i] + R.choice(" .,-+eE0x1<>\n") + m[i:]
            elif x == 2:
                m = m.replace(",", R.choice([" ", ", ", ",,", ""]), 1)
            elif x == 3:
                a = m.find(">", i)
                m = m if a < 0 else m[:a + 1] + R.choice(["", " ", " 1 ", "<!--c-->", "<a/>", "7,7 "]) + m[a + 1:]
            else:
                t = R.choice(["coordinates", "Point", "outerBoundaryIs", "LinearRing", "MultiGeometry"])
                m = m.replace(t, R.choice(["coordinates", "Point", "innerBoundaryIs", "other"]))
        L.append(k(m))
write("xmlin_kml", L)
