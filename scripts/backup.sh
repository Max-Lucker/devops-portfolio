#!/usr/bin/env bash
# Бэкап папки с ротацией. Использование: ./backup.sh [что] [куда]
set -euo pipefail

SRC="${1:-/etc/nginx}"
DEST="${2:-$HOME/backups}"
KEEP_DAYS="${KEEP_DAYS:-7}"

mkdir -p "$DEST"
NAME="$(basename "$SRC")-$(date +%F-%H%M).tar.gz"
tar -czf "$DEST/$NAME" -C "$(dirname "$SRC")" "$(basename "$SRC")"
echo "$(date '+%F %T') создан $DEST/$NAME"

find "$DEST" -name "*.tar.gz" -mtime +"$KEEP_DAYS" -delete   # удалить старые

