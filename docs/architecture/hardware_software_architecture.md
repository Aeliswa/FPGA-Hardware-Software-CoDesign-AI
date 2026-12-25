FPGA-Based Hardware/Software Co-Design Architecture

1. Overview

This project explores a hardware/software co-design architecture for computational acceleration using FPGA-based hardware.

The proposed architecture combines processor-based software control with a dedicated hardware Multiply-Accumulate (MAC) unit.

2. Software Processing Layer

The software layer is responsible for:

- Input data preparation.
- Workload management.
- Task scheduling.
- Hardware accelerator control.
- Result collection.
- Functional reference verification.

An ARM-based processor is considered as a possible processing platform.

3. Hardware Acceleration Layer

The hardware layer contains an RTL-based MAC accelerator.

The MAC unit performs:

Y = (A × B) + C

Two architectures are investigated:

- Combinational MAC.
- Registered MAC.

The registered architecture stores the computed result using a 17-bit output register.

4. Hardware/Software Interface

A processor-to-FPGA communication interface is required to transfer input operands and retrieve computation results.

AXI-based communication is considered as a possible implementation approach for platforms such as Xilinx Zynq.

This interface is currently proposed and has not yet been physically implemented.

5. Output and Verification Layer

The output layer performs:

- Accelerator result collection.
- Comparison against the Python reference model.
- Functional correctness checking.
- Latency analysis.
- Synthesis statistics analysis.

6. Co-Design Objectives

The proposed architecture aims to investigate:

1. Hardware/software workload partitioning.
2. Dedicated hardware acceleration.
3. Combinational versus registered architectures.
4. Processor-to-accelerator communication.
5. Functional correctness and resource utilization.

7. Current Implementation Status

Component| Status
Python reference model| Implemented
Combinational MAC RTL| Implemented
Registered MAC RTL| Implemented
RTL functional simulation| Completed
Generic Yosys synthesis| Completed
Latency simulation| Completed
Processor-FPGA interface| Proposed
Physical FPGA implementation| Not completed

8. Conclusion

This project establishes an experimental foundation for studying FPGA-oriented hardware/software co-design.

Future work can extend the MAC implementation toward processor-controlled FPGA acceleration using a suitable communication interface.
