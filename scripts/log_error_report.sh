#!/bin/bash
# log_error_report.sh - summarize errors from a log file
# Usage: ./log_error_report.sh [logfile] [lines]
LOGFILE="${1:-/var/log/httpd/error_log}"
LINES="${2:-10}"

if [ ! -f "$LOGFILE" ]; then
  echo "Log file not found: $LOGFILE"
  exit 1
fi

echo "=== Error report for $LOGFILE ($(date '+%F %T')) ==="
echo "Total lines      : $(wc -l < "$LOGFILE")"
echo "ERROR count      : $(grep -ci 'error' "$LOGFILE")"
echo "WARN count       : $(grep -ci 'warn' "$LOGFILE")"
echo
echo "--- Last $LINES error lines ---"
grep -i 'error' "$LOGFILE" | tail -n "$LINES"
