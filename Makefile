FC = gfortran
FCFLAGS = -O2 -Wall -J.
LDFLAGS = 

# Détection de l'environnement (Windows/MSYS2 vs Linux)
ifeq ($(OS),Windows_NT)
    # Configuration pour Windows (MSYS2)
    FCFLAGS += -I/c/msys64/ucrt64/include
    LDFLAGS += -L/c/msys64/ucrt64/lib -lnetcdff -lnetcdf -lhdf5_hl -lhdf5 -lz
else
    # Configuration pour Linux (GitHub Actions, Ubuntu, etc.)
    # Sur Linux, NetCDF est dans les chemins par défaut, pas besoin de -I ou -L
    LDFLAGS += -lnetcdff -lnetcdf -lhdf5_hl -lhdf5 -lz
endif

SRC_DIR = src
BIN_DIR = bin

SRCS = $(SRC_DIR)/utils.f90 \
       $(SRC_DIR)/ncio.f90 \
       $(SRC_DIR)/dataset.f90 \
       $(SRC_DIR)/main.f90

OBJS = $(patsubst $(SRC_DIR)/%.f90, %.o, $(SRCS))
EXEC = $(BIN_DIR)/test.exe

all: $(EXEC)

$(EXEC): $(OBJS)
	@mkdir -p $(BIN_DIR)
	$(FC) $(OBJS) -o $@ $(LDFLAGS)

%.o: $(SRC_DIR)/%.f90
	$(FC) $(FCFLAGS) -c $< -o $@

clean:
	rm -f *.o *.mod
	rm -rf $(BIN_DIR)

.PHONY: all clean