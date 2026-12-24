//! `lwkmeans.c`: k-means (con la división por radio máximo de X-means) sobre puntos con peso en M.
//! Mismo orden de operaciones que C para dar los mismos ids de grupo.

use types_error::PgResult;

use super::rest::pgerr;

const MAX_ITERATIONS: u32 = 1000;

/// `POINT4D`: x, y, z y peso (m).
#[derive(Clone, Copy, Default)]
pub(super) struct Pt {
    pub x: f64,
    pub y: f64,
    pub z: f64,
    pub m: f64,
}

fn dist_sqr(a: &Pt, b: &Pt) -> f64 {
    let (h, v, z) = (b.x - a.x, b.y - a.y, b.z - a.z);
    h * h + v * v + z * z
}

/// `update_r`: cada punto al centro más cercano; `true` si nada cambió.
fn update_r(objs: &[Pt], clusters: &mut [usize], centers: &[Pt], radii: &mut [f64], k: usize) -> PgResult<bool> {
    let mut converged = true;
    radii[..k].fill(0.0);
    for (i, obj) in objs.iter().enumerate() {
        if i & 0x3ff == 0 {
            postgres_seams::check_for_interrupts::call()?;
        }
        let mut best = dist_sqr(obj, &centers[0]);
        let mut cluster = 0;
        for (c, center) in centers.iter().enumerate().take(k).skip(1) {
            let d = dist_sqr(obj, center);
            if d < best {
                best = d;
                cluster = c;
            }
        }
        if clusters[i] != cluster {
            converged = false;
            clusters[i] = cluster;
        }
        if radii[cluster] < best {
            radii[cluster] = best;
        }
    }
    Ok(converged)
}

fn update_means(objs: &[Pt], clusters: &[usize], centers: &mut [Pt], k: usize) {
    centers[..k].fill(Pt::default());
    for (obj, &c) in objs.iter().zip(clusters) {
        centers[c].x += obj.x * obj.m;
        centers[c].y += obj.y * obj.m;
        centers[c].z += obj.z * obj.m;
        centers[c].m += obj.m;
    }
    for c in &mut centers[..k] {
        if c.m != 0.0 {
            c.x /= c.m;
            c.y /= c.m;
            c.z /= c.m;
        }
    }
}

/// `kmeans_init`: centros iniciales repartidos (los dos más alejados y luego el más lejano de los aceptados).
fn init(objs: &[Pt], centers: &mut [Pt], k: usize, notices: &mut Vec<String>) -> PgResult<()> {
    if k < 2 {
        centers[0] = objs[0];
        return Ok(());
    }
    let n = objs.len();
    let (mut p1, mut p2) = (0, 0);
    let mut duplicates = 1u32;
    let mut max_dst = -1.0;
    for i in 1..n {
        let d1 = dist_sqr(&objs[i], &objs[p1]);
        let d2 = dist_sqr(&objs[i], &objs[p2]);
        if d1 > max_dst || d2 > max_dst {
            if d1 > d2 {
                max_dst = d1;
                p2 = i;
            } else {
                max_dst = d2;
                p1 = i;
            }
        }
        if d1 == 0.0 || d2 == 0.0 {
            duplicates += 1;
        }
    }
    if duplicates > 1 {
        notices.push(format!("kmeans_init: there are at least {duplicates} duplicate inputs, number of output clusters may be less than you requested"));
    }
    centers[0] = objs[p1];
    centers[1] = objs[p2];
    if k > 2 {
        let mut distances: Vec<f64> = objs.iter().map(|o| dist_sqr(o, &centers[0])).collect();
        distances[p1] = -1.0;
        distances[p2] = -1.0;
        for i in 2..k {
            postgres_seams::check_for_interrupts::call()?;
            let mut candidate = 0;
            let mut max = -f64::MAX;
            for (j, obj) in objs.iter().enumerate() {
                if distances[j] < 0.0 {
                    continue;
                }
                let d = dist_sqr(obj, &centers[i - 1]);
                if d < distances[j] {
                    distances[j] = d;
                }
                if distances[j] > max {
                    candidate = j;
                    max = distances[j];
                }
            }
            distances[candidate] = -1.0;
            centers[i] = objs[candidate];
        }
    }
    Ok(())
}

/// `improve_structure`: parte en dos los grupos con radio mayor que `max_radius`.
fn improve_structure(objs: &[Pt], clusters: &mut [usize], centers: &mut Vec<Pt>, radii: &mut Vec<f64>, k: usize, max_radius: f64, notices: &mut Vec<String>) -> PgResult<usize> {
    if max_radius <= 0.0 {
        return Ok(k);
    }
    let max_sq = max_radius * max_radius;
    let Some(first) = (0..k).find(|&c| radii[c] > max_sq) else { return Ok(k) };
    let mut new_k = k;
    for cluster in first..k {
        if radii[cluster] <= max_sq {
            continue;
        }
        let alone: Vec<Pt> = objs.iter().zip(clusters.iter()).filter(|(_, &c)| c == cluster).map(|(o, _)| *o).collect();
        if alone.len() <= 1 {
            continue;
        }
        let mut split = vec![0; alone.len()];
        let mut split_centers = vec![Pt::default(); 2];
        let mut split_radii = vec![0.0; 2];
        run(&alone, &mut split, &mut split_centers, &mut split_radii, 2, 0.0, notices)?;
        let mut d = 0;
        for c in clusters.iter_mut() {
            if *c == cluster {
                if split[d] != 0 {
                    *c = new_k;
                }
                d += 1;
            }
        }
        if centers.len() <= new_k {
            centers.resize(new_k + 1, Pt::default());
            radii.resize(new_k + 1, 0.0);
        }
        centers[cluster] = split_centers[0];
        centers[new_k] = split_centers[1];
        radii[cluster] = split_radii[0];
        radii[new_k] = split_radii[1];
        new_k += 1;
    }
    Ok(new_k)
}

/// `kmeans`: `clusters` entra en cero; `centers` y `radii` tienen al menos `k` lugares.
pub(super) fn run(objs: &[Pt], clusters: &mut [usize], centers: &mut Vec<Pt>, radii: &mut Vec<f64>, mut k: usize, max_radius: f64, notices: &mut Vec<String>) -> PgResult<()> {
    let mut converged = false;
    init(objs, centers, k, notices)?;
    update_r(objs, clusters, centers, radii, k)?;
    update_means(objs, clusters, centers, k);
    for _ in 0..MAX_ITERATIONS {
        for _ in 0..MAX_ITERATIONS {
            postgres_seams::check_for_interrupts::call()?;
            converged = update_r(objs, clusters, centers, radii, k)?;
            if converged {
                break;
            }
            update_means(objs, clusters, centers, k);
        }
        if !converged || max_radius == 0.0 {
            break;
        }
        let new_k = improve_structure(objs, clusters, centers, radii, k, max_radius, notices)?;
        if new_k == k {
            break;
        }
        k = new_k;
    }
    if !converged {
        return pgerr(format!("kmeans did not converge after {MAX_ITERATIONS} iterations"));
    }
    Ok(())
}
