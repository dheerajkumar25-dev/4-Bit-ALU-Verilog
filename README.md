# 4-Bit ALU Design using Verilog HDL

\<p align="center">   \<b>A Digital Design Project using Verilog HDL and AMD Vivado\</b> \</p>

## Overview

This project presents the design and functional verification of a **4-bit Arithmetic Logic Unit (ALU)** using Verilog Hardware Description Language (HDL).

An ALU is a fundamental building block of a digital processor responsible for performing arithmetic and logical operations. The designed ALU accepts two 4-bit binary inputs (A and B) and a 3-bit opcode to select the required operation.

The design supports six arithmetic and logical operations and is verified through a Verilog testbench using AMD Vivado 2026.1.

## Key Features

- 4-bit input operands (A and B).
- 3-bit opcode-based operation selection.
- Six arithmetic and logical operations.
- 4-bit output result.
- Combinational logic implementation.
- Functional verification using a Verilog testbench.
- Simulation waveform analysis using Vivado Simulator.

## Supported Operations

The ALU performs the following operations based on the 3-bit opcode:

| Opcode | Operation   | Boolean / Arithmetic Expression |
| :----: | ----------- | ------------------------------- |
|   000  | Addition    | A + B                           |
|   001  | Subtraction | A - B                           |
|   010  | Bitwise AND | A & B                           |
|   011  | Bitwise OR  | A \| B                          |
|   100  | Bitwise XOR | A ^ B                           |
|   101  | Bitwise NOT | \~A                             |

## Architecture

The ALU consists of three main components:

1. **Input Section:** Accepts two 4-bit operands, A and B.
2. **Control Section:** Uses a 3-bit opcode to select the desired operation.
3. **Output Section:** Produces the 4-bit result based on the selected operation.

### Block Diagram

```text
       A[3:0]          B[3:0]
          |                |
          v                v
      +-----------------------+
      |                       |
      |     4-Bit ALU         | <---- opcode[2:0]
      |                       |
      +-----------------------+
                 |
                 v
             Result[3:0]
```

## Repository Structure

```text
4-Bit-ALU-Verilog/
│
├── RTL/
│   └── ALU.v
│
├── Testbench/
│   └── ALU_tb.v
│
├── Simulation/
│   └── ALU_Waveform.png
│
└── README.md
```

## Simulation and Verification

The design was functionally simulated using **AMD Vivado 2026.1**.

The following input combination was used to verify the six supported operations:

**Input Values:**

- A = 0101 (Decimal 5)
- B = 0011 (Decimal 3)

### Expected Simulation Results

| Operation   | Opcode | Expected Result (Binary) | Decimal |
| ----------- | :----: | :----------------------: | ------: |
| Addition    |   000  |           1000           |       8 |
| Subtraction |   001  |           0010           |       2 |
| AND         |   010  |           0001           |       1 |
| OR          |   011  |           0111           |       7 |
| XOR         |   100  |           0110           |       6 |
| NOT A       |   101  |           1010           |      10 |

All six operations were checked against their expected results in the behavioral simulation.

### Simulation Waveform

The following waveform illustrates the changes in opcode and corresponding ALU output during simulation.



## Technologies and Tools

- **Hardware Description Language:** Verilog HDL
- **Design Tool:** AMD Vivado 2026.1
- **Simulation Tool:** Vivado Simulator
- **Design Concepts:** Combinational Logic, Arithmetic Circuits, Boolean Algebra, Opcode-Based Selection

## Concepts Demonstrated

Through this project, the following digital design concepts were implemented and explored:

- Combinational circuit design.
- Arithmetic and logical operations.
- Verilog `case` statements.
- Bitwise operators.
- Opcode-based control selection.
- Testbench development and functional simulation.
- Waveform analysis and output verification.

## Learning Outcomes

- Understanding the internal working of an Arithmetic Logic Unit.
- Implementing digital hardware functionality using Verilog HDL.
- Understanding how control signals select different operations.
- Writing testbenches to verify RTL designs.
- Analyzing simulation waveforms to validate circuit behavior.

## Author

**Dheeraj Kumar**

B.Tech – Electronics and Communication Engineering
Indian Institute of Information Technology (IIIT), Bhagalpur

---

*Developed as a digital design project to explore RTL design and functional verification using Verilog HDL.*
