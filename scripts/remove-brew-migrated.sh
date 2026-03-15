#!/usr/bin/env bash
set -euo pipefail

# remove-brew-migrated.sh
# Safely remove Homebrew formulas and casks listed in brew-formulas.txt
# and brew-casks.txt that are managed by Nix. Dry-run by default.
# Use --apply to actually perform uninstalls.

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$HERE/.."
FORMULAS_FILE="$ROOT/brew-formulas.txt"
CASKS_FILE="$ROOT/brew-casks.txt"

APPLY=0
while [[ $# -gt 0 ]]; do
  case "$1" in
    --apply) APPLY=1; shift ;;
    -h|--help)
      cat <<EOF
Usage: $0 [--apply]

  --apply   Actually uninstall listed formulas/casks. Without this flag
            the script will only show what would be removed.
  -h, --help  Show this help message.
EOF
      exit 0
      ;;
    *) echo "Unknown argument: $1"; exit 2 ;;
  esac
done

echo "Using Homebrew inventory from: $FORMULAS_FILE and $CASKS_FILE"

if [ ! -f "$FORMULAS_FILE" ] && [ ! -f "$CASKS_FILE" ]; then
  echo "No inventory files found. Abort." >&2
  exit 1
fi

echo "Checking formulas..."
if [ -f "$FORMULAS_FILE" ]; then
  while IFS= read -r f || [[ -n "$f" ]]; do
    f_trimmed="$(echo "$f" | xargs)"
    [ -z "$f_trimmed" ] && continue
    if brew list --formula "$f_trimmed" >/dev/null 2>&1; then
      if [ "$APPLY" -eq 1 ]; then
        echo "Uninstalling formula: $f_trimmed"
        brew uninstall --formula "$f_trimmed"
      else
        echo "Would uninstall formula: $f_trimmed"
      fi
    fi
  done < "$FORMULAS_FILE"
fi

echo "Checking casks..."
if [ -f "$CASKS_FILE" ]; then
  while IFS= read -r c || [[ -n "$c" ]]; do
    c_trimmed="$(echo "$c" | xargs)"
    [ -z "$c_trimmed" ] && continue
    if brew list --cask "$c_trimmed" >/dev/null 2>&1; then
      if [ "$APPLY" -eq 1 ]; then
        echo "Uninstalling cask: $c_trimmed"
        brew uninstall --cask "$c_trimmed"
      else
        echo "Would uninstall cask: $c_trimmed"
      fi
    fi
  done < "$CASKS_FILE"
fi

echo "Done."
