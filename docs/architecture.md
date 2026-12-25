
# Hardware/Software Co-Design Architecture

## Project Overview

This project explores hardware/software partitioning for FPGA-oriented AI acceleration.

## Objective

To investigate how computational workloads can be divided between software execution and dedicated hardware implementations.

## Proposed Architecture

1. Python software reference model.
2. Verilog-based hardware accelerator.
3. Testbench-based functional verification.
4. Performance and hardware resource analysis.

## Initial Hardware Block

A Multiply-Accumulate (MAC) unit:

Y = (A × B) + C

## Verification Strategy

The Verilog implementation will be compared against the Python reference model to verify functional equivalence.

## Future Work

- Fixed-point arithmetic.
- Hardware/software partitioning analysis.
- FPGA resource estimation.
- AI accelerator exploration.
