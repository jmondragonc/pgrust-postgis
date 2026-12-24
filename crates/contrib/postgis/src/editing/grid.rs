//! `ST_TileEnvelope`, `ST_Square`, `ST_Hexagon`, `ST_SquareGrid`,
//! `ST_HexagonGrid` (lwgeom_generate_grid.c) y `_ST_SortableHash`.

use datum::Datum;
use types_error::{PgError, PgResult};
use types_fmgr::{byref_result, FmgrInfo, FunctionCallInfoBaseData as Fcinfo, PGFunction};
use types_tuple::TupleDescData;

use crate::fcutil::gfn;
use crate::lw::*;
use crate::{arg_bytes, arg_geom, gser, lwe, ret_geom, ret_null};

fn err(msg: impl Into<String>) -> Box<PgError> {
    Box::new(PgError::error(msg.into()))
}

/// `lwpoly_construct_envelope`.
fn envelope(srid: i32, x1: f64, y1: f64, x2: f64, y2: f64) -> Geom {
    let pa = PtArray { z: false, m: false, pts: vec![x1, y1, x1, y2, x2, y2, x2, y1, x1, y1] };
    Geom { typ: POLYGONTYPE, srid, z: false, m: false, body: Body::Rings(vec![pa]) }
}

fn tile_envelope(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let zoom = fcinfo.arg_i32(0);
    let x = fcinfo.arg_i32(1);
    let y = fcinfo.arg_i32(2);
    let g = arg_geom(fcinfo, 3)?;
    let Some(bx) = calc_gbox(&g) else {
        return Err(err("ST_TileEnvelope: Unable to compute bbox"));
    };
    let margin = if fcinfo.nargs < 4 { 0.0 } else { fcinfo.arg_f64(4) };
    if margin < -0.5 {
        return Err(err(format!("ST_TileEnvelope: Margin must not be less than -50%, margin={}", c_f(margin))));
    }
    let (width, height) = (bx.xmax - bx.xmin, bx.ymax - bx.ymin);
    if width <= 0.0 || height <= 0.0 {
        return Err(err("ST_TileEnvelope: Geometric bounds are too small"));
    }
    if !(0..32).contains(&zoom) {
        return Err(err(format!("ST_TileEnvelope: Invalid tile zoom value, {zoom}")));
    }
    let world = 1u32 << zoom.min(31);
    if x < 0 || x as u32 >= world {
        return Err(err(format!("ST_TileEnvelope: Invalid tile x value, {x}")));
    }
    if y < 0 || y as u32 >= world {
        return Err(err(format!("ST_TileEnvelope: Invalid tile y value, {y}")));
    }
    let (sx, sy) = (width / world as f64, height / world as f64);
    let (mut x1, mut x2) = if 1.0 + margin * 2.0 > world as f64 {
        (bx.xmin, bx.xmax)
    } else {
        (bx.xmin + sx * (x as f64 - margin), bx.xmin + sx * (x.wrapping_add(1) as f64 + margin))
    };
    let mut y1 = bx.ymax - sy * ((y.wrapping_add(1) as f64) + margin);
    let mut y2 = bx.ymax - sy * (y as f64 - margin);
    if y1 < bx.ymin {
        y1 = bx.ymin;
    }
    if y2 > bx.ymax {
        y2 = bx.ymax;
    }
    if x1 < bx.xmin {
        x1 = bx.xmin;
    }
    if x2 > bx.xmax {
        x2 = bx.xmax;
    }
    ret_geom(fcinfo, &envelope(g.srid, x1, y1, x2, y2))
}
gfn!(fc_tile_envelope, tile_envelope);

/// `%f` de C.
fn c_f(v: f64) -> String {
    if v.is_nan() {
        "nan".into()
    } else if v.is_infinite() {
        if v < 0.0 { "-inf".into() } else { "inf".into() }
    } else {
        format!("{v:.6}")
    }
}

const H: f64 = 0.8660254037844387;
const HEX_X: [f64; 7] = [-1.0, -0.5, 0.5, 1.0, 0.5, -0.5, -1.0];
const HEX_Y: [f64; 7] = [0.0, -0.5, -0.5, 0.0, 0.5, 0.5, 0.0];

fn hexagon(ox: f64, oy: f64, size: f64, i: i32, j: i32, srid: i32) -> Geom {
    let mut pts = Vec::with_capacity(14);
    let height = size * 2.0 * H;
    for k in 0..7 {
        pts.push(ox + size * (1.5 * i as f64 + HEX_X[k]));
        pts.push(oy + height * (j as f64 + 0.5 * (i.wrapping_abs() % 2) as f64 + HEX_Y[k]));
    }
    let pa = PtArray { z: false, m: false, pts };
    Geom { typ: POLYGONTYPE, srid, z: false, m: false, body: Body::Rings(vec![pa]) }
}

fn square(ox: f64, oy: f64, size: f64, i: i32, j: i32, srid: i32) -> Geom {
    envelope(
        srid,
        ox + size * i as f64,
        oy + size * j as f64,
        ox + size * i.wrapping_add(1) as f64,
        oy + size * j.wrapping_add(1) as f64,
    )
}

/// `ST_Hexagon` / `ST_Square`.
fn cell(fcinfo: &mut Fcinfo, func: &str, shape: fn(f64, f64, f64, i32, i32, i32) -> Geom) -> PgResult<Datum> {
    let size = fcinfo.arg_f64(0);
    let i = fcinfo.arg_i32(1);
    let j = fcinfo.arg_i32(2);
    let origin = arg_geom(fcinfo, 3)?;
    if origin.is_empty() {
        return Err(err(format!("{func}: origin point is empty")));
    }
    let (POINTTYPE, Body::Pts(p)) = (origin.typ, &origin.body) else {
        return Err(err(format!("{func}: origin argument is not a point")));
    };
    ret_geom(fcinfo, &shape(p.pts[0], p.pts[1], size, i, j, origin.srid))
}

fn hexagon_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    cell(fcinfo, "ST_Hexagon", hexagon)
}
gfn!(fc_hexagon, hexagon_fc);

fn square_fc(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    cell(fcinfo, "ST_Square", square)
}
gfn!(fc_square, square_fc);

/// Estado de `ST_ShapeGrid`.
struct Grid {
    hex: bool,
    done: bool,
    srid: i32,
    size: f64,
    i: i32,
    j: i32,
    column_max: i32,
    /// Filas (mínima, máxima) de las columnas pares e impares.
    even: (i32, i32),
    odd: (i32, i32),
}

/// Conversión `double` -> `int32` de C en x86-64 (fuera de rango: INT_MIN).
fn c_int(v: f64) -> i32 {
    if v >= -2147483648.0 && v < 2147483648.0 {
        v as i32
    } else {
        i32::MIN
    }
}

impl Grid {
    fn rows(&self) -> (i32, i32) {
        if self.hex && self.i % 2 != 0 {
            self.odd
        } else {
            self.even
        }
    }

    fn new(hex: bool, size: f64, b: (f64, f64, f64, f64), srid: i32) -> Grid {
        let (xmin, xmax, ymin, ymax) = b;
        let (column_min, column_max, even, odd);
        if hex {
            let (cw, rh) = (1.5 * size, size * 2.0 * H);
            let mut lo = c_int((xmin / cw).floor());
            if xmin - lo as f64 * cw > size {
                lo = lo.wrapping_add(1);
            }
            let mut hi = c_int((xmax / cw).ceil());
            if hi as f64 * cw - xmax > size {
                hi = hi.wrapping_sub(1);
            }
            (column_min, column_max) = (lo, hi);
            even = (c_int((ymin / rh + 0.5).floor()), c_int((ymax / rh + 0.5).floor()));
            odd = (c_int((ymin / rh).floor()), c_int((ymax / rh).floor()));
        } else {
            (column_min, column_max) = (c_int((xmin / size).floor()), c_int((xmax / size).floor()));
            even = (c_int((ymin / size).floor()), c_int((ymax / size).floor()));
            odd = even;
        }
        let mut g = Grid { hex, done: false, srid, size, i: column_min, j: 0, column_max, even, odd };
        g.j = g.rows().0;
        g
    }

    fn next(&mut self) -> Geom {
        let out = if self.hex {
            hexagon(0.0, 0.0, self.size, self.i, self.j, self.srid)
        } else {
            square(0.0, 0.0, self.size, self.i, self.j, self.srid)
        };
        self.j = self.j.wrapping_add(1);
        if self.j > self.rows().1 {
            self.i = self.i.wrapping_add(1);
            self.j = self.rows().0;
        }
        if self.i > self.column_max {
            self.done = true;
        }
        out
    }
}

/// Fila `(geom, i, j)` como `Datum` compuesto.
fn grid_row(flinfo: &FmgrInfo, fcinfo: &mut Fcinfo, g: &Geom, i: i32, j: i32) -> PgResult<Datum> {
    let expected_desc = fcinfo.rsinfo_mut().and_then(|rsi| rsi.expectedDesc);
    // SAFETY: expectedDesc lo arma el ejecutor y vive durante la llamada.
    let expected = expected_desc.map(|p| unsafe { p.cast::<TupleDescData<'_>>().as_ref() });
    let mcx = fcinfo.result_mcx();
    let resolved = ::funcapi::get_call_result_type(mcx, flinfo, expected)?;
    if resolved.class != ::funcapi::TypeFuncClass::Composite {
        return Err(err("set-valued function called in context that cannot accept a set"));
    }
    let mut desc = resolved.result_tuple_desc.expect("composite result carries tupdesc");
    if desc.tdtypeid == types_core::RECORDOID && desc.tdtypmod < 0 {
        ::typcache_seams::assign_record_type_typmod::call(&mut desc)?;
    }
    let payload = gser::serialize(g).map_err(lwe)?;
    let mut img = Vec::with_capacity(4 + payload.len());
    img.extend_from_slice(&datum::varlena::set_varsize_4b(4 + payload.len()));
    img.extend_from_slice(&payload);
    let geom = byref_result(mcx, &img)?;
    let tuple = heaptuple::heap_form_tuple(
        mcx,
        &desc,
        &[geom, Datum::from_i32(i), Datum::from_i32(j)],
        &[false, false, false],
    )?;
    byref_result(mcx, &tuple.image())
}

fn shape_grid(flinfo: Option<&mut FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let flinfo = flinfo.ok_or_else(|| err("ST_ShapeGrid: called without flinfo"))?;
    if !flinfo.has_fn_extra() {
        ::funcapi::init_MultiFuncCall(flinfo, fcinfo)?;
        let b = arg_bytes(fcinfo, 1)?;
        let size = fcinfo.arg_f64(0);
        // `gserialized_get_gbox_p`: la caja guardada o la calculada en float.
        let bounds = match gser::read_float_box(&b).map_err(lwe)? {
            Some(f) => Some((f[0] as f64, f[1] as f64, f[2] as f64, f[3] as f64)),
            None => calc_gbox(&gser::deserialize(&b).map_err(lwe)?).map(|g| {
                (
                    next_float_down(g.xmin) as f64,
                    next_float_up(g.xmax) as f64,
                    next_float_down(g.ymin) as f64,
                    next_float_up(g.ymax) as f64,
                )
            }),
        };
        let state = match bounds {
            Some(bx) if !(size <= 0.0) => {
                let oid = flinfo.fn_oid;
                let name = lsyscache::get_func_name(fcinfo.result_mcx(), oid)?
                    .map(|s| s.as_str().to_string())
                    .unwrap_or_default();
                let hex = match name.as_str() {
                    "st_hexagongrid" => true,
                    "st_squaregrid" => false,
                    _ => {
                        return Err(Box::new(
                            PgError::error(format!(
                                "ST_ShapeGrid called from unsupported functional context '{name}'"
                            ))
                            .with_sqlstate(types_error::ERRCODE_FEATURE_NOT_SUPPORTED),
                        ))
                    }
                };
                Some(Grid::new(hex, size, bx, gser::header(&b).map_err(lwe)?.srid))
            }
            _ => None,
        };
        ::funcapi::per_MultiFuncCall(flinfo).user_fctx = Some(Box::new(state));
    }
    postgres_seams::check_for_interrupts::call()?;
    let fctx = ::funcapi::per_MultiFuncCall(flinfo);
    let step = fctx
        .user_fctx
        .as_mut()
        .and_then(|s| s.downcast_mut::<Option<Grid>>())
        .and_then(|s| s.as_mut())
        .filter(|s| !s.done)
        .map(|s| {
            let (i, j) = (s.i, s.j);
            (s.next(), i, j)
        });
    Ok(match step {
        Some((g, i, j)) => {
            let row = grid_row(flinfo, fcinfo, &g, i, j)?;
            ::funcapi::srf_return_next(flinfo, fcinfo, row)
        }
        None => ::funcapi::srf_return_done(flinfo, fcinfo),
    })
}

fn sortable_hash(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    if fcinfo.argisnull(0) {
        return Ok(ret_null(fcinfo));
    }
    let b = arg_bytes(fcinfo, 0)?;
    let h = gser::header(&b).map_err(lwe)?;
    let bounds = match gser::read_float_box(&b).map_err(lwe)? {
        Some(f) => Some(GBox {
            xmin: f[0] as f64,
            xmax: f[1] as f64,
            ymin: f[2] as f64,
            ymax: f[3] as f64,
            ..Default::default()
        }),
        None => calc_gbox(&gser::deserialize(&b).map_err(lwe)?).map(|g| GBox {
            xmin: next_float_down(g.xmin) as f64,
            xmax: next_float_up(g.xmax) as f64,
            ymin: next_float_down(g.ymin) as f64,
            ymax: next_float_up(g.ymax) as f64,
            ..Default::default()
        }),
    };
    let hash = bounds.map_or(0, |g| crate::gist::btree::gbox_sortable_hash(&g, h.srid));
    Ok(Datum::from_i64(hash as i64))
}
gfn!(fc_sortable_hash, sortable_hash);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "ST_TileEnvelope" => fc_tile_envelope,
        "ST_Hexagon" => fc_hexagon,
        "ST_Square" => fc_square,
        "ST_ShapeGrid" => shape_grid,
        "_ST_SortableHash" => fc_sortable_hash,
        _ => return None,
    })
}
