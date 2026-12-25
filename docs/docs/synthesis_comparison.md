docs/synthesis_comparison.md

# Synthesis Comparison: Combinational vs Registered MAC

## 1. Objective

To compare the synthesis results of two Multiply-Accumulate (MAC)
architectures:

- Combinational MAC
- Registered MAC

Both designs implement the operation:

Y = (A * B) + C

## 2. Synthesis Environment

- Synthesis Tool: Yosys
- Version: 0.33
- Technology mapping: Generic logic-cell mapping using ABC
- Flow: synth followed by stat
- Verification: Yosys CHECK pass

## 3. Synthesis Results

| Parameter | Combinational MAC | Registered MAC |
|---|---:|---:|
| Total cells | 457 | 474 |
| Combinational cells | 457 | 457 |
| Sequential cells | 0 | 17 |
| Number of wires | 444 | 447 |
| Wire bits | 489 | 508 |
| Reported design problems | 0 | 0 |

## 4. Analysis

The combinational MAC architecture contains 457 generic
combinational logic cells and no sequential cells.

The registered MAC architecture contains the same 457
combinational cells and an additional 17 sequential cells.

These sequential cells implement the 17-bit registered output
with synchronous reset.

The total cell count increases from 457 to 474.

Percentage increase in generic cell count:

(17 / 457) * 100 = 3.72%

The registered architecture introduces clocked output storage
and one-cycle output latency relative to the combinational
implementation.

## 5. Key Observations

1. Both architectures passed the Yosys synthesis flow.
2. Both designs reported zero problems during the CHECK pass.
3. The combinational logic cell count remained unchanged.
4. The registered architecture introduced 17 sequential cells.
5. The registered implementation has a higher generic cell count.

## 6. Limitations

These results represent generic synthesized logic-cell statistics.

They do not represent FPGA-specific LUT, DSP, flip-flop,
timing, power, or resource utilization measurements.

No physical FPGA implementation or board-level performance
measurement has been conducted.

A target-specific FPGA synthesis and implementation flow
would be required for those measurements.

## 7. Conclusion

The synthesis comparison demonstrates the structural difference
between combinational and registered MAC implementations.

The registered architecture adds output storage while retaining
the same synthesized combinational logic count.

This experiment provides a foundation for further investigation
of hardware architecture choices in FPGA-oriented
hardware/software co-design.
