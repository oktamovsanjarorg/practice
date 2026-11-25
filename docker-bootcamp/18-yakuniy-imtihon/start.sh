#!/usr/bin/env bash
cd "$(dirname "$0")" || exit 1
if [ -d ish ]; then
  read -rp "ish/ papkasi bor. Qaytadan boshlaysanmi? (o'zgarishlar o'chadi) [y/N] " a
  [ "$a" = y ] || exit 0
  (cd ish && docker compose down -v >/dev/null 2>&1); rm -rf ish
fi
cp -r shablon ish && cp TICKET.md ish/
echo "🚨 Muammoli stack ish/ papkasida. Boshlash:"
echo "   cd $(pwd)/ish && docker compose up -d --build"
echo "   Ticket: ish/TICKET.md · Tekshirish: ./bootcamp.sh verify 18"
