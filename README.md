# 16-bit Booth Multiplier | Verilog HDL

## Overview

This project implements a **16-bit sequential Booth Multiplier** using Verilog HDL. Booth's multiplication algorithm is used to perform signed binary multiplication efficiently using 2's complement representation.

The design follows a modular RTL architecture consisting of a datapath and an FSM-based controller. It performs multiplication through iterative addition, subtraction, and arithmetic right-shift operations.

## Key Features

- 16-bit signed multiplication architecture.
- Booth's Radix-2 multiplication algorithm.
- Support for positive and negative operands using 2's complement representation.
- Sequential multiplication using iterative operations.
- FSM-based control unit.
- Modular RTL design using Verilog HDL.
- Simulation and functional verification using a Verilog testbench.

## Architecture

The design is divided into two major blocks:

### 1. Datapath

The datapath performs the actual arithmetic and shifting operations.

It consists of:

| Module | Function |
|---|---|
| Shift Register (A) | Stores the accumulator and performs arithmetic right shifting. |
| Shift Register (Q) | Stores the multiplier and performs right shifting. |
| PIPO Register (M) | Stores the multiplicand. |
| D Flip-Flop (QM1) | Stores the previous least significant bit of the multiplier. |
| ALU | Performs addition and subtraction. |
| Counter | Tracks the number of multiplication iterations. |

### 2. Controller

An FSM-based controller generates the control signals required to coordinate the datapath operations.

The controller consists of seven states:

| State | Operation |
|---|---|
| S0 | Idle state; waits for the start signal. |
| S1 | Loads the multiplicand and initializes the accumulator and counter. |
| S2 | Loads the multiplier and examines the Booth decision bits. |
| S3 | Performs addition (A = A + M). |
| S4 | Performs subtraction (A = A - M). |
| S5 | Performs arithmetic right shifting and decrements the counter. |
| S6 | Indicates completion of multiplication. |

## Booth's Algorithm

The algorithm examines two bits: the current least significant bit of the multiplier (Q0) and the previous bit (QM1).

The following operations are performed:

| Q0 QM1 | Operation |
|---|---|
| 00 | No addition/subtraction |
| 01 | A = A + M |
| 10 | A = A - M |
| 11 | No addition/subtraction |

After the selected operation, the combined register containing A, Q and QM1 undergoes an arithmetic right shift.

This process repeats for 16 iterations.

## RTL Design Flow

The multiplication process follows these steps:

1. Assert the start signal.
2. Load the multiplicand into register M.
3. Initialize accumulator A to zero.
4. Load the multiplier into register Q.
5. Examine Q0 and QM1.
6. Perform addition, subtraction, or no arithmetic operation.
7. Perform an arithmetic right shift on the combined registers.
8. Decrement the iteration counter.
9. Repeat until all 16 iterations are completed.
10. Assert the done signal.

## Simulation

The design can be simulated using ModelSim, QuestaSim, or Icarus Verilog.

### Example Test Case

| Operand | Decimal Value |
|---|---:|
| Multiplicand (M) | -10 |
| Multiplier (Q) | 13 |
| Expected Product | -130 |

Expected result in 32-bit 2's complement representation:

```text
11111111111111111111111101111110
```

## Technologies Used

- **HDL:** Verilog
- **Design Approach:** Modular RTL Design
- **Multiplication Algorithm:** Booth's Radix-2 Algorithm
- **Simulation:** ModelSim / QuestaSim
- **Verification:** Verilog Testbench

## Learning Outcomes

- Understanding Booth's signed multiplication algorithm.
- Designing sequential arithmetic circuits using Verilog.
- Implementing FSM-based control architectures.
- Developing modular datapath and controller designs.
- Understanding arithmetic shifting and 2's complement operations.

## Author

**Anubhab Hazra**

M.Tech – VLSI & Embedded Systems | IIT Patna

B.Tech – Electronics and Communication Engineering | VIT Vellore

---

*This project was developed as part of RTL design and digital hardware design practice.*
