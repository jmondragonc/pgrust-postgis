#!/usr/bin/env python3
"""Genera crates/contrib/postgis/extension/postgis--3.6.4.sql.

Lee el SQL oficial de PostGIS (docs/postgis/postgis--3.6.4.official.sql) y los
símbolos C implementados (tabla `lookup` de crates/contrib/postgis/src/lib.rs) y
emite solo lo que pgrust puede cumplir:

  * el tipo `geometry` (con su shell type) sin `analyze`,
  * funciones C cuyo símbolo está implementado y cuyos tipos existen,
  * funciones SQL y plpgsql cuyas dependencias están todas emitidas,
  * vistas cuyas funciones están emitidas,
  * casts y operadores cuyas funciones existen,
  * la tabla spatial_ref_sys y sus filas.

No se edita a mano: se regenera con `scripts/postgis-gen-sql.py`.
"""
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OFFICIAL = os.path.join(ROOT, "docs/postgis/postgis--3.6.4.official.sql")
LIBRS = os.path.join(ROOT, "crates/contrib/postgis/src/lib.rs")
OUT = os.path.join(ROOT, "crates/contrib/postgis/extension/postgis--3.6.4.sql")

VERBOSE = "-v" in sys.argv

# Tipos de PostgreSQL disponibles sin más (se comparan en minúsculas, sin [] ni espacios).
BUILTIN_TYPES = {
    "integer", "int", "int4", "float", "bigint", "int8", "smallint", "int2", "float8", "float4",
    "double precision", "real", "text", "boolean", "bool", "bytea", "cstring", "internal",
    "varchar", "character varying", "oid", "void", "name", "numeric", "regclass", "json", "jsonb", "anyelement", "record",
    "geometry", "point", "path", "polygon", "box", "trigger",
}
# Tipos de PostGIS que este build no define.
BUILTIN_ESTIMATORS = {
    "contsel", "contjoinsel", "positionsel", "positionjoinsel", "eqsel", "neqsel", "scalarltsel",
    "scalargtsel", "areasel", "areajoinsel", "matchingsel", "matchingjoinsel", "eqjoinsel",
}
# Funciones de soporte del núcleo que las clases de operadores de PostGIS reutilizan.
BUILTIN_SUPPORT = {"brin_inclusion_opcinfo", "brin_inclusion_consistent", "brin_inclusion_union"}
BOX_TYPES = ["box3d", "box2d", "box2df", "gidx"]
MISSING_TYPES = {
    "raster", "topogeometry",
}
# Tipos que el generador emite él mismo.
EMITTED_TYPES = {"spheroid", "geometry", "geometry_dump", "valid_detail", "geography", "box3d", "box2d", "box2df", "gidx"}

# Operadores propios de PostGIS (los que no pisan a los de PostgreSQL).
NO_OPS = ["&&", "~=", "<->", "<<->>", "|=|", "&<", "&>", "<<|", "|>>", "&<|", "|&>", "@", "~", "&&&",
          "<#>", "<<", ">>", "~~", "@@", "~~="]


def split_statements(sql):
    out = []
    i, n, start = 0, len(sql), 0
    while i < n:
        c = sql[i]
        if c == "'":
            i += 1
            while i < n:
                if sql[i] == "'":
                    if i + 1 < n and sql[i + 1] == "'":
                        i += 2
                        continue
                    break
                i += 1
            i += 1
            continue
        if c == "-" and sql.startswith("--", i):
            j = sql.find("\n", i)
            i = n if j < 0 else j + 1
            continue
        if c == "$":
            m = re.match(r"\$([A-Za-z_]*)\$", sql[i:])
            if m:
                tag = m.group(0)
                j = sql.find(tag, i + len(tag))
                i = j + len(tag)
                continue
        if c == ";":
            out.append(sql[start : i + 1])
            start = i + 1
        i += 1
    if sql[start:].strip():
        out.append(sql[start:])
    return out


def strip_comments(s):
    """Quita comentarios `--` fuera de literales."""
    res, i, n = [], 0, len(s)
    while i < n:
        c = s[i]
        if c == "'":
            j = i + 1
            while j < n:
                if s[j] == "'":
                    if j + 1 < n and s[j + 1] == "'":
                        j += 2
                        continue
                    break
                j += 1
            res.append(s[i : j + 1])
            i = j + 1
            continue
        if c == "$":
            m = re.match(r"\$([A-Za-z_]*)\$", s[i:])
            if m:
                tag = m.group(0)
                j = s.find(tag, i + len(tag)) + len(tag)
                res.append(s[i:j])
                i = j
                continue
        if c == "-" and s.startswith("--", i):
            j = s.find("\n", i)
            i = n if j < 0 else j
            continue
        res.append(c)
        i += 1
    return "".join(res).strip()


def match_paren(s, i):
    """s[i] == '('; devuelve el índice del ')' correspondiente."""
    depth, n = 0, len(s)
    j = i
    while j < n:
        c = s[j]
        if c == "'":
            j += 1
            while j < n and s[j] != "'":
                j += 1
        elif c == "(":
            depth += 1
        elif c == ")":
            depth -= 1
            if depth == 0:
                return j
        j += 1
    raise ValueError("paréntesis sin cerrar")


def split_args(args):
    parts, depth, cur, i = [], 0, "", 0
    while i < len(args):
        c = args[i]
        if c == "'":
            j = i + 1
            while j < len(args) and args[j] != "'":
                j += 1
            cur += args[i : j + 1]
            i = j + 1
            continue
        if c in "([":
            depth += 1
        elif c in ")]":
            depth -= 1
        if c == "," and depth == 0:
            parts.append(cur.strip())
            cur = ""
        else:
            cur += c
        i += 1
    if cur.strip():
        parts.append(cur.strip())
    return parts


def norm_type(t):
    t = re.sub(r"\s+", " ", t.strip().lower())
    t = t.replace("[]", "")
    t = {"int": "integer", "int4": "integer", "int8": "bigint", "int2": "smallint", "bool": "boolean",
         "float8": "double precision", "float": "double precision", "float4": "real", "character varying": "varchar"}.get(t, t)
    return t


def arg_type(a):
    """Tipo de un argumento `[IN|OUT] [nombre] tipo [DEFAULT x]`."""
    a = re.split(r"\s+(?:DEFAULT|=)\s+", a, maxsplit=1, flags=re.I)[0].strip()
    a = re.sub(r"^(IN|OUT|INOUT|VARIADIC)\s+", "", a, flags=re.I)
    toks = a.split()
    if len(toks) >= 2:
        two = " ".join(toks[-2:]).lower()
        if two in ("double precision", "character varying"):
            return two
        return toks[-1]
    return toks[0]


class Func:
    def __init__(self, stmt):
        self.stmt = stmt
        body = strip_comments(stmt)
        m = re.match(r"CREATE\s+OR\s+REPLACE\s+FUNCTION\s+([\w\.\"]+)\s*\(", body, re.I)
        self.name = m.group(1).lower().strip('"')
        op = body.index("(", m.end() - 1)
        cl = match_paren(body, op)
        self.args = [arg_type(a) for a in split_args(body[op + 1 : cl])]
        rest = body[cl + 1 :]
        rm = re.match(r"\s*RETURNS\s+(SETOF\s+)?(TABLE\s*\(|[\w\" ]+(?:\[\])?)", rest, re.I)
        self.ret = ""
        if rm:
            if rm.group(2).upper().startswith("TABLE"):
                self.ret = "TABLE"
            else:
                self.ret = re.sub(r"\s+AS$", "", rm.group(2).strip(), flags=re.I)
        lang = re.search(r"LANGUAGE\s+'?(\w+)'?", rest, re.I)
        self.lang = lang.group(1).lower() if lang else ""
        sym = re.search(r"AS\s+'\$libdir/postgis-3'\s*,\s*'(\w+)'", rest, re.I)
        self.symbol = sym.group(1) if sym else None
        if not sym and re.search(r"AS\s+'\$libdir/postgis-3'\s+LANGUAGE", rest, re.I):
            # Sin símbolo explícito, C usa el nombre de la función tal cual.
            self.symbol = re.match(r"CREATE\s+OR\s+REPLACE\s+FUNCTION\s+([\w\.\"]+)", body, re.I).group(1).strip('"')
        self.rest = rest
        self.sig = (self.name, tuple(norm_type(a) for a in self.args))

    def types(self):
        ret = [norm_type(self.ret)] if self.ret and self.ret != "TABLE" else []
        # `RETURNS record` con parámetros OUT: la forma de la fila ya está declarada.
        if ret == ["record"] and re.search(r"[(,]\s*OUT\s", self.stmt, re.I):
            ret = []
        return [norm_type(a) for a in self.args] + ret


def implemented_symbols():
    """Símbolos de todos los `fn lookup(` de src/**/*.rs, incluidos los brazos `"a" | "b" =>`."""
    syms = set()
    srcdir = os.path.dirname(LIBRS)
    for root, _dirs, files in os.walk(srcdir):
        for fn in sorted(files):
            if not fn.endswith(".rs"):
                continue
            src = open(os.path.join(root, fn)).read()
            for m in re.finditer(r"fn lookup\(", src):
                i = m.start()
                j = src.find("_ =>", i)
                k = src.find("\n}\n", i)
                if j < 0 or (0 <= k < j):
                    j = k
                if j < 0:
                    continue
                for arm in re.findall(r'((?:"\w+"\s*\|\s*)*"\w+")\s*=>', src[i:j]):
                    syms |= set(re.findall(r'"(\w+)"', arm))
    return syms


def types_ok(types, emitted_types):
    for t in types:
        t = norm_type(t)
        if t in MISSING_TYPES:
            return False
        if t not in BUILTIN_TYPES and t not in emitted_types:
            # tipo desconocido (p. ej. de otro esquema): no se emite
            return False
    return True


def is_sql(f):
    return f.lang in ("sql", "plpgsql")


def main():
    official = open(OFFICIAL).read()
    stmts = split_statements(official)
    impl = implemented_symbols()

    funcs = []
    all_defined_names = set()
    others = []
    for s in stmts:
        body = strip_comments(s)
        if re.match(r"CREATE\s+OR\s+REPLACE\s+FUNCTION", body, re.I):
            f = Func(s)
            funcs.append(f)
            all_defined_names.add(f.name)
        else:
            others.append(s)

    emitted = []  # lista de Func
    emitted_sigs = set()
    emitted_names = set()
    dropped = []

    # --- Funciones C ---
    for f in funcs:
        if f.lang == "c" and f.symbol in impl and types_ok(f.types(), EMITTED_TYPES):
            emitted.append(f)
            emitted_sigs.add(f.sig)
            emitted_names.add(f.name)
        elif f.lang == "c":
            dropped.append((f.name, "símbolo no implementado o tipo ausente"))

    # Operadores cuyo procedimiento C está emitido: ya no cuentan como "no emitidos".
    emitted_ops = set()
    emitted_opsigs = set()
    for st in others:
        mo = re.match(r"CREATE\s+OPERATOR\s+(\S+?)\s*\(", strip_comments(st), re.I)
        mp = re.search(r"(?:FUNCTION|PROCEDURE)\s*=\s*([\w\"]+)", strip_comments(st), re.I)
        if mo and mp and mp.group(1).lower() in emitted_names:
            emitted_ops.add(mo.group(1))
            ol = re.search(r"LEFTARG\s*=\s*([\w\"]+)", strip_comments(st), re.I)
            orr = re.search(r"RIGHTARG\s*=\s*([\w\"]+)", strip_comments(st), re.I)
            ots = tuple(norm_type(x.group(1)) for x in (ol, orr) if x)
            if (mp.group(1).lower(), ots) in emitted_sigs:
                emitted_opsigs.add((mo.group(1), ots))
    no_ops = [op for op in NO_OPS if op not in emitted_ops]

    # --- Funciones SQL: mayor punto fijo ---
    # Un nombre está disponible si TODAS sus sobrecargas están emitidas (así una
    # llamada por nombre nunca cae en una sobrecarga ausente).
    def body_ok(f):
        if not types_ok(f.types(), EMITTED_TYPES):
            return False, "tipo ausente"
        body = f.rest
        # plpgsql nombra tipos ausentes en literales sin usarlos (postgis_full_version).
        if f.lang == "sql" and re.search(r"\b(%s)\b" % "|".join(sorted(MISSING_TYPES)), strip_comments(body), re.I):
            return False, "usa tipos ausentes"
        if any((" " + op + " ") in body for op in no_ops):
            return False, "usa operadores no emitidos"
        return True, ""

    cand = {}
    for f in funcs:
        if is_sql(f):
            ok, why = body_ok(f)
            if ok:
                cand[f.sig] = f
            else:
                dropped.append((f.name, why))
    changed = True
    while changed:
        changed = False
        have = set(emitted_sigs) | set(cand)
        by_name = {}
        for f in funcs:
            # Las sobrecargas con tipos ausentes (geography, box2d...) nunca se
            # emitirán: no cuentan para decidir si el nombre está disponible.
            if types_ok(f.types(), EMITTED_TYPES):
                by_name.setdefault(f.name, []).append((f.sig, any("geography" in norm_type(t) for t in f.types())))
        for sig, f in list(cand.items()):
            # Las sobrecargas de geography solo cuentan si quien llama habla de
            # geography: un cuerpo que convierte a geometry resuelve a la
            # sobrecarga geometry aunque falte la de geography.
            body_geog = "geography" in strip_comments(f.stmt).lower()
            avail = {n for n, sigs in by_name.items()
                     if all(sg in have for sg, geog in sigs if body_geog or not geog)}
            refs = {r.lower() for r in re.findall(r"\b([A-Za-z_][A-Za-z0-9_]*)\s*\(", f.rest)}
            missing = [r for r in refs if r in all_defined_names and r not in avail]
            if missing:
                dropped.append((f.name, "depende de " + ",".join(sorted(missing))))
                del cand[sig]
                changed = True
    for f in funcs:
        if is_sql(f) and f.sig in cand:
            emitted.append(f)
            emitted_sigs.add(f.sig)
            emitted_names.add(f.name)

    # --- Salida ---
    out = []
    out.append("-- Generado por scripts/postgis-gen-sql.py a partir de postgis--3.6.4.sql (oficial).")
    out.append("-- No editar a mano.\n")
    base_types = ["geometry", "geography"] + BOX_TYPES + ["spheroid"]
    for bt in base_types:
        out.append("CREATE TYPE %s;\n" % bt)

    # Funciones de entrada/salida de cada tipo (van antes de su CREATE TYPE).
    type_stmts = {}
    for st in others:
        mt = re.match(r"CREATE\s+TYPE\s+(\w+)\s*\(", strip_comments(st), re.I)
        if mt and mt.group(1).lower() in base_types:
            type_stmts[mt.group(1).lower()] = strip_comments(st).rstrip(";")
    type_func_names = set()
    for tbody in type_stmts.values():
        for v in re.findall(r"(?:input|output|receive|send|typmod_in|typmod_out|analyze)\s*=\s*([\w\"]+)", tbody, re.I):
            type_func_names.add(v.lower())
    first = [f for f in emitted if f.name in type_func_names]
    rest = [f for f in emitted if f.name not in type_func_names]

    def fn_text(f):
        t = strip_comments(f.stmt).rstrip(";").strip()
        # SUPPORT <fn>: solo si la función de soporte está emitida.
        t = re.sub(r"\n?\s*SUPPORT\s+(\w+)", lambda m: m.group(0) if m.group(1).lower() in emitted_names else "", t)
        return t + ";\n"

    def type_text(tbody):
        # Opciones que apuntan a funciones no emitidas (p. ej. analyze) se quitan.
        def keep(m):
            return m.group(0) if m.group(2).lower() in emitted_names else ""
        t = re.sub(r",?\s*\b(analyze)\s*=\s*([\w\"]+)", keep, tbody, flags=re.I)
        return re.sub(r",(\s*\))\s*$", r"\1", t.strip()) + ";\n"

    for bt in base_types:
        for f in first:
            if f.name.startswith(bt + "_") and f.name in type_func_names:
                out.append(fn_text(f))
        if bt in type_stmts:
            out.append(type_text(type_stmts[bt]))
        if bt == "geometry":
            out.append("CREATE TYPE geometry_dump AS (\n\tpath integer[],\n\tgeom geometry\n);\n")
            out.append("CREATE TYPE valid_detail AS (\n\tvalid bool,\n\treason varchar,\n\tlocation geometry\n);\n")
    for f in first:
        if not any(f.name.startswith(bt + "_") for bt in base_types):
            out.append(fn_text(f))
    for f in rest:
        out.append(fn_text(f))

    # --- Casts y operadores ---
    ncasts = nops = 0
    opclasses = []
    for s in others:
        body = strip_comments(s)
        m = re.match(r"CREATE\s+CAST\s*\(\s*([\w\" ]+?)\s+AS\s+([\w\" ]+?)\s*\)\s+WITH\s+FUNCTION\s+([\w\"]+)\s*\(([^)]*)\)", body, re.I)
        if m:
            src, dst, fname = norm_type(m.group(1)), norm_type(m.group(2)), m.group(3).lower().strip('"').strip('"')
            fargs = tuple(norm_type(a) for a in split_args(m.group(4)))
            if (fname, fargs) in emitted_sigs and types_ok([src, dst], EMITTED_TYPES):
                out.append(body.rstrip(";") + ";\n")
                ncasts += 1
            continue
        m = re.match(r"CREATE\s+CAST\s*\(\s*([\w\" ]+?)\s+AS\s+([\w\" ]+?)\s*\)\s+WITHOUT\s+FUNCTION", body, re.I)
        if m and types_ok([m.group(1), m.group(2)], EMITTED_TYPES):
            out.append(body.rstrip(";") + ";\n")
            ncasts += 1
            continue
        if re.match(r"CREATE\s+OPERATOR\b", body, re.I) and not re.match(r"CREATE\s+OPERATOR\s+CLASS", body, re.I):
            mf = re.search(r"(?:FUNCTION|PROCEDURE)\s*=\s*([\w\"]+)", body, re.I)
            ml = re.search(r"LEFTARG\s*=\s*([\w\"]+)", body, re.I)
            mr = re.search(r"RIGHTARG\s*=\s*([\w\"]+)", body, re.I)
            optypes = [norm_type(m.group(1)) for m in (ml, mr) if m]
            if mf and mf.group(1).lower() in emitted_names and types_ok(optypes, EMITTED_TYPES) and (
                    (mf.group(1).lower(), tuple(optypes)) in emitted_sigs):
                # RESTRICT/JOIN apuntan a estimadores propios: si no existen, se quitan.
                def drop_missing(mm):
                    return mm.group(0) if mm.group(2).lower() in BUILTIN_ESTIMATORS or mm.group(2).lower() in emitted_names else ""
                body = re.sub(r",\s*(RESTRICT|JOIN)\s*=\s*([\w\"]+)", drop_missing, body, flags=re.I)
                out.append(body.rstrip(";") + ";\n")
                nops += 1
                # Incluye los conmutados escritos en SQL, que las clases BRIN listan.
                mo = re.match(r"CREATE\s+OPERATOR\s+(\S+?)\s*\(", body, re.I)
                emitted_opsigs.add((mo.group(1), tuple(optypes)))
        elif re.match(r"CREATE\s+OPERATOR\s+(CLASS|FAMILY)\b", body, re.I):
            opclasses.append(body)

    # --- Clases de operadores: solo las que tienen tipo y funciones de soporte emitidas ---
    nopcl = 0
    for body in opclasses:
        m = re.match(r"(CREATE\s+OPERATOR\s+CLASS\s+\w+\s+(?:DEFAULT\s+)?FOR\s+TYPE\s+(\w+)\s+USING\s+(\w+)\s+AS)(.*)$", body, re.I | re.S)
        if not m:
            continue
        head, optype, am, items = m.group(1), m.group(2), m.group(3).lower(), split_args(m.group(4).rstrip(";"))
        # Funciones de soporte obligatorias por método de acceso (el resto es opcional).
        nreq = {"gist": 7, "btree": 1, "hash": 1, "spgist": 6, "brin": 4}.get(am, 1)
        if not types_ok([optype], EMITTED_TYPES):
            continue
        keep = []
        required_ok = True
        for it in items:
            mo = re.match(r"OPERATOR\s+(\d+)\s+([^\s(]+)\s*(?:\(([^)]*)\))?", it, re.I)
            mf = re.match(r"FUNCTION\s+(\d+)\s+(?:\([^)]*\)\s*)?([\w\"]+)", it, re.I)
            if mo:
                targs = tuple(norm_type(x) for x in split_args(mo.group(3))) if mo.group(3) else (norm_type(optype), norm_type(optype))
                if (mo.group(2), targs) in emitted_opsigs:
                    keep.append(re.sub(r"\s+", " ", it))
            elif mf:
                if mf.group(2).lower() in emitted_names or mf.group(2).lower() in BUILTIN_SUPPORT:
                    keep.append(re.sub(r"\s+", " ", it))
                elif int(mf.group(1)) <= nreq:
                    required_ok = False
            else:
                keep.append(re.sub(r"\s+", " ", it))
        if not required_ok:
            continue
        out.append(head + "\n\t" + ",\n\t".join(keep) + ";\n")
        nopcl += 1

    # --- Agregados: solo si todas sus funciones y tipos están emitidos ---
    naggs = 0
    for s in others:
        body = strip_comments(s)
        m = re.match(r"CREATE\s+AGGREGATE\s+(\w+)\s*\(([^)]*)\)\s*\((.*)\)\s*;?\s*$", body, re.I | re.S)
        if not m:
            continue
        aargs = [a.strip() for a in split_args(m.group(2))]
        if not types_ok([arg_type(a) for a in aargs], EMITTED_TYPES):
            continue
        opts = dict(
            (k.lower(), v.strip())
            for k, v in re.findall(r"(\w+)\s*=\s*([\w\"]+)", m.group(3))
        )
        fnames = [opts[k].lower() for k in ("sfunc", "combinefunc", "serialfunc", "deserialfunc", "finalfunc") if k in opts]
        stype = opts.get("stype", "")
        if all(n in emitted_names for n in fnames) and types_ok([stype], EMITTED_TYPES):
            out.append(body.rstrip(";") + ";\n")
            naggs += 1

    # --- spatial_ref_sys ---
    srs = 0
    for s in others:
        body = strip_comments(s)
        if re.match(r"CREATE\s+TABLE\s+spatial_ref_sys", body, re.I):
            out.append(body.rstrip(";") + ";\n")
        elif re.match(r"GRANT\s+SELECT\s+ON\s+TABLE\s+spatial_ref_sys", body, re.I):
            out.append(body.rstrip(";") + ";\n")
        elif "pg_extension_config_dump('spatial_ref_sys'" in body:
            out.append(body.rstrip(";") + ";\n")
        elif re.match(r'INSERT\s+INTO\s+"?spatial_ref_sys"?', body, re.I):
            out.append(body.rstrip(";") + ";\n")
            srs += body.count("),\n(") + 1 if "),\n(" in body else 1

    # --- Vistas: solo si las funciones de PostGIS que usan están emitidas ---
    for s in others:
        body = strip_comments(s)
        if re.match(r"CREATE\s+(OR\s+REPLACE\s+)?VIEW\b", body, re.I):
            refs = {r.lower() for r in re.findall(r"\b([A-Za-z_]\w*)\s*\(", body)}
            if all(r in emitted_names for r in refs if r in all_defined_names):
                out.append(body.rstrip(";") + ";\n")

    text = "\n".join(out)
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    with open(OUT, "w") as fh:
        fh.write(text)
    sys.stderr.write(
        "emitidas: %d funciones (%d C, %d SQL/plpgsql), %d casts, %d operadores, %d clases de operadores, %d agregados, spatial_ref_sys\n"
        % (len(emitted), len([f for f in emitted if f.lang == "c"]), len([f for f in emitted if is_sql(f)]), ncasts, nops, nopcl, naggs)
    )
    if VERBOSE:
        for n, r in dropped:
            sys.stderr.write("  omitida %s: %s\n" % (n, r))


if __name__ == "__main__":
    main()
