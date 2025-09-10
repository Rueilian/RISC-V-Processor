# RISC-V Processor Implementation

A 32-bit RISC-V processor implementation in Verilog with pipelined architecture, supporting basic arithmetic operations, memory access, and control flow instructions.

## Project Overview

This project implements a simplified RISC-V processor with a 5-stage pipeline (IF/ID/EX/ME/WB) that can execute assembly programs and perform various computational tasks. The processor includes:

- **Register File**: 32 general-purpose registers
- **ALU**: Arithmetic Logic Unit for computations
- **Memory Interface**: Instruction and data memory access
- **Pipeline Architecture**: 5-stage pipeline for improved performance
- **Cache System**: Optional cache implementation (bonus feature)

## Project Structure

```
final_project/
├── 00_TB/                    # Testbench and test patterns
│   ├── memory.v             # Memory module implementation
│   ├── tb.v                 # Main testbench
│   └── Pattern/             # Test patterns for different instructions
│       ├── I0/              # Leaf function test
│       ├── I1/              # Factorial test
│       ├── I2/              # Custom function test (HW1)
│       └── I3/              # Sorting algorithm test
├── 01_RTL/                  # RTL implementation
│   ├── CHIP.v               # Main processor module
│   ├── 00_license.f         # License file
│   ├── 01_run.f             # Run script
│   └── 99_clean_up.f        # Cleanup script
├── 02_Assembly/             # Assembly programs
│   ├── I0_leaf.s            # Leaf function implementation
│   ├── I1_fact.s            # Factorial implementation
│   ├── I2_hw1.s             # Custom function (to be implemented)
│   └── I3_sort.s            # Bubble sort implementation
├── 03_Python/               # Test pattern generators
│   ├── I0_leaf_gen.py       # Leaf function test generator
│   ├── I1_fact_gen.py       # Factorial test generator
│   ├── I2_hw1_gen.py        # Custom function test generator
│   └── I3_sort_gen.py       # Sorting test generator
├── final_project.pdf        # Project specification
└── Instruction_Set_Listings.pdf  # Instruction set documentation
```

## Features

### Implemented Instructions

The processor supports a subset of RISC-V RV32I instructions:

- **Arithmetic**: `add`, `addi`, `sub`
- **Memory**: `lw`, `sw` (load/store word)
- **Control Flow**: `jal`, `jalr`, `beq`, `bge`, `blt`
- **Logical**: `slli` (shift left logical immediate)
- **System**: `ecall` (environment call)

### Pipeline Stages

1. **Instruction Fetch (IF)**: Fetches instructions from instruction memory
2. **Instruction Decode (ID)**: Decodes instructions and reads register values
3. **Execute (EX)**: Performs arithmetic and logical operations
4. **Memory (ME)**: Handles memory read/write operations
5. **Write Back (WB)**: Writes results back to register file

### Test Programs

1. **I0 - Leaf Function**: Implements `f = (a+b) - (c+d)`
2. **I1 - Factorial**: Recursive factorial implementation
3. **I2 - Custom Function**: Placeholder for custom implementation
4. **I3 - Bubble Sort**: Sorting algorithm implementation

## Getting Started

### Prerequisites

- Verilog simulator (ModelSim, VCS, or similar)
- Python 3.x (for test pattern generation)
- RISC-V assembler (optional, for assembly development)

### Running the Simulation

1. **Generate Test Patterns**:
   ```bash
   cd 03_Python
   python I0_leaf_gen.py    # Generate leaf function test
   python I1_fact_gen.py    # Generate factorial test
   python I2_hw1_gen.py     # Generate custom function test
   python I3_sort_gen.py    # Generate sorting test
   ```

2. **Run Simulation**:
   ```bash
   cd 01_RTL
   # Using ModelSim (example)
   vsim -c -do "run -all" -do "quit" Final_tb
   
   # Or using VCS (example)
   vcs -sverilog -debug_all CHIP.v tb.v memory.v
   ./simv
   ```

3. **Test Different Instructions**:
   ```bash
   # Test leaf function
   vlog +define+I0 tb.v
   
   # Test factorial
   vlog +define+I1 tb.v
   
   # Test sorting
   vlog +define+I3 tb.v
   ```

### Simulation Results

The testbench will:
- Load the specified test pattern
- Execute the assembly program
- Compare results with golden reference
- Display pass/fail status with execution cycle count

## Implementation Details

### Register File
- 32 registers (x0-x31)
- x0 is hardwired to zero
- x2 (sp) initialized to stack pointer
- x3 (gp) initialized to global pointer

### Memory Layout
- **Instruction Memory**: 0x00010000 - 0x0001FFFF
- **Data Memory**: 0x00020000 - 0x0002FFFF
- **Stack Memory**: 0xBFFFFFF0 - 0xBFFFFFFF

### Pipeline Registers
- IF/ID: Instruction register
- ID/EX: Decoded instruction, register values, control signals
- EX/ME: ALU result, memory control signals
- ME/WB: Memory data, write-back control signals

## Development Status

### Completed
- ✅ Basic processor architecture
- ✅ Register file implementation
- ✅ Pipeline structure
- ✅ Testbench framework
- ✅ Leaf function test (I0)
- ✅ Factorial test (I1)
- ✅ Sorting test (I3)

### In Progress
- 🔄 ALU implementation
- 🔄 Complete instruction set support
- 🔄 Pipeline hazard handling

### TODO
- ⏳ Custom function implementation (I2)
- ⏳ Cache implementation (bonus)
- ⏳ Performance optimization
- ⏳ Additional test cases

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new functionality
5. Submit a pull request

## License

This project is part of a computer architecture course. Please refer to the license file for details.

## Acknowledgments

- RISC-V Foundation for the instruction set architecture
- Course instructors and teaching assistants
- Open source Verilog community

## Contact

For questions or issues, please open an issue in the GitHub repository.

---

**Note**: This is an educational project implementing a simplified RISC-V processor. It is not intended for production use.
