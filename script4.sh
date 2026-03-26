#!/bin/bash
# Script 4: Log File Analyzer
# Author: Garima
# Usage: ./script4.sh /var/log/syslog

# Assigning command line arguments [cite: 166, 170]
LOGFILE=$1
KEYWORD=${2:-"error"} # Default keyword is 'error' [cite: 171, 173]
COUNT=0

# Check if the log file exists [cite: 174]
if [ ! -f "$LOGFILE" ]; then
    echo "Error: File $LOGFILE not found." [cite: 176]
    exit 1
fi

echo "--- Starting Log Analysis on $LOGFILE ---"

# Using a while-read loop to process the file line by line [cite: 165, 177, 178]
while IFS= read -r LINE; do
    # Case-insensitive search for the keyword [cite: 179]
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1)) [cite: 181]
    fi
done < "$LOGFILE" [cite: 182]

echo "Summary: Keyword '$KEYWORD' found $COUNT times." [cite: 183]
echo "--- Last 5 occurrences ---"
grep -i "$KEYWORD" "$LOGFILE" | tail -n 5 [cite: 184]
