#!/usr/bin/env bash
# ./disk-alert.sh [порог] — проверяет заполненность /.
# Коды выхода: 0 — OK, 1 — порог превышен, 2 — неверный аргумент.

set -euo pipefail

LIMIT="${1:-80}"

if [[ ! "$LIMIT" =~ ^[0-9]+$ ]]; then
  echo "Limit is not a number." >&2
  exit 2
fi

LIMIT=$((10#$LIMIT))

if (( LIMIT > 100 )); then
  echo "Limit must be 0-100." >&2
  exit 2
fi

USAGE="$(df -P / | awk 'NR==2 {print $5}')"
USAGE="${USAGE%\%}"

if (( USAGE > LIMIT )); then
  echo "WARNING: диск / заполнен на ${USAGE}% (порог ${LIMIT}%)"
  exit 1
fi

echo "OK: диск / заполнен на ${USAGE}% (порог ${LIMIT}%)"
