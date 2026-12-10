
# fdata

A handy in-memory netCDF Dataset for Fortran, for 1-D arrays only (making it similar to a pandas DataFrame).

> **Note:** This is a modernized fork of the original [dataset1d](https://github.com/perrette/dataset1d) project by perrette. The goal of this fork is to bring modern infrastructure (Docker, CI/CD) to this legacy scientific codebase.

## 🚀 What's New in this Fork
- **Containerized:** Fully Dockerized environment with GCC, HDF5, and NetCDF pre-installed for reproducible builds.
- **Build System:** Added a clean `Makefile` to handle dependencies and compilation order.
- **CI/CD Ready:** Added GitHub Actions to automatically test the build on every push.
- **Cleaned Repository:** Removed legacy compiled binaries (`.obj`, `bin/`) from source control.

## 🐳 Quick Start (Docker)
The easiest way to build and run `fdata` is using Docker. This ensures you have all the scientific dependencies (like NetCDF and HDF5) without polluting your host machine.

```bash
# 1. Build the Docker image
docker build -t fdata .

# 2. Run the test program inside the container
docker run --rm -v "$(pwd):/app" fdata
```
*(If it works, you should see the test output from `main.f90`).*

## 🛠 Local Build (from source)
If you prefer to build it locally (e.g., on Linux or via MSYS2 on Windows), you will need:
- `gfortran` (GCC Fortran compiler)
- `libnetcdf-dev` and `libhdf5-dev` (NetCDF and HDF5 libraries)
- `make`

```bash
# Compile
make

# Run the test
./bin/test
```

## 📖 Usage

```fortran
use dataset, only: Dataset
type(Dataset) :: ds

! Allocate memory for an underlying ds%values(:,:) pointer
call ds%alloc(nvar=3, nlen=5)

! Define variable names (default to "v1", "v2"...)
ds%names(1) = "x"
ds%names(2) = "v1"
ds%names(3) = "v2"

! Can set and get variables by name
call ds%setitem('x', [1.d0, 2.d0, 3.d0, 4.d0, 5.d0])
call ds%setitem('v1', ds%getitem('x')**2)

! Includes pretty printing a la pandas' DataFrame
call ds%print()

! netCDF I/O based on Alex Robinson's ncio module
call ds%write_nc('test.nc')
call ds%read_nc('test.nc')
```

## 📄 License & Credits
This project retains the original MIT License. See the `LICENSE` file for details.

For a full list of original authors, third-party libraries, and acknowledgements, please see the [CREDITS.md](CREDITS.md) file.

---
Original work by perrette. Modernization by HvK_Okla.
