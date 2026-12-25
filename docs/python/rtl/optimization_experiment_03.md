Optimization Experiment 03: Write Strobe Width Reduction

Objective

Investigate whether reducing internal write-strobe storage from four bits to two bits can reduce synthesized hardware resources.

Modification

The external AXI-Lite write-strobe interface remains four bits wide.

Internal changes:

- "wstrb_reg" reduced from 4 bits to 2 bits.
- "write_strobe" reduced from 4 bits to 2 bits.
- Only "s_axi_wstrb[1:0]" is stored and selected.

Functional Verification

Simulator: Icarus Verilog

Result: PASS

Verified:

- Independent AW and W channel handling
- Byte strobe operation
- Upper-strobe-only write verification ("WSTRB = 4'b1100")
- Confirmation that upper strobe bits do not modify "INPUT_C"
- MAC result: 10 × 6 + 4 = 64
- BVALID backpressure
- RVALID and RDATA backpressure

Synthesis Results

Metric| Original| Experiment 03
Generic cells| 738| 738
Sequential cells| 95| 95
Combinational cells| 643| 643
Wire bits| 919| 913
Public wire bits| 212| 206

Analysis

Reducing internal strobe width simplified the RTL and reduced wire-bit counts.

However, the total generic cell count remained unchanged. This suggests that Yosys had already optimized away the unused upper strobe bits in the original implementation.

Conclusion

The modified design passed the functional testbench, including the dedicated upper-strobe-only verification.

No reduction in total generic synthesis cells was demonstrated.

These are technology-independent Yosys results, not FPGA-specific resource or timing measurements.

Future Work

Investigate alternative register architectures and FPGA-targeted synthesis to evaluate actual resource utilization and timing.
