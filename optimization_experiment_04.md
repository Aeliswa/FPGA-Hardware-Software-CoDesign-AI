# Optimization Experiment 04: Explicit Write-Enable Decoding

## 1. Objective

Investigate whether replacing the write-address case statement
with explicit register write-enable signals can reduce synthesized
hardware resources.

## 2. RTL Modification

Four explicit write-enable signals were introduced:

- write_input_a
- write_input_b
- write_input_c
- write_control

These signals combine the write transaction availability condition
with the corresponding register-address comparison.

The original case statement was replaced with conditional register
updates using these signals.

The AXI-Lite interface, register map, byte-strobe behaviour and
MAC computation were preserved.

## 3. Functional Verification

Experiment 04 was simulated using Icarus Verilog and the
Experiment 03 testbench.

Results:

- AXI-Lite read/write operations: PASS
- MAC result verification: PASS
- Upper strobe bits ignored correctly: PASS
- BVALID backpressure: PASS
- RVALID and RDATA backpressure: PASS

Expected MAC result:

10 x 6 + 4 = 64

## 4. Synthesis Results

Tool: Yosys 0.33

| Metric | Original RTL | Experiment 04 |
|---|---:|---:|
| Generic cells | 738 | 747 |
| Sequential cells | 95 | 95 |
| Combinational cells | 643 | 652 |
| Wire bits | 919 | 928 |
| Public wire bits | 212 | 213 |

## 5. Analysis

The explicit write-enable implementation increased the generic
cell count from 738 to 747.

Sequential cell count remained unchanged at 95, while
combinational cell count increased by 9.

Therefore, this coding-style change did not improve the
synthesized hardware resource count.

The result demonstrates that explicit RTL decoding does not
necessarily produce more efficient hardware. Synthesis tools
may optimize the original case-based implementation more
effectively.

## 6. Conclusion

Experiment 04 successfully preserved the original functional
behaviour but did not achieve a hardware area reduction.

The original RTL remains more resource-efficient according
to the measured Yosys generic cell count.

This experiment is retained as a documented negative
optimization result.
