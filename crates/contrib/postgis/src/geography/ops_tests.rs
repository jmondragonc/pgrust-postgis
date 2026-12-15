//! Valores de referencia obtenidos de PostGIS 3.6.4 (PROJ 9.x).
use super::geodetic::*;
use super::ops::*;
use crate::lw::*;

fn dist(x1: f64, y1: f64, x2: f64, y2: f64) -> f64 {
    let a = geographic_point_init(x1, y1);
    let b = geographic_point_init(x2, y2);
    spheroid_distance(&a, &b, &Spheroid::wgs84())
}

#[test]
fn distancia_geodesica_vs_postgis() {
    assert_eq!(dist(174.81, -41.32, -5.50, 40.96), 19959679.26735382);
    assert_eq!(dist(0.0, 0.0, 0.5, 0.5), 78451.2480312391);
    assert_eq!(dist(-73.9857, 40.7484, 2.3522, 48.8566), 5849214.242107838);
    assert_eq!(dist(0.0, 0.0, 179.5, 0.5), 19936288.578965314);
}

#[test]
fn azimut_vs_postgis() {
    let s = Spheroid::wgs84();
    let a = Geom::point2d(4326, -73.9857, 40.7484);
    let b = Geom::point2d(4326, 2.3522, 48.8566);
    assert_eq!(lwgeom_azumith_spheroid(&a, &b, &s), 0.9381535897069669);
    let a = Geom::point2d(4326, 0.0, 0.0);
    let b = Geom::point2d(4326, 179.5, 0.5);
    assert_eq!(lwgeom_azumith_spheroid(&a, &b, &s), 0.4480587067050918);
}

#[test]
fn proyeccion_vs_postgis() {
    let s = Spheroid::wgs84();
    let a = Geom::point2d(4326, -73.9857, 40.7484);
    let p = lwgeom_project_spheroid(&a, &s, 5000000.0, 0.7).unwrap();
    match &p.body {
        Body::Pts(pa) => {
            assert_eq!(pa.pts[0], -6.130937837055598);
            assert_eq!(pa.pts[1], 60.65718913932402);
        }
        _ => panic!(),
    }
}

#[test]
fn area_y_longitud_vs_postgis() {
    let s = Spheroid::wgs84();
    let ring = Geom {
        typ: POLYGONTYPE,
        srid: 4326,
        z: false,
        m: false,
        body: Body::Rings(vec![PtArray {
            z: false,
            m: false,
            pts: vec![-73.9, 40.7, -73.9, 40.8, -73.8, 40.8, -73.8, 40.7, -73.9, 40.7],
        }]),
    };
    assert_eq!(lwgeom_area_spheroid(&ring, &s).unwrap(), 93783462.43547821);
    let line = Geom {
        typ: LINETYPE,
        srid: 4326,
        z: false,
        m: false,
        body: Body::Pts(PtArray {
            z: false,
            m: false,
            pts: vec![-73.9857, 40.7484, 2.3522, 48.8566, 151.2093, -33.8688],
        }),
    };
    assert_eq!(lwgeom_length_spheroid(&line, &s).unwrap(), 22806741.47764847);
    let polar = Geom {
        typ: POLYGONTYPE,
        srid: 4326,
        z: false,
        m: false,
        body: Body::Rings(vec![PtArray {
            z: false,
            m: false,
            pts: vec![0.0, 80.0, 90.0, 80.0, 180.0, 80.0, -90.0, 80.0, 0.0, 80.0],
        }]),
    };
    assert_eq!(lwgeom_area_spheroid(&polar, &s).unwrap(), 2507270031169.8438);
}
