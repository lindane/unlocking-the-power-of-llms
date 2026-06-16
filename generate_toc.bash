#!/usr/bin/env bash
# Generate / update the TOC in README.md using markdown-toc.
# Install: npm install --global markdown-toc
# Source:  https://github.com/jonschlinkert/markdown-toc

set -euo pipefail

# Locate the repository root (the directory that contains this script).
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
README="${SCRIPT_DIR}/README.md"

if ! command -v markdown-toc &>/dev/null; then
  echo "error: markdown-toc is not installed." >&2
  echo "Install it with:  npm install --global markdown-toc" >&2
  exit 1
fi

if [ ! -f "$README" ]; then
  echo "error: README.md not found at ${README}" >&2
  exit 1
fi

markdown-toc -i "$README"
