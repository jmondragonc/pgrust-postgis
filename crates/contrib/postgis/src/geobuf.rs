//! ST_AsGeobuf: port de `geobuf.c` y `lwgeom_out_geobuf.c`, con el protobuf
//! codificado a mano (mismo orden de campos que protobuf-c).

use datum::Datum;
use mcx::Mcx;
use types_error::{PgError, PgResult};
use types_fmgr::{FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};

use crate::lw::*;
use crate::vtile::{detoast, output_text, payload, put_bytes, put_packed, put_uint, put_varint};
use crate::{gser, lwe, ret_null, ret_varlena};

const EPSILON: f64 = 1.0e-6;
const MAX_PRECISION: f64 = 1e6;

fn pgerr<T>(msg: impl Into<String>) -> PgResult<T> {
    Err(Box::new(PgError::error(msg.into())))
}

enum Value {
    Str(Vec<u8>),
    Double(f64),
    Pos(u64),
    Neg(u64),
}

struct Feature {
    values: Vec<Value>,
    properties: Vec<u32>,
    geom: Geom,
}

#[derive(Default)]
struct Message {
    typ: u32,
    lengths: Vec<u32>,
    coords: Vec<i64>,
    geometries: Vec<Message>,
}

impl Message {
    fn new(typ: u32) -> Message {
        Message { typ, ..Default::default() }
    }

    fn encode(&self) -> Vec<u8> {
        let mut o = Vec::new();
        put_uint(&mut o, 1, self.typ as u64);
        put_packed(&mut o, 2, &self.lengths);
        if !self.coords.is_empty() {
            let mut body = Vec::new();
            for &c in &self.coords {
                put_varint(&mut body, ((c as u64) << 1) ^ ((c >> 63) as u64));
            }
            put_bytes(&mut o, 3, &body);
        }
        for g in &self.geometries {
            put_bytes(&mut o, 4, &g.encode());
        }
        o
    }
}

struct State {
    geom_name: Option<Vec<u8>>,
    geom_index: usize,
    keys: Vec<Vec<u8>>,
    dimensions: usize,
    e: f64,
    features: Vec<Feature>,
}

/// Escribe `len` puntos desde `offset`; como C, con 4 dimensiones solo salen
/// x, y, m y el resto del arreglo queda sin escribir (aquí en cero).
fn encode_coords(st: &State, pa: &PtArray, coords: &mut Vec<i64>, len: usize, offset: usize) {
    let dims = st.dimensions;
    let size = len * dims + offset;
    coords.resize(size, 0);
    let mut c = offset;
    let mut sum = [0i64; 4];
    for i in 0..len {
        let p = pa.point(i);
        let z = if pa.z { p[2] } else { 0.0 };
        let m = if pa.m { p[2 + pa.z as usize] } else { 0.0 };
        let mut put = |k: usize, v: f64, c: &mut usize| {
            let d = ((v * st.e).ceil() - sum[k] as f64) as i64;
            coords[*c] = d;
            *c += 1;
            sum[k] = sum[k].wrapping_add(d);
        };
        put(0, p[0], &mut c);
        put(1, p[1], &mut c);
        if dims == 3 {
            put(2, z, &mut c);
        } else if dims == 4 {
            put(3, m, &mut c);
        }
    }
}

fn pts(g: &Geom) -> Option<&PtArray> {
    match &g.body {
        Body::Pts(p) => Some(p),
        _ => None,
    }
}

fn subs(g: &Geom) -> &[Geom] {
    match &g.body {
        Body::Coll(v) => v,
        _ => &[],
    }
}

fn rings(g: &Geom) -> &[PtArray] {
    match &g.body {
        Body::Rings(r) => r,
        _ => &[],
    }
}

fn encode_geometry(st: &State, g: &Geom) -> PgResult<Message> {
    stack_depth::check_stack_depth()?;
    Ok(match g.typ {
        POINTTYPE | LINETYPE | TRIANGLETYPE => {
            let mut m = Message::new(match g.typ {
                POINTTYPE => 0,
                LINETYPE => 2,
                _ => 4,
            });
            if let Some(pa) = pts(g).filter(|p| p.npoints() > 0) {
                let len = match g.typ {
                    POINTTYPE => 1,
                    LINETYPE => pa.npoints(),
                    _ => pa.npoints() - 1,
                };
                encode_coords(st, pa, &mut m.coords, len, 0);
            }
            m
        }
        MULTIPOINTTYPE => {
            let mut m = Message::new(1);
            let n = subs(g).len();
            if n > 0 {
                // C junta los puntos en un arreglo 2D: Z y M se pierden.
                let mut line = PtArray::new(false, false);
                for s in subs(g) {
                    match pts(s).filter(|p| p.npoints() > 0) {
                        Some(p) => line.pts.extend_from_slice(&p.point(0)[..2]),
                        None => return pgerr("lwgeom_api.c [138] called with n=0 and npoints=0"),
                    }
                }
                encode_coords(st, &line, &mut m.coords, n, 0);
            }
            m
        }
        MULTILINETYPE => {
            let mut m = Message::new(3);
            let n = subs(g).len();
            let mut offset = 0;
            let mut lengths = Vec::new();
            for s in subs(g) {
                if let Some(pa) = pts(s) {
                    let len = pa.npoints();
                    encode_coords(st, pa, &mut m.coords, len, offset);
                    offset += len * st.dimensions;
                    lengths.push(len as u32);
                }
            }
            if n > 1 {
                m.lengths = lengths;
            }
            m
        }
        POLYGONTYPE => {
            let mut m = Message::new(4);
            let mut offset = 0;
            let mut lengths = Vec::new();
            for r in rings(g) {
                let len = r.npoints().saturating_sub(1);
                encode_coords(st, r, &mut m.coords, len, offset);
                offset += len * st.dimensions;
                lengths.push(len as u32);
            }
            if lengths.len() > 1 {
                m.lengths = lengths;
            }
            m
        }
        MULTIPOLYGONTYPE => {
            let mut m = Message::new(5);
            if !subs(g).is_empty() {
                let mut offset = 0;
                let mut lengths = vec![subs(g).len() as u32];
                for s in subs(g) {
                    lengths.push(rings(s).len() as u32);
                    for r in rings(s) {
                        let len = r.npoints().saturating_sub(1);
                        encode_coords(st, r, &mut m.coords, len, offset);
                        offset += len * st.dimensions;
                        lengths.push(len as u32);
                    }
                }
                m.lengths = lengths;
            }
            m
        }
        COLLECTIONTYPE | TINTYPE => {
            let mut m = Message::new(6);
            for s in subs(g) {
                m.geometries.push(encode_geometry(st, s)?);
            }
            m
        }
        _ => return pgerr(format!("encode_geometry: '{}' geometry type not supported", lwtype_name(g.typ))),
    })
}

fn analyze_pa(st: &mut State, pa: &PtArray) {
    for i in 0..pa.npoints() {
        let p = pa.point(i);
        let mut one = |v: f64| {
            if ((v * st.e).round() / st.e - v).abs() >= EPSILON && st.e < MAX_PRECISION {
                st.e *= 10.0;
            }
        };
        one(p[0]);
        one(p[1]);
        if st.dimensions == 3 {
            one(if pa.z { p[2] } else { 0.0 });
        }
        if st.dimensions == 4 {
            one(if pa.m { p[2 + pa.z as usize] } else { 0.0 });
        }
    }
}

fn analyze_geometry(st: &mut State, g: &Geom) -> PgResult<()> {
    stack_depth::check_stack_depth()?;
    match g.typ {
        POINTTYPE | LINETYPE | TRIANGLETYPE => {
            if let Some(pa) = pts(g) {
                analyze_pa(st, pa);
            }
        }
        POLYGONTYPE => {
            for r in rings(g) {
                analyze_pa(st, r);
            }
        }
        MULTIPOINTTYPE | MULTILINETYPE | MULTIPOLYGONTYPE | COLLECTIONTYPE | TINTYPE => {
            for s in subs(g) {
                analyze_geometry(st, s)?;
            }
        }
        _ => return pgerr(format!("analyze_geometry: '{}' geometry type not supported", lwtype_name(g.typ))),
    }
    Ok(())
}

fn is_spatial(typid: u32) -> PgResult<bool> {
    let name = format_type::format_type_be(typid)?;
    let base = name.rsplit('.').next().unwrap_or(&name);
    Ok(base == "geometry" || base == "geography")
}

/// `geobuf_agg_transfn` sobre la fila `row`.
fn add_row(mcx: Mcx<'_>, st: &mut State, row: Datum) -> PgResult<()> {
    let image = detoast(mcx, row)?;
    // SAFETY: imagen de datum compuesto, alineada y legible en su longitud.
    let header = unsafe { &*(image.as_ptr() as *const types_tuple::htup::HeapTupleHeaderData) };
    let tupdesc = typcache_seams::lookup_rowtype_tupdesc_copy::call(mcx, header.type_id(), header.typmod())?;
    // SAFETY: imagen viva de `datum_length` bytes.
    let tuple = unsafe {
        types_tuple::htup::HeapTupleData::from_raw_parts(image.as_ptr(), header.datum_length(), Default::default(), 0)
    };
    let natts = tupdesc.natts as usize;

    // `encode_keys`, mientras no haya ninguna fila con geometría.
    if st.features.is_empty() {
        let mut keys = Vec::new();
        let mut found = false;
        for i in 0..natts {
            let att = tupdesc.attr(i);
            let typoid = lsyscache::getBaseType(att.atttypid)?;
            let name = att.attname.name_str();
            let matches = match &st.geom_name {
                None => is_spatial(typoid)? && !is_geography(typoid)?,
                Some(n) => name == &n[..],
            };
            if !found && matches {
                st.geom_index = i;
                found = true;
                continue;
            }
            keys.push(name.to_vec());
        }
        if !found {
            return pgerr("encode_keys: no geometry column found");
        }
        st.keys = keys;
    }

    let mut values = vec![Datum::null(); natts];
    let mut isnull = vec![true; natts];
    types_tuple::getattr::heap_deform_tuple(&tuple, &tupdesc, &mut values, &mut isnull);

    let gi = st.geom_index;
    if gi >= natts || isnull[gi] {
        return Ok(());
    }
    // C leería cualquier columna nombrada como geometría; aquí es un error.
    if !is_spatial(lsyscache::getBaseType(tupdesc.attr(gi).atttypid)?)? {
        return pgerr("parse error - invalid geometry");
    }
    let gimg = detoast(mcx, values[gi])?;
    let geom = gser::deserialize(payload(gimg)).map_err(lwe)?;

    let mut f = Feature { values: Vec::new(), properties: Vec::new(), geom };
    let mut k = 0u32;
    for i in 0..natts {
        if i == gi {
            continue;
        }
        k += 1;
        if isnull[i] {
            continue;
        }
        let att = tupdesc.attr(i);
        let d = values[i];
        let int = |v: i64| if v >= 0 { Value::Pos(v as u64) } else { Value::Neg(v.unsigned_abs()) };
        // C decide por el nombre del tipo de la columna (un dominio va como texto).
        let value = match att.atttypid {
            21 => int(d.as_i16() as i64),
            23 => int(d.as_i32() as i64),
            20 => int(d.as_i64()),
            700 => Value::Double(f32::from_bits(d.as_u32()) as f64),
            701 => Value::Double(f64::from_bits(d.as_i64() as u64)),
            t => Value::Str(output_text(mcx, lsyscache::getBaseType(t)?, d)?),
        };
        f.properties.push(k - 1);
        f.properties.push(f.values.len() as u32);
        f.values.push(value);
    }

    if st.features.is_empty() {
        let g = &f.geom;
        st.dimensions = 2 + g.z as usize + g.m as usize;
    }
    analyze_geometry(st, &f.geom)?;
    st.features.push(f);
    Ok(())
}

fn is_geography(typid: u32) -> PgResult<bool> {
    let name = format_type::format_type_be(typid)?;
    Ok(name.rsplit('.').next().unwrap_or(&name) == "geography")
}

fn finish(st: &State) -> PgResult<Vec<u8>> {
    let mut o = Vec::new();
    for k in &st.keys {
        put_bytes(&mut o, 1, k);
    }
    // Sin filas, `dimensions` sigue en 2 y no se escribe.
    if st.dimensions != 2 {
        put_uint(&mut o, 2, st.dimensions as u64);
    }
    let precision = (st.e.min(MAX_PRECISION).ln() / 10f64.ln()).ceil() as u32;
    if precision != 6 {
        put_uint(&mut o, 3, precision as u64);
    }
    let mut fc = Vec::new();
    for f in &st.features {
        let mut feat = Vec::new();
        put_bytes(&mut feat, 1, &encode_geometry(st, &f.geom)?.encode());
        for v in &f.values {
            let mut val = Vec::new();
            match v {
                Value::Str(s) => put_bytes(&mut val, 1, s),
                Value::Double(d) => {
                    val.push(0x11);
                    val.extend_from_slice(&d.to_le_bytes());
                }
                Value::Pos(n) => put_uint(&mut val, 3, *n),
                Value::Neg(n) => put_uint(&mut val, 4, *n),
            }
            put_bytes(&mut feat, 13, &val);
        }
        put_packed(&mut feat, 14, &f.properties);
        put_bytes(&mut fc, 1, &feat);
    }
    put_bytes(&mut o, 4, &fc);
    Ok(o)
}

fn transfn(flinfo: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: el contexto de agregado dura toda la llamada.
    let Some(mcx) = (unsafe { fcinfo.agg_context() }) else {
        return pgerr("pgis_asgeobuf_transfn: called in non-aggregate context");
    };
    let state: *mut State = if fcinfo.argisnull(0) {
        let geom_name = if fcinfo.nargs > 2 && !fcinfo.argisnull(2) {
            Some(crate::arg_bytes(fcinfo, 2)?)
        } else {
            None
        };
        let p = Box::into_raw(Box::new(State {
            geom_name,
            geom_index: 0,
            keys: Vec::new(),
            dimensions: 2,
            e: 1.0,
            features: Vec::new(),
        }));
        let addr = p as usize;
        // SAFETY: p sale de Box::into_raw y solo se libera aquí.
        mcx.context().register_reset_callback(move || drop(unsafe { Box::from_raw(addr as *mut State) }));
        p
    } else {
        fcinfo.arg(0).as_usize() as *mut State
    };
    let argtype = funcapi::get_fn_expr_argtype(flinfo.as_deref(), 1);
    if !lsyscache::type_is_rowtype(argtype)? {
        return pgerr("pgis_asgeobuf_transfn: parameter row cannot be other than a rowtype");
    }
    if fcinfo.argisnull(1) {
        return Ok(ret_null(fcinfo));
    }
    let row = fcinfo.arg(1);
    // SAFETY: estado vivo en el contexto del agregado.
    add_row(mcx, unsafe { &mut *state }, row)?;
    Ok(Datum::from_usize(state as usize))
}

fn finalfn(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: como en `transfn`.
    if unsafe { fcinfo.agg_context() }.is_none() {
        return pgerr("pgis_asmvt_finalfn called in non-aggregate context");
    }
    if fcinfo.argisnull(0) {
        return Ok(ret_null(fcinfo));
    }
    // SAFETY: estado vivo en el contexto del agregado.
    let st = unsafe { &*(fcinfo.arg(0).as_usize() as *const State) };
    let out = finish(st)?;
    ret_varlena(fcinfo, &out)
}

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "pgis_asgeobuf_transfn" => transfn,
        "pgis_asgeobuf_finalfn" => finalfn,
        _ => return None,
    })
}
