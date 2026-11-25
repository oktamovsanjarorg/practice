#!/usr/bin/env bash
source "$(dirname "$0")/../lib/check.sh"; title
cd "$MOD_DIR" || exit 1
P="docker compose -p bc15"
cid() { $P ps -q "$1" 2>/dev/null | head -1; }

section "1. Tayyorlikni kutish"
check "compose.yaml to'g'ri" "docker compose config" bash -c "test -f compose.yaml && docker compose config -q"
cfg="$(docker compose config --format json 2>/dev/null)"
eq "api db ni service_healthy sharti bilan kutadi" "depends_on: db: condition: service_healthy" "service_healthy" \
  "$(echo "$cfg" | python3 -c 'import sys,json; print(json.load(sys.stdin)["services"]["api"]["depends_on"]["db"]["condition"])' 2>/dev/null)"
wait_for 60 healthy "$(cid db)"
check "db healthy" "db healthcheck: pg_isready" healthy "$(cid db)"
wait_for 60 healthy "$(cid api)"
check "api healthy" "api healthcheck: /health (imijda curl yo'q, python bor)" healthy "$(cid api)"
check "localhost:8815/notes javob beradi" "api ports: \"8815:8000\"" bash -c 'curl -sf localhost:8815/notes | grep -q notes-api'

section "2. O'zini tiklash"
r0="$(insp "$(cid api)" '{{.RestartCount}}')"
curl -s -m 2 localhost:8815/crash >/dev/null 2>&1; sleep 3
wait_for 60 healthy "$(cid api)"
r1="$(insp "$(cid api)" '{{.RestartCount}}')"
check "crash'dan keyin api qayta ishga tushdi ($r0 → $r1)" "restart: unless-stopped (yoki on-failure)" test "${r1:-0}" -gt "${r0:-0}"
check "va yana healthy" "" healthy "$(cid api)"

section "3. Persistentlik"
note="bc15-$RANDOM"
curl -s -X POST "localhost:8815/notes?text=$note" >/dev/null
echo "   ⏳ docker compose down && up -d --wait ..."
$P down >/dev/null 2>&1; $P up -d --wait >/dev/null 2>&1
check "eslatma down/up dan keyin ham bor" "db uchun named volume: /var/lib/postgresql/data" \
  bash -c "curl -s localhost:8815/notes | grep -q '$note'"

summary
