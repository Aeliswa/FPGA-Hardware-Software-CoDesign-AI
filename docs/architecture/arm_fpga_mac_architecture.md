ARM-FPGA MAC Accelerator Architecture

1. Overview

This architecture proposes a heterogeneous computing system in which an ARM processor communicates with an FPGA-based Multiply-Accumulate (MAC) accelerator.

The objective is to investigate hardware/software co-design by assigning computationally intensive operations to dedicated FPGA hardware while retaining system control and data management on the ARM processor.

2. Architecture Components

2.1 ARM Processor

The ARM processor is responsible for:

- Input data preparation.
- Task scheduling and execution control.
- Sending operands to the FPGA accelerator.
- Collecting accelerator results.
- Post-processing and result analysis.

2.2 AXI Communication Interface

A proposed Advanced eXtensible Interface (AXI) provides communication between the ARM processor and FPGA accelerator.

Its intended functions include:

- Transferring input operands.
- Sending accelerator control signals.
- Reading computation results.
- Providing processor–accelerator synchronization.

2.3 FPGA MAC Accelerator

The FPGA accelerator performs the Multiply-Accumulate operation:

Y = (A × B) + C

Input and output specifications:

- A: 8-bit unsigned input.
- B: 8-bit unsigned input.
- C: 16-bit unsigned input.
- Y: 17-bit output.

The MAC unit is implemented using Verilog RTL and has been functionally verified through simulation.

2.4 Result Register

The result register stores the computed MAC output before it is transferred back to the ARM processor.

3. Hardware/Software Task Allocation

Processing task| Execution platform
Input preparation| ARM
Data scheduling| ARM
MAC computation| FPGA
Result collection| ARM
Result analysis| ARM

4. Proposed Data Flow

1. The ARM processor prepares input operands A, B and C.
2. The processor transfers the operands through the proposed AXI interface.
3. The FPGA MAC accelerator computes the result.
4. The result register stores the output.
5. The ARM processor retrieves the result.
6. The processor performs further analysis.

5. Design Considerations

The proposed architecture requires:

- AXI-based processor–accelerator communication.
- Input and output data registers.
- Accelerator control logic.
- Synchronization and status signalling.
- Consideration of data-transfer latency and communication overhead.

6. Relationship to the Current Implementation

The current project includes:

- Combinational MAC RTL implementation.
- Registered MAC RTL implementation.
- Functional simulation and verification.
- Generic synthesis analysis using Yosys.
- Analytical hardware/software workload partitioning.
- ARM-versus-FPGA performance estimation.

The complete ARM–FPGA communication system, including the AXI interface, has not yet been physically implemented.

7. Future Development

Future work will focus on:

- Designing an AXI-compatible MAC accelerator interface.
- Integrating the accelerator with an ARM-based processing system.
- Evaluating FPGA resource utilization.
- Measuring latency, throughput and power consumption.
- Comparing analytical predictions with actual hardware measurements.

8. Conclusion

This proposed architecture provides a foundation for investigating heterogeneous ARM–FPGA computing through hardware/software co-design. It connects processor-based task management with dedicated hardware acceleration and supports further research into energy-efficient computing architectures for edge intelligence.
