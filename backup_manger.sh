#!/bin/bash
# Usage: ./backup_manager.sh source_dir dest_dir [keep_count]
echo "=========================================="
echo "          SYSGUARD BACKUP MANAGER"
echo "=========================================="
if [ $# -lt 2 ]; then
  echo "Usage: $0 source_dir dest_dir [keep_count]"; exit 1
fi
SRC="${1%/}"; DEST="$2"; KEEP="${3:-5}"
[ -d "$SRC" ] || { echo "Error: source '$SRC' does not exist."; exit 1; }
[ -n "$(ls -A "$SRC")" ] || { echo "Error: source '$SRC' is empty."; exit 2; }
mkdir -p "$DEST" || { echo "Error: cannot create '$DEST'"; exit 3; }

FILE="$DEST/backup_$(basename "$SRC")_$(date +%Y%m%d_%H%M%S).tar.gz"
if tar -czf "$FILE" -C "$(dirname "$SRC")" "$(basename "$SRC")"; then
  echo "Backup created : $FILE"
  echo "Size           : $(du -h "$FILE" | cut -f1)"
else
  echo "Backup FAILED"; exit 4
fi
if tar -tzf "$FILE" >/dev/null 2>&1; then
  echo "Verification   : PASSED ($(tar -tzf "$FILE" | wc -l) entries)"
else
  echo "Verification   : FAILED"; exit 5
fi
COUNT=$(ls -1 "$DEST"/backup_*.tar.gz | wc -l)
if [ "$COUNT" -gt "$KEEP" ]; then
  ls -1t "$DEST"/backup_*.tar.gz | tail -n +$((KEEP+1)) | while read -r old; do
    rm -f "$old"; echo "Old backup removed: $old"
  done
fi
echo "Backups stored : $(ls -1 "$DEST"/backup_*.tar.gz | wc -l) (keeping latest $KEEP)"
echo "BACKUP COMPLETED"
