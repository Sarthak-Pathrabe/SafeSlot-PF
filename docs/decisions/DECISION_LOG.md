# SafeSlot-PF Technical Decision Log

## D001 - Native Linux development

Decision:
Use native Ubuntu for the FPGA and embedded software
development environment.

Rationale:
Support vendor tools, licensing, hardware programming,
serial communication and embedded software development.

Status: Adopted.

## D002 - Target hardware platform

Decision:
Use the PolarFire SoC Discovery Kit with the
MPFS095T-1FCSG325E FPGA device.

Rationale:
Integrate RISC-V processing, FPGA acceleration and shared
memory within a single SoC platform.

Status: Target device and programming interface verified.

## D003 - Toolchain version policy

Decision:
Use explicitly identified tool and reference-design versions.

Rationale:
Improve reproducibility and prevent undocumented
compatibility changes during development.

Status: Libero SoC 2026.1 validated.
Reference-design release selection pending.

## D004 - Resource-aware development

Decision:
Validate individual hardware subsystems before performing
complete SoC integration.

Rationale:
Reduce debugging complexity and identify toolchain,
interface and resource constraints independently.

Status: Adopted.

## D005 - Hardware memory isolation architecture

Proposed decision:
Place a hardware supervisor in the accelerator's AXI
memory access path.

Rationale:
Enforce memory access permissions independently of
software-only job validation.

Status: Proposed; implementation and verification pending.

## D006 - Controlled fault recovery

Proposed decision:
Block new transactions after a fault, safely drain
outstanding transactions and permit controlled local
accelerator recovery.

Rationale:
Avoid unsafe reset behavior while memory transactions
remain outstanding.

An unrecoverable downstream stall must leave the
accelerator isolated.

Status: Proposed; implementation and verification pending.

## D007 - Repository publication policy

Decision:
Publish project-relevant source code, specifications,
reproduction instructions and verified evaluation results.

Exclude credentials, proprietary tool installations,
unrelated experiments and generated vendor artifacts
without redistribution permission.

Status: Adopted.
