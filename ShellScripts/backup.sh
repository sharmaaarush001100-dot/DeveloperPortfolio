#!/bin/bash
# Author: Aarush Sharma, 2601730129
if [ -z "$1" ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi
if [ ! -d "$1" ]; then
  echo "Error: folder not found: $1"
  exit 1
fi
BACKUP_DIR=~/DeveloperPortfolio_Backups
mkdir -p "$BACKUP_DIR"
TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"
tar -czf "$BACKUP_FILE" -C "$(dirname "$1")" "$(basename "$1")"
SIZE=$(du -h "$BACKUP_FILE" | cut -f1)
echo "Backup created successfully: $BACKUP_FILE"
echo "Size: $SIZE"
echo "$(date '+%Y-%m-%d %H:%M:%S') - $BACKUP_FILE ($SIZE)" >> "$BACKUP_DIR/backup.log"
