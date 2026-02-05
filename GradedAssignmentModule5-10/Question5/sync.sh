#!/usr/bin/env bash
# Compare two directories: list unique files and compare common ones.

set -euo pipefail

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 dirA dirB"
    exit 1
fi

dirA=$1
dirB=$2

if [ ! -d "$dirA" ]; then
    echo "Error: '$dirA' is not a directory"
    exit 1
fi

if [ ! -d "$dirB" ]; then
    echo "Error: '$dirB' is not a directory"
    exit 1
fi

# Build sorted lists of relative file paths (files only)
listA=$(mktemp)
listB=$(mktemp)

trap 'rm -f "$listA" "$listB"' EXIT

find "$dirA" -type f -printf '%P\n' | sort > "$listA"
find "$dirB" -type f -printf '%P\n' | sort > "$listB"

echo "=== Files only in $dirA ==="
comm -23 "$listA" "$listB" || true

echo
echo "=== Files only in $dirB ==="
comm -13 "$listA" "$listB" || true

echo
echo "=== Files present in both (content comparison) ==="

# Common files (same relative path in both)
while IFS= read -r relpath; do
    fileA="$dirA/$relpath"
    fileB="$dirB/$relpath"

    if cmp -s "$fileA" "$fileB"; then
        echo "[MATCH]    $relpath"
    else
        echo "[DIFFERS]  $relpath"
        # Optional: uncomment to see a brief diff
        # diff -q "$fileA" "$fileB"
    fi
done < <(comm -12 "$listA" "$listB")
