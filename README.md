# 16-bit Processor in Verilog

A 16-bit processor built from the gate level up in Verilog: ALU, 16-bit register file, program counter, instruction memory, FSM control unit, and a tri-state-buffered datapath, with testbenches at both module and system level.

The ALU takes a 3-bit opcode over seven operations — add, subtract, divide, multiply, AND, OR, XOR — with the eighth encoding left open, and reports carry-out, zero and overflow. Subtraction reuses the adder on a negated operand rather than carrying a second unit. The datapath moves values over a shared tri-state bus, so the control unit's job is largely deciding which single driver is enabled in each cycle; the control FSM is one-hot encoded, trading flip-flops for simpler next-state logic and no decoder on the critical path.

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

## Limitations

- Simulated only. This has been verified in Icarus Verilog and never synthesised to an FPGA, so it has no timing closure, no area figure and no maximum clock frequency behind it.
- Single-cycle-per-stage FSM control. No pipelining, no hazard handling, no interrupts.
- Multiply and divide are written as behavioural operators. A synthesis tool would infer something large for them; they are not the iterative implementations a real design would use.
- Instruction memory is a fixed initialised array. There is no loader and no assembler.

## Context

Digital Logic final project (ELEC2602, University of Sydney, 2024).
