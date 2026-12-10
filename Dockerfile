FROM ubuntu:latest
RUN apt-get update && apt-get install -y \
    gfortran \
    make \
    libnetcdf-dev \
    libhdf5-dev \
    git \
    curl \
    && rm -rf /var/lib/apt/lists/*


RUN curl -fsSL https://github.com/fortran-lang/fpm/releases/download/v0.9.0/fpm-0.9.0-linux-x86_64-gcc-12 -o /usr/local/bin/fpm && \
    chmod +x /usr/local/bin/fpm

WORKDIR /app
COPY . .


RUN fpm build --flag "-I/usr/include" --link-flag "-L/usr/lib/x86_64-linux-gnu -lnetcdff -lnetcdf -lhdf5_hl -lhdf5 -lz"

CMD ["fpm", "run"]