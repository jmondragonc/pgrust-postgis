#!/usr/bin/env python3
"""Casos de MARC21 (semilla fija): marc21_out.sql, marc21_in.sql.

Ojo con el oráculo: C cae con un `subfield` sin `code`, y con literales más
cortos que el formato que dicen tener lee memoria sin inicializar. No se
generan.
"""
import os
import random

HERE = os.path.dirname(os.path.abspath(__file__))
R = random.Random(20261225)


def write(name, lines):
    with open(os.path.join(HERE, "cases", name + ".sql"), "w") as fh:
        fh.write("\n".join(lines) + "\n")
    print(name, len(lines))


def lit(s):
    s = s.replace("\\", "\\\\").replace("'", "''")
    s = s.replace("\n", "\\n").replace("\t", "\\t").replace("\r", "\\r")
    return "E'%s'" % s


FORMATS = ["hdddmmss", "dddmmss"]
for base in ("hddd", "ddd", "hdddmm", "dddmm", "hdddmmss", "dddmmss"):
    for sep in ".,":
        for n in (1, 3, 6):
            FORMATS.append(base + sep + base[-1] * n)
BAD = ["", "h", "hddd", "dddmm", "ddd.", ".ddd", "ddd.m", "ddd.d,d", "hddd.ddx", "DDD.DD", "xdddmmss", "ddd;dd"]
COORDS = [0, -0.0, 1, -1, 0.5, -0.5, 7.625, -7.625, 45.999999, -45.999999, 59.9999999, 99.5, -99.5,
          100, -100, 179.999999, -179.999999, 180, -180, 1e-9, -1e-9, 12.508333333, -0.016666666, 500.25, -500.25]


def pt(x, y, srid=4326):
    return "'SRID=%d;POINT(%r %r)'::geometry" % (srid, x, y)


def out_case(geom, fmt=None):
    if fmt is None:
        return "SELECT ST_AsMARC21(%s);" % geom
    return "SELECT ST_AsMARC21(%s, %s);" % (geom, lit(fmt))


out = []
for f in FORMATS:
    out.append(out_case(pt(-4.504289, 54.253230), f))
    for _ in range(6):
        out.append(out_case(pt(R.choice(COORDS), R.choice(COORDS)), f))
    a, b = sorted(R.uniform(-180, 180) for _ in range(2))
    c, d = sorted(R.uniform(-90, 90) for _ in range(2))
    out.append(out_case("ST_MakeEnvelope(%r, %r, %r, %r, 4326)" % (a, c, b, d), f))
for _ in range(1500):
    x = R.choice((R.choice(COORDS), round(R.uniform(-180, 180), R.choice((0, 2, 4, 9))),
                  R.randint(-180, 179) + R.choice((59.9999, 59.99999999, 0.999999, 30)) / 60))
    y = R.choice((R.choice(COORDS), R.uniform(-90, 90)))
    out.append(out_case(pt(x, y), R.choice(FORMATS)))
for f in BAD:
    out.append(out_case(pt(1, 2), f))
out.append(out_case(pt(1, 2)))
for wkt in ("POINT EMPTY", "LINESTRING EMPTY", "GEOMETRYCOLLECTION EMPTY", "LINESTRING(1 2,-3 4)",
            "POLYGON((0 0,4 0,4 4,0 4,0 0),(1 1,1 2,2 2,1 1))", "MULTIPOINT((1 2),(-3 -4))",
            "MULTIPOINT((1 2),EMPTY)", "MULTILINESTRING((0 0,1 1),(2 2,3 3))",
            "MULTIPOLYGON(((0 0,1 0,1 1,0 0)),((5 5,9 5,9 9,5 5)))",
            "GEOMETRYCOLLECTION(POINT(1 2),GEOMETRYCOLLECTION(LINESTRING(0 0,5 5),POINT(9 9)))",
            "GEOMETRYCOLLECTION(POINT EMPTY,POINT(3 3))", "GEOMETRYCOLLECTION(GEOMETRYCOLLECTION EMPTY)",
            "POINT Z (1 2 3)", "LINESTRING ZM (1 2 3 4,5 6 7 8)", "TIN(((0 0,1 0,1 1,0 0)))",
            "TRIANGLE((0 0,1 0,1 1,0 0))", "POLYHEDRALSURFACE(((0 0,1 0,1 1,0 0)))"):
    out.append(out_case("'SRID=4326;%s'::geometry" % wkt))
    out.append(out_case("'SRID=4326;%s'::geometry" % wkt, "hddd.dddd"))
for srid in (0, 4269, 4267, 3857, 32633, 999999):
    out.append(out_case("ST_SetSRID(ST_MakePoint(1, 2), %d)" % srid))
    out.append(out_case("ST_SetSRID('POINT EMPTY'::geometry, %d)" % srid))
out.append("SELECT ST_AsMARC21(NULL);")
out.append("SELECT ST_AsMARC21(%s, NULL);" % pt(1, 2))
out.append("SELECT ST_AsMARC21(ST_MakeLine(ST_SetSRID(ST_MakePoint(i, -i / 2.0), 4326)), 'hdddmm.mmm') "
           "FROM generate_series(1, 90) i;")
write("marc21_out", out)

# --- Entrada ----------------------------------------------------------------
inp = []


def call(xml):
    inp.append("SELECT ST_AsEWKT(ST_GeomFromMARC21(%s));" % lit(xml))


def sub(code, text):
    return '<subfield code="%s">%s</subfield>' % (code, text)


def field(values, tag="034", extra=""):
    body = "".join(sub(c, v) for c, v in zip("defg", values))
    return '<datafield tag="%s" ind1="1" ind2=" ">%s%s%s</datafield>' % (tag, sub("a", "a"), body, extra)


def record(*fields, root='record xmlns="http://www.loc.gov/MARC21/slim"', close="record"):
    return "<%s>%s</%s>" % (root, "".join(fields), close)


def digits(n):
    return "".join(R.choice("0123456789") for _ in range(n))


def literal(pos, neg):
    h = R.choice(("", pos, neg, "+", "-"))
    deg = "0" + digits(2) if R.random() < 0.7 else "1" + str(R.randint(0, 7)) + digits(1)
    mm, ss = "%02d" % R.randint(0, 59), "%02d" % R.randint(0, 59)
    sep = R.choice(".,")
    frac = digits(R.randint(1, 8))
    body = R.choice((deg, deg + mm, deg + mm + ss, deg + mm + digits(1), deg + digits(1), deg + mm + ss + digits(2),
                     deg + sep + frac, deg + mm + sep + frac, deg + mm + ss + sep + frac, deg + sep))
    return h + body


for _ in range(1500):
    fields = []
    for _ in range(R.choice((1, 1, 1, 2, 3, 5))):
        w = literal("E", "W")
        n = literal("N", "S")
        e = w if R.random() < 0.35 else literal("E", "W")
        s = n if R.random() < 0.35 else literal("N", "S")
        fields.append(field((w, e, n, s)))
    call(record(*fields))
good = ("W0043000", "E0043000", "N0550000", "S0541500")
point = ("E0043000", "E0043000", "N0550000", "N0550000")
call(record(field(good)))
call(record(field(point)))
call(record(field(point), field(point)))
call(record(field(good), field(good)))
call(record(field(point), field(good), field(point)))
call(record(field(good), field(point), field(point)))
call(record())
call(record(field(good, tag="035")))
call(record('<datafield ind1="1">%s</datafield>' % sub("d", "x")))
call(record('<datafield tag="034">%s</datafield>' % sub("a", "a")))
call(record('<controlfield tag="001">1</controlfield>', field(good), "texto", "<!-- c -->"))
call(record('<datafield tag="034">%s%s</datafield>' % (field(good)[0:0], sub("z", "basura"))))
for k in range(1, 4):
    call(record(field(good[:k])))
call(record(field(good, extra=sub("d", "E0100000"))))
call(record(field(good, extra=sub("h", "basura"))))
call(record(field(good, extra=sub("", "basura"))))
call(record(field(good, extra=sub("dd", "basura"))))
for bad in ("", "1", "12", "E12", "E1.3", "1.345", "+12", "X0430000", "004a000", "004.30.0", "004.30,0",
            "E004 3000", " 0043000", "0043000 ", "ñ043000", "--0430000", "NE043000"):
    call(record(field((bad, "E0043000", "N0550000", "S0541500"))))
call(record(field(("<![CDATA[E0043000]]>", "E00<b>430</b>00", "&#78;0550000", "S054<!-- x -->1500"))))
call(record(field(good), root="record"))
call(record(field(good), root='marc:record xmlns:marc="http://www.loc.gov/MARC21/slim"', close="marc:record"))
call(record(field(good), root="x:record", close="x:record"))
call(record(field(good), root="collection", close="collection"))
call(record(field(good), root="Record", close="Record"))
call('<record><m:datafield xmlns:m="u" m:tag="034">%s</m:datafield></record>'
     % "".join('<m:subfield xmlns:n="v" n:code="%s">%s</m:subfield>' % p for p in zip("defg", good)))
call('<?xml version="1.0" encoding="UTF-8"?>\n' + record("\n  ", field(good), "\n"))
call('<!DOCTYPE record [<!ENTITY a "E0043000">]>' + record(field(("&a;", "&a;", "N0550000", "N0550000"))))
call('<!DOCTYPE record [<!ENTITY x SYSTEM "file:///etc/passwd">]>'
     + record(field(("&x;", "E0043000", "N0550000", "N0550000"))))
for text in ("", " ", "<record>", "no es xml", "<record></Record>", "<record/>", "<a/>"):
    call(text)
inp.append("SELECT ST_GeomFromMARC21(NULL);")
inp.append("SELECT ST_AsEWKT(ST_GeomFromMARC21(ST_AsMARC21('SRID=4326;MULTIPOINT((1 2),(-3 -4))'::geometry)));")
for f in ("hdddmmss", "hddd.dddddd", "hdddmm.mmmm", "hdddmmss.sss", "ddd,dddd"):
    inp.append("SELECT ST_AsEWKT(ST_GeomFromMARC21(ST_AsMARC21(ST_MakeEnvelope(-10.5, -3.25, 7.125, 9.5, 4326), "
               "'%s')));" % f)
write("marc21_in", inp)
