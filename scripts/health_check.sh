#!/bin/bash
# health_check.sh - basic L1 health check for a web server
# Usage: ./health_check.sh [service] [port]
# Example: ./health_check.sh httpd 80
# Cron (every 5 min): */5 * * * * /opt/support-scripts/health_check.sh >> /var/log/support/health.log 2>&1

SERVICE="${1:-httpd}"
PORT="${2:-80}"
DISK_LIMIT=80
MEM_LIMIT=85
ERROR_LOG="/var/log/httpd/error_log"
STATUS="OK"

echo "=== Health Check: $(date '+%Y-%m-%d %H:%M:%S') | host: $(hostname) ==="

# 1. Service status
if systemctl is-active --quiet "$SERVICE" 2>/dev/null; then
  echo "[OK]   Service $SERVICE is running"
else
  echo "[FAIL] Service $SERVICE is NOT running"
  STATUS="FAIL"
fi

# 2. Port listening
if ss -ltn 2>/dev/null | grep -q ":${PORT} "; then
  echo "[OK]   Port $PORT is listening"
else
  echo "[FAIL] Port $PORT is NOT listening"
  STATUS="FAIL"
fi

# 3. HTTP response
CODE=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 "http://localhost:${PORT}/" 2>/dev/null)
if [ "$CODE" = "200" ]; then
  echo "[OK]   HTTP response code: $CODE"
else
  echo "[FAIL] HTTP response code: ${CODE:-none}"
  STATUS="FAIL"
fi

# 4. Disk usage on /
DISK=$(df / --output=pcent 2>/dev/null | tail -1 | tr -dc '0-9')
if [ -n "$DISK" ] && [ "$DISK" -lt "$DISK_LIMIT" ]; then
  echo "[OK]   Disk usage: ${DISK}%"
else
  echo "[WARN] Disk usage: ${DISK:-unknown}% (limit ${DISK_LIMIT}%)"
  [ "$STATUS" = "OK" ] && STATUS="WARN"
fi

# 5. Memory usage
MEM=$(free | awk '/Mem:/ {printf "%d", $3/$2*100}')
if [ -n "$MEM" ] && [ "$MEM" -lt "$MEM_LIMIT" ]; then
  echo "[OK]   Memory usage: ${MEM}%"
else
  echo "[WARN] Memory usage: ${MEM:-unknown}% (limit ${MEM_LIMIT}%)"
  [ "$STATUS" = "OK" ] && STATUS="WARN"
fi

# 6. Errors in the web server log
if [ -f "$ERROR_LOG" ]; then
  ERRS=$(grep -ci "error" "$ERROR_LOG")
  echo "[INFO] Errors found in $ERROR_LOG: $ERRS"
else
  echo "[INFO] Error log not found: $ERROR_LOG"
fi

echo "OVERALL STATUS: $STATUS"
[ "$STATUS" = "FAIL" ] && exit 1
exit 0
