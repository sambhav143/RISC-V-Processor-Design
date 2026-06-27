# 32-Bit Single-Cycle RISC-V Processor

A complete, from-scratch implementation of a 32-bit single-cycle RISC-V processor written in standard Verilog. The CPU features a custom-built datapath, a fully routed control unit, and a byte-addressable memory architecture. It was simulated, tested, and verified at the hardware level using Icarus Verilog and GTKWave.

## Architecture & Hardware Details

* **Datapath:** Single-cycle execution model.
* **Instruction Set Architecture (ISA):** 32-bit RISC-V Base Integer Instruction Set (RV32I).

## Supported Instructions

The control unit and ALU currently support the following core RISC-V instruction types:

### R-Type (Register-to-Register)
* `add` (Addition)
* `sub` (Subtraction)
* `and` (Logical AND)
* `or`  (Logical OR)

### I-Type
* `lw`   (Load Word - reads 32 bits from Data Memory to the Register File)

### S-Type (Store)
* `sw`   (Store Word - writes 32 bits from the Register File into Data Memory)

### B-Type (Branch)
* `beq`  (Branch if Equal)

## Module Breakdown

* `top.v`: The top-level wrapper wiring the CPU components together.
* `control.v`: The main control unit decoding the 7-bit opcode to drive the MUXes, ALU, and memory write-enables.
* `alu.v` / `alucontrol.v`: Executes arithmetic and logical operations based on control signals.
* `alumux.v`: A 2-to-1 multiplexer routing either `rs2` data or the sign-extended immediate value into the ALU.
* `immediate_gen.v`: Slices and sign-extends 12-bit immediate values from I, S, and B type instructions into 32-bit values.
* `datamem.v` & `instruction_mem.v`: The primary memory arrays.
* `program.txt`: The machine-code hex file loaded into instruction memory at runtime.

  <img width="1241" height="787" alt="image" src="https://github.com/user-attachments/assets/f2bc08b2-cea2-4f14-8e38-15863beb624d" />

