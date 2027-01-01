#!/usr/bin/env bash
set -euo pipefail

cd /nope                 # этой папки нет
echo "Удаляю всё в текущей папке..."   # без set -e скрипт ДОЙДЁТ сюда
