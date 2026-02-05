#!/bin/bash

# Check if directory argument is provided
if [ -z "$1" ]; then
    echo "Usage: $0 <directory>"
    exit 1
fi

TARGET_DIR="$1"
BACKUP_DIR="$TARGET_DIR/backup"

# Create backup directory if not exists
mkdir -p "$BACKUP_DIR"

echo "Script PID: $$"
echo "Moving files from: $TARGET_DIR"
echo "Backup directory: $BACKUP_DIR"
echo

# Loop through files
for file in "$TARGET_DIR"/*; do
    if [ -f "$file" ]; then
        mv "$file" "$BACKUP_DIR" &
        PID=$!
        echo "Started moving '$file' in background (PID: $PID)"
    fi
done

echo
echo "Waiting for all background processes to finish..."
wait
echo "All background tasks completed."
