#!/bin/bash
# Локальный запуск «Урании» в браузере.
# На Mac: открой http://localhost:8137 и «Установи» из браузера.
# На телефоне (та же Wi-Fi): открой http://<IP-мака>:8137 и «На экран Домой».
set -e
cd "$(dirname "$0")"
PORT=8137
IP=$(ipconfig getifaddr en0 2>/dev/null || echo "IP-мака")
echo "──────────────────────────────────────────────"
echo "  Урания — веб-версия"
echo "  На этом Mac:      http://localhost:$PORT"
echo "  На телефоне:      http://$IP:$PORT   (та же сеть Wi-Fi)"
echo "  Останов: Ctrl+C"
echo "──────────────────────────────────────────────"
python3 -m http.server "$PORT"
