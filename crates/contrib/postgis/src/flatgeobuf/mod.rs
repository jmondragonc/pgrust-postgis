//! FlatGeobuf: `ST_AsFlatGeobuf`, `ST_FromFlatGeobuf` y
//! `ST_FromFlatGeobufToTable` (port de `flatgeobuf.c` y
//! `lwgeom_out_flatgeobuf.c`/`lwgeom_in_flatgeobuf.c` de PostGIS 3.6.4,
//! GPLv2+, (C) Björn Harrtell).

mod codec;
mod fb;

use datum::Datum;
use mcx::Mcx;
use types_error::{
    PgError, PgResult, ERRCODE_DATATYPE_MISMATCH, ERRCODE_FEATURE_NOT_SUPPORTED,
};
use types_fmgr::{byref_result, FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};
use types_tuple::htup::{HeapTupleData, HeapTupleHeaderData};
use types_tuple::TupleDescData;

use self::codec::{Column, Item, Meta};
use crate::lw::*;
use crate::vtile::{detoast, payload};
use crate::{gser, lwe, ret_null, ret_varlena};

const BOOL: u8 = 2;
const BYTE: u8 = 0;
const UBYTE: u8 = 1;
const SHORT: u8 = 3;
const USHORT: u8 = 4;
const INT: u8 = 5;
const UINT: u8 = 6;
const LONG: u8 = 7;
const ULONG: u8 = 8;
const FLOAT: u8 = 9;
const DOUBLE: u8 = 10;
const STRING: u8 = 11;
const JSON: u8 = 12;
const DATETIME: u8 = 13;
const BINARY: u8 = 14;

const BOOLOID: u32 = 16;
const BYTEAOID: u32 = 17;
const INT8OID: u32 = 20;
const INT2OID: u32 = 21;
const INT4OID: u32 = 23;
const TEXTOID: u32 = 25;
const FLOAT4OID: u32 = 700;
const FLOAT8OID: u32 = 701;
const VARCHAROID: u32 = 1043;
const DATEOID: u32 = 1082;
const TIMEOID: u32 = 1083;
const TIMESTAMPOID: u32 = 1114;
const TIMESTAMPTZOID: u32 = 1184;
const JSONBOID: u32 = 3802;

fn pgerr<T>(msg: impl Into<String>) -> PgResult<T> {
    Err(Box::new(PgError::error(msg.into())))
}

fn is_geometry(typid: u32) -> PgResult<bool> {
    let name = format_type::format_type_be(typid)?;
    Ok(name.rsplit('.').next().unwrap_or(&name) == "geometry")
}

// ---------------------------------------------------------------------------
// Agregado
// ---------------------------------------------------------------------------

struct State {
    meta: Meta,
    create_index: bool,
    geom_name: Option<Vec<u8>>,
    geom_index: usize,
    /// Cabecera inicial y entidades, sin los bytes mágicos.
    header: Vec<u8>,
    features: Vec<u8>,
    items: Vec<Item>,
    count: u64,
    /// `ctx->properties`: C lo conserva si una fila no tiene ninguna.
    properties: Vec<u8>,
    last: Option<Geom>,
}

/// Fila compuesta desarmada.
struct Row<'mcx> {
    tupdesc: TupleDescData<'mcx>,
    values: Vec<Datum>,
    isnull: Vec<bool>,
}

fn deform<'mcx>(mcx: Mcx<'mcx>, row: Datum) -> PgResult<Row<'mcx>> {
    let image = detoast(mcx, row)?;
    // SAFETY: imagen de datum compuesto, alineada y legible en su longitud.
    let header = unsafe { &*(image.as_ptr() as *const HeapTupleHeaderData) };
    let tupdesc = typcache_seams::lookup_rowtype_tupdesc_copy::call(mcx, header.type_id(), header.typmod())?;
    // SAFETY: imagen viva de `datum_length` bytes.
    let tuple =
        unsafe { HeapTupleData::from_raw_parts(image.as_ptr(), header.datum_length(), Default::default(), 0) };
    let natts = tupdesc.natts as usize;
    let mut values = vec![Datum::null(); natts];
    let mut isnull = vec![true; natts];
    types_tuple::getattr::heap_deform_tuple(&tuple, &tupdesc, &mut values, &mut isnull);
    Ok(Row { tupdesc, values, isnull })
}

/// `get_column_type`.
fn column_type(typid: u32) -> PgResult<u8> {
    Ok(match typid {
        BOOLOID => BOOL,
        INT2OID => SHORT,
        INT4OID => INT,
        INT8OID => LONG,
        FLOAT4OID => FLOAT,
        FLOAT8OID => DOUBLE,
        TEXTOID | VARCHAROID => STRING,
        JSONBOID => JSON,
        BYTEAOID => BINARY,
        DATEOID | TIMEOID | TIMESTAMPOID | TIMESTAMPTZOID => DATETIME,
        _ => return pgerr(format!("flatgeobuf: get_column_type: '{typid}' column type not supported")),
    })
}

/// `inspect_table`.
fn inspect_table(st: &mut State, row: &Row<'_>) -> PgResult<()> {
    let mut found = false;
    let mut columns = Vec::new();
    for i in 0..row.tupdesc.natts as usize {
        let att = row.tupdesc.attr(i);
        let typoid = lsyscache::getBaseType(att.atttypid)?;
        let name = att.attname.name_str();
        let matches = match &st.geom_name {
            None => is_geometry(typoid)?,
            Some(n) => name == &n[..],
        };
        if !found && matches {
            st.geom_index = i;
            found = true;
            continue;
        }
        columns.push(Column { name: name.to_vec(), typ: column_type(typoid)? });
    }
    if !found {
        return pgerr("no geom column found");
    }
    st.meta.columns = columns;
    Ok(())
}

fn timestamptz_text(value: i64) -> PgResult<Vec<u8>> {
    let mut tz = 0;
    let mut tm = Default::default();
    let mut fsec = 0;
    let mut tzn = None;
    // C no comprueba el resultado; con ±infinito escribe basura.
    if value == i64::MIN
        || value == i64::MAX
        || adt_timestamp::timestamp2tm(value, Some(&mut tz), &mut tm, &mut fsec, Some(&mut tzn), None).is_err()
    {
        return pgerr("timestamp out of range");
    }
    let mut buf = [0u8; adt_datetime::MAXDATELEN + 1];
    let n = adt_datetime::EncodeDateTime(
        &mut tm,
        fsec,
        true,
        tz,
        tzn.map(str::as_bytes),
        adt_datetime::USE_ISO_DATES,
        &mut buf,
    );
    Ok(buf[..n].to_vec())
}

/// `encode_properties`.
fn encode_properties(mcx: Mcx<'_>, st: &mut State, row: &Row<'_>) -> PgResult<()> {
    let mut out = Vec::new();
    let mut ci: u16 = 0;
    for i in 0..row.tupdesc.natts as usize {
        if st.geom_index == i || row.isnull[i] {
            // C: un nulo no avanza `ci`.
            continue;
        }
        let d = row.values[i];
        out.extend_from_slice(&ci.to_le_bytes());
        let string = |out: &mut Vec<u8>, s: &[u8]| {
            out.extend_from_slice(&(s.len() as u32).to_le_bytes());
            out.extend_from_slice(s);
        };
        match lsyscache::getBaseType(row.tupdesc.attr(i).atttypid)? {
            BOOLOID => out.push(d.as_bool() as u8),
            INT2OID => out.extend_from_slice(&d.as_i16().to_le_bytes()),
            INT4OID => out.extend_from_slice(&d.as_i32().to_le_bytes()),
            INT8OID => out.extend_from_slice(&d.as_i64().to_le_bytes()),
            FLOAT4OID => out.extend_from_slice(&d.as_u32().to_le_bytes()),
            FLOAT8OID => out.extend_from_slice(&d.as_i64().to_le_bytes()),
            TEXTOID => {
                let s = payload(detoast(mcx, d)?);
                let end = s.iter().position(|&c| c == 0).unwrap_or(s.len());
                string(&mut out, &s[..end]);
            }
            TIMESTAMPTZOID => {
                let s = timestamptz_text(d.as_i64())?;
                string(&mut out, &s);
            }
            // varchar, date, time, timestamp, jsonb y bytea: C solo escribe el índice.
            _ => {}
        }
        ci = ci.wrapping_add(1);
    }
    if !out.is_empty() {
        st.properties = out;
    }
    Ok(())
}

/// Caja de la entidad para el índice (`lwgeom_get_bbox`: la guardada en el
/// gserialized o la calculada sin redondear).
fn item_box(bytes: &[u8], g: &Geom) -> [f64; 4] {
    match crate::gist::bbox::read_gbox(bytes).or_else(|| calc_gbox(g)) {
        Some(b) => [b.xmin, b.ymin, b.xmax, b.ymax],
        None => [0.0; 4],
    }
}

/// `flatgeobuf_agg_transfn`.
fn add_row(mcx: Mcx<'_>, st: &mut State, datum: Datum) -> PgResult<()> {
    let row = deform(mcx, datum)?;
    if st.count == 0 {
        inspect_table(st, &row)?;
    }
    let gi = st.geom_index;
    let mut bytes: &[u8] = &[];
    let geom = if gi >= row.values.len() || row.isnull[gi] {
        None
    } else {
        // C leería cualquier columna nombrada como geometría; aquí es un error.
        if !is_geometry(lsyscache::getBaseType(row.tupdesc.attr(gi).atttypid)?)? {
            return pgerr("parse error - invalid geometry");
        }
        bytes = payload(detoast(mcx, row.values[gi])?);
        Some(gser::deserialize(bytes).map_err(lwe)?)
    };
    if st.count == 0 {
        st.header = codec::encode_header(&mut st.meta, geom.as_ref())?;
    }
    encode_properties(mcx, st, &row)?;
    let feature = codec::encode_feature(&st.meta, geom.as_ref(), &st.properties)?;
    if st.create_index {
        let bbox = match &geom {
            Some(g) if !g.is_empty() => item_box(bytes, g),
            _ => [0.0; 4],
        };
        st.items.push(Item { bbox, offset: st.features.len(), size: feature.len() });
    }
    st.features.extend_from_slice(&feature);
    st.count += 1;
    // El resultado es un bytea: el límite de un datum.
    if st.features.len() > 0x3f00_0000 {
        return pgerr("invalid memory alloc request size");
    }
    st.last = geom;
    Ok(())
}

fn transfn(flinfo: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: el contexto de agregado dura toda la llamada.
    let Some(mcx) = (unsafe { fcinfo.agg_context() }) else {
        return pgerr("pgis_asflatgeobuf_transfn: called in non-aggregate context");
    };
    let state: *mut State = if fcinfo.argisnull(0) {
        let create_index = fcinfo.nargs > 2 && !fcinfo.argisnull(2) && fcinfo.arg(2).as_bool();
        let geom_name = if fcinfo.nargs > 3 && !fcinfo.argisnull(3) {
            let mut n = crate::arg_bytes(fcinfo, 3)?;
            n.truncate(n.iter().position(|&c| c == 0).unwrap_or(n.len()));
            Some(n)
        } else {
            None
        };
        let p = Box::into_raw(Box::new(State {
            meta: Meta::default(),
            create_index,
            geom_name,
            geom_index: 0,
            header: Vec::new(),
            features: Vec::new(),
            items: Vec::new(),
            count: 0,
            properties: Vec::new(),
            last: None,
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
        return pgerr("pgis_asflatgeobuf_transfn: parameter row cannot be other than a rowtype");
    }
    // C desreferencia un puntero nulo con una fila NULL; aquí se ignora.
    if !fcinfo.argisnull(1) {
        let row = fcinfo.arg(1);
        // SAFETY: estado vivo en el contexto del agregado.
        add_row(mcx, unsafe { &mut *state }, row)?;
    }
    Ok(Datum::from_usize(state as usize))
}

fn finalfn(_f: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    // SAFETY: como en `transfn`.
    if unsafe { fcinfo.agg_context() }.is_none() {
        return pgerr("pgis_asflatgeobuf_finalfn called in non-aggregate context");
    }
    if fcinfo.argisnull(0) {
        return Ok(ret_null(fcinfo));
    }
    // SAFETY: estado vivo en el contexto del agregado.
    let st = unsafe { &mut *(fcinfo.arg(0).as_usize() as *mut State) };
    let out = if st.count > 0 && st.create_index {
        let mut meta = Meta {
            columns: st.meta.columns.clone(),
            features_count: st.count,
            ..st.meta
        };
        codec::create_index(&mut meta, st.last.as_ref(), &st.items, &st.features)?
    } else {
        let mut out = codec::MAGIC.to_vec();
        // Solo con filas NULL no hay entidades ni cabecera previa.
        if st.count == 0 {
            out.extend_from_slice(&codec::encode_header(&mut st.meta, st.last.as_ref())?);
        }
        out.extend_from_slice(&st.header);
        out.extend_from_slice(&st.features);
        out
    };
    ret_varlena(fcinfo, &out)
}

// ---------------------------------------------------------------------------
// Entrada
// ---------------------------------------------------------------------------

fn column_pgtype(typ: u8) -> PgResult<&'static str> {
    Ok(match typ {
        BOOL => "boolean",
        BYTE | UBYTE | SHORT => "smallint",
        INT => "integer",
        UINT | LONG | ULONG => "bigint",
        FLOAT => "real",
        DOUBLE => "double precision",
        DATETIME => "timestamptz",
        STRING => "text",
        BINARY => "bytea",
        JSON => "jsonb",
        _ => return pgerr(format!("unknown column_type {typ}")),
    })
}

fn type_name(typ: u8) -> &'static str {
    const NAMES: [&str; 15] = [
        "Byte", "UByte", "Bool", "Short", "UShort", "Int", "UInt", "Long", "ULong", "Float", "Double", "String",
        "Json", "DateTime", "Binary",
    ];
    NAMES.get(typ as usize).copied().unwrap_or("unknown")
}

fn type_compatible(fgb: u8, pg: u32) -> bool {
    match fgb {
        BOOL => pg == BOOLOID,
        BYTE | UBYTE | SHORT | USHORT => matches!(pg, INT2OID | INT4OID | INT8OID),
        INT => matches!(pg, INT4OID | INT8OID),
        UINT | LONG | ULONG => pg == INT8OID,
        FLOAT => matches!(pg, FLOAT4OID | FLOAT8OID),
        DOUBLE => pg == FLOAT8OID,
        STRING => matches!(pg, TEXTOID | VARCHAROID),
        DATETIME => matches!(pg, DATEOID | TIMEOID | TIMESTAMPOID | TIMESTAMPTZOID),
        JSON => pg == JSONBOID,
        BINARY => pg == BYTEAOID,
        _ => false,
    }
}

/// Texto de la entrada: C no valida la codificación.
fn verify_encoding(s: &[u8]) -> PgResult<()> {
    mbutils::pg_verifymbstr(s, false)?;
    Ok(())
}

/// `ParseDateTime` + `DecodeDateTime` + `tm2timestamp`. C ignora los errores
/// (y devuelve basura); aquí son un error.
fn parse_datetime(s: &[u8]) -> PgResult<i64> {
    let bad = || pgerr("flatgeobuf: decode_properties: invalid datetime value");
    let s = &s[..s.iter().position(|&c| c == 0).unwrap_or(s.len())];
    let mut workbuf = [0u8; adt_datetime::MAXDATELEN + adt_datetime::MAXDATEFIELDS];
    let mut field: [&[u8]; adt_datetime::MAXDATEFIELDS] = [&[]; adt_datetime::MAXDATEFIELDS];
    let mut ftype = [0i32; adt_datetime::MAXDATEFIELDS];
    let mut nf = 0;
    if adt_datetime::ParseDateTime(s, &mut workbuf, &mut field, &mut ftype, adt_datetime::MAXDATEFIELDS, &mut nf) != 0 {
        return bad();
    }
    let mut dtype = 0;
    let mut tm = Default::default();
    let mut fsec = 0;
    let mut tzp = 0;
    let mut extra = Default::default();
    if adt_datetime::DecodeDateTime(&field, &ftype, nf, &mut dtype, &mut tm, &mut fsec, Some(&mut tzp), &mut extra)?
        != 0
    {
        return bad();
    }
    let mut out = 0;
    if adt_timestamp::tm2timestamp(&tm, fsec, Some(tzp), &mut out).is_err() {
        return bad();
    }
    Ok(out)
}

/// `decode_properties`.
fn decode_properties(
    fcinfo: &Fcinfo,
    meta: &Meta,
    tupdesc: &TupleDescData<'_>,
    data: &[u8],
    values: &mut [Datum],
    isnull: &mut [bool],
) -> PgResult<()> {
    let size = data.len();
    if size > 0 && size < 3 {
        return pgerr(format!("flatgeobuf: decode_properties: Unexpected properties data size {size}"));
    }
    let mut offset = 0;
    while offset + 1 < size {
        let i = u16::from_le_bytes([data[offset], data[offset + 1]]);
        offset += 2;
        let Some(column) = meta.columns.get(i as usize) else {
            return pgerr(format!("flatgeobuf: decode_properties: Column index {i} out of range"));
        };
        let ci = i as usize + 2;
        isnull[ci] = false;
        let take = |offset: &mut usize, n: usize, what: &str| -> PgResult<&[u8]> {
            match offset.checked_add(n).and_then(|end| data.get(*offset..end)) {
                Some(v) => {
                    *offset += n;
                    Ok(v)
                }
                None => pgerr(format!("flatgeobuf: decode_properties: Invalid size for {what} value")),
            }
        };
        macro_rules! num {
            ($t:ty, $what:expr) => {
                <$t>::from_le_bytes(
                    take(&mut offset, std::mem::size_of::<$t>(), $what)?.try_into().expect("tamaño comprobado"),
                )
            };
        }
        values[ci] = match column.typ {
            BOOL => Datum::from_bool(num!(u8, "bool") != 0),
            BYTE => Datum::from_i64(num!(i8, "byte") as i64),
            UBYTE => Datum::from_i64(num!(u8, "ubyte") as i64),
            SHORT => Datum::from_i64(num!(i16, "short") as i64),
            USHORT => Datum::from_i64(num!(u16, "ushort") as i64),
            INT => Datum::from_i64(num!(i32, "int") as i64),
            UINT => Datum::from_i64(num!(u32, "uint") as i64),
            LONG => Datum::from_i64(num!(i64, "long")),
            ULONG => Datum::from_i64(num!(u64, "ulong") as i64),
            FLOAT => {
                let v = num!(f32, "float");
                if lsyscache::getBaseType(tupdesc.attr(ci).atttypid)? == FLOAT8OID {
                    Datum::from_f64(v as f64)
                } else {
                    Datum::from_i64(v.to_bits() as i32 as i64)
                }
            }
            DOUBLE => Datum::from_f64(num!(f64, "double")),
            STRING => {
                let len = num!(u32, "string") as usize;
                let s = take(&mut offset, len, "string")?;
                verify_encoding(s)?;
                ret_varlena(fcinfo, s)?
            }
            DATETIME => {
                let len = num!(u32, "string") as usize;
                let s = take(&mut offset, len, "string")?;
                Datum::from_i64(parse_datetime(s)?)
            }
            t => return pgerr(format!("flatgeobuf: decode_properties: Unknown type {t}")),
        };
    }
    Ok(())
}

/// Todas las filas de `ST_FromFlatGeobuf`.
fn decode_rows(flinfo: &FmgrInfo, fcinfo: &mut Fcinfo) -> PgResult<Vec<Vec<u8>>> {
    let expected_desc = fcinfo.rsinfo_mut().and_then(|rsi| rsi.expectedDesc);
    // SAFETY: expectedDesc lo arma el ejecutor y vive durante la llamada.
    let expected = expected_desc.map(|p| unsafe { p.cast::<TupleDescData<'_>>().as_ref() });
    let mcx = fcinfo.result_mcx();
    let resolved = ::funcapi::get_call_result_type(mcx, flinfo, expected)?;
    if resolved.class != ::funcapi::TypeFuncClass::Composite {
        return Err(Box::new(
            PgError::error("first argument of function must be composite type")
                .with_sqlstate(ERRCODE_FEATURE_NOT_SUPPORTED),
        ));
    }
    let mut desc = resolved.result_tuple_desc.expect("composite result carries a tupdesc");
    if desc.tdtypeid == types_core::RECORDOID && desc.tdtypmod < 0 {
        ::typcache_seams::assign_record_type_typmod::call(&mut desc)?;
    }
    // C desreferencia un puntero nulo con datos NULL.
    if fcinfo.argisnull(1) {
        return Ok(Vec::new());
    }
    let data = crate::arg_bytes(fcinfo, 1)?;
    let mut rows = Vec::new();
    if data.is_empty() {
        return Ok(rows);
    }
    let (meta, mut offset) = codec::decode_header(&data)?;
    if data.len() == offset {
        return Ok(rows);
    }
    let natts = desc.natts as usize;
    if meta.columns.len() != natts.wrapping_sub(2) {
        return Err(Box::new(
            PgError::error(format!(
                "flatgeobuf: column count mismatch: file has {} columns, target type has {}",
                meta.columns.len(),
                natts as i64 - 2
            ))
            .with_sqlstate(ERRCODE_DATATYPE_MISMATCH),
        ));
    }
    for (i, col) in meta.columns.iter().enumerate() {
        let pgtype = lsyscache::getBaseType(desc.attr(i + 2).atttypid)?;
        if !type_compatible(col.typ, pgtype) {
            return Err(Box::new(
                PgError::error(format!(
                    "flatgeobuf: column \"{}\" type mismatch: file type \"{}\" is not compatible with PostgreSQL type {}",
                    String::from_utf8_lossy(&col.name),
                    type_name(col.typ),
                    format_type::format_type_be(pgtype)?
                ))
                .with_sqlstate(ERRCODE_DATATYPE_MISMATCH),
            ));
        }
    }
    // C escribe el fid y la geometría sin mirar el tipo de destino y puede caer.
    if !matches!(lsyscache::getBaseType(desc.attr(0).atttypid)?, INT2OID | INT4OID | INT8OID)
        || !is_geometry(lsyscache::getBaseType(desc.attr(1).atttypid)?)?
    {
        return Err(Box::new(
            PgError::error("flatgeobuf: the first two columns of the target type must be integer and geometry")
                .with_sqlstate(ERRCODE_DATATYPE_MISMATCH),
        ));
    }
    let mut fid: i32 = 0;
    let mut total = 0usize;
    loop {
        postgres_seams::check_for_interrupts::call()?;
        let mut values = vec![Datum::null(); natts];
        let mut isnull = vec![true; natts];
        isnull[0] = false;
        values[0] = Datum::from_i32(fid);
        let (geom, props) = codec::decode_feature(&meta, &data, &mut offset)?;
        if let Some(g) = geom {
            let b = gser::serialize(&g).map_err(lwe)?;
            values[1] = ret_varlena(fcinfo, &b)?;
            isnull[1] = false;
        }
        if natts > 2 && !props.is_empty() {
            decode_properties(fcinfo, &meta, &desc, props, &mut values, &mut isnull)?;
        }
        let tuple = heaptuple::heap_form_tuple(mcx, &desc, &values, &isnull)?;
        let img = ::mcx::std_vec_from_slice("postgis", &tuple.image())?;
        total += img.len();
        if total > 0x3f00_0000 {
            return pgerr("invalid memory alloc request size");
        }
        rows.push(img);
        fid = fid.wrapping_add(1);
        if offset == data.len() {
            break;
        }
    }
    Ok(rows)
}

fn from_flatgeobuf(flinfo: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    crate::lw::take_notices();
    let flinfo = flinfo.unwrap_or_else(|| panic!("pgis_fromflatgeobuf: resolved FmgrInfo required"));
    if !flinfo.has_fn_extra() {
        let rows = decode_rows(flinfo, fcinfo)?;
        ::funcapi::init_MultiFuncCall(flinfo, fcinfo)?;
        ::funcapi::per_MultiFuncCall(flinfo).user_fctx = Some(Box::new(rows));
    }
    let item = {
        let fctx = ::funcapi::per_MultiFuncCall(flinfo);
        let idx = fctx.call_cntr as usize;
        let rows = fctx
            .user_fctx
            .as_ref()
            .expect("rows set at first call")
            .downcast_ref::<Vec<Vec<u8>>>()
            .expect("user_fctx is the row list");
        match rows.get(idx) {
            Some(img) => Some(byref_result(fcinfo.result_mcx(), img)?),
            None => None,
        }
    };
    crate::flush_notices();
    Ok(match item {
        Some(d) => ::funcapi::srf_return_next(flinfo, fcinfo, d),
        None => ::funcapi::srf_return_done(flinfo, fcinfo),
    })
}

fn table_from_flatgeobuf(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    if fcinfo.argisnull(0) || fcinfo.argisnull(1) || fcinfo.argisnull(2) {
        return Ok(ret_null(fcinfo));
    }
    let schema = crate::arg_bytes(fcinfo, 0)?;
    let table = crate::arg_bytes(fcinfo, 1)?;
    let data = crate::arg_bytes(fcinfo, 2)?;
    let (meta, _) = codec::decode_header(&data)?;
    let quoted = |s: &[u8]| -> PgResult<String> {
        verify_encoding(s)?;
        let s = &s[..s.iter().position(|&c| c == 0).unwrap_or(s.len())];
        Ok(format_type::quote_identifier(&String::from_utf8_lossy(s)).into_owned())
    };
    let mut sql = format!("create table {}.{} (id int, geom geometry", quoted(&schema)?, quoted(&table)?);
    for c in &meta.columns {
        let pgtype = column_pgtype(c.typ)?;
        sql.push_str(&format!(", {} {}", quoted(&c.name)?, pgtype));
    }
    sql.push(')');
    spi::SPI_connect()?;
    if spi::SPI_execute(&sql, false, 0)? != spi::SPI_OK_UTILITY {
        return pgerr("Failed to create table");
    }
    spi::SPI_finish()?;
    Ok(ret_null(fcinfo))
}
crate::fcutil::gfn!(fc_table_from_flatgeobuf, table_from_flatgeobuf);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "pgis_asflatgeobuf_transfn" => transfn,
        "pgis_asflatgeobuf_finalfn" => finalfn,
        "pgis_fromflatgeobuf" => from_flatgeobuf,
        "pgis_tablefromflatgeobuf" => fc_table_from_flatgeobuf,
        _ => return None,
    })
}
