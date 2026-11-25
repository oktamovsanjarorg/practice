#!/usr/bin/env bash
source "$(dirname "$0")/../lib/check.sh"; title
cd "$MOD_DIR" || exit 1
P="docker compose -p bc17"
cid() { $P ps -q "$1" 2>/dev/null | head -1; }
envs() { docker inspect -f '{{range .Config.Env}}{{println .}}{{end}}' "$1" 2>/dev/null; }

check "compose.yaml to'g'ri" "docker compose config" bash -c "test -f compose.yaml && docker compose config -q"
for s in db api web; do [ -z "$(cid $s)" ] && bad "$s servisi topilmadi" "docker compose up -d --build"; done
[ "$FAIL" -gt 0 ] && summary

section "1. Faqat web tashqarida"
eq "web 8817 da" "web ports: \"8817:80\"" "8817" "$(docker port "$(cid web)" 80/tcp 2>/dev/null | head -1 | sed 's/.*://')"
check "api va db port chiqarmagan" "api/db da ports: bo'lmasin (expose yetarli)" \
  bash -c "[ -z \"\$(docker port $(cid api))\$(docker port $(cid db))\" ]"

section "2. Healthy"
for s in db api web; do
  wait_for 60 healthy "$(cid $s)"; check "$s healthy" "$s uchun healthcheck" healthy "$(cid $s)"
done

section "3. Routing"
check "/ → index.html" "nginx: root + index" bash -c 'curl -s localhost:8817/ | grep -q BOOTCAMP-17'
check "/api/notes → API" "nginx: location /api/ { proxy_pass http://api:8000; }" bash -c 'curl -s localhost:8817/api/notes | grep -q notes-api'

section "4–5. API imiji"
img="$(insp "$(cid api)" '{{.Image}}')"
mb=$(( $(docker image inspect -f '{{.Size}}' "$img" 2>/dev/null || echo 999999999) / 1024 / 1024 ))
check "API imiji ${mb} MB (< 250 MB)" "Multi-stage: builder → slim/alpine + venv" test "$mb" -lt 250
check "yakuniy imijda kompilyator yo'q" "gcc builder bosqichida qolsin" bash -c "! docker exec $(cid api) sh -c 'command -v gcc'"
uid="$(docker exec "$(cid api)" id -u 2>/dev/null)"
check "API root emas (uid=$uid)" "Dockerfile: USER" test -n "$uid" -a "$uid" != 0

section "6–7. Sirlar"
check "API env'ida ochiq parol yo'q" "DB_PASSWORD emas, DB_PASSWORD_FILE=/run/secrets/..." bash -c "! envs $(cid api) | grep -q '^DB_PASSWORD='"
check "DB env'ida ochiq parol yo'q" "POSTGRES_PASSWORD_FILE ishlat" bash -c "! envs $(cid db) | grep -q '^POSTGRES_PASSWORD='"
check "API'ga secret ulangan" "services.api.secrets: [db_password]" bash -c "docker exec $(cid api) sh -c 'ls /run/secrets/* >/dev/null'"
check "parol fayli git'da ignore qilingan" "secrets/ ni .gitignore ga qo'sh" bash -c "f=\$(ls secrets/* 2>/dev/null | head -1); [ -n \"\$f\" ] && git check-ignore -q \"\$f\""

section "8–9. Ishonchlilik"
check "API'da RAM limiti" "deploy.resources.limits.memory yoki mem_limit" bash -c "[ \"\$(docker inspect -f '{{.HostConfig.Memory}}' $(cid api))\" -gt 0 ]"
check "API restart siyosati bor" "restart: unless-stopped" bash -c "[ \"\$(docker inspect -f '{{.HostConfig.RestartPolicy.Name}}' $(cid api))\" != no ]"
check "API log rotatsiyasi" "logging: { driver: json-file, options: { max-size: 10m } }" \
  bash -c "docker inspect -f '{{json .HostConfig.LogConfig.Config}}' $(cid api) | grep -q max-size"

section "10. Graceful stop"
t0=$(date +%s); $P stop api >/dev/null 2>&1; dt=$(( $(date +%s) - t0 )); $P start api >/dev/null 2>&1
check "api ${dt}s da to'xtadi (< 5s)" "app.py SIGTERM handler o'rnatmagan, PID 1 da u e'tiborsiz qoladi. init: true" test "$dt" -lt 5

section "11. Persistentlik"
wait_for 60 healthy "$(cid api)"
note="bc17-$RANDOM"; curl -s -X POST "localhost:8817/api/notes?text=$note" >/dev/null
echo "   ⏳ down && up -d --wait ..."
$P down >/dev/null 2>&1; $P up -d --wait >/dev/null 2>&1
check "eslatma saqlanib qoldi" "db volume" bash -c "curl -s localhost:8817/api/notes | grep -q '$note'"

summary
