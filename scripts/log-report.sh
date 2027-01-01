#!/usr/bin/env bash
# Отчёт по access-логу Nginx. Использование: ./log-report.sh [путь к логу]
set -euo pipefail

LOG="${1:-/var/log/nginx/access.log}"
[[ -r "$LOG" ]] || { echo "Не могу прочитать $LOG (может, нужен sudo?)"; exit 1; }

TOTAL=$(wc -l < "$LOG")
ERRORS=$(awk '$9 >= 400' "$LOG" | wc -l)

echo "Всего запросов: $TOTAL"
echo "Ошибок (4xx/5xx): $ERRORS"
awk -v t="$TOTAL" -v e="$ERRORS" 'BEGIN { if (t > 0) printf "Доля ошибок: %.1f%%\n", e / t * 100 }'
echo
echo "Топ-5 IP:"
awk '{print $1}' "$LOG" | sort | uniq -c | sort -rn | head -5
echo
echo "Топ-5 путей:"
awk '{print $7}' "$LOG" | sort | uniq -c | sort -rn | head -5
echo
echo "Статусы:"
awk '{print $9}' "$LOG" | sort | uniq -c | sort -rn


