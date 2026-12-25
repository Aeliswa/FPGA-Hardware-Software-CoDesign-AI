Optimization Experiment 02: Removing Reset from Temporary Buffer Registers

Objective

Investigate whether removing reset assignments from temporary AXI-Lite write-channel buffer registers changes synthesized hardware.

Modification

Removed reset assignments for:

- "awaddr_reg"
- "wdata_reg"
- "wstrb_reg"

The pending flags "aw_pending" and "w_pending" retain their reset assignments.

Functional Verification

Simulator: Icarus Verilog

Result: PASS

Verified:

- Independent AW and W channel handling
- Byte strobe operation
- MAC result: 10 × 6 + 4 = 64
- BVALID backpressure
- RVALID and RDATA backpressure

Synthesis Results

Metric| Experiment 01| Experiment 02
Generic cells| 738| 740
Resettable sequential cells| 95| 71
Ordinary enable flip-flops| 0| 24
Total sequential cells| 95| 95
Combinational cells| 643| 645
Wire bits| 897| 899

Analysis

Removing reset assignments changed the inferred sequential-cell types.

The number of resettable sequential cells decreased by 24, while 24 ordinary enable flip-flops were inferred. Total generic cell count increased by two.

Therefore, this experiment did not demonstrate a reduction in total generic cell count.

Conclusion

The modified design passed the existing functional testbench. However, removing reset assignments did not reduce total generic synthesis cells.

These results are technology-independent Yosys synthesis results, not FPGA-specific resource or timing measurements.

Future Work

Investigate alternative register architectures and FPGA-targeted synthesis to evaluate resource utilization and timing.
