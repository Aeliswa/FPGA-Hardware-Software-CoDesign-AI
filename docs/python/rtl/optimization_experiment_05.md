# Optimization Experiment 05: Constant AXI Response Signals

## 1. Objective

Investigate whether replacing registered AXI-Lite response-code
signals with constant zero-valued outputs reduces hardware resources.

## 2. RTL Modification

The following outputs were changed from registered outputs to
wire outputs:

- s_axi_bresp
- s_axi_rresp

Constant assignments were introduced:

- assign s_axi_bresp = 2'b00;
- assign s_axi_rresp = 2'b00;

The corresponding procedural assignments were removed.

The response-valid signals (s_axi_bvalid and s_axi_rvalid)
remain registered.

## 3. Functional Verification

Tool: Icarus Verilog

The Experiment 03 testbench was used to verify Experiment 05.

Results:

- AXI-Lite read/write operations: PASS
- MAC result verification: PASS
- Upper strobe handling: PASS
- BVALID backpressure: PASS
- RVALID and RDATA backpressure: PASS

Expected MAC result: 64

## 4. Synthesis Results

Tool: Yosys 0.33

| Metric | Original RTL | Experiment 05 |
|---|---:|---:|
| Generic cells | 738 | 738 |
| Sequential cells | 95 | 95 |
| Combinational cells | 643 | 643 |
| Wire bits | 919 | 919 |
| Public wire bits | 212 | 212 |

Yosys reported zero design-check problems.

## 5. Analysis

The RTL modification did not change the synthesized hardware
statistics.

Although the response-code registers were removed at the RTL
level, Yosys had already optimized the constant response signals
during synthesis of the original design.

Consequently, no reduction in generic cells or sequential cells
was observed.

## 6. Conclusion

Experiment 05 preserved functional behaviour but did not
produce a measurable hardware resource reduction.

This experiment demonstrates the importance of evaluating
RTL changes using synthesis results rather than assuming
that fewer RTL registers always mean smaller hardware.
