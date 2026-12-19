# Digital Binary Subtraction Unit

## 1. Project Overview
The **Digital Binary Subtraction Unit** is a digital logic project designed to demonstrate binary subtraction using FPGA-based programmable logic.

The project file supplied is a ForgeFPGA (`.ffpga`) design created with Renesas Go Configure Software Hub.

## 2. Objective
The objective is to understand and implement binary subtraction using digital logic, and to observe the resulting difference and borrow outputs for different input combinations.

## 3. Inputs and Outputs

The uploaded project contains the following named I/O signals:

| Signal | Direction | Description |
|---|---|---|
| `a_btn` | Input | Operand A |
| `bin_btn` | Input | Borrow-in input |
| `bout` | Output | Borrow-out signal |
| `bout_oe` | Output control | Borrow-out output enable |
| `diff` | Output | Difference signal |
| `diff_oe` | Output control | Difference output enable |

**Important:** The project file also contains an input named `b_btn` in its internal I/O records. Confirm the final pin assignment and intended operand width in the ForgeFPGA I/O Planner before hardware testing.

## 4. Theory
For a full subtractor, three binary inputs are used:

- A: minuend bit
- B: subtrahend bit
- Bin: borrow-in from the previous stage

The outputs are:

- Difference (D)
- Borrow-out (Bout)

The Boolean expressions for a full subtractor are:

**Difference:**

`D = A XOR B XOR Bin`

**Borrow-out:**

`Bout = (NOT A AND B) OR (NOT (A XOR B) AND Bin)`

These equations describe the full-subtractor operation. They are included as the theoretical reference for the project.

## 5. Truth Table

| A | B | Bin | Difference | Bout |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 1 |
| 0 | 1 | 0 | 1 | 1 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 0 |
| 1 | 1 | 0 | 0 | 0 |
| 1 | 1 | 1 | 1 | 1 |

## 6. Working Principle
The subtractor subtracts B and the incoming borrow Bin from A.

The Difference output represents the result bit. The Borrow-out output indicates whether the current bit position needs to borrow from the next higher bit position.

For multi-bit subtraction, the borrow-out of one stage is connected to the borrow-in of the next stage. This is called borrow propagation.

## 7. FPGA Design Information
The supplied file identifies the target device as **ForgeFPGA (FFPGA)**.

The project records include:
- FPGA I/O signal names and I/O assignments.
- A logic design containing input, NOT-gate, NAND-gate, and output macrocells.
- A 50 MHz PLL output configuration.

The visible macrocell and wiring records are only a partial logic network. The uploaded file does not, by itself, establish that the complete full-subtractor circuit is implemented or that all truth-table cases have been verified. Inspect and complete the design in Go Configure Software Hub before treating it as a working full subtractor.

## 8. Hardware Testing
1. Open the `.ffpga` project in Renesas Go Configure Software Hub.
2. Check the input and output assignments in the I/O Planner.
3. Complete or verify the full-subtractor logic.
4. Connect the FPGA board and required input/output hardware according to the board documentation.
5. Apply all eight input combinations from the truth table.
6. Observe and record the Difference and Borrow-out outputs.
7. Compare the observed outputs with the truth table.

## 9. Applications
- Learning digital arithmetic circuits.
- Understanding full-subtractor logic.
- Studying borrow propagation in multi-bit subtraction.
- Practising FPGA-based digital system design.

## 10. Conclusion
A binary subtraction unit demonstrates how digital logic performs arithmetic operations. By using the full-subtractor truth table and Boolean expressions, the Difference and Borrow-out outputs can be checked for every input combination. FPGA implementation provides a practical way to test and understand the circuit.

---
**Project file:** `Digital_Binary_Subtraction_Unit.ffpga`  
**Design environment:** Renesas Go Configure Software Hub  
**Target:** ForgeFPGA
