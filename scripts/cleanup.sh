#!/usr/bin/env bash
#./cleanup.sh <папка> [дней] — находит файлы *.log старше N дней.

set -euo pipefail

TARGET="${1:-}"
DAYS="${2:-7}"
DELETE="${DELETE:-0}"

if [[ -z "$TARGET" ]]; then
  echo "Usage: $0 <directory> [дней]." >&2
  exit 1
fi

if [[ ! -d "$TARGET" ]]; then
  echo "Usage: $0 <directory>: $TARGET" >&2
  exit 2
fi

COUNT=$(find "$TARGET" -type f -name '*.log' -mtime +"${DAYS}" | wc -l)

if [[ "$DELETE" == "1" ]]; then
  find "$TARGET" -type f -name '*.log' -mtime +"${DAYS}" -delete
  echo "Удалено файлов: ${COUNT}."

else
 find "$TARGET" -type f -name '*.log' -mtime +"${DAYS}"
 echo "Найдено файлов: $COUNT (сухой прогон, ничего не удалено)"

fi
