# Makefile for Verilog project using iverilog

# Variables
VERILOG_COMPILER = iverilog
VVP = vvp
GTKWAVE = gtkwave

# Source files
SRC_DIR = src
TEST_DIR = test
SRC_FILES = $(wildcard $(SRC_DIR)/*.sv)
TEST_FILES = $(wildcard $(TEST_DIR)/*_tb.sv)

# Output files
OUTPUT_DIR = build
VVP_FILE = $(OUTPUT_DIR)/testbench.vvp
VCD_FILE = $(OUTPUT_DIR)/testbench.vcd

# Default target
all: run

# Create build directory
$(OUTPUT_DIR):
	mkdir -p $(OUTPUT_DIR)

# Compile all 
compile: $(addprefix compile-,$(basename $(notdir $(SRC_FILES))))

# Rule to build each testbench into its own .vvp file
compile-%: $(SRC_FILES) $(TEST_DIR)/%_tb.sv | $(OUTPUT_DIR)
	$(VERILOG_COMPILER) -g2012 -o $(OUTPUT_DIR)/$@ $^

# Run simulation for all testbenches
run: $(addprefix run-,$(basename $(notdir $(SRC_FILES))))

# Run simulation for given testbench
run-%: compile-%
	$(VVP) $(OUTPUT_DIR)/$<

# View waveforms (requires gtkwave)
wave: run
	$(GTKWAVE) $(VCD_FILE)

# Clean build files
clean:
	rm -rf $(OUTPUT_DIR)

# Phony targets
.PHONY: all compile run wave clean
