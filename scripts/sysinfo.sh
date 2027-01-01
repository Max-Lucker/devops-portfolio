#!/usr/bin/env bash
# Сводка о сервере: пользователь, время, диск, память, процессы. Использование: ./sysinfo.sh

set -euo pipefail

NAME=$(whoami)
SERVER=$(hostname)
TIME=$(date +"%F %T")
WORK_TIME=$(uptime --pretty)
DISK=$(df -h / | awk 'NR==2 {print $5}')
RAM_FREE=$(free -h | awk '/Mem/ {print $7}')
PROCESS=$(ps aux --no-headers | wc -l)

echo "User: $NAME"
echo "Server: $SERVER"
echo "Time: $TIME"
echo "Working: $WORK_TIME"
echo "Disk: $DISK"
echo "Ram free: $RAM_FREE"
echo "Processes: $PROCESS"

