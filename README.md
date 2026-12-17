# 8-bit ALU Design using Verilog HDL

A modular 8-bit Arithmetic Logic Unit (ALU) designed using Verilog HDL, supporting eight arithmetic and logical operations with exhaustive testbench-based verification.

## Overview

An Arithmetic Logic Unit (ALU) is a fundamental component of digital systems that performs arithmetic and logical operations.

This project implements an 8-bit ALU with a 3-bit operation selector and a 9-bit output.

## Features

- 8-bit input operands (A and B).
- 3-bit operation selection.
- Eight arithmetic and logical operations.
- Modular design using separate adder and subtractor modules.
- Automated exhaustive verification.
- 9-bit output supporting carry and borrow information.

## Supported Operations

| Opcode | Operation   | Description              |
| ------ | ----------- | ------------------------ |
| 000    | AND         | Bitwise AND              |
| 001    | OR          | Bitwise OR               |
| 010    | XOR         | Bitwise XOR              |
| 011    | NOT         | Bitwise complement of A  |
| 100    | Left Shift  | Shift A left by one bit  |
| 101    | Right Shift | Shift A right by one bit |
| 110    | Addition    | A + B                    |
| 111    | Subtraction | A - B                    |

## Architecture



The design consists of three Verilog modules:

- `alu`: Main module responsible for operation selection.
- `fulladder`: Performs 8-bit addition.
- `fullsub`: Performs 8-bit subtraction.

For detailed architecture information, refer to [Architecture Documentation](docs/architecture.md).

## Verification

The design was verified using an automated testbench covering all possible input combinations for all eight operations.

| Parameter        |           Result |
| ---------------- | ---------------: |
| Simulator        |   Icarus Verilog |
| Total test cases |          524,288 |
| Passed           |          524,288 |
| Failed           |                0 |
| Result           | ALL TESTS PASSED |

### Simulation Evidence



## Tools Used

- Verilog HDL
- Icarus Verilog
- EDA Playground
- EPWave
- Git and GitHub

## Repository Structure

```text
8-bit-ALU-Verilog/
├── docs/
│   ├── architecture.md
│   └── alu_architecture.png
├── rtl/
│   └── alu.v
├── simulation/
│   ├── simulation_results.txt
│   └── alu_test_report.png
├── testbench/
│   └── alu_auto_tb.v
├── .gitignore
├── LICENSE
└── README.md
```

**Basil Ahamed**

Electronics and Communication Engineering Undergraduate

