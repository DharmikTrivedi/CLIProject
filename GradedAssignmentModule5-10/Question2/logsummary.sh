#!/bin/bash

# -----------------------------
# Validate input
# -----------------------------
if [ $# -ne 1 ]; then
    echo "Usage: $0 <logfile>"
    exit 1
fi

LOGFILE="$1"

# Check file exists
if [ ! -f "$LOGFILE" ]; then
    echo "Error: File '$LOGFILE' does not exist."
    exit 1
fi

# Check file is readable
if [ ! -r "$LOGFILE" ]; then
    echo "Error: File '$LOGFILE' is not readable."
    exit 1
fi

# -----------------------------
# Process log file
# -----------------------------

# Total entries
TOTAL=$(wc -l < "$LOGFILE")

# Count INFO, WARNING, ERROR
INFO_COUNT=$(grep -c " INFO " "$LOGFILE")
WARNING_COUNT=$(grep -c " WARNING " "$LOGFILE")
ERROR_COUNT=$(grep -c " ERROR " "$LOGFILE")

# Most recent ERROR message
LAST_ERROR=$(grep " ERROR " "$LOGFILE" | tail -n 1)

# -----------------------------
# Generate report file
# -----------------------------
DATE=$(date +%Y%m%d)
REPORT="logsummary_${DATE}.txt"

{
    echo "Log Summary Report - $DATE"
    echo "---------------------------"
    echo "Total log entries: $TOTAL"
    echo "INFO messages: $INFO_COUNT"
    echo "WARNING messages: $WARNING_COUNT"
    echo "ERROR messages: $ERROR_COUNT"
    echo
    echo "Most recent ERROR message:"
    if [ -n "$LAST_ERROR" ]; then
        echo "$LAST_ERROR"
    else
        echo "No ERROR messages found."
    fi
} > "$REPORT"

echo "Report generated: $REPORT"
