# Vending Machine Controller (Moore FSM) – Verilog

This project implements a Vending Machine Finite State Machine (FSM) in Verilog.  
The machine accepts ₹1 and ₹2 coins and automatically dispenses a product when  
the total inserted amount reaches ₹5.

---

## Key Features
- Moore FSM-based design (stable outputs)
- Supports ₹1 (01) and ₹2 (10) coin inputs
- Tracks cumulative value internally (S0–S5 states)
- Dispense pulse when total ≥ ₹5
- Automatic reset after dispensing
- Fully tested using ModelSim 20.1 with waveform verification

---

## I/O Description

| Signal     | Dir | Width | Description |
|------------|-----|-------|-------------|
| clk        | In  | 1     | System clock |
| rst        | In  | 1     | Reset (active high) |
| coin       | In  | 2     | `01` = ₹1, `10` = ₹2, else `00` |
| total      | Out | 3     | State-mirrored total amount |
| dispense   | Out | 1     | High for one cycle when vend occurs |

---

## FSM State Diagram
```mermaid
stateDiagram-v2
  [*] --> S0
  S0 --> S1: coin=1
  S0 --> S2: coin=2
  S1 --> S2: coin=1
  S1 --> S3: coin=2
  S2 --> S3: coin=1
  S2 --> S4: coin=2
  S3 --> S4: coin=1
  S3 --> S5: coin=2 (Dispense)
  S4 --> S5: coin=1 or 2 (Dispense)
  S5 --> S0: reset

## Simulation Instructions
quit -sim
cd "D:/Verilog excercises/Vending Machine"
do "sim/run.do"

