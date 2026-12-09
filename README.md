# SafeSlot-PF

## Project Title

Hardware-Enforced Memory Isolation and Fault Recovery
for FPGA Accelerators

## Team and Competition

- Team: Qbit
- Microchip PolarFire FPGA Design Contest 2026
- Track 1: PolarFire SoC Discovery Kit

## Objective

Implement a hardware supervisor that enforces job-scoped
memory access permissions for an FPGA accelerator,
detects invalid AXI transactions, records faults,
and enables controlled local recovery without rebooting Linux.

## Target Hardware

- PolarFire SoC Discovery Kit
- MPFS095T device family
- RISC-V Microprocessor Subsystem
- FPGA fabric

## Host Environment

- Ubuntu 24.04.4 LTS
- AMD Ryzen 5 2500U
- 4 CPU cores and 8 threads
- 6.7 GiB usable RAM
- 4 GiB swap
- 378 GiB available storage at initial inspection
- Native ext4 filesystem

## Development Tools

- Libero SoC v2026.1: Planned
- Discovery reference design v2026.10: Planned
- Verilator 5.020: Detected
- Python 3.12.3: Detected
- Git 2.43.0: Detected

Vendor tool compatibility remains to be verified.

## Directory Structure

| Directory | Purpose |
|---|---|
| 00_admin | Planning and administration |
| 01_environment | Environment records and manifests |
| 02_downloads | Installers and downloaded archives |
| 03_tools | Dedicated tool installations |
| 04_references | Manuals and reference designs |
| 05_design | Architecture and specifications |
| rtl | Hardware source code |
| sim | Simulation and verification |
| fpga | FPGA implementation |
| sw | Firmware and Linux software |
| scripts | Automation and build scripts |
| logs | Execution and diagnostic logs |
| results | Verification and measurement evidence |
| docs | Technical documentation |
| releases | Known-good build artifacts |
| submission | Contest deliverables |
| backups | Local recovery snapshots |

## Development Rules

1. Verify every checkpoint before proceeding.
2. Record exact tool and dependency versions.
3. Preserve build and verification evidence.
4. Never commit license files or credentials.
5. Do not claim hardware verification without board evidence.
6. Record technical decisions and limitations.
7. Preserve known-good builds before major changes.

## Master Project Tracker

00_admin/planning/SafeSlot-PF_Full_Plan_and_Progress_Tracker.pdf

## Current Status

Phase 1: Tools and base design.

## Source Licensing

Project source distribution terms are not yet finalized.
Third-party software retains its original licensing terms.
