# Misma base que el oráculo: Debian 13 + GEOS 3.14.1 + PROJ 9.8.1 (pgdg), para comparar bit a bit.
FROM postgis/postgis:18-3.6
ENV RUSTUP_HOME=/usr/local/rustup CARGO_HOME=/usr/local/cargo PATH=/usr/local/cargo/bin:$PATH
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates curl build-essential pkg-config clang libre2-dev perl \
    libgeos-dev libproj-dev proj-data && rm -rf /var/lib/apt/lists/* \
 && curl -sSf https://sh.rustup.rs | sh -s -- -y --profile minimal --default-toolchain 1.96.0 \
      --component rustfmt,clippy
WORKDIR /src
ENTRYPOINT []
