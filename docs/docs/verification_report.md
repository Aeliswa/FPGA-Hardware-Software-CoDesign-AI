MAC Unit Verification Report

1. Project Overview

This report documents the functional verification of a Multiply-Accumulate (MAC) unit developed as part of an FPGA-oriented hardware/software co-design project.

The MAC unit implements:

[
Y = (A \times B) + C
]

2. Design Specifications

Parameter| Width
Input A| 8-bit unsigned
Input B| 8-bit unsigned
Input C| 16-bit unsigned
Output Y| 17-bit unsigned

3. Verification Environment

- Hardware Description Language: Verilog
- Simulation Tool: Icarus Verilog
- Testbench: Verilog
- Execution Environment: Google Colab

4. Test Results

Test| A| B| C| Expected Y| Actual Y| Status
1| 4| 5| 3| 23| 23| PASS
2| 10| 6| 4| 64| 64| PASS
3| 15| 8| 10| 130| 130| PASS

5. Verification Summary

- Total test cases: 3
- Passed: 3
- Failed: 0
- Functional verification: PASSED

6. Conclusion

The implemented MAC unit successfully passed all three directed simulation test cases. The verification confirms that the RTL produces the expected output for the tested input combinations.

This report documents simulation-based functional verification. FPGA hardware implementation and physical performance measurements have not yet been performed.
