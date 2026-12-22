// Puente C de wagyu (la biblioteca que PostGIS incluye en deps/wagyu), equivalente a
// lwgeom_wagyu.cpp: unión par-impar de los anillos ya recortados a la caja.
#include "mapbox/geometry/wagyu/wagyu.hpp"
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <vector>

using namespace mapbox::geometry;

// Salida: [npolígonos, {nanillos, {npuntos, x0, y0, ...}}] en int32.
// Devuelve 0 si todo fue bien; 1 ante cualquier excepción (C devuelve NULL).
extern "C" int pgrust_wagyu_union(const double *xy, const uint32_t *ring_sizes, size_t nrings,
                                  int32_t **out, size_t *outlen)
{
    try
    {
        wagyu::wagyu<std::int32_t> clipper;
        size_t pos = 0;
        for (size_t r = 0; r < nrings; r++)
        {
            linear_ring<std::int32_t> lr;
            lr.reserve(ring_sizes[r]);
            for (uint32_t i = 0; i < ring_sizes[r]; i++, pos++)
                lr.emplace_back(static_cast<std::int32_t>(xy[2 * pos]), static_cast<std::int32_t>(xy[2 * pos + 1]));
            if (!lr.empty())
                clipper.add_ring(lr, wagyu::polygon_type_subject);
        }
        multi_polygon<std::int32_t> solution;
        clipper.execute(wagyu::clip_type_union, solution, wagyu::fill_type_even_odd, wagyu::fill_type_even_odd);

        std::vector<std::int32_t> flat;
        flat.push_back(static_cast<std::int32_t>(solution.size()));
        for (auto const &poly : solution)
        {
            flat.push_back(static_cast<std::int32_t>(poly.size()));
            for (auto const &ring : poly)
            {
                flat.push_back(static_cast<std::int32_t>(ring.size()));
                for (auto const &p : ring)
                {
                    flat.push_back(p.x);
                    flat.push_back(p.y);
                }
            }
        }
        int32_t *buf = static_cast<int32_t *>(std::malloc(flat.size() * sizeof(int32_t)));
        if (!buf)
            return 1;
        std::memcpy(buf, flat.data(), flat.size() * sizeof(int32_t));
        *out = buf;
        *outlen = flat.size();
        return 0;
    }
    catch (...)
    {
        return 1;
    }
}

extern "C" void pgrust_wagyu_free(int32_t *p)
{
    std::free(p);
}
