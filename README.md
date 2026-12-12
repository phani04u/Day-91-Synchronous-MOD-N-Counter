# DAY 91 – SYNCHRONOUS MOD-N COUNTER

## INTRODUCTION

A Synchronous MOD-N Counter is a sequential digital circuit that counts a specified number of states, from 0 to N-1, and then returns to 0. All Flip-Flops receive the same clock signal and update their outputs simultaneously on the active clock edge.

In this project, a parameterized Synchronous MOD-N Counter is designed using Verilog HDL. The counter uses Flip-Flops and terminal-count detection logic to restart the counting sequence when the count reaches N-1. The parameter N allows the counter to be configured for different modulo values.

## DESIGN

The counter is designed using Flip-Flops connected to a common clock signal. Terminal-count detection logic checks when the counter reaches N-1 and synchronously resets the output to 0 on the next active clock edge.

## COUNTING SEQUENCE

For a MOD-N Counter:

```text
0 → 1 → 2 → ... → N-1 → 0
```

## DESIGN:

## TESTBENCH:

## WAVEFORM:

## SCHEMATIC:

## OBSERVATION

The Synchronous MOD-N Counter counts from 0 to N-1 and returns to 0 when the terminal count is detected. All Flip-Flops update simultaneously on the active clock edge. The parameter N makes the design configurable for different modulo values.

## CONCLUSION

Successfully designed and simulated a parameterized Synchronous MOD-N Counter using Verilog HDL. Understood the working principle of synchronous counters, parameterized design, terminal-count detection, and synchronous reset logic.

## TOOLS USED

- Verilog HDL
- Xilinx Vivado
- Digital Electronics
- RTL Design
