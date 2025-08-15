#!/bin/bash

# Simple file snapshot tool - outputs to stdout for flexible piping
# Usage: ./file_snapshot.sh <directory>

if [ -z "$1" ]; then
  echo "Usage: $0 <directory>" >&2
  echo "Example: $0 _build > before.txt" >&2
  exit 1
fi

dir="$1"

if [ ! -d "$dir" ]; then
  echo "Error: Directory '$dir' does not exist" >&2
  exit 1
fi

# Header with timestamp
echo "# Snapshot: $(date '+%Y-%m-%d %H:%M:%S')"
echo "# Directory: $dir"
echo "# Format: MD5_HASH | MODIFICATION_TIME | SIZE_BYTES | FILE_PATH"
echo "---"

# Find all files and output their metadata in deterministic order
find "$dir" -type f 2>/dev/null | sort | while read -r file; do
  # Get file metadata using GNU stat
  mtime=$(stat -c "%y" "$file" 2>/dev/null | cut -d. -f1)
  size=$(stat -c "%s" "$file" 2>/dev/null)

  # Calculate MD5 hash
  if command -v md5sum >/dev/null 2>&1; then
    hash=$(md5sum "$file" 2>/dev/null | cut -d' ' -f1)
  elif command -v md5 >/dev/null 2>&1; then
    # Fallback for macOS without md5sum
    hash=$(md5 -q "$file" 2>/dev/null)
  else
    hash="NO_HASH"
  fi

  # Get relative path by removing the directory prefix
  # Use parameter expansion to remove the directory prefix
  relative_path="${file#$dir/}"
  # If the file is the directory itself, use basename
  if [ "$relative_path" = "$file" ]; then
    relative_path="${file#$dir}"
  fi
  
  # Output in deterministic format with relative path
  printf "%s | %s | %10s | %s\n" "$hash" "$mtime" "$size" "$relative_path"
done

