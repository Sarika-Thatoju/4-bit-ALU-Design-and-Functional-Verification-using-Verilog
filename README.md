# 4-bit-ALU-Design-and-Functional-Verification-using-Verilog

## Project Overview
This project focuses on designing and verifying a 4-bit Arithmetic Logic Unit (ALU) using Verilog HDL. The ALU performs arithmetic and logical operations based on select signals. A self-checking testbench is developed to validate the functionality and accuracy of the design through simulation.

## Objectives
- Designinig a 4-bit ALU using Verilog HDL.
- Implementing arithmetic and logical operations.
- Developing a testbench to verify ALU functionality.
- Test different input combinations and boundary conditions.
- Analyzing simulation results and waveforms.

## Features
The ALU supports eight operations:

| Select Signal | Operation |
|---|---|
| 000 | Addition |
| 001 | Subtraction |
| 010 | Bitwise AND |
| 011 | Bitwise OR |
| 100 | Bitwise XOR |
| 101 | Bitwise NOT |
| 110 | Increment |
| 111 | Decrement |

## Tools and Technologies
- **HDL:** Verilog
- **Simulation:** Icarus Verilog
- **Waveform Viewer:** GTKWave
- **Version Control:** Git and GitHub


## Simulation Output

PASS: ADD

PASS: ADD boundary

PASS: SUB borrow indication

PASS: AND

PASS: OR

PASS: XOR

PASS: NOT A

PASS: INCREMENT overflow

PASS: DECREMENT underflow

ALL ALU TESTS PASSED

## Verification
The testbench checks all eight ALU operations using different input combinations, including boundary conditions such as arithmetic overflow and underflow.

## Conclusion
This project demonstrates the design and functional verification of a basic 4-bit ALU using Verilog HDL. It provides practical exposure to RTL design, digital logic implementation, testbench development, and simulation-based verification.
