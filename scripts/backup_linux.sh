#!/bin/bash

SOURCE="$HOME/assignment/linux"
BACKUP_DIR="$HOME/assignment/backups"
TIMESTAMP=$(date +%Y-%m-%d-%H%M)

if [ ! -d "$SOURCE" ]; then
    echo "Error: Source folder does not exist."
    exit 1
fi

mkdir -p "$BACKUP_DIR"

tar -czf "$BACKUP_DIR/linux-$TIMESTAMP.tar.gz" -C "$HOME/assignment" linux

echo "Backup created successfully: linux-$TIMESTAMP.tar.gz"
