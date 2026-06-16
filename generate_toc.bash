#!/usr/bin/env bash
set -euo pipefail

# Resolve README.md relative to this script's directory,
# so the script works regardless of the caller's working directory.
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
README="$SCRIPT_DIR/README.md"

# Ensure markdown-toc is installed.
# Install with: npm install --global markdown-toc
# https://github.com/jonschlinkert/markdown-toc
if ! command -v markdown-toc &>/dev/null; then
  echo "Error: markdown-toc is not installed." >&2
  echo "Install it with: npm install --global markdown-toc" >&2
  exit 1
fi

markdown-toc -i "$README"
