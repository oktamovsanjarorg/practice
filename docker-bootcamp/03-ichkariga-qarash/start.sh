#!/usr/bin/env bash
docker rm -f bc03-mystery bc03-crashed >/dev/null 2>&1
code="$(head -c4 /dev/urandom | od -An -tx1 | tr -d ' \n' | tr a-f A-F)"
key="KEY-$(head -c3 /dev/urandom | od -An -tu1 | tr -s ' ' '-' | sed 's/^-//;s/-$//')"
docker run -d --name bc03-mystery -e MISSION_KEY="$key" -e APP_MODE=secret alpine \
  sh -c "mkdir -p /var/secret && echo $code > /var/secret/code.txt && echo 'Agent ishga tushdi. Kod joyida.' && sleep infinity" >/dev/null
docker run -d --name bc03-crashed alpine \
  sh -c 'echo "Servis yuklanmoqda..."; sleep 1; echo "Konfiguratsiya o'"'"'qilmoqda..."; echo "FATAL: /etc/app/config.yaml topilmadi" >&2; exit 42' >/dev/null
echo "🕵️  bc03-mystery va bc03-crashed tayyor. Tergovni boshla!"
