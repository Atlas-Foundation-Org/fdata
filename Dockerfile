FROM ubuntu:latest


RUN apt-get update && apt-get install -y \
    gfortran \
    make \
    libnetcdf-dev \
    libhdf5-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app


COPY . .

RUN make LDFLAGS="-lnetcdff -lnetcdf" FCFLAGS="-O2 -Wall"

CMD ["./bin/test"]