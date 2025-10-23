#!/bin/bash

# Check if source directory is provided
if [ $# -ne 1 ]; then
    echo "Usage: $0 <source_directory>"
    exit 1
fi

SOURCE_DIR="$1"

# Check if source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source directory $SOURCE_DIR does not exist"
    exit 1
fi

# Create timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

# Create destination directory name with timestamp
DEST_DIR="backup_$TIMESTAMP"

# Create the backup directory
mkdir -p "$DEST_DIR"

# Copy the source directory to the backup directory
cp -r "$SOURCE_DIR" "$DEST_DIR/"

echo "Backup completed: $SOURCE_DIR -> $DEST_DIR/"