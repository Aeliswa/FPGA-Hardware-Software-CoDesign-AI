
# ARM-FPGA MAC Accelerator Block Diagram

## System Architecture

```mermaid
flowchart TD
    A["ARM Processor"] --> B["Input Preparation"]
    B --> C["AXI Communication Interface"]
    C --> D["FPGA Accelerator"]
    D --> E["MAC Unit: Y = (A x B) + C"]
    E --> F["Result Register"]
    F --> G["AXI Result Transfer"]
    G --> H["ARM Result Collection"]
    H --> I["Result Analysis"]
```

## Architecture Description

1. ARM prepares the input operands.
2. AXI transfers the operands to the FPGA.
3. FPGA performs MAC computation.
4. Result register stores the output.
5. ARM retrieves and analyses the result.

## Implementation Status

- MAC RTL: Implemented.
- Functional verification: Completed.
- Generic synthesis: Completed.
- AXI integration: Proposed.
- Physical FPGA implementation: Future work.
