# SafeSlot-PF Technical Decision Log

## D001 - Native Linux development

Date: 9 December 2026

Decision:
Use native Ubuntu for the primary FPGA development flow.

Reason:
Simplify vendor tool installation, licensing, GUI access,
USB programming and serial communication.

Constraint:
Existing ASIC Docker environment must remain unchanged.

## D002 - Permanent workspace

Date: 9 December 2026

Decision:
Maintain project files under the user-selected SafeSlot-PF
directory inside Downloads/microchip_project.

Reason:
Adequate storage on the native ext4 filesystem.

## D003 - Tool version policy

Date: 9 December 2026

Decision:
Use a matched Libero and Discovery reference design release.
Verify compatibility before installing or upgrading tools.

## D004 - Host memory limitations

Date: 9 December 2026

Decision:
Attempt initial development on the existing system.
Evaluate swap and build parallelism before large builds.

Limitation:
Swap cannot replace physical RAM.
