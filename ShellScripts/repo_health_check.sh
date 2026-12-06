#!/usr/bin/env bash
# repo_health_check.sh - Verifies repository structure, file counts, and git status.
set -euo pipefail

REPO_DIR="${1:-$(cd "$(dirname "$0")/.." && pwd)}"

if [[ ! -d "$REPO_DIR" ]]; then
  echo "Error: Directory '$REPO_DIR' not found." >&2
  exit 1
fi

echo "Checking repository at: $REPO_DIR"
echo "------------------------------------------"

REQUIRED_DIRS=("Linux" "ShellScripts" "API" "Portfolio" "Screenshots")
for dir in "${REQUIRED_DIRS[@]}"; do
  if [[ -d "$REPO_DIR/$dir" ]]; then
    FILE_COUNT=$(find "$REPO_DIR/$dir" -maxdepth 1 -type f | wc -l | tr -d ' ')
    printf "  [PASS] %-14s (%s files)\n" "$dir/" "$FILE_COUNT"
  else
    printf "  [FAIL] %-14s (missing)\n" "$dir/"
  fi
done

if [[ -f "$REPO_DIR/README.md" ]]; then
  echo "  [PASS] README.md"
else
  echo "  [FAIL] README.md (missing)"
fi

echo "------------------------------------------"
if git -C "$REPO_DIR" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  BRANCH=$(git -C "$REPO_DIR" rev-parse --abbrev-ref HEAD 2>/dev/null || echo "unborn")
  echo "Git Branch: $BRANCH"
  git -C "$REPO_DIR" status --short
else
  echo "Git Status: Not initialized as a git repository yet."
fi
