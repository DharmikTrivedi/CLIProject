#!/bin/bash

# Check for exactly one argument
if [ $# -ne 1 ]; then
    echo "Error: Exactly one argument is required."
    exit 1
fi

TARGET="$1"

# Check if the path exists
if [ ! -e "$TARGET" ]; then
    echo "Error: The specified path does not exist."
    exit 1
fi

# If it's a file
if [ -f "$TARGET" ]; then
    echo "File detected."
    wc "$TARGET"
    exit 0
fi

# If it's a directory
if [ -d "$TARGET" ]; then
    echo "Directory detected."

    # Count all files (not directories)
    total_files=$(find "$TARGET" -maxdepth 1 -type f | wc -l)

    # Count .txt files
    txt_files=$(find "$TARGET" -maxdepth 1 -type f -name "*.txt" | wc -l)

    echo "Total number of files: $total_files"
    echo "Number of .txt files: $txt_files"
    exit 0
fi

# If it's neither file nor directory
echo "Error: Argument must be a file or directory."
exit 1
