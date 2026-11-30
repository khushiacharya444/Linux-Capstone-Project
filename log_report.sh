#!/bin/bash
# Usage: ./log_report.sh file1.log [file2.log ...]
echo "=========================================="
echo "          SYSGUARD LOG REPORT"
echo "=========================================="
[ $# -ge 1 ] || { echo "Usage: $0 logfile..."; exit 1; }
for F in "$@"; do
  if [ ! -f "$F" ]; then echo "Error: '$F' not found."; continue; fi
  T=$(wc -l < "$F")
  E=$(grep -ic "error" "$F"); W=$(grep -ic "warning" "$F"); I=$(grep -ic "info" "$F")
  echo ""
  echo "File     : $F"
  echo "Lines    : $T   ERROR: $E   WARNING: $W   INFO: $I"
  if [ "$T" -gt 0 ]; then
    echo "Error rate: $(awk -v e=$E -v t=$T 'BEGIN{printf "%.1f", e/t*100}')%"
    [ "$E" -gt 0 ] && { echo "-- Errors --"; grep -in "error" "$F"; }
    [ "$W" -gt 0 ] && { echo "-- Warnings --"; grep -in "warning" "$F"; }
    echo "-- Last 2 entries --"; tail -n 2 "$F"
  else
    echo "(log file is empty)"
  fi
done
echo ""
echo "LOG REPORT COMPLETED"
