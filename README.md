## FPGA Arithmetic Logic Unit (ALU) — SystemVerilog

This project implements a simple Arithmetic Logic Unit (ALU) in SystemVerilog, designed using Vivado and targeted for FPGA implementation.

The design is based on a modular architecture that includes multiplexers, arithmetic operations, bit manipulation logic, and a ROM-based instruction control system.

## Architecture

The system is composed of the following modules:

- top.sv — Top-level module connecting all components
- mux2.sv — 2-input multiplexer (4-bit)
- mux4.sv — 4-input multiplexer (4-bit)
- sub.sv — Subtraction module
- shift_left.sv — Left shift module
- reverse.sv — Bit reversal module
- comp_gt.sv — Comparator with enable
- rom.sv — Instruction ROM
- tb_top.sv — Testbench for simulation
- constraints.xdc — FPGA pin constraints

## Tools Used

- SystemVerilog
- Vivado Design Suite
- FPGA development board
- Digital logic design principles
