#!/usr/bin/env bash
# Считает заходы на сайт. ./top-ips.sh <log> [N]
set -euo pipefail

TARGET="${1:-}"
COUNTER="${2:-5}"

if [[ -z "$TARGET" ]]; then
  echo "Usage: $0 <log> [N]." >&2
  exit 1
fi

if [[ ! -f "$TARGET" ]]; then
  echo "No Log file: $TARGET" >&2
  exit 2
fi


echo "Топ-$COUNTER IP в $TARGET:"
awk '{print $1}' "$TARGET" | sort -V | uniq -c | sort -rn | head -n "$COUNTER"
