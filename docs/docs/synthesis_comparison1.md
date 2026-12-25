Yosys Synthesis Comparison: MAC vs AXI-Lite MAC

1. Objective

To compare the generic synthesis results of a standalone Multiply-Accumulate (MAC) unit and an AXI-Lite-integrated MAC accelerator using Yosys.

2. Synthesis Environment

- Synthesis tool: Yosys 0.33
- Optimization: ABC
- Flow: "synth" followed by "stat"
- Target: Generic technology-independent logic

3. Synthesis Results

Metric| Standalone MAC| AXI-Lite MAC
Total generic cells| 457| 738
Sequential cells| 0| 95
Combinational cells| 457| 643
Design-check problems| 0| 0

Standalone MAC

The standalone MAC implements the arithmetic operation:

"Y = (A × B) + C"

- Total generic cells: 457
- Combinational cells: 457
- Sequential cells: 0

AXI-Lite MAC

The AXI-Lite-integrated MAC includes:

- MAC arithmetic unit

- Input and result registers

- AXI-Lite write-channel handling

- AXI-Lite read-channel handling

- Address decoding

- Register access and control logic

- Handshake and response control

- Total generic cells: 738

- Combinational cells: 643

- Sequential cells: 95

4. Hardware Overhead Analysis

Additional generic cells:

"738 - 457 = 281"

Percentage increase relative to the standalone MAC:

"(281 / 457) × 100 = 61.49%"

The AXI-Lite-integrated design has approximately 61.49% more generic cells than the standalone combinational MAC.

This increase reflects the combined cost of adding the AXI-Lite interface, input/output registers, and control logic, as well as the change from a combinational MAC to a registered implementation.

5. Observations

1. The standalone MAC provides a compact combinational arithmetic implementation.
2. The AXI-Lite-integrated design requires additional sequential and combinational logic.
3. The integrated architecture provides processor-accessible control and data registers.
4. The comparison demonstrates the hardware cost associated with integrating a programmable interface around an arithmetic accelerator.

6. Limitations

- Results are generic Yosys synthesis statistics.
- These are not FPGA-specific LUT, flip-flop, or DSP utilization figures.
- No physical FPGA implementation was performed.
- No measured clock frequency, power consumption, or hardware execution latency is claimed.
- The cell-count difference is a comparison of the two complete designs, not an isolated measurement of AXI-Lite interface overhead.

7. Conclusion

The synthesis comparison demonstrates the trade-off between a standalone arithmetic unit and a processor-accessible accelerator architecture.

The AXI-Lite-integrated MAC increases generic cell count from 457 to 738 while providing register-based control and processor-facing communication.

This provides a useful baseline for future optimization of hardware/software co-design architectures.
