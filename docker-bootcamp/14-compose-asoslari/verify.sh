#!/usr/bin/env bash
source "$(dirname "$0")/../lib/check.sh"; title
cd "$MOD_DIR" || exit 1
P="docker compose -p bc14"
cid() { $P ps -q "$1" 2>/dev/null | head -1; }
visits() { curl -s -m 3 localhost:8814 | python3 -c 'import sys,json; print(json.load(sys.stdin)["visits"])' 2>/dev/null; }

section "1. Servislar"
check "compose.yaml bor va to'g'ri" "docker compose config" bash -c "test -f compose.yaml && docker compose config -q"
check "api va web ishlab turibdi" "docker compose up -d --build" bash -c '[ -n "$(docker compose -p bc14 ps -q --status running api)" ] && [ -n "$(docker compose -p bc14 ps -q --status running web)" ]'
check "api host'ga port chiqarmagan" "api da ports: bo'lmasin" bash -c "[ -z \"\$(docker port $(cid api) 2>/dev/null)\" ]"
wait_for 10 curl -sf localhost:8814
check "localhost:8814 → nginx → api" "web ports: \"8814:80\"" bash -c 'curl -s localhost:8814 | grep -q BOOTCAMP-14'

section "2. Persistentlik"
before="$(visits)"
echo "   ⏳ docker compose down && up -d ..."
$P down >/dev/null 2>&1; $P up -d >/dev/null 2>&1; wait_for 15 curl -sf localhost:8814 >/dev/null
after="$(visits)"
check "down/up dan keyin hisob davom etdi ($before → $after)" "api uchun named volume: /data" \
  bash -c "[ -n '$before' ] && [ -n '$after' ] && [ '$after' -gt '$before' ]"

section "3. .env interpolatsiya"
check ".env da GREETING bor" "GREETING=assalomu alaykum" bash -c "grep -q '^GREETING=' .env"
check "compose.yaml da salomlashuv qattiq yozilmagan" "\${GREETING} ishlat" bash -c "! grep -qi 'assalomu' compose.yaml"
eq "javobda greeting to'g'ri" "environment: GREETING: \${GREETING}" "assalomu alaykum" \
  "$(curl -s localhost:8814 | python3 -c 'import sys,json; print(json.load(sys.stdin)["greeting"])' 2>/dev/null)"

summary
