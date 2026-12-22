/*
 * Aritmética de ST_Centroid(geography) (postgis/geography_centroid.c) en
 * `long double`, que Rust no puede expresar: promedio ponderado de los puntos
 * en coordenadas cartesianas.
 */
#include <math.h>
#include <stddef.h>

#ifndef M_PI
#define M_PI 3.14159265358979323846
#endif

/* points: ternas (lon, lat, peso); out: (lon, lat) */
void
pgrust_geography_centroid_wpoints(const double *points, size_t n, double *out)
{
	double x_sum = 0, y_sum = 0, z_sum = 0, weight_sum = 0;
	double x, y, z, r;
	size_t i;

	for (i = 0; i < n; i++)
	{
		double raw_lon = points[3 * i];
		double raw_lat = points[3 * i + 1];
		double weight = points[3 * i + 2];
		double lat = (raw_lat + 90) / 180 * M_PI;
		double lon = raw_lon / 180 * M_PI;
		double sin_lat = sinl(lat);
		double px = sin_lat * cosl(lon);
		double py = sin_lat * sinl(lon);
		double pz = cosl(lat);

		x_sum += px * weight;
		y_sum += py * weight;
		z_sum += pz * weight;
		weight_sum += weight;
	}

	x = x_sum / weight_sum;
	y = y_sum / weight_sum;
	z = z_sum / weight_sum;
	r = sqrtl(powl(x, 2) + powl(y, 2) + powl(z, 2));
	out[0] = atan2l(y, x) * 180 / M_PI;
	out[1] = acosl(z / r) * 180 / M_PI - 90;
}
