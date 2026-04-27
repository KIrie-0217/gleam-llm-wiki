#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

echo "Updating raw sources (git submodules)..."
git submodule update --remote --merge

echo "Done. Raw sources are up to date."
echo "Run 'git diff raw/' to see what changed."
