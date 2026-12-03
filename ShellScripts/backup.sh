#!/bin/bash
# Author: <Vidhi Kumari> (2601730140)
# Description: Creates a compressed backup archive of a given folder and logs the result.

if [ "$#" -lt 1 ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

SOURCE_FOLDER="$1"

if [ ! -d "$SOURCE_FOLDER" ]; then
  echo "Error: Folder '$SOURCE_FOLDER' does not exist."
  exit 1
fi

BACKUP_DIR="$HOME/developer-portfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${BACKUP_DIR}/${ARCHIVE_NAME}"
LOG_FILE="${BACKUP_DIR}/backup.log"

tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE_FOLDER")" "$(basename "$SOURCE_FOLDER")"

if [ $? -eq 0 ]; then
  ARCHIVE_SIZE=$(du -h "$ARCHIVE_PATH" | cut -f1)
  LOG_TIME=$(date +"%Y-%m-%d %H:%M:%S")
  echo "[$LOG_TIME] SUCCESS | File: $ARCHIVE_NAME | Size: $ARCHIVE_SIZE" >> "$LOG_FILE"
  echo "Backup created successfully: $ARCHIVE_NAME (Size: $ARCHIVE_SIZE)"
else
  LOG_TIME=$(date +"%Y-%m-%d %H:%M:%S")
  echo "[$LOG_TIME] FAILED | Source: $SOURCE_FOLDER" >> "$LOG_FILE"
  echo "Error: Backup failed."
  exit 1
fi
