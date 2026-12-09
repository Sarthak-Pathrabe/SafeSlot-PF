#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$ROOT"

echo "Initializing SafeSlot-PF workspace..."
echo "Project root: $ROOT"

# Prevent accidental overwriting of existing configuration.
for file in \
    README.md \
    .gitignore \
    01_environment/manifests/toolchain.tsv \
    docs/development/DEVELOPMENT_LOG.md \
    docs/decisions/DECISION_LOG.md \
    scripts/setup/env.sh
do
    if [ -e "$file" ]; then
        echo "ERROR: File already exists: $file"
        echo "Stopping to prevent accidental overwrite."
        exit 1
    fi
done

# Verify existing evidence.
sha256sum -c 01_environment/manifests/system_info.sha256

test -s \
    00_admin/planning/SafeSlot-PF_Full_Plan_and_Progress_Tracker.pdf

# Create project README.
cat > README.md <<'README'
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
README

# Create Git exclusion rules.
cat > .gitignore <<'GITIGNORE'
# External installers and tools
/02_downloads/
/03_tools/

# Private administrative records
/00_admin/correspondence/
/00_admin/proposal/
/00_admin/planning/
/00_admin/guide_feedback/

# Host-specific information
/01_environment/system_info/
/01_environment/configuration/

# External repositories and documents
/04_references/

# Generated build files and local artifacts
/fpga/build/
/sim/waveforms/
/logs/
/backups/
/releases/
/submission/

# Python environments
.venv/
venv/
__pycache__/
*.pyc

# Simulation outputs
obj_dir/
work/
*.vcd
*.fst
*.wlf

# Compiled files and images
*.o
*.so
*.iso
*.img

# Credentials and licenses
*.lic
license.dat
.env
*.pem
*.key

# Temporary files
*.swp
*.tmp
*~
GITIGNORE

# Create toolchain manifest.
{
    printf 'Tool\tVersion\tLocation\tStatus\n'
    printf 'Ubuntu\t24.04.4 LTS\tHost OS\tDetected\n'
    printf 'Linux kernel\t7.0.0-28-generic\tHost OS\tDetected\n'
    printf 'Git\t2.43.0\t/usr/bin/git\tDetected\n'
    printf 'Python\t3.12.3\t/usr/bin/python3\tDetected\n'
    printf 'GCC\t13.3.0\t/usr/bin/gcc\tDetected\n'
    printf 'G++\t13.3.0\t/usr/bin/g++\tDetected\n'
    printf 'Make\t4.3\t/usr/bin/make\tDetected\n'
    printf 'CMake\t3.28.3\t/usr/bin/cmake\tDetected\n'
    printf 'Verilator\t5.020\t/usr/bin/verilator\tDetected\n'
    printf 'Icarus Verilog\tPending\t/usr/bin/iverilog\tDetected\n'
    printf 'GTKWave\tPending\t/usr/bin/gtkwave\tDetected\n'
    printf 'Yosys\t0.33\t/usr/bin/yosys\tDetected\n'
    printf 'Docker\t29.1.3\t/usr/bin/docker\tExisting-Unchanged\n'
    printf 'Libero SoC\t2026.1 planned\tPending\tNot-Detected\n'
    printf 'QuestaSim ME Pro\tPending\tPending\tNot-Verified\n'
    printf 'MSS Configurator\tPending\tPending\tNot-Verified\n'
    printf 'FlashPro Express\tPending\tPending\tNot-Detected\n'
    printf 'RISC-V GCC\tPending\tPending\tNot-Detected\n'
    printf 'Device Tree Compiler\tPending\tPending\tNot-Detected\n'
    printf 'Picocom\tPending\tPending\tNot-Detected\n'
    printf 'HSS\tPending\tPending\tNot-Verified\n'
    printf 'Linux target image\tPending\tPending\tNot-Verified\n'
    printf 'Discovery reference design\tv2026.10 planned\tPending\tNot-Verified\n'
} > 01_environment/manifests/toolchain.tsv

# Create engineering development log.
cat > docs/development/DEVELOPMENT_LOG.md <<'DEVLOG'
# SafeSlot-PF Development Log

## Session 001 - 9 December 2026

### Objectives

- Inspect host system.
- Establish permanent project workspace.
- Preserve initial project evidence.
- Prepare version control and environment records.

### Completed Checks

- Host system inspected.
- Project directory hierarchy created.
- System information report copied.
- SHA-256 integrity check passed.
- License directory permissions verified as 700.
- Master project planning PDF placed in workspace.

### Current Risks

- Limited physical RAM.
- Ubuntu point-release compatibility not yet confirmed.
- Libero license not yet verified.
- FPGA reference design not yet built.
- Hardware verification pending.

### Evidence

- 01_environment/system_info/SafeSlot-PF_system_info.txt
- 01_environment/manifests/system_info.sha256
- 00_admin/planning/SafeSlot-PF_Full_Plan_and_Progress_Tracker.pdf

### Next Action

Complete workspace configuration and Git verification.
Prepare system dependencies after workspace approval.
DEVLOG

# Create technical decision log.
cat > docs/decisions/DECISION_LOG.md <<'DECISIONS'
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
DECISIONS

# Create reusable project environment.
cat > scripts/setup/env.sh <<'ENV'
#!/usr/bin/env bash

export SAFESLOT_ROOT="$(
    cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd
)"

export SAFESLOT_RTL="$SAFESLOT_ROOT/rtl"
export SAFESLOT_SIM="$SAFESLOT_ROOT/sim"
export SAFESLOT_FPGA="$SAFESLOT_ROOT/fpga"
export SAFESLOT_SW="$SAFESLOT_ROOT/sw"
export SAFESLOT_TOOLS="$SAFESLOT_ROOT/03_tools"
export SAFESLOT_LOGS="$SAFESLOT_ROOT/logs"
export SAFESLOT_RESULTS="$SAFESLOT_ROOT/results"
export SAFESLOT_DOWNLOADS="$SAFESLOT_ROOT/02_downloads"

echo "SafeSlot-PF environment loaded."
echo "Project root: $SAFESLOT_ROOT"
ENV

# Verify script syntax.
bash -n scripts/setup/env.sh

chmod 700 03_tools/licenses

echo
echo "Workspace configuration files created successfully."
echo "Git initialization is the next step."
