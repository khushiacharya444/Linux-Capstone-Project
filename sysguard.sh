#!/bin/bash
cd "$(dirname "$0")" || exit 1
mkdir -p reports
menu() {
  echo "=========================================="
  echo "     SYSGUARD - LINUX ADMIN TOOLKIT"
  echo "=========================================="
  echo " 1) Health Check"
  echo " 2) Backup a Directory"
  echo " 3) Analyze a Log File"
  echo " 4) Full Report (saved to reports/)"
  echo " 5) Exit"
  echo "=========================================="
}
while true; do
  menu
  read -p "Choose [1-5]: " c
  case $c in
    1) ./health_check.sh ;;
    2) read -p "Source directory: " s; read -p "Destination directory: " d
       ./backup_manager.sh "$s" "$d" ;;
    3) read -p "Log file path: " l; ./log_report.sh "$l" ;;
    4) R="reports/full_report_$(date +%Y%m%d_%H%M%S).txt"
       { ./health_check.sh; ./log_report.sh sample_logs/*.log; } | tee "$R"
       echo "Report saved: $R" ;;
    5) echo "Goodbye!"; break ;;
    *) echo "Invalid choice. Enter 1-5." ;;
  esac
  echo; read -p "Press Enter to continue..."; clear
done
