#!/usr/bin/env bash
# backup_directory.sh - Creates a timestamped .tar.gz archive of a given directory.
set -euo pipefail

usage() {
  echo "Usage: $0 <source_directory> [destination_directory]"
  exit 1
}

if [[ $# -lt 1 ]]; then
  usage
fi

SOURCE_DIR="$1"
DEST_DIR="${2:-./backups}"

if [[ ! -d "$SOURCE_DIR" ]]; then
  echo "Error: Source directory '$SOURCE_DIR' does not exist." >&2
  exit 1
fi

mkdir -p "$DEST_DIR"

BASE_NAME="$(basename "$SOURCE_DIR")"
TIMESTAMP="$(date '+%Y%m%d_%H%M%S')"
ARCHIVE_PATH="$DEST_DIR/${BASE_NAME}_backup_${TIMESTAMP}.tar.gz"

tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE_DIR")" "$BASE_NAME"
echo "Backup created successfully: $ARCHIVE_PATH"
ls -lh "$ARCHIVE_PATH"
