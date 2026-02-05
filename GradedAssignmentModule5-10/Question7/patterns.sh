#!/bin/bash

# Check input file
if [ $# -ne 1 ]; then
    echo "Usage: $0 <inputfile>"
    exit 1
fi

input="$1"

# Output files
vowels_file="vowels.txt"
consonants_file="consonants.txt"
mixed_file="mixed.txt"

# Clear old output
> "$vowels_file"
> "$consonants_file"
> "$mixed_file"

# Process each word
tr ' ' '\n' < "$input" | tr -cd 'A-Za-z\n' | while read -r word; do
    # Convert to lowercase for pattern checks
    lower=$(echo "$word" | tr 'A-Z' 'a-z')

    # Skip empty lines
    [ -z "$lower" ] && continue

    if [[ "$lower" =~ ^[aeiou]+$ ]]; then
        echo "$word" >> "$vowels_file"

    elif [[ "$lower" =~ ^[bcdfghjklmnpqrstvwxyz]+$ ]]; then
        echo "$word" >> "$consonants_file"

    elif [[ "$lower" =~ ^[bcdfghjklmnpqrstvwxyz][a-z]*$ ]] \
         && [[ "$lower" =~ [aeiou] ]] \
         && [[ "$lower" =~ [bcdfghjklmnpqrstvwxyz] ]]; then
        echo "$word" >> "$mixed_file"
    fi
done
