#!/usr/bin/env bash
# Проверяет доступность адресов. Использование: ./healthcheck.sh url1 url2 ...
set -euo pipefail

URLS=("$@")                                  # все аргументы скрипта
if (( ${#URLS[@]} == 0 )); then              # ${#ARR[@]} — длина массива
  URLS=("https://example.com" "https://github.com" "http://localhost:9999")
fi

FAILED=0
for url in "${URLS[@]}"; do
  code=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 "$url" || true)
  if [[ "$code" == "200" ]]; then
    echo "OK    $url"
  else
    echo "FAIL  $url (код: ${code:-нет ответа})"
    FAILED=$((FAILED + 1))
  fi
done

echo "Недоступно: $FAILED из ${#URLS[@]}"
(( FAILED == 0 ))                            # код выхода: 0 если всё OK, иначе 1
