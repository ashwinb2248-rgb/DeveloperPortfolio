#!/bin/bash
# Author: Ashwin Baghel
# Creates a compressed, timestamped backup of a folder.
# Usage: ./backup.sh [folder]   (default: ~/DeveloperPortfolio)
SRC="${1:-$HOME/DeveloperPortfolio}"
DEST="$HOME/backups"
STAMP=$(date +%Y%m%d_%H%M%S)

if [ ! -d "$SRC" ]; then
  echo "Error: folder '$SRC' not found."
  exit 1
fi

mkdir -p "$DEST"
tar -czf "$DEST/backup_$STAMP.tar.gz" -C "$(dirname "$SRC")" "$(basename "$SRC")"
echo "Backup created: $DEST/backup_$STAMP.tar.gz"
ls -lh "$DEST/backup_$STAMP.tar.gz"
