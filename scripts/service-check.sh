#!/usr/bin/env bash
# ./service-check.sh <служба> [служба …] — проверяет, работают ли службы.

set -euo pipefail

SERVICES=("$@")

if (( ${#SERVICES[@]} == 0 )); then
  echo "Usage: $0 <служба> [служба …]." >&2
  exit 1
fi

FAILED=0
for service in "${SERVICES[@]}"; do
  if systemctl is-active --quiet "$service"; then
    echo "$(date +"%F %T") OK $service"
  else
    echo "$(date +"%F %T") FAIL $service"
    FAILED=$((FAILED + 1))
  fi
done

echo "Недоступно: $FAILED из ${#SERVICES[@]}"
(( FAILED == 0 ))
