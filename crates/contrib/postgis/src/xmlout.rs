//! Salidas de texto: ST_AsSVG (`lwout_svg.c`), ST_AsKML (`lwout_kml.c`),
//! ST_AsGML (`lwout_gml.c`), ST_AsX3D (`lwout_x3d.c`), con sus funciones SQL
//! de geometry y geography, y ST_AsGeoJson(record) (`lwgeom_out_geojson.c`).

use datum::Datum;
use types_error::{PgError, PgResult};
use types_fmgr::{FunctionCallInfoBaseData as Fcinfo, PGFunction};

use crate::fcutil::gfn;
use crate::lw::*;
use crate::wkt_out::print_double;
use crate::{arg_bytes, gser, lwe, ret_null, ret_varlena};

const INT4OID: types_core::Oid = 23;
const SRID_WGS84: i32 = 4326;
const SRID_NONE: i32 = 0;

const GML_IS_DIMS: i32 = 1 << 0;
const GML_IS_DEGREE: i32 = 1 << 1;
const GML_SHORTLINE: i32 = 1 << 2;
const GML_EXTENT: i32 = 1 << 4;

const X3D_FLIP_XY: i32 = 1 << 0;
const X3D_GEOCOORDS: i32 = 1 << 1;

fn pgerr<T>(msg: impl Into<String>) -> PgResult<T> {
    Err(Box::new(PgError::error(msg.into())))
}

fn num(sb: &mut String, d: f64, precision: i32) {
    print_double(d, precision, sb);
}

fn fmt(d: f64, precision: i32) -> String {
    let mut s = String::new();
    print_double(d, precision, &mut s);
    s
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

// ===========================================================================
// SVG
// ===========================================================================

fn svg_rel(sb: &mut String, pa: &PtArray, close_ring: bool, precision: i32, start: usize) {
    let f = if precision >= 0 { 10f64.powf(precision as f64) } else { 1.0 };
    let n = pa.npoints();
    let end = if close_ring { n } else { n.saturating_sub(1) };
    // C lee el punto inicial aunque no exista (cae el backend); aquí no se escribe nada.
    if start >= n {
        return;
    }
    let p = pa.point(start);
    let x = (p[0] * f).round() / f;
    let y = (p[1] * f).round() / f;
    num(sb, x, precision);
    sb.push(' ');
    num(sb, -y, precision);
    sb.push_str(" l");
    let (mut ax, mut ay) = (x, y);
    for i in start + 1..end {
        let p = pa.point(i);
        let x = (p[0] * f).round() / f;
        let y = (p[1] * f).round() / f;
        let dx = x - ax;
        let dy = y - ay;
        ax += dx;
        ay += dy;
        sb.push(' ');
        num(sb, dx, precision);
        sb.push(' ');
        num(sb, -dy, precision);
    }
}

fn svg_abs(sb: &mut String, pa: &PtArray, close_ring: bool, precision: i32, start: usize) {
    let n = pa.npoints();
    let end = if close_ring { n } else { n.saturating_sub(1) };
    for i in start..end {
        let p = pa.point(i);
        if i == 1 {
            sb.push_str(if start > 0 { "L " } else { " L " });
        } else if i != 0 {
            sb.push(' ');
        }
        num(sb, p[0], precision);
        sb.push(' ');
        num(sb, -p[1], precision);
    }
}

fn svg_path(sb: &mut String, pa: &PtArray, close_ring: bool, relative: bool, precision: i32, start: usize) {
    if relative {
        svg_rel(sb, pa, close_ring, precision, start)
    } else {
        svg_abs(sb, pa, close_ring, precision, start)
    }
}

fn svg_point(sb: &mut String, g: &Geom, circle: bool, precision: i32) {
    let Some(pa) = pts(g).filter(|p| p.npoints() > 0) else { return };
    let p = pa.point(0);
    let (sx, sy) = (fmt(p[0], precision), fmt(-p[1], precision));
    if circle {
        sb.push_str(&format!("x=\"{}\" y=\"{}\"", sx, sy));
    } else {
        sb.push_str(&format!("cx=\"{}\" cy=\"{}\"", sx, sy));
    }
}

fn svg_line(sb: &mut String, g: &Geom, relative: bool, precision: i32) {
    sb.push_str("M ");
    if let Some(pa) = pts(g) {
        svg_path(sb, pa, true, relative, precision, 0);
    }
}

fn svg_arc(sb: &mut String, pa: &PtArray, relative: bool, precision: i32) {
    let mut i = 2;
    while i < pa.npoints() {
        let t1 = (pa.point(i - 2)[0], pa.point(i - 2)[1]);
        let t2 = (pa.point(i - 1)[0], pa.point(i - 1)[1]);
        let t3 = (pa.point(i)[0], pa.point(i)[1]);
        let (radius, center) = arc_center(t1, t2, t3);
        let is_circle = t1.0 == t3.0 && t1.1 == t3.1;
        let p2_side = segment_side(t1, t3, t2);
        let clockwise = p2_side == -1;
        let a1 = (t1.1 - center.1).atan2(t1.0 - center.0) * 180.0 / std::f64::consts::PI;
        let a3 = (t3.1 - center.1).atan2(t3.0 - center.0) * 180.0 / std::f64::consts::PI;
        let mut total = if clockwise { a1 - a3 } else { a3 - a1 };
        if total < 0.0 {
            total += 360.0;
        }
        let large = i32::from(total > 180.0);
        let sweep = i32::from(p2_side == -1);
        if i == 2 {
            let start = if is_circle { center } else { t1 };
            num(sb, start.0, precision);
            sb.push(' ');
            num(sb, -start.1, precision);
        }
        let sx = fmt(radius, precision);
        if is_circle {
            let sy = fmt(radius * 2.0, precision);
            sb.push_str(&format!(" m {sx} 0 a {sx} {sx} 0 1 0 -{sy} 0"));
            sb.push_str(&format!(" a {sx} {sx} 0 1 0 {sy} 0"));
        } else {
            let a = if relative { 'a' } else { 'A' };
            sb.push_str(&format!(" {a} {sx} {sx} 0 {large} {sweep} "));
            num(sb, t3.0, precision);
            sb.push(' ');
            num(sb, -t3.1, precision);
        }
        i += 2;
    }
}

fn svg_circstring(sb: &mut String, g: &Geom, relative: bool, precision: i32) {
    sb.push_str("M ");
    if let Some(pa) = pts(g) {
        svg_arc(sb, pa, relative, precision);
    }
}

fn svg_compound(sb: &mut String, g: &Geom, relative: bool, precision: i32) {
    sb.push_str("M ");
    for (i, s) in subs(g).iter().enumerate() {
        if i > 0 {
            sb.push(' ');
        }
        let Some(pa) = pts(s) else { continue };
        match s.typ {
            CIRCSTRINGTYPE => svg_arc(sb, pa, relative, precision),
            LINETYPE => svg_path(sb, pa, true, relative, precision, usize::from(i > 0)),
            _ => {}
        }
    }
}

fn svg_polygon(sb: &mut String, g: &Geom, relative: bool, precision: i32) {
    for (i, r) in rings(g).iter().enumerate() {
        if i > 0 {
            sb.push(' ');
        }
        sb.push_str("M ");
        svg_path(sb, r, false, relative, precision, 0);
        sb.push_str(if relative { " z" } else { " Z" });
    }
}

fn svg_curvepoly(sb: &mut String, g: &Geom, relative: bool, precision: i32) {
    for (i, s) in subs(g).iter().enumerate() {
        if i > 0 {
            sb.push(' ');
        }
        match s.typ {
            CIRCSTRINGTYPE => svg_circstring(sb, s, relative, precision),
            LINETYPE => svg_line(sb, s, relative, precision),
            COMPOUNDTYPE => svg_compound(sb, s, relative, precision),
            _ => {}
        }
        sb.push_str(if relative { " z" } else { " Z" });
    }
}

/// Cuerpo común de `lwgeom_to_svg` y `assvg_geom`; `false` si el tipo no tiene
/// salida.
fn svg_simple(sb: &mut String, g: &Geom, relative: bool, precision: i32) -> bool {
    match g.typ {
        POINTTYPE => svg_point(sb, g, relative, precision),
        LINETYPE => svg_line(sb, g, relative, precision),
        POLYGONTYPE => svg_polygon(sb, g, relative, precision),
        CIRCSTRINGTYPE => svg_circstring(sb, g, relative, precision),
        COMPOUNDTYPE => svg_compound(sb, g, relative, precision),
        CURVEPOLYTYPE => svg_curvepoly(sb, g, relative, precision),
        MULTIPOINTTYPE => {
            for (i, s) in subs(g).iter().enumerate() {
                if i > 0 {
                    sb.push(',');
                }
                svg_point(sb, s, relative, precision);
            }
        }
        MULTILINETYPE => {
            for (i, s) in subs(g).iter().enumerate() {
                if i > 0 {
                    sb.push(' ');
                }
                svg_line(sb, s, relative, precision);
            }
        }
        MULTIPOLYGONTYPE => {
            for (i, s) in subs(g).iter().enumerate() {
                if i > 0 {
                    sb.push(' ');
                }
                svg_polygon(sb, s, relative, precision);
            }
        }
        MULTICURVETYPE => {
            for (i, s) in subs(g).iter().enumerate() {
                if i > 0 {
                    sb.push(' ');
                }
                match s.typ {
                    CIRCSTRINGTYPE => svg_circstring(sb, s, relative, precision),
                    LINETYPE => svg_line(sb, s, relative, precision),
                    _ => {}
                }
            }
        }
        MULTISURFACETYPE => {
            for (i, s) in subs(g).iter().enumerate() {
                if i > 0 {
                    sb.push(' ');
                }
                match s.typ {
                    CURVEPOLYTYPE => svg_curvepoly(sb, s, relative, precision),
                    POLYGONTYPE => svg_polygon(sb, s, relative, precision),
                    _ => {}
                }
            }
        }
        _ => return false,
    }
    true
}

fn to_svg(g: &Geom, precision: i32, relative: bool) -> PgResult<String> {
    let mut sb = String::new();
    if g.is_empty() {
        return Ok(sb);
    }
    if g.typ == COLLECTIONTYPE {
        let mut j = false;
        for s in subs(g) {
            if s.is_empty() {
                continue;
            }
            if j {
                sb.push(';');
            }
            j = true;
            if !svg_simple(&mut sb, s, relative, precision) {
                return pgerr(format!(
                    "assvg_geom_buf: '{}' geometry type not supported.",
                    lwtype_name(s.typ)
                ));
            }
        }
    } else if !svg_simple(&mut sb, g, relative, precision) {
        return pgerr(format!("lwgeom_to_svg: '{}' geometry type not supported", lwtype_name(g.typ)));
    }
    Ok(sb)
}

// ===========================================================================
// KML
// ===========================================================================

fn kml_pts(sb: &mut String, pa: &PtArray, precision: i32) {
    let dims = if pa.z { 3 } else { 2 };
    for i in 0..pa.npoints() {
        if i > 0 {
            sb.push(' ');
        }
        for (j, v) in pa.point(i).iter().take(dims).enumerate() {
            if j > 0 {
                sb.push(',');
            }
            num(sb, *v, precision);
        }
    }
}

fn kml_geom(sb: &mut String, g: &Geom, precision: i32, p: &str) -> PgResult<()> {
    match g.typ {
        POINTTYPE => {
            sb.push_str(&format!("<{p}Point><{p}coordinates>"));
            if let Some(pa) = pts(g) {
                kml_pts(sb, pa, precision);
            }
            sb.push_str(&format!("</{p}coordinates></{p}Point>"));
        }
        LINETYPE => {
            sb.push_str(&format!("<{p}LineString><{p}coordinates>"));
            if let Some(pa) = pts(g) {
                kml_pts(sb, pa, precision);
            }
            sb.push_str(&format!("</{p}coordinates></{p}LineString>"));
        }
        TRIANGLETYPE => {
            sb.push_str(&format!("<{p}Polygon><{p}outerBoundaryIs><{p}LinearRing><{p}coordinates>"));
            if let Some(pa) = pts(g) {
                kml_pts(sb, pa, precision);
            }
            sb.push_str(&format!("</{p}coordinates></{p}LinearRing></{p}outerBoundaryIs></{p}Polygon>"));
        }
        POLYGONTYPE => {
            sb.push_str(&format!("<{p}Polygon>"));
            for (i, r) in rings(g).iter().enumerate() {
                let b = if i > 0 { "innerBoundaryIs" } else { "outerBoundaryIs" };
                sb.push_str(&format!("<{p}{b}><{p}LinearRing><{p}coordinates>"));
                kml_pts(sb, r, precision);
                sb.push_str(&format!("</{p}coordinates></{p}LinearRing></{p}{b}>"));
            }
            sb.push_str(&format!("</{p}Polygon>"));
        }
        MULTIPOINTTYPE | MULTILINETYPE | MULTIPOLYGONTYPE | TINTYPE => {
            sb.push_str(&format!("<{p}MultiGeometry>"));
            for s in subs(g) {
                kml_geom(sb, s, precision, p)?;
            }
            sb.push_str(&format!("</{p}MultiGeometry>"));
        }
        _ => return pgerr(format!("lwgeom_to_kml2: '{}' geometry type not supported", lwtype_name(g.typ))),
    }
    Ok(())
}

fn to_kml(g: &Geom, precision: i32, prefix: &str) -> PgResult<Option<String>> {
    if g.is_empty() {
        return Ok(None);
    }
    let mut sb = String::new();
    kml_geom(&mut sb, g, precision, prefix)?;
    Ok(Some(sb))
}

// ===========================================================================
// GML
// ===========================================================================

#[derive(Clone, Copy)]
struct Gml<'a> {
    srs: Option<&'a str>,
    precision: i32,
    opts: i32,
    is_patch: bool,
    p: &'a str,
    id: Option<&'a str>,
}

impl<'a> Gml<'a> {
    fn no_srs(self) -> Gml<'a> {
        Gml { srs: None, ..self }
    }

    fn dims(&self) -> bool {
        self.opts & GML_IS_DIMS != 0
    }

    /// `<pfxTAG[ srsName="..."][ pfxid="..."]` sin cerrar.
    fn open(&self, sb: &mut String, tag: &str) {
        sb.push('<');
        sb.push_str(self.p);
        sb.push_str(tag);
        if let Some(s) = self.srs {
            sb.push_str(&format!(" srsName=\"{}\"", s));
        }
    }

    fn id_attr(&self, sb: &mut String) {
        if let Some(id) = self.id {
            sb.push_str(&format!(" {}id=\"{}\"", self.p, id));
        }
    }

    fn start(&self, sb: &mut String, tag: &str) {
        sb.push('<');
        sb.push_str(self.p);
        sb.push_str(tag);
        sb.push('>');
    }

    fn end(&self, sb: &mut String, tag: &str) {
        sb.push_str("</");
        sb.push_str(self.p);
        sb.push_str(tag);
        sb.push('>');
    }

    /// `<pfxposList[ srsDimension="n"]>`
    fn poslist(&self, sb: &mut String, tag: &str, dim: usize) {
        sb.push('<');
        sb.push_str(self.p);
        sb.push_str(tag);
        if self.dims() {
            sb.push_str(&format!(" srsDimension=\"{}\"", dim));
        }
        sb.push('>');
    }
}

fn dim_of(g: &Geom) -> usize {
    if g.z {
        3
    } else {
        2
    }
}

fn gml2_pts(sb: &mut String, pa: &PtArray, o: &Gml) {
    let dims = if pa.z { 3 } else { 2 };
    for i in 0..pa.npoints() {
        if i > 0 {
            sb.push(' ');
        }
        for (j, v) in pa.point(i).iter().take(dims).enumerate() {
            if j > 0 {
                sb.push(',');
            }
            num(sb, *v, o.precision);
        }
    }
}

fn gml3_pts(sb: &mut String, pa: &PtArray, o: &Gml) {
    for i in 0..pa.npoints() {
        if i > 0 {
            sb.push(' ');
        }
        let q = pa.point(i);
        let (a, b) = if o.opts & GML_IS_DEGREE != 0 { (q[1], q[0]) } else { (q[0], q[1]) };
        num(sb, a, o.precision);
        sb.push(' ');
        num(sb, b, o.precision);
        if pa.z {
            sb.push(' ');
            num(sb, q[2], o.precision);
        }
    }
}

fn gml2_coords(sb: &mut String, pa: &PtArray, o: &Gml) {
    o.start(sb, "coordinates");
    gml2_pts(sb, pa, o);
    o.end(sb, "coordinates");
}

fn gml2_point(sb: &mut String, g: &Geom, o: &Gml) {
    o.open(sb, "Point");
    let Some(pa) = pts(g).filter(|p| p.npoints() > 0) else {
        sb.push_str("/>");
        return;
    };
    sb.push('>');
    gml2_coords(sb, pa, o);
    o.end(sb, "Point");
}

fn gml2_line(sb: &mut String, g: &Geom, o: &Gml) {
    o.open(sb, "LineString");
    let Some(pa) = pts(g).filter(|p| p.npoints() > 0) else {
        sb.push_str("/>");
        return;
    };
    sb.push('>');
    gml2_coords(sb, pa, o);
    o.end(sb, "LineString");
}

fn gml2_poly(sb: &mut String, g: &Geom, o: &Gml) {
    o.open(sb, "Polygon");
    if g.is_empty() {
        sb.push_str("/>");
        return;
    }
    sb.push('>');
    for (i, r) in rings(g).iter().enumerate() {
        let b = if i > 0 { "innerBoundaryIs" } else { "outerBoundaryIs" };
        o.start(sb, b);
        o.start(sb, "LinearRing");
        gml2_coords(sb, r, o);
        o.end(sb, "LinearRing");
        o.end(sb, b);
    }
    o.end(sb, "Polygon");
}

fn gml2_multi(sb: &mut String, g: &Geom, o: &Gml) {
    let so = o.no_srs();
    let tag = match g.typ {
        MULTIPOINTTYPE => "MultiPoint",
        MULTILINETYPE => "MultiLineString",
        MULTIPOLYGONTYPE => "MultiPolygon",
        _ => "",
    };
    o.open(sb, tag);
    if subs(g).is_empty() {
        sb.push_str("/>");
        return;
    }
    sb.push('>');
    for s in subs(g) {
        let (member, f): (&str, fn(&mut String, &Geom, &Gml)) = match s.typ {
            POINTTYPE => ("pointMember", gml2_point),
            LINETYPE => ("lineStringMember", gml2_line),
            POLYGONTYPE => ("polygonMember", gml2_poly),
            _ => continue,
        };
        o.start(sb, member);
        f(sb, s, &so);
        o.end(sb, member);
    }
    o.end(sb, tag);
}

fn gml2_collection(sb: &mut String, g: &Geom, o: &Gml) -> PgResult<()> {
    stack_depth::check_stack_depth()?;
    let so = o.no_srs();
    o.open(sb, "MultiGeometry");
    if subs(g).is_empty() {
        sb.push_str("/>");
        return Ok(());
    }
    sb.push('>');
    for s in subs(g) {
        o.start(sb, "geometryMember");
        match s.typ {
            POINTTYPE => gml2_point(sb, s, &so),
            LINETYPE => gml2_line(sb, s, &so),
            POLYGONTYPE => gml2_poly(sb, s, &so),
            MULTIPOINTTYPE | MULTILINETYPE | MULTIPOLYGONTYPE => gml2_multi(sb, s, &so),
            COLLECTIONTYPE => gml2_collection(sb, s, &so)?,
            _ => {}
        }
        o.end(sb, "geometryMember");
    }
    o.end(sb, "MultiGeometry");
    Ok(())
}

fn gml3_point(sb: &mut String, g: &Geom, o: &Gml) {
    o.open(sb, "Point");
    o.id_attr(sb);
    let Some(pa) = pts(g).filter(|p| p.npoints() > 0) else {
        sb.push_str("/>");
        return;
    };
    sb.push('>');
    o.poslist(sb, "pos", dim_of(g));
    gml3_pts(sb, pa, o);
    o.end(sb, "pos");
    o.end(sb, "Point");
}

fn gml3_line(sb: &mut String, g: &Geom, o: &Gml) {
    let short = o.opts & GML_SHORTLINE != 0;
    o.open(sb, if short { "LineString" } else { "Curve" });
    o.id_attr(sb);
    let Some(pa) = pts(g).filter(|p| p.npoints() > 0) else {
        sb.push_str("/>");
        return;
    };
    sb.push('>');
    if !short {
        o.start(sb, "segments");
        o.start(sb, "LineStringSegment");
    }
    o.poslist(sb, "posList", dim_of(g));
    gml3_pts(sb, pa, o);
    o.end(sb, "posList");
    if short {
        o.end(sb, "LineString");
    } else {
        o.end(sb, "LineStringSegment");
        o.end(sb, "segments");
        o.end(sb, "Curve");
    }
}

fn gml3_ring(sb: &mut String, pa: &PtArray, dim: usize, o: &Gml) {
    o.start(sb, "LinearRing");
    o.poslist(sb, "posList", dim);
    gml3_pts(sb, pa, o);
    o.end(sb, "posList");
    o.end(sb, "LinearRing");
}

fn gml3_poly(sb: &mut String, g: &Geom, o: &Gml) {
    let tag = if o.is_patch { "PolygonPatch" } else { "Polygon" };
    o.open(sb, tag);
    o.id_attr(sb);
    if g.is_empty() {
        sb.push_str("/>");
        return;
    }
    sb.push('>');
    for (i, r) in rings(g).iter().enumerate() {
        let b = if i > 0 { "interior" } else { "exterior" };
        o.start(sb, b);
        gml3_ring(sb, r, dim_of(g), o);
        o.end(sb, b);
    }
    o.end(sb, tag);
}

fn gml3_circstring(sb: &mut String, g: &Geom, o: &Gml) {
    o.open(sb, "Curve");
    o.id_attr(sb);
    sb.push('>');
    o.start(sb, "segments");
    o.start(sb, "ArcString");
    o.poslist(sb, "posList", dim_of(g));
    if let Some(pa) = pts(g) {
        gml3_pts(sb, pa, o);
    }
    o.end(sb, "posList");
    o.end(sb, "ArcString");
    o.end(sb, "segments");
    o.end(sb, "Curve");
}

fn gml3_compound(sb: &mut String, g: &Geom, o: &Gml) {
    o.open(sb, "Curve");
    o.id_attr(sb);
    sb.push('>');
    o.start(sb, "segments");
    for s in subs(g) {
        let tag = match s.typ {
            LINETYPE => "LineStringSegment",
            CIRCSTRINGTYPE => "ArcString",
            _ => continue,
        };
        o.start(sb, tag);
        o.poslist(sb, "posList", dim_of(g));
        if let Some(pa) = pts(s) {
            gml3_pts(sb, pa, o);
        }
        o.end(sb, "posList");
        o.end(sb, tag);
    }
    o.end(sb, "segments");
    o.end(sb, "Curve");
}

fn gml3_curvepoly(sb: &mut String, g: &Geom, o: &Gml) {
    let so = o.no_srs();
    o.open(sb, "Polygon");
    o.id_attr(sb);
    sb.push('>');
    for (i, s) in subs(g).iter().enumerate() {
        let b = if i > 0 { "interior" } else { "exterior" };
        o.start(sb, b);
        match s.typ {
            LINETYPE => {
                if let Some(pa) = pts(s) {
                    gml3_ring(sb, pa, dim_of(g), o);
                }
            }
            CIRCSTRINGTYPE | COMPOUNDTYPE => {
                o.start(sb, "Ring");
                o.start(sb, "curveMember");
                if s.typ == CIRCSTRINGTYPE {
                    gml3_circstring(sb, s, &so);
                } else {
                    gml3_compound(sb, s, &so);
                }
                o.end(sb, "curveMember");
                o.end(sb, "Ring");
            }
            _ => {}
        }
        o.end(sb, b);
    }
    o.end(sb, "Polygon");
}

fn gml3_triangle(sb: &mut String, g: &Geom, o: &Gml) {
    o.open(sb, "Triangle");
    o.id_attr(sb);
    sb.push('>');
    o.start(sb, "exterior");
    if let Some(pa) = pts(g) {
        gml3_ring(sb, pa, dim_of(g), o);
    }
    o.end(sb, "exterior");
    o.end(sb, "Triangle");
}

fn gml3_multi(sb: &mut String, g: &Geom, o: &Gml) {
    let so = o.no_srs();
    let tag = match g.typ {
        MULTIPOINTTYPE => "MultiPoint",
        MULTILINETYPE => "MultiCurve",
        MULTIPOLYGONTYPE => "MultiSurface",
        _ => "",
    };
    o.open(sb, tag);
    o.id_attr(sb);
    if subs(g).is_empty() {
        sb.push_str("/>");
        return;
    }
    sb.push('>');
    for s in subs(g) {
        let (member, f): (&str, fn(&mut String, &Geom, &Gml)) = match s.typ {
            POINTTYPE => ("pointMember", gml3_point),
            LINETYPE => ("curveMember", gml3_line),
            POLYGONTYPE => ("surfaceMember", gml3_poly),
            _ => continue,
        };
        o.start(sb, member);
        f(sb, s, &so);
        o.end(sb, member);
    }
    o.end(sb, tag);
}

fn gml3_tin(sb: &mut String, g: &Geom, o: &Gml) {
    let so = o.no_srs();
    o.open(sb, "Tin");
    o.id_attr(sb);
    sb.push('>');
    o.start(sb, "trianglePatches");
    for s in subs(g) {
        gml3_triangle(sb, s, &so);
    }
    o.end(sb, "trianglePatches");
    o.end(sb, "Tin");
}

fn gml3_psurface(sb: &mut String, g: &Geom, o: &Gml) {
    let so = Gml { is_patch: true, ..o.no_srs() };
    o.open(sb, "PolyhedralSurface");
    o.id_attr(sb);
    sb.push('>');
    o.start(sb, "polygonPatches");
    for s in subs(g) {
        gml3_poly(sb, s, &so);
    }
    o.end(sb, "polygonPatches");
    o.end(sb, "PolyhedralSurface");
}

fn gml3_collection(sb: &mut String, g: &Geom, o: &Gml) -> PgResult<()> {
    stack_depth::check_stack_depth()?;
    let so = o.no_srs();
    o.open(sb, "MultiGeometry");
    o.id_attr(sb);
    if subs(g).is_empty() {
        sb.push_str("/>");
        return Ok(());
    }
    sb.push('>');
    for s in subs(g) {
        o.start(sb, "geometryMember");
        match s.typ {
            POINTTYPE => gml3_point(sb, s, &so),
            LINETYPE => gml3_line(sb, s, &so),
            POLYGONTYPE => gml3_poly(sb, s, &so),
            MULTIPOINTTYPE | MULTILINETYPE | MULTIPOLYGONTYPE => gml3_multi(sb, s, &so),
            COLLECTIONTYPE => gml3_collection(sb, s, &so)?,
            _ => return pgerr("asgml3_collection: unknown geometry type"),
        }
        o.end(sb, "geometryMember");
    }
    o.end(sb, "MultiGeometry");
    Ok(())
}

fn gml3_multicurve(sb: &mut String, g: &Geom, o: &Gml) {
    o.open(sb, "MultiCurve");
    o.id_attr(sb);
    sb.push('>');
    for s in subs(g) {
        o.start(sb, "curveMember");
        match s.typ {
            LINETYPE => gml3_line(sb, s, o),
            CIRCSTRINGTYPE => gml3_circstring(sb, s, o),
            COMPOUNDTYPE => gml3_compound(sb, s, o),
            _ => {}
        }
        o.end(sb, "curveMember");
    }
    o.end(sb, "MultiCurve");
}

fn gml3_multisurface(sb: &mut String, g: &Geom, o: &Gml) {
    o.open(sb, "MultiSurface");
    o.id_attr(sb);
    sb.push('>');
    for s in subs(g) {
        match s.typ {
            POLYGONTYPE => gml3_poly(sb, s, o),
            CURVEPOLYTYPE => gml3_curvepoly(sb, s, o),
            _ => {}
        }
    }
    o.end(sb, "MultiSurface");
}

fn to_gml2(g: &Geom, srs: Option<&str>, precision: i32, prefix: &str) -> PgResult<Option<String>> {
    if g.is_empty() {
        return Ok(None);
    }
    let o = Gml { srs, precision, opts: 0, is_patch: false, p: prefix, id: None };
    let mut sb = String::new();
    match g.typ {
        POINTTYPE => gml2_point(&mut sb, g, &o),
        LINETYPE => gml2_line(&mut sb, g, &o),
        POLYGONTYPE => gml2_poly(&mut sb, g, &o),
        MULTIPOINTTYPE | MULTILINETYPE | MULTIPOLYGONTYPE => gml2_multi(&mut sb, g, &o),
        COLLECTIONTYPE => gml2_collection(&mut sb, g, &o)?,
        TRIANGLETYPE | POLYHEDRALSURFACETYPE | TINTYPE => {
            return pgerr(format!(
                "Cannot convert {} to GML2. Try ST_AsGML(3, <geometry>) to generate GML3.",
                lwtype_name(g.typ)
            ))
        }
        _ => return pgerr(format!("lwgeom_to_gml2: '{}' geometry type not supported", lwtype_name(g.typ))),
    }
    Ok(Some(sb))
}

fn to_gml3(
    g: &Geom,
    srs: Option<&str>,
    precision: i32,
    opts: i32,
    prefix: &str,
    id: Option<&str>,
) -> PgResult<Option<String>> {
    if g.is_empty() {
        return Ok(None);
    }
    let o = Gml { srs, precision, opts, is_patch: false, p: prefix, id };
    let mut sb = String::new();
    match g.typ {
        POINTTYPE => gml3_point(&mut sb, g, &o),
        LINETYPE => gml3_line(&mut sb, g, &o),
        CIRCSTRINGTYPE => gml3_circstring(&mut sb, g, &o),
        POLYGONTYPE => gml3_poly(&mut sb, g, &o),
        CURVEPOLYTYPE => gml3_curvepoly(&mut sb, g, &o),
        TRIANGLETYPE => gml3_triangle(&mut sb, g, &o),
        MULTIPOINTTYPE | MULTILINETYPE | MULTIPOLYGONTYPE => gml3_multi(&mut sb, g, &o),
        POLYHEDRALSURFACETYPE => gml3_psurface(&mut sb, g, &o),
        TINTYPE => gml3_tin(&mut sb, g, &o),
        COLLECTIONTYPE => gml3_collection(&mut sb, g, &o)?,
        COMPOUNDTYPE => gml3_compound(&mut sb, g, &o),
        MULTICURVETYPE => gml3_multicurve(&mut sb, g, &o),
        MULTISURFACETYPE => gml3_multisurface(&mut sb, g, &o),
        _ => return pgerr(format!("lwgeom_to_gml3: '{}' geometry type not supported", lwtype_name(g.typ))),
    }
    Ok(Some(sb))
}

/// `lwgeom_get_bbox` de una geometría recién deserializada: la caja flotante
/// almacenada si la hay, si no la calculada. `[xmin,ymin,zmin,xmax,ymax,zmax]`.
fn stored_bbox(image: &[u8], g: &Geom) -> PgResult<Option<[f64; 6]>> {
    if let Some(f) = gser::read_float_box(image).map_err(lwe)? {
        let f: Vec<f64> = f.iter().map(|&v| v as f64).collect();
        let (z0, z1) = if g.z { (f[4], f[5]) } else { (0.0, 0.0) };
        return Ok(Some([f[0], f[2], z0, f[1], f[3], z1]));
    }
    if g.is_empty() {
        return Ok(None);
    }
    Ok(calc_gbox(g).map(|b| [b.xmin, b.ymin, b.zmin, b.xmax, b.ymax, b.zmax]))
}

fn gml_extent(version: i32, bbox: Option<[f64; 6]>, z: bool, o: &Gml) -> String {
    let mut sb = String::new();
    let tag = if version == 2 { "Box" } else { "Envelope" };
    let Some(b) = bbox else {
        o.open(&mut sb, tag);
        sb.push_str("/>");
        return sb;
    };
    let corner = |a: usize| {
        let mut p = PtArray::new(z, false);
        p.pts.push(b[a]);
        p.pts.push(b[a + 1]);
        if z {
            p.pts.push(b[a + 2]);
        }
        p
    };
    let (lo, hi) = (corner(0), corner(3));
    if version == 2 {
        o.open(&mut sb, tag);
        sb.push('>');
        let mut both = lo;
        both.pts.extend_from_slice(&hi.pts);
        gml2_coords(&mut sb, &both, o);
    } else {
        o.open(&mut sb, tag);
        if o.dims() {
            sb.push_str(&format!(" srsDimension=\"{}\"", if z { 3 } else { 2 }));
        }
        sb.push('>');
        for (name, p) in [("lowerCorner", &lo), ("upperCorner", &hi)] {
            o.start(&mut sb, name);
            gml3_pts(&mut sb, p, o);
            o.end(&mut sb, name);
        }
    }
    o.end(&mut sb, tag);
    sb
}

// ===========================================================================
// X3D
// ===========================================================================

fn x3d_pts(sb: &mut String, pa: &PtArray, precision: i32, opts: i32, closed: bool) {
    for i in 0..pa.npoints() {
        if closed && i + 1 >= pa.npoints() {
            continue;
        }
        let p = pa.point(i);
        let (mut x, mut y) = (fmt(p[0], precision), fmt(p[1], precision));
        if opts & X3D_FLIP_XY != 0 {
            std::mem::swap(&mut x, &mut y);
        }
        if i > 0 {
            sb.push(' ');
        }
        sb.push_str(&x);
        sb.push(' ');
        sb.push_str(&y);
        if pa.z {
            sb.push(' ');
            num(sb, p[2], precision);
        }
    }
}

/// `lwline_is_closed` (en X3D siempre sobre la línea).
fn line_closed(pa: &PtArray) -> bool {
    let n = pa.npoints();
    let dims = if pa.z { 3 } else { 2 };
    n > 0 && pa.point(0)[..dims] == pa.point(n - 1)[..dims]
}

fn x3d_coord_open(sb: &mut String, opts: i32) {
    if opts & X3D_GEOCOORDS != 0 {
        let order = if opts & X3D_FLIP_XY != 0 { "latitude_first" } else { "longitude_first" };
        sb.push_str(&format!("<GeoCoordinate geoSystem='\"GD\" \"WE\" \"{}\"' point='", order));
    } else {
        sb.push_str("<Coordinate point='");
    }
}

fn x3d_line(sb: &mut String, g: &Geom, precision: i32, opts: i32, defid: &str) {
    let Some(pa) = pts(g) else { return };
    sb.push_str(&format!("<LineSet {} vertexCount='{}'>", defid, pa.npoints()));
    x3d_coord_open(sb, opts);
    x3d_pts(sb, pa, precision, opts, line_closed(pa));
    sb.push_str("' />");
    sb.push_str("</LineSet>");
}

fn x3d_poly(sb: &mut String, g: &Geom, precision: i32, opts: i32) {
    for (i, r) in rings(g).iter().enumerate() {
        if i > 0 {
            sb.push(' ');
        }
        x3d_pts(sb, r, precision, opts, true);
    }
}

fn x3d_multi(sb: &mut String, g: &Geom, precision: i32, opts: i32, defid: &str) -> PgResult<()> {
    let three = g.z;
    let x3dtype = match g.typ {
        MULTIPOINTTYPE => {
            if !three {
                sb.push_str(&format!("<Polypoint2D {} point='", defid));
                "Polypoint2D"
            } else {
                sb.push_str(&format!("<PointSet {}>", defid));
                "PointSet"
            }
        }
        MULTILINETYPE => {
            sb.push_str(&format!("<IndexedLineSet {} coordIndex='", defid));
            let mut j = 0u32;
            let n = subs(g).len();
            for (i, s) in subs(g).iter().enumerate() {
                let Some(pa) = pts(s) else { continue };
                let np = pa.npoints();
                let si = j;
                let closed = line_closed(pa);
                for k in 0..np {
                    if k > 0 {
                        sb.push(' ');
                    }
                    if !closed || k < np - 1 {
                        sb.push_str(&j.to_string());
                        j += 1;
                    } else {
                        sb.push_str(&si.to_string());
                    }
                }
                if i + 1 < n {
                    sb.push_str(" -1 ");
                }
            }
            sb.push_str("'>");
            "IndexedLineSet"
        }
        MULTIPOLYGONTYPE => {
            sb.push_str(&format!("<IndexedFaceSet {} convex='false' coordIndex='", defid));
            let mut j = 0i32;
            let n = subs(g).len();
            for (i, s) in subs(g).iter().enumerate() {
                let rs = rings(s);
                for (l, r) in rs.iter().enumerate() {
                    let np = r.npoints() as i32 - 1;
                    for k in 0..np.max(0) {
                        if k > 0 {
                            sb.push(' ');
                        }
                        sb.push_str(&(j + k).to_string());
                    }
                    j += np.max(0);
                    if l + 1 < rs.len() {
                        sb.push_str(" -1 ");
                    }
                }
                if i + 1 < n {
                    sb.push_str(" -1 ");
                }
            }
            sb.push_str("'>");
            "IndexedFaceSet"
        }
        _ => return pgerr(format!("asx3d3_multi_buf: '{}' geometry type not supported", lwtype_name(g.typ))),
    };
    if three {
        x3d_coord_open(sb, opts);
    }
    for s in subs(g) {
        match s.typ {
            POINTTYPE => {
                if let Some(pa) = pts(s) {
                    x3d_pts(sb, pa, precision, opts, false);
                }
            }
            LINETYPE => {
                if let Some(pa) = pts(s) {
                    x3d_pts(sb, pa, precision, opts, line_closed(pa));
                }
            }
            POLYGONTYPE => x3d_poly(sb, s, precision, opts),
            _ => continue,
        }
        sb.push(' ');
    }
    if three {
        sb.push_str(&format!("' /></{}>", x3dtype));
    } else {
        sb.push_str("' />");
    }
    Ok(())
}

fn x3d_psurface(sb: &mut String, g: &Geom, precision: i32, opts: i32, defid: &str) {
    sb.push_str(&format!("<IndexedFaceSet convex='false' {} coordIndex='", defid));
    let n = subs(g).len();
    let mut j = 0i32;
    for (i, s) in subs(g).iter().enumerate() {
        let np = rings(s).first().map_or(0, |r| (r.npoints() as i32 - 1).max(0));
        for k in 0..np {
            if k > 0 {
                sb.push(' ');
            }
            sb.push_str(&(j + k).to_string());
        }
        if i + 1 < n {
            sb.push_str(" -1 ");
        }
        j += np;
    }
    sb.push_str("'>");
    x3d_coord_open(sb, opts);
    for (i, s) in subs(g).iter().enumerate() {
        x3d_poly(sb, s, precision, opts);
        if i + 1 < n {
            sb.push(' ');
        }
    }
    sb.push_str("' /></IndexedFaceSet>");
}

fn x3d_tin(sb: &mut String, g: &Geom, precision: i32, opts: i32, defid: &str) {
    sb.push_str(&format!("<IndexedTriangleSet {} index='", defid));
    let n = subs(g).len();
    for i in 0..n {
        let k = 3 * i;
        sb.push_str(&format!("{} {} {}", k, k + 1, k + 2));
        if i + 1 < n {
            sb.push(' ');
        }
    }
    sb.push_str("'>");
    x3d_coord_open(sb, opts);
    for (i, s) in subs(g).iter().enumerate() {
        if let Some(pa) = pts(s) {
            x3d_pts(sb, pa, precision, opts, true);
        }
        if i + 1 < n {
            sb.push(' ');
        }
    }
    sb.push_str("'/></IndexedTriangleSet>");
}

fn x3d_collection(sb: &mut String, g: &Geom, precision: i32, opts: i32, defid: &str) -> PgResult<()> {
    stack_depth::check_stack_depth()?;
    for s in subs(g) {
        sb.push_str(&format!("<Shape{}>", defid));
        match s.typ {
            POINTTYPE => {
                if let Some(pa) = pts(s) {
                    x3d_pts(sb, pa, precision, opts, false);
                }
            }
            LINETYPE => x3d_line(sb, s, precision, opts, defid),
            POLYGONTYPE => x3d_poly(sb, s, precision, opts),
            TINTYPE => x3d_tin(sb, s, precision, opts, defid),
            POLYHEDRALSURFACETYPE => x3d_psurface(sb, s, precision, opts, defid),
            COLLECTIONTYPE => x3d_collection(sb, s, precision, opts, defid)?,
            MULTIPOINTTYPE | MULTILINETYPE | MULTIPOLYGONTYPE | COMPOUNDTYPE | CURVEPOLYTYPE | MULTICURVETYPE
            | MULTISURFACETYPE => x3d_multi(sb, s, precision, opts, defid)?,
            _ => return pgerr("asx3d3_collection_buf: unknown geometry type"),
        }
        sb.push_str("</Shape>");
    }
    Ok(())
}

fn to_x3d(g: &Geom, precision: i32, opts: i32, defid: &str) -> PgResult<String> {
    let mut sb = String::new();
    if g.is_empty() {
        return Ok(sb);
    }
    match g.typ {
        POINTTYPE => {
            if let Some(pa) = pts(g) {
                x3d_pts(&mut sb, pa, precision, opts, false);
            }
        }
        LINETYPE => x3d_line(&mut sb, g, precision, opts, defid),
        POLYGONTYPE => {
            let multi = Geom { typ: MULTIPOLYGONTYPE, srid: g.srid, z: g.z, m: g.m, body: Body::Coll(vec![g.clone()]) };
            x3d_multi(&mut sb, &multi, precision, opts, defid)?;
        }
        TRIANGLETYPE => {
            if let Some(pa) = pts(g) {
                x3d_pts(&mut sb, pa, precision, opts, true);
            }
        }
        MULTIPOINTTYPE | MULTILINETYPE | MULTIPOLYGONTYPE => x3d_multi(&mut sb, g, precision, opts, defid)?,
        POLYHEDRALSURFACETYPE => x3d_psurface(&mut sb, g, precision, opts, defid),
        TINTYPE => x3d_tin(&mut sb, g, precision, opts, defid),
        COLLECTIONTYPE => x3d_collection(&mut sb, g, precision, opts, defid)?,
        _ => return pgerr(format!("lwgeom_to_x3d3: '{}' geometry type not supported", lwtype_name(g.typ))),
    }
    Ok(sb)
}

// ===========================================================================
// Funciones SQL
// ===========================================================================

fn has(fcinfo: &Fcinfo, i: usize) -> bool {
    (fcinfo.nargs as usize) > i && !fcinfo.argisnull(i)
}

fn int_arg(fcinfo: &Fcinfo, i: usize, default: i32) -> i32 {
    if has(fcinfo, i) {
        fcinfo.arg_i32(i)
    } else {
        default
    }
}

fn text_arg(fcinfo: &Fcinfo, i: usize) -> PgResult<String> {
    Ok(String::from_utf8_lossy(&arg_bytes(fcinfo, i)?).into_owned())
}

/// Prefijo de espacio de nombres: `''` queda vacío, lo demás gana `:`.
fn colon(s: String) -> String {
    if s.is_empty() {
        s
    } else {
        s + ":"
    }
}

fn load(fcinfo: &Fcinfo, i: usize) -> PgResult<(Vec<u8>, Geom)> {
    let b = arg_bytes(fcinfo, i)?;
    let g = gser::deserialize(&b).map_err(lwe)?;
    Ok((b, g))
}

fn ret_opt(fcinfo: &mut Fcinfo, s: Option<String>) -> PgResult<Datum> {
    match s {
        Some(s) => ret_varlena(fcinfo, s.as_bytes()),
        None => Ok(ret_null(fcinfo)),
    }
}

fn as_svg(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    if fcinfo.argisnull(0) {
        return Ok(ret_null(fcinfo));
    }
    let (_, g) = load(fcinfo, 0)?;
    let relative = int_arg(fcinfo, 1, 0) != 0;
    let precision = int_arg(fcinfo, 2, 15);
    let s = to_svg(&g, precision, relative)?;
    ret_varlena(fcinfo, s.as_bytes())
}
gfn!(fc_as_svg, as_svg);

fn geography_as_svg(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let (_, g) = load(fcinfo, 0)?;
    let relative = fcinfo.arg_i32(1) != 0;
    let precision = fcinfo.arg_i32(2).max(0);
    let s = to_svg(&g, precision, relative)?;
    ret_varlena(fcinfo, s.as_bytes())
}
gfn!(fc_geography_as_svg, geography_as_svg);

#[cfg(feature = "proj")]
fn to_wgs84(fcinfo: &Fcinfo, g: &mut Geom) -> PgResult<()> {
    let lp = crate::transform::lwproj_lookup(fcinfo.result_mcx(), g.srid, SRID_WGS84)?;
    crate::transform::lwgeom_transform(g, &lp)
}

#[cfg(not(feature = "proj"))]
fn to_wgs84(_fcinfo: &Fcinfo, _g: &mut Geom) -> PgResult<()> {
    pgerr("ST_AsKML: Failure reading projections from spatial_ref_sys.")
}

fn as_kml(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let (_, mut g) = load(fcinfo, 0)?;
    let precision = fcinfo.arg_i32(1).max(0);
    let prefix = colon(text_arg(fcinfo, 2)?);
    if g.srid == SRID_NONE {
        return pgerr(format!("ST_AsKML: Input geometry has unknown ({}) SRID", SRID_NONE));
    }
    if g.srid != SRID_WGS84 {
        to_wgs84(fcinfo, &mut g)?;
    }
    let s = to_kml(&g, precision, &prefix)?;
    ret_opt(fcinfo, s)
}
gfn!(fc_as_kml, as_kml);

fn geography_as_kml(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let (_, g) = load(fcinfo, 0)?;
    let precision = fcinfo.arg_i32(1).max(0);
    let prefix = colon(text_arg(fcinfo, 2)?);
    let s = to_kml(&g, precision, &prefix)?;
    ret_opt(fcinfo, s)
}
gfn!(fc_geography_as_kml, geography_as_kml);

fn geography_as_geojson(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let b = arg_bytes(fcinfo, 0)?;
    let precision = fcinfo.arg_i32(1).max(0);
    let option = fcinfo.arg_i32(2);
    let mut srs = None;
    if option & (2 | 4) != 0 {
        // Con las dos opciones gana la forma larga.
        srs = crate::geojson::srs_by_srid(fcinfo, SRID_WGS84, option & 4 == 0)?;
        if srs.is_none() {
            return pgerr("SRID SRID_DEFAULT unknown in spatial_ref_sys table");
        }
    }
    let g = gser::deserialize(&b).map_err(lwe)?;
    let s = crate::geojson::geojson_out(&g, srs.as_deref(), precision, option & 1 != 0).map_err(lwe)?;
    ret_varlena(fcinfo, s.as_bytes())
}
gfn!(fc_geography_as_geojson, geography_as_geojson);

/// Versión y posición del primer argumento común de las dos formas de AsGML.
fn gml_version(flinfo_first: types_core::Oid, fcinfo: &Fcinfo) -> PgResult<(i32, usize)> {
    if flinfo_first != INT4OID {
        return Ok((2, 0));
    }
    let v = if fcinfo.argisnull(0) { 0 } else { fcinfo.arg_i32(0) };
    if v != 2 && v != 3 {
        return pgerr("Only GML 2 and GML 3 are supported");
    }
    Ok((v, 1))
}

fn as_gml(fcinfo: &mut Fcinfo, first: types_core::Oid) -> PgResult<Datum> {
    let (version, mut n) = gml_version(first, fcinfo)?;
    if fcinfo.argisnull(n) {
        return Ok(ret_null(fcinfo));
    }
    let (image, g) = load(fcinfo, n)?;
    n += 1;
    let precision = int_arg(fcinfo, n, 15);
    let option = int_arg(fcinfo, n + 1, 0);
    let prefix = if has(fcinfo, n + 2) { colon(text_arg(fcinfo, n + 2)?) } else { "gml:".to_string() };
    let id = if has(fcinfo, n + 3) { Some(text_arg(fcinfo, n + 3)?) } else { None };

    let srs = if g.srid == SRID_NONE {
        None
    } else {
        // Sin fila en spatial_ref_sys la salida va sin `srsName`.
        crate::geojson::srs_by_srid(fcinfo, g.srid, option & 1 == 0)?
    };
    let mut opts = GML_IS_DIMS;
    if option & 2 != 0 {
        opts &= !GML_IS_DIMS;
    }
    if option & 4 != 0 {
        opts |= GML_SHORTLINE;
    }
    if option & 8 != 0 {
        return pgerr(format!("Options {} passed to ST_AsGML(geometry) sets unsupported value 8", option));
    }
    if option & 16 != 0 {
        opts |= GML_IS_DEGREE;
    }
    if option & 32 != 0 {
        opts |= GML_EXTENT;
    }
    let srs = srs.as_deref();
    let s = if opts & GML_EXTENT != 0 {
        let o = Gml { srs, precision, opts: if version == 2 { 0 } else { opts }, is_patch: false, p: &prefix, id: None };
        Some(gml_extent(version, stored_bbox(&image, &g)?, g.z, &o))
    } else if version == 2 {
        to_gml2(&g, srs, precision, &prefix)?
    } else {
        to_gml3(&g, srs, precision, opts, &prefix, id.as_deref())?
    };
    ret_opt(fcinfo, s)
}

fn geography_as_gml(fcinfo: &mut Fcinfo, first: types_core::Oid) -> PgResult<Datum> {
    let (version, n) = gml_version(first, fcinfo)?;
    let (_, g) = load(fcinfo, n)?;
    let precision = fcinfo.arg_i32(n + 1);
    let option = fcinfo.arg_i32(n + 2);
    let prefix = colon(text_arg(fcinfo, n + 3)?);
    let id = text_arg(fcinfo, n + 4)?;
    let id = (!id.is_empty()).then_some(id.as_str());

    let Some(srs) = crate::geojson::srs_by_srid(fcinfo, SRID_WGS84, option & 1 == 0)? else {
        return pgerr(format!("SRID {} unknown in spatial_ref_sys table", SRID_WGS84));
    };
    let mut opts = GML_IS_DIMS;
    if option & 1 != 0 {
        opts |= GML_IS_DEGREE;
    }
    if option & 2 != 0 {
        opts &= !GML_IS_DIMS;
    }
    if option & 8 != 0 {
        return pgerr(format!("Options {} passed to ST_AsGML(geography) sets unsupported value 8", option));
    }
    if option & (4 | 16 | 32) != 0 {
        return pgerr(format!(
            "Options {} passed to ST_AsGML(geography) but are only applicable to ST_AsGML(geometry)",
            option
        ));
    }
    let s = if version == 2 {
        to_gml2(&g, Some(&srs), precision, &prefix)?
    } else {
        to_gml3(&g, Some(&srs), precision, opts, &prefix, id)?
    };
    ret_opt(fcinfo, s)
}

/// Las dos formas de AsGML se distinguen por el tipo del primer argumento, que
/// solo está en `flinfo`: no sirve `gfn!`.
macro_rules! gml_fn {
    ($name:ident, $imp:ident) => {
        fn $name(f: Option<&mut types_fmgr::FmgrInfo>, fcinfo: &mut Fcinfo) -> PgResult<Datum> {
            let first = funcapi::get_fn_expr_argtype(f.as_deref(), 0);
            take_notices();
            let r = $imp(fcinfo, first);
            crate::flush_notices();
            r
        }
    };
}
gml_fn!(fc_as_gml, as_gml);
gml_fn!(fc_geography_as_gml, geography_as_gml);

fn as_x3d(fcinfo: &mut Fcinfo) -> PgResult<Datum> {
    let version = if fcinfo.argisnull(0) { 0 } else { fcinfo.arg_i32(0) };
    if version != 3 {
        return pgerr("Only X3D version 3 are supported");
    }
    if fcinfo.argisnull(1) {
        return Ok(ret_null(fcinfo));
    }
    let (_, g) = load(fcinfo, 1)?;
    let precision = int_arg(fcinfo, 2, 15);
    let option = int_arg(fcinfo, 3, 0);
    let defid = if has(fcinfo, 4) { colon(text_arg(fcinfo, 4)?) } else { "x3d:".to_string() };
    if option & X3D_GEOCOORDS != 0 && g.srid != SRID_WGS84 {
        return pgerr("Only SRID 4326 is supported for geocoordinates.");
    }
    let s = to_x3d(&g, precision, option, &defid)?;
    ret_varlena(fcinfo, s.as_bytes())
}
gfn!(fc_as_x3d, as_x3d);

pub fn lookup(name: &str) -> Option<PGFunction> {
    Some(match name {
        "LWGEOM_asSVG" => fc_as_svg,
        "geography_as_svg" => fc_geography_as_svg,
        "LWGEOM_asKML" => fc_as_kml,
        "geography_as_kml" => fc_geography_as_kml,
        "LWGEOM_asGML" => fc_as_gml,
        "geography_as_gml" => fc_geography_as_gml,
        "LWGEOM_asX3D" => fc_as_x3d,
        "geography_as_geojson" => fc_geography_as_geojson,
        "ST_AsGeoJsonRow" => crate::georow::fc_as_geojson_row,
        _ => return None,
    })
}
