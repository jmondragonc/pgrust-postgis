// `std::sort` del índice R de FlatGeobuf (`hilbertSort` de packedrtree.cpp):
// orden descendente por valor de Hilbert. No es estable, así que se usa la
// misma implementación de libstdc++ para que los empates queden igual que en C.
#include <algorithm>
#include <cstddef>
#include <cstdint>

extern "C" void pgrust_hilbert_sort(const uint32_t *keys, std::size_t *order, std::size_t n) {
    std::sort(order, order + n, [keys](std::size_t a, std::size_t b) { return keys[a] > keys[b]; });
}
