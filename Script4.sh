#!/bin/bash
# Script 4: Log File Analyzer
# Author: Hardik | Course: Open Source Software

LOGFILE=$1
KEYWORD=${2:-"error"}   # Default keyword is 'error'
COUNT=0

# --- Check if file exists ---
if [ ! -f "$LOGFILE" ]; then
    echo "Error: File $LOGFILE not found."
    exit 1
fi

# --- Do-while style retry if file is empty ---
ATTEMPTS=0
MAX_ATTEMPTS=3

while [ ! -s "$LOGFILE" ] && [ $ATTEMPTS -lt $MAX_ATTEMPTS ]; do
    echo "File is empty. Retrying in 2 seconds... (Attempt $((ATTEMPTS+1)))"
    sleep 2
    ATTEMPTS=$((ATTEMPTS + 1))
done

if [ ! -s "$LOGFILE" ]; then
    echo "File is still empty after $MAX_ATTEMPTS attempts. Exiting."
    exit 1
fi

# --- Read file line by line ---
while IFS= read -r LINE; do
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"

# --- Output summary ---
echo "=========================================="
echo " Log Analysis Summary"
echo "=========================================="
echo "File      : $LOGFILE"
echo "Keyword   : $KEYWORD"
echo "Occurrences: $COUNT"
echo "------------------------------------------"

# --- Last 5 matching lines ---
echo "Last 5 matching lines:"
grep -i "$KEYWORD" "$LOGFILE" | tail -n 5

echo "=========================================="