#!/usr/bin/env bash
# Author: Sarthak Duhan

if [ -z "$1" ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

if [ ! -d "$1" ]; then
  echo "Error: Directory '$1' does not exist."
  exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"

tar -czf "$ARCHIVE" -C "$(dirname "$1")" "$(basename "$1")"
SIZE=$(du -h "$ARCHIVE" | awk '{print $1}')

echo "Backup created successfully: $ARCHIVE (Size: $SIZE)"
echo "$(date '+%Y-%m-%d %H:%M:%S') | SUCCESS | $ARCHIVE | Size: $SIZE" >> "$BACKUP_DIR/backup.log"
