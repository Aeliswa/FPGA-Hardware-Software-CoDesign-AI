Hardware/Software Partitioning Analysis

1. Objective

The objective of this study is to explore hardware/software partitioning for computational workloads using an FPGA-oriented co-design approach.

A Multiply-Accumulate (MAC) operation is selected as the initial computational workload:

[
Y = (A \times B) + C
]

The study investigates how this operation can be implemented using software execution, dedicated hardware logic, and a hybrid hardware/software architecture.

2. Partitioning Strategies

Strategy 1: Software-Only Implementation

The MAC operation is executed using a Python software reference model.

- Computation is performed by software instructions.
- No dedicated MAC hardware accelerator is used.
- Provides a functional reference for comparison.

Strategy 2: Hardware-Only Implementation

The MAC operation is implemented as a combinational Verilog hardware module.

- Multiplication and addition are implemented in RTL.
- The design is synthesized using Yosys.
- Functional behavior is verified using Icarus Verilog.

Strategy 3: Hardware/Software Co-Design

The software and hardware components share the computational workload.

- Software prepares and supplies input data.
- Dedicated hardware performs the MAC operation.
- Software receives and processes the result.

This is a conceptual architecture at the current stage; a physical processor-to-FPGA interface has not yet been implemented.

3. Evaluation Criteria

The following criteria will be considered:

- Functional correctness
- Hardware resource utilization
- Computational workload
- Data-transfer overhead
- Scalability
- Energy efficiency

4. Current Implementation Status

Component| Status
Python reference model| Implemented
Verilog MAC unit| Implemented
Automated RTL verification| Passed
Generic logic synthesis| Completed
Hardware/software interface| Not yet implemented
FPGA board evaluation| Not yet performed
Power and energy measurement| Not yet performed

5. Future Work

Future development will investigate alternative MAC architectures, hardware/software communication interfaces, FPGA-specific resource utilization, and performance evaluation under reproducible experimental conditions.
## 8. Workload Partitioning Graph

The graph below illustrates how estimated execution time changes
as the workload distribution between hardware and software varies.

![FPGA Hardware/Software Workload Partitioning](partitioning_analysis.png)
