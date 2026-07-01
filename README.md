# 16-bit Booth Multiplier in Verilog

A hardware implementation of the **16-bit Booth Multiplication Algorithm** using **Verilog HDL**. The design is based on a modular datapath and finite state machine (FSM) controller architecture, making it suitable for learning computer architecture and digital system design.

## Features

- 16-bit signed Booth multiplication
- FSM-based controller
- Modular datapath implementation
- Separate Arithmetic Logic Unit (ALU)
- Parallel-In Parallel-Out (PIPO) register
- Shift registers for accumulator and multiplier
- Counter for iteration control
- D Flip-Flop for Booth bit (Q-1)
- Testbench for functional verification
- Compatible with Icarus Verilog and GTKWave

---

## Project Structure

```
Booth-Multiplier/
│
├── README.md
│
└── booth_multiplier/
    ├── BOOTH.v
    ├── controller.v
    ├── ALU.v
    ├── shiftreg.v
    ├── PIPO.v
    ├── dff.v
    ├── counter.v
    └── booth_tb.v
```

---

## Datapath

The Booth multiplier consists of the following modules:

- Accumulator Register (A)
- Multiplier Register (Q)
- Multiplicand Register (M)
- Arithmetic Logic Unit (ALU)
- D Flip-Flop (Q-1)
- Down Counter
- FSM Controller

The controller coordinates loading, addition/subtraction, arithmetic shifting, and iteration counting according to Booth's multiplication algorithm.

---

## Simulation

### Compile

```bash
iverilog -o booth.vvp BOOTH.v controller.v shiftreg.v PIPO.v dff.v ALU.v counter.v booth_tb.v
```

### Run

```bash
vvp booth.vvp
```

### View Waveforms

```bash
gtkwave booth.vcd
```

---

## Sample Output

```
Multiplicand = 13
Multiplier   = 7
Product      = 91
```

---

## Booth Algorithm

For every bit pair `(Q0, Q-1)`:

| Q0 Q-1 | Operation |
|---------|-----------|
| 00 | Arithmetic Shift |
| 01 | A = A + M |
| 10 | A = A - M |
| 11 | Arithmetic Shift |

Repeat the process for all bits of the multiplier.

---

## Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- Visual Studio Code

---

## Learning Outcomes

This project demonstrates:

- Finite State Machine (FSM) Design
- RTL Design using Verilog
- Modular Hardware Design
- Signed Binary Multiplication
- Sequential Circuit Design
- Digital System Simulation and Verification

---
