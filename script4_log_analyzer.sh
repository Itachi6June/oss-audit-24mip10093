#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author: [Your Name] | Roll: [Your Roll Number]
# Course: Open Source Software | Chosen Software: VLC Media Player
# Description: Reads a log file line by line, counts occurrences
#              of a keyword, and prints a summary with the last
#              5 matching lines. Includes retry logic if file is empty.
# Usage: ./script4_log_analyzer.sh <logfile> [keyword]
# Example: ./script4_log_analyzer.sh /var/log/syslog error
# ============================================================

# --- Accept command-line arguments ---
LOGFILE=$1            # First argument: path to the log file
KEYWORD=${2:-"error"} # Second argument: keyword to search (default: "error")
COUNT=0               # Counter for matching lines

# --- Validate that a log file path was provided ---
if [ -z "$LOGFILE" ]; then
    echo "Usage: $0 <logfile> [keyword]"
    echo "Example: $0 /var/log/syslog error"
    exit 1
fi

# --- Check if the file exists ---
if [ ! -f "$LOGFILE" ]; then
    echo "Error: File '$LOGFILE' not found."
    exit 1
fi

echo "============================================================"
echo "               LOG FILE ANALYZER REPORT                    "
echo "============================================================"
echo "  Log File : $LOGFILE"
echo "  Keyword  : $KEYWORD"
echo "------------------------------------------------------------"

# --- Do-while style retry: if file is empty, try syslog as fallback ---
MAX_RETRIES=2
RETRY=0

# Check if the specified log file is empty (size 0)
while [ ! -s "$LOGFILE" ] && [ $RETRY -lt $MAX_RETRIES ]; do
    RETRY=$((RETRY + 1))
    echo "  Warning: '$LOGFILE' is empty. Retry $RETRY of $MAX_RETRIES..."

    # Fallback to syslog if the given file is empty
    FALLBACK="/var/log/syslog"
    if [ -f "$FALLBACK" ] && [ -s "$FALLBACK" ]; then
        echo "  Switching to fallback log: $FALLBACK"
        LOGFILE="$FALLBACK"
    else
        echo "  Fallback log also unavailable. Trying /var/log/kern.log..."
        LOGFILE="/var/log/kern.log"
    fi
done

# --- Final check after retries ---
if [ ! -s "$LOGFILE" ]; then
    echo "  No readable log file found after $MAX_RETRIES retries."
    exit 1
fi

echo "  Reading   : $LOGFILE"
echo "------------------------------------------------------------"

# --- While-read loop: read file line by line ---
# IFS= preserves leading/trailing whitespace; -r prevents backslash interpretation
while IFS= read -r LINE; do
    # If the line contains the keyword (case-insensitive), increment counter
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"

# --- Print summary ---
echo ""
echo "  SUMMARY"
echo "  -------"
echo "  Keyword '$KEYWORD' found $COUNT time(s) in $LOGFILE"
echo ""

# --- Print last 5 matching lines using grep + tail ---
echo "  LAST 5 LINES CONTAINING '$KEYWORD':"
echo "  -------------------------------------"
MATCHES=$(grep -i "$KEYWORD" "$LOGFILE" | tail -5)

if [ -n "$MATCHES" ]; then
    # Print each of the last 5 matching lines with indentation
    while IFS= read -r MATCH_LINE; do
        echo "  >> $MATCH_LINE"
    done <<< "$MATCHES"
else
    echo "  No lines matched keyword '$KEYWORD'."
fi

echo ""
echo "============================================================"
echo "  Analysis complete."
echo "============================================================"
