# Misma base que el oráculo: Debian 13 + GEOS 3.14.1 + PROJ 9.8.1 (pgdg), para comparar bit a bit.
# No se instalan libgeos-dev ni libproj-dev: traerían GEOS 3.15 y PROJ 9.9 y dejarían de
# coincidir con el oráculo. El contrib postgis enlaza directamente libgeos_c.so.1 y
# libproj.so.25 de la imagen base (declaraciones FFI escritas a mano).
FROM postgis/postgis:18-3.6
ENV RUSTUP_HOME=/usr/local/rustup CARGO_HOME=/usr/local/cargo PATH=/usr/local/cargo/bin:$PATH
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates curl build-essential pkg-config clang libre2-dev perl \
    && rm -rf /var/lib/apt/lists/* \
 && curl -sSf https://sh.rustup.rs | sh -s -- -y --profile minimal --default-toolchain 1.96.0 \
      --component rustfmt,clippy
WORKDIR /src
ENTRYPOINT []
