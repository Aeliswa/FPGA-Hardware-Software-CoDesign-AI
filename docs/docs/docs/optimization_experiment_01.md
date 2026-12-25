Optimization Experiment 01: Write-Data Buffer Width Reduction

Objective

Investigate whether reducing the AXI-Lite write-data buffer from 32 bits to 16 bits reduces synthesized hardware resources.

Modification

- Original: "reg [31:0] wdata_reg"
- Optimized: "reg [15:0] wdata_reg"
- Corresponding "write_data" signal reduced from 32 bits to 16 bits.

Functional Verification

The modified RTL compiled successfully and passed the existing AXI-Lite MAC testbench.

Verified scenarios:

- Independent write address and data channel capture.
- AW-first and W-first transactions.
- Register readback.
- Byte-strobe handling.
- MAC result verification (64).
- Write response backpressure.
- Read response backpressure.

Synthesis Comparison

Metric| Original| Optimized
Generic cells| 738| 738
Sequential cells| 95| 95
Wire bits| 919| 897
Public wire bits| 212| 190

Analysis

The optimized RTL reduced the number of wire bits by 22, but the total generic cell count remained unchanged.

Yosys had already optimized away the unused upper write-data bits in the original implementation.

Therefore, this experiment demonstrates that manually narrowing an RTL signal does not necessarily reduce synthesized hardware resources when synthesis tools already perform equivalent optimization.

Conclusion

Functional behavior was preserved, but no generic cell-count reduction was achieved.

This experiment establishes a baseline for further architectural optimization.
