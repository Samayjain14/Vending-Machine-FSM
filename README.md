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

## How to Run (ModelSim)

### Using the automated script:
Open ModelSim Transcript and enter:

```tcl
quit -sim
cd "D:/Verilog excercises/Vending Machine"
do "sim/run.do"

