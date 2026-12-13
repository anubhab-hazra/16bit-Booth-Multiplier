# 16-Bit Booth Multiplier using Verilog HDL

## Overview

This project implements a **16-bit Booth Multiplier** using Verilog HDL. Booth's multiplication algorithm is used to perform signed binary multiplication using an iterative approach involving addition, subtraction, and arithmetic right shifting.

The design uses a modular RTL architecture consisting of registers, an ALU, a counter, and a Finite State Machine (FSM) controller.

The multiplier performs 16 iterations to generate a 32-bit product.

## Key Features

- 16-bit Booth multiplication architecture.
- Supports signed binary multiplication using 2's complement representation.
- Iterative addition and subtraction using a shared ALU.
- Arithmetic right shifting of the combined register.
- FSM-based control architecture.
- Modular RTL design using Verilog HDL.
- Simulation and functional verification using a Verilog testbench.

## Architecture

The design consists of four major components:

### 1. Datapath

The datapath contains the following registers and computational units:

| Component | Description | Width |
|---|---|---|
| M | Multiplicand | 16-bit |
| Q | Multiplier | 16-bit |
| A | Temporary / Accumulator Register | 16-bit |
| Q-1 | Additional Flip-Flop | 1-bit |
| ALU | Performs addition and subtraction | 16-bit |
| Counter | Tracks multiplication iterations | 5-bit |

### 2. Booth Algorithm

The algorithm examines the pair of bits `{Q[0], Q-1}` to determine the required operation.

| Q[0] | Q-1 | Operation |
|:---:|:---:|---|
| 0 | 0 | No operation |
| 0 | 1 | A = A + M |
| 1 | 0 | A = A - M |
| 1 | 1 | No operation |

After the required arithmetic operation, the combined register `{A, Q, Q-1}` undergoes an arithmetic right shift.

This process repeats for 16 iterations.

### 3. FSM Controller

A Finite State Machine controls the datapath operations through seven states.

| State | Function |
|---|---|
| S0 | Idle state; waits for start signal |
| S1 | Initializes registers and loads the counter |
| S2 | Loads multiplier and checks Booth decision bits |
| S3 | Performs addition (A = A + M) |
| S4 | Performs subtraction (A = A - M) |
| S5 | Performs arithmetic right shift and decrements counter |
| S6 | Indicates completion using the done signal |

### 4. Counter

A 5-bit counter is initialized to 16 and decremented after every iteration.

When the counter reaches zero, the FSM transitions to the completion state.

## RTL Modules

The implementation is divided into the following Verilog modules:

| Module | Function |
|---|---|
| `shiftreg` | Register loading, clearing, and shifting |
| `PIPO` | Parallel-In Parallel-Out register |
| `dff` | Stores the Q-1 bit |
| `ALU` | Performs addition and subtraction |
| `counter` | Tracks the number of iterations |
| `Booth` | Top-level datapath module |
| `controller` | FSM-based control unit |
| `Booth_tb` | Testbench for simulation |

## Simulation

The design is simulated using a Verilog testbench.

### Example Test Case

| Parameter | Value |
|---|---:|
| Multiplicand (M) | -123 |
| Multiplier (Q) | 456 |
| Expected Product | -56088 |

**Expected Result:**

```text
-123 × 456 = -56088
```

The final 32-bit product is obtained by concatenating the accumulator and multiplier registers:

```verilog
{A, Q}
```

## Tools & Technologies

- **HDL:** Verilog
- **Design Approach:** RTL Design
- **Architecture:** Booth Multiplication Algorithm
- **Control Unit:** Finite State Machine (FSM)
- **Verification:** Verilog Testbench
- **Simulation:** ModelSim / QuestaSim

## Learning Outcomes

- Understanding Booth's signed multiplication algorithm.
- Designing iterative arithmetic datapaths.
- Implementing addition and subtraction using a shared ALU.
- Understanding arithmetic right shifting.
- Designing FSM-based control units.
- Integrating multiple RTL submodules into a complete digital system.

## Author

**Anubhab Hazra**

M.Tech – VLSI & Embedded Systems  
Indian Institute of Technology Patna
