#!/usr/bin/env bash
# system_info.sh - Generates a concise system health and profile summary.
set -euo pipefail

OUTPUT_FILE="${1:-}"

generate_report() {
  echo "=========================================="
  echo "  SYSTEM DIAGNOSTIC REPORT"
  echo "  Timestamp : $(date '+%Y-%m-%d %H:%M:%S %Z')"
  echo "=========================================="
  echo "Hostname    : $(hostname)"
  echo "User        : $(whoami)"
  echo "OS / Kernel : $(uname -s) $(uname -r) ($(uname -m))"
  echo "Uptime      : $(uptime | sed 's/^ *//')"
  echo "Shell       : ${SHELL:-unknown}"
  echo ""
  echo "--- Disk Usage (Root Filesystem) ---"
  df -h /
  echo ""
  echo "--- Installed Developer Tools ---"
  for cmd in git python3 bash curl; do
    if command -v "$cmd" >/dev/null 2>&1; then
      printf "  [OK] %-8s -> %s\n" "$cmd" "$(command -v "$cmd")"
    else
      printf "  [MISSING] %s\n" "$cmd"
    fi
  done
}

if [[ -n "$OUTPUT_FILE" ]]; then
  generate_report > "$OUTPUT_FILE"
  echo "Report saved to: $OUTPUT_FILE"
else
  generate_report
fi
