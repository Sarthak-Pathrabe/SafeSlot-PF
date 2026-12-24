# SafeSlot-PF

### Hardware-Enforced Memory Isolation and Fault Recovery for FPGA Accelerators

## Project Information

- **Team:** Qbit
- **Competition:** Microchip PolarFire FPGA Design Contest 2026
- **Track:** Track 1 - PolarFire SoC Discovery Kit
- **Platform:** PolarFire SoC FPGA

## Project Overview

SafeSlot-PF aims to develop a hardware-based memory protection
and fault recovery framework for FPGA accelerators operating
within a heterogeneous processor-FPGA system.

The proposed architecture places a hardware supervisor in the
accelerator's memory access path to validate AXI transactions,
enforce job-specific memory permissions, detect unauthorized
accesses and support controlled local recovery.

The objective is to contain accelerator faults while maintaining
processor and operating-system availability wherever safe
transaction draining and recovery are possible.

## Proposed System Architecture

![SafeSlot-PF System Architecture](SafeSlot-PF_block_diagram.png)

## Proposed Key Features

- Hardware-enforced memory region isolation.
- Job-specific read and write permissions.
- AXI transaction and burst validation.
- Transfer quota and job lease enforcement.
- Hardware fault detection and reporting.
- Controlled accelerator isolation and recovery.
- RISC-V processor and FPGA fabric integration.
- Quantitative verification and performance evaluation.

## Target Hardware

| Component | Specification |
|---|---|
| Development board | PolarFire SoC Discovery Kit |
| FPGA device | MPFS095T-1FCSG325E |
| Processor subsystem | RISC-V MSS |
| Memory | On-board DDR4 |
| Programming interface | Embedded FlashPro5 / JTAG |

## Development Environment

| Tool | Version / Status |
|---|---|
| Host operating system | Ubuntu 24.04 LTS |
| Libero SoC | 2026.1 |
| PolarFire SoC MSS Configurator | 2026.1 |
| QuestaSim Pro Microchip Edition | 2025.3 |
| Synplify Pro | Y-2026.03M |
| Verilator | 5.020 |
| Hardware description language | Verilog |
| Version control | Git |
| RISC-V toolchain | Pending baseline verification |
| Discovery Kit reference design | Release selection pending |

## Planned Repository Structure

| Directory | Purpose |
|---|---|
| 01_environment | Development toolchain requirements |
| 05_design | Architecture and interface specifications |
| rtl | Custom hardware source code |
| sim | Testbenches and verification models |
| fpga | FPGA build scripts and constraints |
| sw | Embedded software and Linux integration |
| scripts | Build and verification automation |
| docs | Technical documentation and evaluation results |

Directories and implementation files will be published as
their respective development milestones are reached.

## Development Status

**Last updated: 24 December 2026**

| Milestone | Status |
|---|---|
| Project proposal and preliminary architecture | Completed |
| Development workspace initialization | Completed |
| FPGA toolchain setup | Verified |
| FPGA programming interface | Verified |
| Local licensing and offline synthesis | Verified |
| Official SoC reference design baseline | Pending |
| Linux and MSS integration | Pending |
| SafeSlot-PF accelerator implementation | Pending |
| Memory protection supervisor | Pending |
| Fault isolation and recovery | Pending |
| System-level verification | Pending |
| Performance evaluation | Pending |

The development environment has been validated through preliminary
toolchain and hardware exercises. The actual SafeSlot-PF protection
and recovery implementation has not yet been completed.

## Verification Strategy

The proposed verification methodology includes:

- Self-checking RTL simulation.
- AXI protocol and memory boundary verification.
- Controlled fault injection.
- FPGA synthesis and static timing analysis.
- Hardware-software integration testing.
- Memory integrity and recovery latency measurements.
- Resource utilization and performance evaluation.

## Source Licensing

Project source distribution terms are not yet finalized.
Third-party software and intellectual property retain their
respective licensing and redistribution conditions.
