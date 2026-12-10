
FC = gfortran

FCFLAGS = -O2 -Wall -J$(BUILD_DIR)
LDFLAGS = -L/c/msys64/ucrt64/lib -lnetcdff -lnetcdf -lhdf5_hl -lhdf5 -lz
FCFLAGS += -I/c/msys64/ucrt64/include

# Dossiers
SRC_DIR = src
BUILD_DIR = build
BIN_DIR = bin


SRCS = $(SRC_DIR)/types.f90 \
       $(SRC_DIR)/interp.f90 \
       $(SRC_DIR)/ncio.f90 \
       $(SRC_DIR)/dataset.f90 \
       $(SRC_DIR)/main.f90


OBJS = $(patsubst $(SRC_DIR)/%.f90, $(BUILD_DIR)/%.o, $(SRCS))


EXEC = $(BIN_DIR)/test


all: $(EXEC)


$(EXEC): $(OBJS)
	@mkdir -p $(BIN_DIR)
	$(FC) $(OBJS) -o $@ $(LDFLAGS)
	@echo "✅ Build successful: $@"


$(BUILD_DIR)/%.o: $(SRC_DIR)/%.f90
	@mkdir -p $(BUILD_DIR)
	$(FC) $(FCFLAGS) -c $< -o $@


clean:
	rm -rf $(BUILD_DIR) $(BIN_DIR)

.PHONY: all clean