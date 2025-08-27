# Elevator Controller FSM (Verilog)

## Overview
This project implements a **Finite State Machine (FSM)** based controller for a 4-floor elevator (F0–F3) using Verilog.  
The design follows standard digital design principles and simulates realistic elevator behavior with **door control, up/down motion, and request handling**.  
A self-checking testbench is included for verification.

## Features
- Handles requests from **4 floors (F0–F3)**.
- Moves **up** or **down** until the requested floor is reached.
- **Door opens** at the target floor for 2 clock cycles, then closes.
- Ignores duplicate/same-floor requests while the door is already open.
- **Resets to ground floor (F0)** on system reset.
- Travel between floors modeled with a **delay counter** (3 cycles/floor).
- **Self-checking Testbench** with assertions to validate safety conditions.

## FSM Design
### States
- `IDLE` → Waiting for a request  
- `MOVE_UP` → Elevator moving up  
- `MOVE_DOWN` → Elevator moving down  
- `DOOR_OPEN` → Door open (2 cycles)  
- `DOOR_CLOSE` → Door closing → back to IDLE
