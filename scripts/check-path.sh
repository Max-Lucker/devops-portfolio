#!/usr/bin/env bash
# Проверяет, что лежит по пути, переданному первым аргументом

set -euo pipefail

TARGET="$1"                          # $1 — первый аргумент скрипта

if [[ -z "$TARGET" ]]; then
echo "Использование: $0 <путь>"    # $0 — имя самого скрипта
exit 1                             # код ошибки
elif [[ -d "$TARGET" ]]; then

echo "$TARGET — это папка, внутри $(find "$TARGET" | wc -l) объектов"
elif [[ -f "$TARGET" ]]; then
echo "$TARGET — это файл, $(wc -l < "$TARGET") строк"
else
echo "$TARGET не существует"
exit 2
fi


