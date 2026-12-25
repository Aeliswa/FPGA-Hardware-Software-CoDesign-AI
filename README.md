# FPGA-Hardware-Software-CoDesign-AI
Hardware/software co-design and RTL-based acceleration of computational workloads for FPGA-oriented AI systems.
AXI-Lite MAC: RTL Design, Verification and Hardware Optimization

An RTL-based hardware design project exploring AXI-Lite interfacing, Multiply-Accumulate (MAC) architecture, functional verification and synthesis-driven optimization.

1. Project Overview

This project implements a configurable-register-based Multiply-Accumulate (MAC) hardware unit using Verilog HDL with an AXI-Lite slave interface.

The MAC unit performs:

[
Y = (A \times B) + C
]

The design explores hardware-software interaction through memory-mapped registers, independent AXI-Lite read and write channels, register-level control and hardware resource optimization.

The primary objective is to investigate how RTL architectural and coding-level modifications influence synthesized hardware resources while preserving functional correctness.

2. Design Architecture

The design consists of:

- AXI-Lite write address channel
- AXI-Lite write data channel
- AXI-Lite write response channel
- AXI-Lite read address channel
- AXI-Lite read data channel
- 8-bit × 8-bit multiplier
- 16-bit accumulation input
- 17-bit MAC result register
- Memory-mapped control and status registers

Register Map

Address| Register| Description
0x00| CONTROL| Starts MAC operation
0x04| INPUT_A| First 8-bit operand
0x08| INPUT_B| Second 8-bit operand
0x0C| INPUT_C| 16-bit accumulation input
0x10| STATUS| Operation completion status
0x14| RESULT| 17-bit MAC output

3. Technologies and Tools

- HDL: Verilog
- Simulation: Icarus Verilog
- Synthesis: Yosys
- Programming: Python
- Development environment: Google Colab
- Version control: Git and GitHub

4. Functional Verification

The design was verified through simulation using an AXI-Lite testbench.

The verification scenarios include:

- Independent write-address and write-data channel handling.
- Register read and write operations.
- Byte-write strobe functionality.
- MAC computation verification.
- Upper write-strobe bit handling.
- Write response backpressure.
- Read response backpressure.
- Stability of read data while the response is stalled.

Example MAC Verification

Input values:

- A = 10
- B = 6
- C = 4

Expected output:

[
Y = (10 \times 6) + 4 = 64
]

Simulation result: PASS

5. Synthesis-Driven Optimization Experiments

Five optimization experiments were investigated to understand the relationship between RTL modifications and synthesized hardware resources.

Experiment| Optimization approach| Result
01| RTL data-width reduction| Evaluated through synthesis
02| Temporary buffer reset optimization| No generic cell reduction
03| Write-strobe width reduction| Generic cell count unchanged
04| Explicit write-enable decoding| Generic cell count increased
05| Constant AXI response signals| No measurable cell reduction

Synthesis Results

Yosys synthesis results for the original design and Experiments 02–05:

Metric| Original| Exp. 02| Exp. 03| Exp. 04| Exp. 05
Generic cells| 738| 740| 738| 747| 738
Sequential cells| 95| 95| 95| 95| 95
Combinational cells| 643| 645| 643| 652| 643
Wire bits| 919| 899| 913| 928| 919

Tool: Yosys 0.33. Experiment 02 onward results are reported from the corresponding experiment synthesis runs.

Key Observations

- Removing reset assignments from temporary buffer registers changed the inferred sequential cell types but did not reduce total sequential cell count.
- Reducing internal write-strobe storage from four bits to two bits preserved functionality but did not reduce generic cell count.
- Explicit write-enable decoding increased the generic cell count.
- Replacing constant response-code registers with continuous assignments did not change the synthesized hardware statistics because synthesis had already optimized the constant signals.

These experiments demonstrate why RTL modifications must be evaluated using synthesis results rather than assuming that simpler RTL necessarily produces more efficient hardware.

6. Repository Structure

AXI-Lite-MAC/
│
├── README.md
│
└── docs/
    │
    ├── optimization_experiment_02.md
    ├── optimization_experiment_03.md
    ├── optimization_experiment_04.md
    ├── optimization_experiment_05.md
    │
    └── python/
        └── rtl/
            ├── axi_lite_mac.v
            ├── axi_lite_mac_exp02.v
            ├── axi_lite_mac_exp03.v
            ├── axi_lite_mac_exp04.v
            └── axi_lite_mac_exp05.v

The Experiment 03 testbench is also used to verify Experiments 04 and 05.

7. Running the Simulation

Install Icarus Verilog and run:

iverilog -g2012 -o axi_mac_test \
docs/python/rtl/axi_lite_mac.v \
docs/python/rtl/axi_lite_mac_tb.v

vvp axi_mac_test

To synthesize the original design using Yosys:

yosys -p "read_verilog docs/python/rtl/axi_lite_mac.v; hierarchy -top axi_lite_mac; synth -top axi_lite_mac; stat"

To synthesize Experiment 05:

yosys -p "read_verilog docs/python/rtl/axi_lite_mac_exp05.v; hierarchy -top axi_lite_mac; synth -top axi_lite_mac; stat"

8. Research Relevance

This project provides practical experience in:

- RTL architecture and digital hardware design.
- Memory-mapped hardware interfaces.
- Hardware-software co-design concepts.
- Functional verification and simulation.
- Synthesis-driven hardware optimization.
- Analysis of sequential and combinational logic resources.

These skills are relevant to research in energy-efficient computing, AI hardware accelerators, FPGA-based architectures and specialized VLSI systems.

The project also provides a foundation for further exploration of hardware architectures for machine-learning workloads, including accelerator datapaths and in-hardware learning systems.

9. Future Research Directions

Potential extensions include:

- Energy-efficient MAC datapath architectures.
- FPGA implementation and resource utilization analysis.
- Hardware acceleration for machine-learning workloads.
- Specialized architectures for Kolmogorov-Arnold Networks (KANs).
- Hardware architectures for associative-memory computing.
- Power, performance and area (PPA) evaluation.

10. Author

Aeliswa Raju

M.Tech – VLSI and Embedded Systems
B.Tech – Electronics and Communication Engineering

Research Interests:

- VLSI and Embedded Systems
- Energy-Efficient AI Hardware
- Hardware Accelerators
- Hardware-Software Co-Design
- FPGA-Based Computing
- Machine Learning Hardware

GitHub: https://github.com/Aeliswa

---

This is an educational and research-oriented RTL design and synthesis project. The reported results are generic synthesis statistics; physical silicon area, power consumption, timing closure and FPGA implementation have not yet been established.
