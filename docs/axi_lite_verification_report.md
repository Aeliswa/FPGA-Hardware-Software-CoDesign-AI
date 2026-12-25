%%writefile docs/axi_lite_verification_report.md

# AXI4-Lite MAC Accelerator – Verification Report

## 1. Project Overview

This project implements a memory-mapped AXI4-Lite interface for an 8-bit Multiply-Accumulate (MAC) accelerator.

The MAC operation is:

Y = (A × B) + C

The interface supports register-based input configuration, MAC execution, status monitoring, and result retrieval.

## 2. Register Map

| Address | Register | Description |
|---|---|---|
| 0x00 | CONTROL | Starts MAC operation |
| 0x04 | INPUT_A | First 8-bit operand |
| 0x08 | INPUT_B | Second 8-bit operand |
| 0x0C | INPUT_C | 16-bit accumulation input |
| 0x10 | STATUS | MAC completion status |
| 0x14 | RESULT | 17-bit MAC result |

## 3. Verification Environment

**HDL:** Verilog  
**Simulator:** Icarus Verilog  
**Testbench:** `axi_lite_mac_tb.v`  
**Design:** `axi_lite_mac.v`

The testbench verifies AXI-Lite register operations, independent write-channel timing, byte strobes, and response-channel handshaking.

## 4. Verification Scenarios

| No. | Test Scenario | Expected Result | Status |
|---|---|---|---|
| 1 | Simultaneous AW and W transfer | Successful write | PASS |
| 2 | AW channel before W channel | Successful write | PASS |
| 3 | W channel before AW channel | Successful write | PASS |
| 4 | Register read operation | Correct register data | PASS |
| 5 | Register write operation | Correct register update | PASS |
| 6 | Byte-write strobe | Correct byte updates | PASS |
| 7 | BVALID response stall | BVALID held until BREADY | PASS |
| 8 | RVALID response stall | RVALID and RDATA held until RREADY | PASS |
| 9 | MAC computation | Correct arithmetic result | PASS |
| 10 | Status register | Completion flag asserted | PASS |

## 5. MAC Functional Verification

Test inputs:

- A = 10
- B = 6
- C = 4

Expected output:

Y = (10 × 6) + 4 = 64

Simulation result:

| Parameter | Expected | Observed |
|---|---:|---:|
| INPUT_A | 10 | 10 |
| INPUT_B | 6 | 6 |
| INPUT_C | 4 | 4 |
| RESULT | 64 | 64 |
| STATUS | 1 | 1 |

**Result: PASS**

## 6. Byte-Write Strobe Verification

The INPUT_C register was tested using independent byte updates.

| Operation | WSTRB | Result |
|---|---|---|
| Initialize register | 1111 | 0x0000 |
| Update lower byte | 0001 | 0x0034 |
| Update upper byte | 0010 | 0x1234 |

Observed register value: `0x00001234`

**Result: PASS**

## 7. Response-Channel Verification

The testbench applied backpressure by delaying the master's ready signals.

- Write response: BVALID remained asserted while BREADY was low.
- Read response: RVALID and RDATA remained stable while RREADY was low.

**Result: PASS**

## 8. Verification Summary

All implemented testbench scenarios completed successfully in Icarus Verilog simulation.

The verification demonstrates:

- Independent AXI write-address and write-data channel handling.
- Memory-mapped register access.
- Byte-level write control.
- Read and write response backpressure handling.
- Correct MAC arithmetic and result retrieval.

## 9. Limitations and Future Work

This is an initial single-outstanding-transaction AXI4-Lite slave implementation.

The current verification is simulation-based and does not establish complete AXI4-Lite compliance.

Future work includes:

- Additional protocol corner-case verification.
- Error-response handling for invalid addresses.
- Reset and status-register behavior improvements.
- Integration with a processor or ARM-based system.
- FPGA synthesis, implementation, and hardware validation.
- Timing, resource utilization, and power analysis.

## 10. Conclusion

The AXI4-Lite MAC interface has successfully passed the implemented functional and response-handshake simulation tests.

This provides a foundation for future processor-to-FPGA accelerator integration and hardware/software co-design studies.
