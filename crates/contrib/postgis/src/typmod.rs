//! Semántica de typmod (gserialized_typmod.c, TYPMOD_* de liblwgeom.h).

use crate::gser;
use crate::lw::*;

pub fn typmod_srid(t: i32) -> i32 {
    ((t & 0x0FFFFF00) - (t & 0x10000000)) >> 8
}
pub fn typmod_type(t: i32) -> i32 {
    (t & 0x000000FC) >> 2
}
pub fn typmod_z(t: i32) -> i32 {
    (t & 0x00000002) >> 1
}
pub fn typmod_m(t: i32) -> i32 {
    t & 0x00000001
}
pub fn typmod_set_srid(t: i32, srid: i32) -> i32 {
    ((t as u32 & 0xE00000FF) | (((srid as u32) & 0x001FFFFF) << 8)) as i32
}
pub fn typmod_set_type(t: i32, ty: i32) -> i32 {
    ((t as u32 & 0xFFFFFF03) | (((ty as u32) & 0x0000003F) << 2)) as i32
}
pub fn typmod_set_z(t: i32) -> i32 {
    t | 0x00000002
}
pub fn typmod_set_m(t: i32) -> i32 {
    t | 0x00000001
}

const BASES: &[(&str, u8)] = &[
    ("GEOMETRYCOLLECTION", COLLECTIONTYPE),
    ("GEOMETRY", 0),
    ("POLYHEDRALSURFACE", POLYHEDRALSURFACETYPE),
    ("TIN", TINTYPE),
    ("CIRCULARSTRING", CIRCSTRINGTYPE),
    ("COMPOUNDCURVE", COMPOUNDTYPE),
    ("CURVEPOLYGON", CURVEPOLYTYPE),
    ("MULTICURVE", MULTICURVETYPE),
    ("MULTISURFACE", MULTISURFACETYPE),
    ("MULTILINESTRING", MULTILINETYPE),
    ("MULTIPOLYGON", MULTIPOLYGONTYPE),
    ("MULTIPOINT", MULTIPOINTTYPE),
    ("LINESTRING", LINETYPE),
    ("TRIANGLE", TRIANGLETYPE),
    ("POLYGON", POLYGONTYPE),
    ("POINT", POINTTYPE),
];

/// `geometry_type_from_string`: (tipo, z, m).
pub fn geometry_type_from_string(s: &str) -> Option<(u8, bool, bool)> {
    let b = s.as_bytes();
    let mut start = 0;
    for (i, c) in b.iter().enumerate() {
        if *c != b' ' {
            start = i;
            break;
        }
    }
    let mut end = b.len().wrapping_sub(1);
    let mut i = b.len().wrapping_sub(1);
    while i != 0 && i < b.len() {
        if b[i] != b' ' {
            end = i;
            break;
        }
        i -= 1;
    }
    if b.is_empty() || end < start {
        return None;
    }
    let up: String = b[start..=end]
        .iter()
        .map(|&c| {
            if c < 128 {
                match c {
                    b'0'..=b'9' | b'A'..=b'Z' => c as char,
                    b'a'..=b'z' => (c - 32) as char,
                    _ => '.',
                }
            } else {
                '.'
            }
        })
        .collect();
    for (name, ty) in BASES {
        for (suffix, z, m) in [("ZM", true, true), ("Z", true, false), ("M", false, true), ("", false, false)] {
            if up.len() == name.len() + suffix.len() && up.starts_with(name) && up.ends_with(suffix) {
                return Some((*ty, z, m));
            }
        }
    }
    None
}

/// `postgis_typmod_out`.
pub fn typmod_out(typmod: i32) -> String {
    let srid = typmod_srid(typmod);
    let ty = typmod_type(typmod);
    let hasz = typmod_z(typmod);
    let hasm = typmod_m(typmod);
    if !(srid != 0 || ty != 0 || hasz != 0 || hasm != 0) || typmod < 0 {
        return String::new();
    }
    let mut s = String::from("(");
    if ty != 0 {
        s.push_str(lwtype_name(ty as u8));
    } else if srid != 0 || hasz != 0 || hasm != 0 {
        s.push_str("Geometry");
    }
    if hasz != 0 {
        s.push('Z');
    }
    if hasm != 0 {
        s.push('M');
    }
    if srid != 0 {
        s.push_str(&format!(",{}", srid));
    }
    s.push(')');
    s
}

pub fn typmod_type_name(typmod: i32) -> String {
    let ty = typmod_type(typmod);
    let mut s = if typmod < 0 || ty == 0 { "Geometry".to_string() } else { lwtype_name(ty as u8).to_string() };
    if typmod >= 0 && typmod_z(typmod) != 0 {
        s.push('Z');
    }
    if typmod >= 0 && typmod_m(typmod) != 0 {
        s.push('M');
    }
    s
}

/// Equivalente a `strtol(s, &endp, 10)`: (valor, bytes consumidos, desborde).
pub fn strtol10(s: &str) -> (i64, usize, bool) {
    let b = s.as_bytes();
    let mut i = 0;
    while i < b.len() && matches!(b[i], b' ' | b'\t' | b'\n' | 0x0b | 0x0c | b'\r') {
        i += 1;
    }
    let mut neg = false;
    if i < b.len() && (b[i] == b'+' || b[i] == b'-') {
        neg = b[i] == b'-';
        i += 1;
    }
    let ds = i;
    let mut v: i128 = 0;
    let mut over = false;
    while i < b.len() && b[i].is_ascii_digit() {
        v = v * 10 + (b[i] - b'0') as i128;
        if v > i64::MAX as i128 + 1 {
            over = true;
            v = i64::MAX as i128 + 1;
        }
        i += 1;
    }
    if i == ds {
        return (0, 0, false);
    }
    let v = if neg { -v } else { v };
    let (v, over) = if v > i64::MAX as i128 {
        (i64::MAX, true)
    } else if v < i64::MIN as i128 {
        (i64::MIN, true)
    } else {
        (v as i64, over)
    };
    (v, i, over)
}

/// Error de typmod: (sqlstate, mensaje).
pub struct TmError {
    pub kind: TmKind,
    pub msg: String,
}

#[derive(Clone, Copy)]
pub enum TmKind {
    InvalidParameter,
    InvalidText,
    OutOfRange,
}

/// Cuerpo de `gserialized_typmod_in` sobre los elementos ya extraídos.
pub fn typmod_in(elems: &[String]) -> Result<i32, TmError> {
    let mut typmod: i32 = 0;
    typmod = typmod_set_srid(typmod, SRID_UNKNOWN);
    for (i, s) in elems.iter().enumerate() {
        if i == 0 {
            match geometry_type_from_string(s) {
                None => {
                    return Err(TmError {
                        kind: TmKind::InvalidParameter,
                        msg: format!("Invalid geometry type modifier: {}", s),
                    })
                }
                Some((ty, z, m)) => {
                    typmod = typmod_set_type(typmod, ty as i32);
                    if z {
                        typmod = typmod_set_z(typmod);
                    }
                    if m {
                        typmod = typmod_set_m(typmod);
                    }
                }
            }
        }
        if i == 1 {
            let (l, used, over) = strtol10(s);
            if used == 0 {
                return Err(TmError {
                    kind: TmKind::InvalidText,
                    msg: format!("invalid input syntax for type integer: \"{}\"", s),
                });
            }
            if over || l < i32::MIN as i64 || l > i32::MAX as i64 {
                return Err(TmError {
                    kind: TmKind::OutOfRange,
                    msg: format!("value \"{}\" is out of range for type integer", s),
                });
            }
            if used != s.len() {
                return Err(TmError {
                    kind: TmKind::InvalidText,
                    msg: format!("invalid input syntax for type integer: \"{}\"", s),
                });
            }
            let srid = clamp_srid(l as i32);
            if srid != SRID_UNKNOWN {
                typmod = typmod_set_srid(typmod, srid);
            }
        }
    }
    Ok(typmod)
}

/// Serializa como geography si la entrada era geodésica (`geography_serialize`).
fn ser_like(g: &Geom, geodetic: bool) -> LwResult<Vec<u8>> {
    if geodetic {
        crate::geography::serialize_geog(g)
    } else {
        gser::serialize(g)
    }
}

/// `postgis_valid_typmod` sobre la carga útil serializada. Devuelve la carga
/// resultante (que puede ser la misma si nada cambia).
pub fn valid_typmod(mut gs: Vec<u8>, typmod: i32) -> Result<Vec<u8>, TmError> {
    let perr = |m: String| TmError { kind: TmKind::InvalidParameter, msg: m };
    let h = gser::header(&gs).map_err(|e| perr(e.0))?;
    let mut geom_srid = h.srid;
    let mut geom_type = gser::get_type(&gs).map_err(|e| perr(e.0))? as i32;
    let geom_z = h.z();
    let geom_m = h.m();
    let t_srid = typmod_srid(typmod);
    let t_type = typmod_type(typmod);
    let t_z = typmod_z(typmod) != 0;
    let t_m = typmod_m(typmod) != 0;

    if typmod < 0 {
        return Ok(gs);
    }

    if t_type == POINTTYPE as i32
        && geom_type == MULTIPOINTTYPE as i32
        && gser::is_empty(&gs).map_err(|e| perr(e.0))?
    {
        let ep = Geom::empty(POINTTYPE, geom_srid, geom_z, geom_m);
        gs = ser_like(&ep, h.is_geodetic()).map_err(|e| perr(e.0))?;
        geom_type = POINTTYPE as i32;
    }

    if t_srid > 0 && geom_srid == 0 {
        gser::set_srid_in_bytes(&mut gs, t_srid);
        geom_srid = t_srid;
    }

    if t_srid > 0 && t_srid != geom_srid {
        return Err(perr(format!(
            "Geometry SRID ({}) does not match column SRID ({})",
            geom_srid, t_srid
        )));
    }

    if t_type > 0 && geom_type >= 0 && geom_type < 256 && t_type == lwtype_multitype(geom_type as u8) as i32 {
        let g = gser::deserialize(&gs).map_err(|e| perr(e.0))?;
        let mg = g.as_multi();
        gs = ser_like(&mg, h.is_geodetic()).map_err(|e| perr(e.0))?;
        geom_type = gser::get_type(&gs).map_err(|e| perr(e.0))? as i32;
    }

    if t_type > 0 {
        let coll_ok = geom_type == COLLECTIONTYPE as i32
            || geom_type == MULTIPOLYGONTYPE as i32
            || geom_type == MULTIPOINTTYPE as i32
            || geom_type == MULTILINETYPE as i32;
        if (t_type == COLLECTIONTYPE as i32 && !coll_ok) || t_type != geom_type {
            // Igual que en C: `(A && !B) || (typmod_type != geom_type)`.
            return Err(perr(format!(
                "Geometry type ({}) does not match column type ({})",
                lwtype_name(geom_type.clamp(0, 255) as u8),
                lwtype_name(t_type as u8)
            )));
        }
    }

    if t_z && !geom_z {
        return Err(perr("Column has Z dimension but geometry does not".into()));
    }
    if geom_z && !t_z {
        return Err(perr("Geometry has Z dimension but column does not".into()));
    }
    if t_m && !geom_m {
        return Err(perr("Column has M dimension but geometry does not".into()));
    }
    if geom_m && !t_m {
        return Err(perr("Geometry has M dimension but column does not".into()));
    }
    Ok(gs)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn typmod_bits() {
        let mut t = 0;
        t = typmod_set_srid(t, 4326);
        t = typmod_set_type(t, POINTTYPE as i32);
        t = typmod_set_z(t);
        assert_eq!(typmod_srid(t), 4326);
        assert_eq!(typmod_type(t), 1);
        assert_eq!(typmod_z(t), 1);
        assert_eq!(typmod_out(t), "(PointZ,4326)");
        assert_eq!(typmod_out(-1), "");
    }

    #[test]
    fn type_names() {
        assert_eq!(geometry_type_from_string(" point "), Some((POINTTYPE, false, false)));
        assert_eq!(geometry_type_from_string("MultiPolygonZM"), Some((MULTIPOLYGONTYPE, true, true)));
        assert_eq!(geometry_type_from_string("geometry"), Some((0, false, false)));
        assert_eq!(geometry_type_from_string("bogus"), None);
    }
}
