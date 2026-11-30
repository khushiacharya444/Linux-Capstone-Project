#!/bin/bash
CPU_LIMIT=80; MEM_LIMIT=80; DISK_LIMIT=80

echo "=========================================="
echo "        SYSGUARD HEALTH CHECK"
echo "  Host: $(hostname)   Date: $(date '+%d-%m-%Y %H:%M:%S')"
echo "=========================================="

CPU_IDLE=$(top -bn1 | grep "Cpu(s)" | sed 's/.*, *\([0-9.]*\) id.*/\1/')
CPU_USED=$(awk -v i="$CPU_IDLE" 'BEGIN{printf "%.1f", 100-i}')
MEM_USED=$(free | awk '/Mem:/ {printf "%.1f", $3/$2*100}')
DISK_USED=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')

echo "CPU Usage     : ${CPU_USED}%"
echo "Memory Usage  : ${MEM_USED}%"
echo "Disk Usage(/) : ${DISK_USED}%"
echo "Uptime        : $(uptime -p)"
echo "Logged users  : $(who | wc -l)"
echo "------------------------------------------"
echo "Top 3 processes by memory:"
ps -eo pid,comm,%mem --sort=-%mem | head -4

check() {
  if awk -v v="$2" -v l="$3" 'BEGIN{exit !(v>l)}'; then
    echo "[ALERT] $1 usage ${2}% exceeds limit ${3}%"
    ALERTS=$((ALERTS+1))
  else
    echo "[ OK  ] $1 usage ${2}% within limit ${3}%"
  fi
}
ALERTS=0
echo "------------------------------------------"
check CPU "$CPU_USED" $CPU_LIMIT
check Memory "$MEM_USED" $MEM_LIMIT
check Disk "$DISK_USED" $DISK_LIMIT
echo "Total alerts: $ALERTS"
echo "HEALTH CHECK COMPLETED"
