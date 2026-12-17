# 8-bit ALU Architecture

## 1. Overview

The ALU consists of three Verilog modules:

- alu: Main module responsible for operation selection.
- fulladder: Performs 8-bit addition.
- fullsub: Performs 8-bit subtraction.

## 2. Inputs and Outputs

| Signal | Width  | Description   ----|
|--------|--------|-------------------|
| A      | 8 bits | First operand     |
| B      | 8 bits | Second operand    |
| S      | 3 bits | Operation selector|
| Z      | 9 bits | ALU result        |

## 3. Architecture
![8-bit ALU Architecture](alu_architecture.png)
The main ALU module selects the required operation based on
the 3-bit select input.

## 4. Supported Operations

The ALU supports eight operations controlled by a 3-bit select signal.

| Select (S) | Operation | Description |
|---|---|---|
| 000 | AND | Bitwise AND of A and B |
| 001 | OR | Bitwise OR of A and B |
| 010 | XOR | Bitwise XOR of A and B |
| 011 | NOT | Bitwise complement of A |
| 100 | Left Shift | Shifts A left by one bit |
| 101 | Right Shift | Shifts A right by one bit |
| 110 | Addition | Adds A and B |
| 111 | Subtraction | Subtracts B from A |

## 5. Internal Module Description

### Full Adder
The fulladder module performs 8-bit binary addition using a bit-by-bit carry propagation approach. It produces a 9-bit result containing the sum and carry-out.

### Full Subtractor
The fullsub module performs 8-bit binary subtraction using a bit-by-bit borrow propagation approach. It produces a 9-bit result containing the difference and borrow-out.

### Main ALU
The alu module instantiates the fulladder and fullsub modules. It uses a case statement to select the appropriate operation based on the select signal.

## 6. Verification

The ALU was verified using an automated Verilog testbench.

- Simulator: Icarus Verilog
- Total test cases: 524,288
- Passed: 524,288
- Failed: 0

**Verification Result: All tests passed.**
