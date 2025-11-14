# 64-bit-ALU-Design
A 64-bit ALU that is created from basic gates, muxes and decoders. 

This project implements a **64-bit Arithmetic Logic Unit (ALU)** for ARM processors using **SystemVerilog**, built entirely from **multiplexers, decoders, and basic logic gates** (AND, OR, XOR, NOT). The ALU performs arithmetic, logical, shift, and comparison operations, and is designed to be integrated into larger CPU projects or FPGA-based digital systems.

The design follows a structural, hierarchical approach, creating a transparent hardware implementation without relying on built-in arithmetic operators.

---

## Features

- Fully **64-bit ALU** built from basic gates and multiplexers  
- Supports arithmetic operations: **Addition** and **Subtraction**  
- Supports logical operations: **AND, OR, XOR, NOT**  
- Supports **Shift operations**  
- Supports **comparison operations** (e.g., zero, negative, overflow detection)  
- Modular hierarchical design using **1-bit ALU slices**, **ripple-carry adders**, and multiplexers  
- ALU outputs include standard ARM flags for CPU integration  

---

## ALU Ports

The ALU has **8 ports**:

- **A**: First 64-bit input  
- **B**: Second 64-bit input  
- **Output**: 64-bit result of the ALU operation  
- **ALU Control**: Determines the operation performed by the ALU  
- **Zero Detect**: High when the ALU output is zero  
- **Overflow Detect**: High when signed overflow occurs  
- **Negative Detect**: High when the ALU output is negative  
- **Carry Out**: High when there is a carry out from addition or subtraction  

---

## How It Works

1. **Operation Selection**:  
   The ALU Control input selects the operation (ADD, SUB, AND, OR, XOR, NOT, shift, compare) performed by the ALU.

2. **Arithmetic and Logical Computation**:  
   Arithmetic operations are implemented using a **ripple-carry adder** composed of 1-bit slices. Logical and shift operations use multiplexers and basic gates.

3. **Flag Generation**:  
   - **Zero**: Asserted if the output is 0  
   - **Negative**: Asserted if the output’s most significant bit is 1  
   - **Overflow**: Asserted for signed arithmetic overflow  
   - **Carry Out**: Asserted when an arithmetic operation generates a carry  

4. **Stimulus Testing**:  
   A stimulus file is provided for testing all operations. The file includes comments describing the expected ALU outputs and flag behavior for each ALU control input.

---

## Skills Demonstrated

- RTL design with **SystemVerilog**  
- Structural, gate-level digital logic design  
- ALU construction using **1-bit slices, multiplexers, and decoders**  
- Flag generation for ARM CPU integration (Zero, Negative, Overflow, Carry)  
- Testbench creation and simulation for verification  

---

## Files Included

- `alu_64bit.sv` — Top-level 64-bit ALU module  
- `alu_1bit.sv` — 1-bit ALU slice  
- `ripple_adder_64.sv` — 64-bit ripple-carry adder  
- `mux.sv` — Multiplexer modules  
- `decoder.sv` — Decoder modules  
- `alu_tb.sv` — Testbench with stimulus file  
- `alu_stimulus.mem` — Predefined stimulus patterns  

---
