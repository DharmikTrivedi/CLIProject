#!/bin/bash

# Check if input file exists
if [ ! -f "input.txt" ]; then
    echo "input.txt not found"
    exit 1
fi

# Normalize text: convert to lowercase, replace non‑letters with newlines
WORDS=$(tr '[:upper:]' '[:lower:]' < input.txt | tr -c '[:alpha:]' '\n')

# Longest word
LONGEST=$(echo "$WORDS" | awk 'length > max { max = length; word = $0 } END { print word }')

# Shortest word (ignore empty lines)
SHORTEST=$(echo "$WORDS" | awk 'length > 0 && (min == 0 || length < min) { min = length; word = $0 } END { print word }')

# Average word length
AVG=$(echo "$WORDS" | awk 'length > 0 { total += length; count++ } END { if (count>0) printf "%.2f", total/count }')

# Total number of unique words
UNIQUE=$(echo "$WORDS" | grep -v '^$' | sort | uniq | wc -l)

echo "Longest word: $LONGEST"
echo "Shortest word: $SHORTEST"
echo "Average word length: $AVG"
echo "Total unique words: $UNIQUE"
