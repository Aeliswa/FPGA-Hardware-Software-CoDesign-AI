ARM-FPGA MAC Accelerator Block Diagram

1. System Architecture

The following block diagram illustrates the proposed hardware/software co-design architecture for an ARM processor and FPGA-based MAC accelerator.

flowchart TD
    A["ARM Processor"] --> B["Input Preparation"]
    B --> C["AXI Communication Interface"]
    C --> D["FPGA Accelerator"]
    D --> E["MAC Unit"]
    E --> F["Result Register"]
    F --> G["AXI Result Transfer"]
    G --> H["ARM Result Collection"]
    H --> I["Result Analysis"]

2. Architecture Description

ARM Processor: Manages system execution, input preparation and task scheduling.

AXI Communication Interface: Provides the proposed communication path between the ARM processor and FPGA accelerator.

FPGA Accelerator: Executes the computationally intensive MAC operation.

MAC Unit: Performs the operation:

[
Y = (A \times B) + C
]

Result Register: Stores the computed output.

ARM Result Collection: Retrieves the result for further processing.

3. Data Specifications

Signal| Width
A| 8 bits
B| 8 bits
C| 16 bits
Y| 17 bits

4. Implementation Status

- MAC RTL: Implemented.
- Functional verification: Completed.
- Generic synthesis analysis: Completed.
- ARM–FPGA AXI integration: Proposed, not yet implemented.
- Physical FPGA validation: Future work.

5. Design Objective

The objective is to investigate how computational workloads can be distributed between a general-purpose ARM processor and dedicated FPGA hardware to support efficient heterogeneous computing.
