# SysGuard - Linux Administration & Automation Toolkit
Menu-driven Bash toolkit for health monitoring, backups and log analysis.

**Author:** Khushi Acharya | **Roll No:** 2601940064 | **Programme:** MCA AI & ML

## Modules
| Script | Purpose |
|---|---|
| health_check.sh | CPU, memory, disk, uptime, top processes + threshold alerts (80%) |
| backup_manager.sh | Timestamped .tar.gz backup, integrity verification, keeps latest N backups |
| log_report.sh | Counts ERROR/WARNING/INFO, error rate, lists entries |
| sysguard.sh | Main menu; option 4 saves a full report in reports/ |

## How to run
chmod +x *.sh
./sysguard.sh

Run modules individually:
./health_check.sh
./backup_manager.sh sample_data backup_storage 3
./log_report.sh sample_logs/system.log sample_logs/auth.log

## Folders
sample_data/ (backup input), sample_logs/ (test logs), backup_storage/ (archives), reports/ (saved reports)

## Testing
Valid backup, missing source, missing log file, empty log, invalid menu option, bash -n syntax check.
