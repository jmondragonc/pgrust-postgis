#!/usr/bin/env python3
"""Genera tests/postgis/cases/{brin,spgist}_*.sql (un lote por línea).

Cada lote crea sus tablas TEMP con datos deterministas, y consulta primero sin
índice y después con él: salen dos filas por consulta (cuenta y md5 de los id)
que deben coincidir entre sí y con el oráculo.
"""
import os

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "cases")


def write(name, lines):
    with open(os.path.join(OUT, name), "w") as f:
        f.write("-- generado por gen_brin_spgist.py\n")
        for l in lines:
            assert "\n" not in l
            f.write(l + "\n")


X = "(mod(i*7919,10007)/10007.0*1000.0 - 500.0)"
Y = "(mod(i*104729,10009)/10009.0*1000.0 - 500.0)"
W = "(mod(i*31,17)/4.0 + 0.1)"
H = "(mod(i*37,13)/3.0 + 0.1)"
Z = "(mod(i*13,101) - 50.0)"
M = "(mod(i*11,97) * 1.0)"
# orden espacial de inserción: hace útiles los rangos BRIN
SX = "((i/50)*10.0 - 500.0 + mod(i,7)/10.0)"
SY = "(mod(i,50)*20.0 - 500.0)"


def pt(x, y, *r):
    return "ST_MakePoint(%s)" % ",".join((x, y) + r)


BOX = "ST_MakeEnvelope(%s,%s,%s+%s,%s+%s)" % (X, Y, X, W, Y, H)
KINDS = {
    "points": pt(X, Y),
    "sorted": pt(SX, SY),
    "boxes": BOX,
    "lines": "ST_MakeLine(%s, %s)" % (pt(X, Y), pt(X + "+" + W, Y + "-" + H)),
    "dups": pt("(mod(i,3)*1.0)", "(mod(i,2)*1.0)"),
    "same": "'LINESTRING(1 1,2 2)'::geometry",
    "nulls": "CASE WHEN mod(i,5)=0 THEN %s END" % pt(X, Y),
    "mixed": "CASE mod(i,10) WHEN 0 THEN NULL WHEN 1 THEN 'POINT EMPTY'::geometry "
             "WHEN 2 THEN %s WHEN 3 THEN %s WHEN 4 THEN 'LINESTRING EMPTY'::geometry "
             "WHEN 5 THEN %s ELSE %s END" % (BOX, pt(X, Y, Z), "ST_MakePointM(%s,%s,%s)" % (X, Y, M), pt(X, Y)),
    "emptyfirst": "CASE WHEN mod(i,200)<3 THEN 'POINT EMPTY'::geometry ELSE %s END" % pt(SX, SY),
    "weird": "CASE mod(i,9) WHEN 0 THEN ST_MakePoint('Infinity'::float8,0) WHEN 1 THEN ST_MakePoint('-Infinity'::float8,'-Infinity'::float8) "
             "WHEN 2 THEN ST_MakePoint('NaN'::float8,'NaN'::float8) WHEN 3 THEN 'LINESTRING(0 0,1e300 1e300)'::geometry "
             "WHEN 4 THEN ST_MakeLine(ST_MakePoint('NaN'::float8,0), ST_MakePoint(1,1)) ELSE %s END" % pt(X, Y),
    "points3d": pt(X, Y, Z),
    "xym": "ST_MakePointM(%s,%s,%s)" % (X, Y, M),
    "xyzm": pt(X, Y, Z, M),
    "dims": "CASE mod(i,4) WHEN 0 THEN %s WHEN 1 THEN %s WHEN 2 THEN ST_MakePointM(%s,%s,%s) ELSE %s END"
            % (pt(X, Y), pt(X, Y, Z), X, Y, M, pt(X, Y, Z, M)),
    # sin vacías, para oct-tree 3D (C falla al indexarlas)
    "boxes3d": "CASE WHEN mod(i,11)=0 THEN NULL ELSE ST_3DMakeBox(%s, %s)::box3d::geometry END"
               % (pt(X, Y, Z), pt(X + "+" + W, Y + "+" + H, Z + "+2")),
    "nd_mixed": "CASE mod(i,10) WHEN 0 THEN NULL WHEN 1 THEN %s WHEN 2 THEN %s WHEN 3 THEN ST_MakePointM(%s,%s,%s) "
                "WHEN 4 THEN ST_MakePoint('Infinity'::float8,0) ELSE %s END" % (BOX, pt(X, Y, Z), X, Y, M, pt(X, Y)),
}

LON = "(mod(i*7919,3607)/10.0 - 180.0)"
LAT = "(mod(i*104729,1801)/10.0 - 90.0)"
GEOG = {
    "world": "ST_MakePoint(%s,%s)::geography" % (LON, LAT),
    "antimeridian": "ST_MakePoint(CASE WHEN mod(i,2)=0 THEN 179.0 + mod(i,100)/100.0 ELSE -179.0 - mod(i,100)/100.0 END, mod(i,60)-30.0)::geography",
    "poles": "ST_MakePoint(%s, CASE WHEN mod(i,2)=0 THEN 89.0 + mod(i,101)/100.0 ELSE -89.0 - mod(i,101)/100.0 END)::geography" % LON,
    "gmixed": "CASE mod(i,8) WHEN 0 THEN NULL WHEN 1 THEN 'POINT EMPTY'::geography "
              "WHEN 2 THEN ST_MakeLine(ST_MakePoint(179.5,mod(i,50)), ST_MakePoint(-179.5,mod(i,50)+1))::geography "
              "ELSE ST_MakePoint(%s,%s)::geography END" % (LON, LAT),
}


def table(n, expr, name="t", first=1):
    return ("CREATE TEMP TABLE %s AS SELECT i AS id, %s AS g FROM generate_series(%d,%d) i"
            % (name, expr, first, first + n - 1))


SEQ = "SET enable_seqscan=on; SET enable_indexscan=off; SET enable_bitmapscan=off"
IDX = "SET enable_seqscan=off; SET enable_indexscan=on; SET enable_bitmapscan=on"


def agg(cond):
    return "SELECT count(*), md5(coalesce(string_agg(id::text, ',' ORDER BY id), '')) FROM t WHERE %s" % cond


def batch(setup, conds, explain=True):
    s = list(setup)
    s.append(SEQ)
    s += [agg(c) for c in conds]
    s.append(IDX)
    s += [agg(c) for c in conds]
    if explain:
        s.append("EXPLAIN (COSTS OFF) %s" % agg(conds[0]))
    return "; ".join(s)


Q2 = [
    "ST_MakeEnvelope(0,0,100,100)", "ST_MakeEnvelope(-500,-500,500,500)", "ST_MakeEnvelope(-10,-10,10,10)",
    "ST_MakeEnvelope(1000,1000,1001,1001)", "ST_MakePoint(1,1)", "'LINESTRING(1 1,2 2)'::geometry",
    "'POINT EMPTY'::geometry", "ST_MakeEnvelope(-0.5,-0.5,1.5,1.5)", "'LINESTRING(-1000 0,1000 0)'::geometry",
    "ST_MakePoint('Infinity'::float8,0)",
]
OPS_SPGIST_2D = ["&&", "~", "@", "~=", "<<", "&<", "&>", ">>", "&<|", "<<|", "|>>", "|&>"]
OPS_BRIN_2D = ["&&", "~", "@"]

Q3 = [
    "ST_3DMakeBox(ST_MakePoint(0,0,-10), ST_MakePoint(100,100,10))::box3d::geometry",
    "ST_3DMakeBox(ST_MakePoint(-500,-500,-50), ST_MakePoint(500,500,50))::box3d::geometry",
    "ST_MakeEnvelope(-50,-50,50,50)", "ST_MakePoint(1,1,1)", "ST_MakePoint(1,1)",
    "ST_MakePointM(10,10,5)", "ST_MakePoint(10,10,5,5)", "'LINESTRING ZM (-100 -100 -20 10,100 100 20 60)'::geometry",
    "'LINESTRING M (-100 -100 10,100 100 60)'::geometry",
]
OPS_3D = ["&/&", "@>>", "<<@", "~=="]
OPS_ND = ["&&&", "~~", "@@", "~~="]


def spgist_cases():
    two, three, nd = [], [], []
    for kind, n in (("points", 5000), ("boxes", 5000), ("lines", 3000), ("dups", 4000), ("same", 3000),
                    ("nulls", 5000), ("mixed", 5000), ("weird", 3000)):
        setup = [table(n, KINDS[kind]), "CREATE INDEX i ON t USING spgist(g)", "ANALYZE t"]
        for op in OPS_SPGIST_2D:
            # Con duplicados hay nodos allTheSame, C reparte al azar y la poda de
            # &> y |&> (errónea en el borde) da un resultado distinto cada vez.
            if kind == "dups" and op in ("&>", "|&>"):
                continue
            two.append(batch(setup, ["g %s %s" % (op, q) for q in Q2]))
        # inserciones posteriores al índice, sobre un árbol ya partido
        setup2 = [table(n // 2, KINDS[kind]), "CREATE INDEX i ON t USING spgist(g)",
                  "INSERT INTO t SELECT i, %s FROM generate_series(%d,%d) i" % (KINDS[kind], n // 2 + 1, n)]
        for op in ("&&", "~", "@", "<<", "|>>"):
            two.append(batch(setup2, ["g %s %s" % (op, q) for q in Q2]))
    # índice pequeño (solo hojas)
    setup = [table(20, KINDS["mixed"]), "CREATE INDEX i ON t USING spgist(g)"]
    for op in ("&&", "~", "@", "~="):
        two.append(batch(setup, ["g %s %s" % (op, q) for q in Q2]))
    # join parametrizado, funciones indexables y dos claves
    setup = [table(5000, KINDS["points"]), "CREATE INDEX i ON t USING spgist(g)", "ANALYZE t",
             table(50, KINDS["boxes"], "p", 100)]
    j = "SELECT count(*), sum(t.id), sum(p.id) FROM p JOIN t ON t.g && ST_Expand(p.g, 20)"
    two.append("; ".join(setup + [SEQ, j, IDX, j, "EXPLAIN (COSTS OFF) " + j]))
    two.append(batch(setup, ["ST_Intersects(g, ST_MakeEnvelope(0,0,100,100))",
                             "ST_DWithin(g, ST_MakePoint(1,1), 50)",
                             "ST_Contains(ST_MakeEnvelope(0,0,100,100), g)",
                             "g && ST_MakeEnvelope(0,0,200,200) AND g >> ST_MakePoint(50,0)",
                             "g && ST_MakeEnvelope(0,0,200,200) AND g @ ST_MakeEnvelope(100,100,300,300)"]))

    for kind, n in (("points3d", 5000), ("boxes3d", 4000), ("dims", 4000), ("xym", 3000), ("same", 3000), ("nulls", 5000)):
        setup = [table(n, KINDS[kind]), "CREATE INDEX i ON t USING spgist(g spgist_geometry_ops_3d)", "ANALYZE t"]
        for op in OPS_3D:
            three.append(batch(setup, ["g %s %s" % (op, q) for q in Q3]))
        setup2 = [table(n // 2, KINDS[kind]), "CREATE INDEX i ON t USING spgist(g spgist_geometry_ops_3d)",
                  "INSERT INTO t SELECT i, %s FROM generate_series(%d,%d) i" % (KINDS[kind], n // 2 + 1, n)]
        three.append(batch(setup2, ["g &/& %s" % q for q in Q3]))
    # C no admite vacías en el oct-tree 3D ni como consulta
    three.append(table(10, KINDS["mixed"]) + "; CREATE INDEX i ON t USING spgist(g spgist_geometry_ops_3d)")
    three.append(table(2000, KINDS["points3d"]) + "; CREATE INDEX i ON t USING spgist(g spgist_geometry_ops_3d); "
                 + IDX + "; " + agg("g &/& 'POINT EMPTY'::geometry"))
    three.append(table(2000, KINDS["points3d"]) + "; CREATE INDEX i ON t USING spgist(g spgist_geometry_ops_3d); "
                 "INSERT INTO t VALUES (0, 'POINT EMPTY')")

    qnd = Q3 + ["'POINT EMPTY'::geometry", "ST_MakePoint('Infinity'::float8,0)"]
    for kind, n in (("points3d", 5000), ("dims", 5000), ("xym", 3000), ("xyzm", 4000), ("nd_mixed", 5000),
                    ("same", 3000), ("nulls", 5000), ("boxes3d", 4000)):
        setup = [table(n, KINDS[kind]), "CREATE INDEX i ON t USING spgist(g spgist_geometry_ops_nd)", "ANALYZE t"]
        for op in OPS_ND:
            # En C, nextCubeBox desborda su copia al bajar de 4 a 2 dimensiones
            # ("pfree called with invalid pointer").
            if kind == "nd_mixed" and op == "&&&":
                continue
            nd.append(batch(setup, ["g %s %s" % (op, q) for q in qnd]))
        setup2 = [table(n // 2, KINDS[kind]), "CREATE INDEX i ON t USING spgist(g spgist_geometry_ops_nd)",
                  "INSERT INTO t SELECT i, %s FROM generate_series(%d,%d) i" % (KINDS[kind], n // 2 + 1, n)]
        if kind != "nd_mixed":
            nd.append(batch(setup2, ["g &&& %s" % q for q in qnd]))
    # una vacía no se puede indexar (compress devuelve NULL); el OID del mensaje varía
    nd.append("DO $$ BEGIN CREATE TEMP TABLE t(g geometry); CREATE INDEX ON t USING spgist(g spgist_geometry_ops_nd); "
              "INSERT INTO t VALUES ('POINT EMPTY'); EXCEPTION WHEN others THEN "
              "RAISE NOTICE '% %', SQLSTATE, regexp_replace(SQLERRM, '[0-9]+', 'N'); END $$")
    write("spgist_2d.sql", two)
    write("spgist_3d.sql", three)
    write("spgist_nd.sql", nd)


QG = [
    "ST_MakeEnvelope(-10,-10,10,10,4326)::geography", "ST_MakeEnvelope(30,30,80,60,4326)::geography",
    "'SRID=4326;LINESTRING(179 0,-179 1)'::geography", "'SRID=4326;POINT(180 0)'::geography",
    "'SRID=4326;POINT(0 90)'::geography", "'SRID=4326;POINT(0 -90)'::geography",
    "'SRID=4326;POLYGON((0 89,90 89,180 89,-90 89,0 89))'::geography",
    "'SRID=4326;POINT EMPTY'::geography", "ST_MakePoint(-179.5, 10)::geography",
]


def geog_conds():
    c = ["g && %s" % q for q in QG]
    c += ["ST_DWithin(g, 'SRID=4326;POINT(180 0)'::geography, 500000)",
          "ST_DWithin(g, 'SRID=4326;POINT(0 90)'::geography, 100000)",
          "ST_Intersects(g, 'SRID=4326;LINESTRING(179 0,-179 1)'::geography)"]
    return c


def spgist_geog_cases():
    out = []
    for kind, n in (("world", 5000), ("antimeridian", 4000), ("poles", 4000), ("gmixed", 4000)):
        expr = GEOG[kind]
        if kind == "gmixed":
            # el oct-tree ND no admite vacías
            expr = expr.replace("WHEN 1 THEN 'POINT EMPTY'::geography ", "WHEN 1 THEN NULL ")
        setup = [table(n, expr), "CREATE INDEX i ON t USING spgist(g)", "ANALYZE t"]
        out.append(batch(setup, geog_conds()))
        setup2 = [table(n // 2, expr), "CREATE INDEX i ON t USING spgist(g)",
                  "INSERT INTO t SELECT i, %s FROM generate_series(%d,%d) i" % (expr, n // 2 + 1, n)]
        out.append(batch(setup2, geog_conds()))
    write("spgist_geography.sql", out)


def brin(opclass, kind_expr, n, ppr, conds, extra=()):
    using = "USING brin(g %s) WITH (pages_per_range=%d)" % (opclass, ppr)
    out = [batch([table(n, kind_expr), "CREATE INDEX i ON t %s" % using, "ANALYZE t"] + list(extra), conds)]
    # creado con la mitad de las filas: el resto entra por el índice ya hecho
    setup = [table(n // 2, kind_expr), "CREATE INDEX i ON t %s" % using,
             "INSERT INTO t SELECT i, %s FROM generate_series(%d,%d) i" % (kind_expr, n // 2 + 1, n)]
    out.append(batch(setup, conds))
    out.append(batch(setup + ["SELECT brin_summarize_new_values('i')"], conds))
    # creado sobre la tabla vacía, resumido después, y con un rango desresumido
    setup = [table(n, kind_expr, "s"), "CREATE TEMP TABLE t(id int, g %s)" % ("geography" if "geography" in kind_expr else "geometry"),
             "CREATE INDEX i ON t %s" % using, "INSERT INTO t SELECT * FROM s",
             "SELECT brin_summarize_new_values('i')", "SELECT brin_desummarize_range('i', 0)"]
    out.append(batch(setup, conds))
    return out


def brin_cases():
    two, three, geog = [], [], []
    conds = ["g %s %s" % (op, q) for op in OPS_BRIN_2D for q in Q2]
    conds += ["g IS NULL", "g IS NOT NULL", "g && ST_MakeEnvelope(0,0,100,100) AND g @ ST_MakeEnvelope(-50,-50,50,50)"]
    for kind, n, ppr in (("sorted", 5000, 1), ("points", 5000, 2), ("boxes", 5000, 1), ("mixed", 5000, 1),
                         ("emptyfirst", 5000, 1), ("weird", 3000, 1), ("same", 3000, 4), ("nulls", 5000, 1),
                         ("points3d", 3000, 1)):
        two += brin("brin_geometry_inclusion_ops_2d", KINDS[kind], n, ppr, conds)
    q = Q3 + ["'POINT EMPTY'::geometry"]
    conds = ["g &&& %s" % x for x in q] + ["g IS NULL", "g IS NOT NULL"]
    for oc in ("brin_geometry_inclusion_ops_3d", "brin_geometry_inclusion_ops_4d"):
        for kind, n, ppr in (("sorted", 5000, 1), ("points3d", 5000, 1), ("xym", 3000, 1), ("xyzm", 3000, 2),
                             ("dims", 4000, 1), ("nd_mixed", 4000, 1), ("emptyfirst", 4000, 1), ("boxes3d", 3000, 1)):
            three += brin(oc, KINDS[kind], n, ppr, conds)
    for kind, n, ppr in (("world", 4000, 1), ("antimeridian", 3000, 1), ("poles", 3000, 2), ("gmixed", 4000, 1)):
        geog += brin("", GEOG[kind], n, ppr, geog_conds())
    write("brin_2d.sql", two)
    write("brin_nd.sql", three)
    write("brin_geography.sql", geog)


spgist_cases()
spgist_geog_cases()
brin_cases()
