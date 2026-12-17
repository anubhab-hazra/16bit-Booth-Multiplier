# 32-Bit Booth Multiplier using Verilog HDL

## Overview

This project implements a **32-bit Signed Booth Multiplier** using Verilog HDL. Booth's multiplication algorithm is used to perform signed binary multiplication using 2's complement representation.

The design follows an iterative RTL architecture consisting of registers, an Arithmetic Logic Unit (ALU), a counter, and a Finite State Machine (FSM) controller.

The multiplier performs 32 iterations using repeated addition, subtraction, and arithmetic right shifting to generate a 64-bit signed product.

## Key Features

- 32-bit signed Booth multiplication.
- Supports positive and negative operands using 2's complement representation.
- Generates a 64-bit multiplication result.
- Iterative addition and subtraction using a shared ALU.
- Arithmetic right shifting of the combined register.
- FSM-based control architecture.
- Modular RTL design using Verilog HDL.
- Functional verification using a Verilog testbench.

## Architecture

The design consists of four major components:

### 1. Datapath

The datapath contains the following registers and computational units:

| Component | Description | Width |
|---|---|---|
| M | Multiplicand | 32-bit |
| Q | Multiplier | 32-bit |
| A | Temporary / Accumulator Register | 32-bit |
| Q-1 | Additional Flip-Flop | 1-bit |
| ALU | Performs addition and subtraction | 32-bit |
| Counter | Tracks multiplication iterations | 6-bit |

The final 64-bit product is obtained by concatenating the accumulator and multiplier registers.

### 2. Booth Algorithm

The algorithm examines the pair of bits `{Q[0], Q-1}` to determine the required arithmetic operation.

| Q[0] | Q-1 | Operation |
|:---:|:---:|---|
| 0 | 0 | No operation |
| 0 | 1 | A = A + M |
| 1 | 0 | A = A - M |
| 1 | 1 | No operation |

After the required arithmetic operation, the combined register `{A, Q, Q-1}` undergoes an arithmetic right shift.

This process repeats for 32 iterations to generate the final 64-bit product.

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

A 6-bit counter is initialized to 32 and decremented after every iteration.

When the counter reaches zero, the FSM transitions to the completion state, indicating that multiplication is complete.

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

## Simulation and Verification

The design is verified using a Verilog testbench with different signed input combinations.

### Test Case

The following test case checks the multiplication of the most negative 32-bit signed number with a positive 32-bit number.

| Parameter | Value |
|---|---:|
| Multiplicand (M) | -2147483648 |
| Multiplier (Q) | 641287969 |
| Expected Product | -1377155427086630912 |

**Testbench Inputs:**

```verilog
initial begin
    #17 data_in = -32'd2147483648;
    #10 data_in = 32'd641287969;
end
```

**Expected Result:**

```text
-2147483648 × 641287969
= -1377155427086630912
```

The final 64-bit product is obtained by concatenating the accumulator and multiplier registers:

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
- Designing 32-bit iterative arithmetic datapaths.
- Implementing addition and subtraction using a shared ALU.
- Understanding arithmetic right shifting.
- Designing FSM-based control units.
- Handling signed arithmetic using 2's complement representation.
- Integrating multiple RTL submodules into a complete digital system.

## Author

**Anubhab Hazra**

M.Tech – VLSI & Embedded Systems  
Indian Institute of Technology Patna
