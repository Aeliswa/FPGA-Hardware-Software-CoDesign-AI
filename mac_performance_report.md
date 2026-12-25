ARM Processor vs FPGA Performance Comparison

1. Objective

To evaluate the potential performance improvement obtained by offloading computationally intensive Multiply-Accumulate (MAC) operations from an ARM processor to an FPGA accelerator.

2. Experimental Assumptions

Parameter| Value
Total operations| 1,000,000
ARM processing rate| 100,000 operations/s
FPGA processing rate| 500,000 operations/s
Hardware allocation| 84%
Software allocation| 16%
Communication overhead| 0.2 seconds

All processing rates and overhead values are illustrative assumptions, not measured hardware benchmarks.

3. Task Allocation

Task| Execution platform
Input preparation| ARM
Data scheduling| ARM
MAC computation| FPGA
Result collection| ARM
Result analysis| ARM

4. Performance Results

Metric| Estimated execution time
ARM-only execution| 10.000 s
ARM processing in hybrid model| 1.600 s
FPGA processing in hybrid model| 1.680 s
Communication overhead| 0.200 s
ARM–FPGA hybrid execution| 1.880 s

5. Speedup Analysis

The estimated speedup is calculated as:

Speedup = ARM-only execution time / Hybrid execution time

Speedup = 10.000 / 1.880

Estimated speedup = 5.32×

The analytical model indicates that offloading the MAC workload to an FPGA could reduce the estimated execution time under the selected assumptions.

6. Performance Graph

"ARM vs FPGA Performance Comparison" (mac_performance_comparison.png)

7. Discussion

The hybrid architecture separates general-purpose processing from computational acceleration.

The ARM processor manages input preparation, scheduling and result analysis, while the FPGA is assigned the MAC computation.

The model highlights the importance of workload partitioning and communication overhead when designing heterogeneous computing systems.

8. Limitations

- Processing rates are assumed rather than measured.
- Communication overhead is fixed.
- Parallel execution is assumed.
- Actual FPGA resource utilization, timing, power and throughput have not been measured.
- A physical ARM–FPGA implementation is required to validate the estimated speedup.

9. Conclusion

This study presents an analytical ARM–FPGA workload allocation model for MAC acceleration. It provides a foundation for future hardware implementation and performance evaluation of heterogeneous computing architectures.
