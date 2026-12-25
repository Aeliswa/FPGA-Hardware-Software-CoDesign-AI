Hardware/Software Co-Design Architecture

flowchart TD
    A["Application / Workload"] --> B["ARM Processor - Software Layer"]
    B --> C["Input Preparation and Task Scheduling"]
    C --> D["Processor-FPGA Interface (Proposed AXI)"]
    D --> E["FPGA Hardware Layer"]
    E --> F["MAC Accelerator (RTL)"]
    F --> G["Registered / Combinational MAC"]
    G --> H["Result Collection"]
    H --> I["Python Reference Verification"]
    I --> J["Performance and Synthesis Analysis"]

Architecture Description

The software layer manages input preparation and task scheduling.

The proposed processor-FPGA interface transfers operands to the hardware accelerator.

The FPGA layer contains the RTL-based MAC unit, which performs multiply-accumulate operations.

The computation results are collected and compared against the Python reference model.

Implementation note: The processor-FPGA interface and complete system integration are proposed extensions. They have not yet been physically implemented.
