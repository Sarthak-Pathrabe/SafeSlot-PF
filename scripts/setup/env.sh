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
