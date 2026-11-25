#!/usr/bin/env bash
source "$(dirname "$0")/../lib/check.sh"; title
W="$MOD_DIR/ish"
[ -d "$W" ] || { bad "ish/ yo'q" "./bootcamp.sh start 18"; summary; }
cd "$W" || exit 1
P="docker compose -p bc18"
cid() { $P ps -q "$1" 2>/dev/null | head -1; }

section "Qoidalar"
check "app.py o'zgartirilmagan" "Kod to'g'ri. Muammo infratuzilmada" cmp -s api/app.py "$MOD_DIR/shablon/api/app.py"
check "compose.yaml to'g'ri" "docker compose config" docker compose config -q

section "Bo'sh holatdan ishga tushish"
echo "   ⏳ down -v && up -d --build --wait (1–2 daqiqa)..."
$P down -v >/dev/null 2>&1
check "up --build --wait muvaffaqiyatli" "docker compose up -d --build: xatoni o'qi" timeout 180 $P up -d --build --wait
for s in db api web; do check "$s healthy" "docker inspect -f '{{json .State.Health}}' ... yoki docker compose ps" healthy "$(cid $s)"; done

section "Foydalanuvchi ko'zi bilan"
check "localhost:8818/api/notes ishlaydi" "502? nginx loglari: docker compose logs web" bash -c 'curl -sf -m 5 localhost:8818/api/notes | grep -q notes-api'
note="exam-$RANDOM"
check "eslatma saqlanadi" "POST /api/notes?text=..." bash -c "curl -sf -X POST 'localhost:8818/api/notes?text=$note' >/dev/null"

section "Qayta deploy"
$P down >/dev/null 2>&1; timeout 120 $P up -d --wait >/dev/null 2>&1
check "down/up dan keyin ma'lumot bor" "Postgres ma'lumotni aslida qayerga yozadi? docker inspect ... Mounts" \
  bash -c "curl -s localhost:8818/api/notes | grep -q '$note'"

section "Jurnal"
check "TICKET.md da 5 ta yozuv" "Har bir muammo uchun: simptom → sabab → tuzatish" \
  bash -c "[ \$(grep -cE '^[1-5]\. .{15,}' TICKET.md) -ge 5 ]"

summary
