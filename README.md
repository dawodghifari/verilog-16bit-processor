# 16-bit Processor in Verilog

A simple 16-bit processor designed and implemented from the ground up in Verilog: ALU, 16-bit register file, program counter, instruction memory, FSM-based control unit, and tri-state-buffered datapath — with testbenches at module and system level.

## Architecture

- `processor/ALU_v2.v` — arithmetic/logic unit
- `processor/register16.v` — 16-bit registers
- `processor/program_counter.v`, `instruction_memory.v` — instruction fetch
- `processor/control_unit.v`, `state_reg.v`, `next_state.v`, `output_state.v` — FSM control (one-hot encoded, `oneHot.v`)
- `processor/datapath.v` — datapath wiring with `tristate_buff.v` bus control
- `processor/processor_v2.v` — top-level integration
- `*_tb.v` — testbenches (run with Icarus Verilog: `iverilog -o sim file_tb.v && vvp sim`)

## Bonus: Sequence Detector

`sequence-detector/` — FSM-based serial bit-sequence detector with Moore-style state registers and testbench. A compact digital-design exercise.

## Context

Digital Logic final project (ELEC2602, University of Sydney, 2024).
