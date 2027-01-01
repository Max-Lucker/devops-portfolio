#!/usr/bin/env bash
# Ломает учебный сайт случайным способом. Запуск: sudo ./break.sh

set -euo pipefail

cp /etc/nginx/sites-available/app /etc/nginx/sites-available/app.orig 2>/dev/null || true
case $((RANDOM % 5)) in
  0) systemctl stop nginx ;;
  1) sed -i 's/listen 80;/listen 8081;/' /etc/nginx/sites-available/app; systemctl reload nginx ;;
  2) chmod 000 /var/www/html/index.html ;;
  3) pkill -f "http.server 8000" || true ;;
  4) sed -i 's/server_name _;/servr_name _;/' /etc/nginx/sites-available/app; systemctl restart nginx || true ;;
esac
echo "Сайт сломан. Найди причину: curl localhost/ и curl localhost/api/health"
