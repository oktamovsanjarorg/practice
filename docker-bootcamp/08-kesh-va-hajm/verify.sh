#!/usr/bin/env bash
source "$(dirname "$0")/../lib/check.sh"; title
APP="$MOD_DIR/app"

section "1. Kesh tartibi"
if [ ! -f "$APP/Dockerfile" ]; then bad "app/Dockerfile yo'q" "Uni yoz"; else
  tmp="$(mktemp -d)"; cp -r "$APP/." "$tmp/"
  echo "   ⏳ birinchi build (kesh isitilyapti)..."
  docker build -q -t bc08/app:verify "$tmp" >/dev/null 2>&1
  check "Dockerfile build bo'ladi" "docker build -t bc08/app app" docker image inspect bc08/app:verify
  echo "# o'zgarish $RANDOM" >> "$tmp/main.sh"
  t0=$(date +%s); docker build -q -t bc08/app:verify "$tmp" >/dev/null 2>&1; dt=$(( $(date +%s) - t0 ))
  check "main.sh o'zgargandan keyin build ${dt}s (< 8s)" "deps.txt va install-deps.sh ni avval, main.sh ni keyin COPY qil" test "$dt" -lt 8
  check "deps o'rnatilgan va ilova ishlaydi" "RUN ./install-deps.sh va CMD [\"./main.sh\"]" \
    bash -c 'docker run --rm bc08/app:verify | grep -q BOOTCAMP-08 && docker run --rm bc08/app:verify cat /opt/deps/installed >/dev/null'
  rm -rf "$tmp"
fi

section "2. Ingichka imij"
check "bc08/thin mavjud" "docker build -f Dockerfile.thin -t bc08/thin app" docker image inspect bc08/thin
size=$(( $(docker image inspect -f '{{.Size}}' bc08/thin 2>/dev/null || echo 999999999) / 1024 / 1024 ))
check "hajm ${size} MB (< 20 MB)" "Yaratish, hisoblash va rm bitta RUN ichida bo'lsin" test "$size" -lt 20
check "/data/result.txt bor (16 belgi)" "Natija saqlanishi kerak" \
  bash -c '[ "$(docker run --rm bc08/thin cat /data/result.txt | tr -d "\n" | wc -c)" = 16 ]'

section "3. .dockerignore"
check "app/.dockerignore Dockerfile'larni chiqarib tashlaydi" "Qatorlar: Dockerfile*" \
  bash -c "grep -qE '^Dockerfile' '$APP/.dockerignore'"

summary
