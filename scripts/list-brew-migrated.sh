#!/usr/bin/env bash
set -euo pipefail

# list-brew-migrated.sh
# List Homebrew formulas/casks from inventory that are currently installed.

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$HERE/.."
FORMULAS_FILE="$ROOT/brew-formulas.txt"
CASKS_FILE="$ROOT/brew-casks.txt"

if [ -f "$FORMULAS_FILE" ]; then
  echo "Installed formulas from $FORMULAS_FILE:"
  while IFS= read -r f || [[ -n "$f" ]]; do
    f_trimmed="$(echo "$f" | xargs)"
    [ -z "$f_trimmed" ] && continue
    if brew list --formula "$f_trimmed" >/dev/null 2>&1; then
      echo "  $f_trimmed"
    fi
  done < "$FORMULAS_FILE"
fi

if [ -f "$CASKS_FILE" ]; then
  echo "Installed casks from $CASKS_FILE:"
  while IFS= read -r c || [[ -n "$c" ]]; do
    c_trimmed="$(echo "$c" | xargs)"
    [ -z "$c_trimmed" ] && continue
    if brew list --cask "$c_trimmed" >/dev/null 2>&1; then
      echo "  $c_trimmed"
    fi
  done < "$CASKS_FILE"
fi
