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

The main ALU module selects the required operation based on
the 3-bit select input.
