#!/bin/bash
SOURCE="$HOME/assignment/linux"
BACKUP_DIR="$HOME/assignment/backups"
TIMESTAMP=$(date +%F-%H%M)

if [ ! -d "$SOURCE" ]; then
    echo "ERROR: Source directory does not exist: $SOURCE" >&2
    exit 1
fi

mkdir -p "$BACKUP_DIR"
ARCHIVE="$BACKUP_DIR/linux-$TIMESTAMP.tar.gz"
if tar -czf "$ARCHIVE" -C "$HOME/assignment" linux; then
    echo "Backup created: $ARCHIVE"
else
    echo "ERROR: Backup failed" >&2
    exit 1
fi

