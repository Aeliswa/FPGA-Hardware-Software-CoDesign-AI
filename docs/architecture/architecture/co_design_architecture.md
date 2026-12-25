# Hardware/Software Co-Design Architecture

```mermaid
flowchart TD
    A["Application / Workload"] --> B["ARM Processor"]
    B --> C["Input Preparation and Scheduling"]
    C --> D["Proposed AXI Interface"]
    D --> E["FPGA Hardware Layer"]
    E --> F["MAC Accelerator"]
    F --> G["Registered / Combinational MAC"]
    G --> H["Result Collection"]
    H --> I["Python Reference Verification"]
    I --> J["Performance Analysis"]
```

## Architecture Description

The software layer manages input preparation and scheduling.

The proposed AXI interface connects the processor and FPGA.

The FPGA contains the RTL-based MAC accelerator.

Results are collected and compared against the Python reference model.

**Note:** Processor-FPGA integration is proposed future work and has not yet been physically implemented.
