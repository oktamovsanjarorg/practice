#!/usr/bin/env bash
source "$(dirname "$0")/../lib/check.sh"; title
mb() { echo $(( $(docker image inspect -f '{{.Size}}' "$1" 2>/dev/null || echo 0) / 1024 / 1024 )); }

section "1. Bitta bosqichli imij"
check "bc09/fat mavjud" "docker build -f app/Dockerfile.single -t bc09/fat app" docker image inspect bc09/fat
fat=$(mb bc09/fat); given="$(answer FAT_MB | tr -cd '0-9.')"; given="${given%%.*}"
pct=$(( ${given:-0} * 100 / (fat + 1) ))
check "FAT_MB taxminan to'g'ri (haqiqiy: ${fat} MB)" "docker image ls bc09/fat; ±15% farqqa ruxsat bor" \
  test "$pct" -ge 85 -a "$pct" -le 115

section "2. Multi-stage"
check "bc09/slim mavjud" "docker build -t bc09/slim app" docker image inspect bc09/slim
slim=$(mb bc09/slim)
check "bc09/slim hajmi ${slim} MB (< 20 MB)" "Yakuniy bosqich: FROM scratch" test "$slim" -lt 20
check "bc09-slim ishlab turibdi" "docker run -d --name bc09-slim -p 8809:8080 bc09/slim" running bc09-slim
wait_for 5 curl -sf localhost:8809
check "localhost:8809 javob beryapti" "Binar statikmi? CGO_ENABLED=0" bash -c 'curl -s localhost:8809 | grep -q BOOTCAMP-09'

section "3. Shell'siz imij va sidecar debug"
check "bc09/slim ichida shell yo'q" "Yakuniy imij scratch bo'lishi kerak" bash -c '! docker run --rm --entrypoint sh bc09/slim -c true'
check "bc09/slim ichida go yo'q" "Kompilyator builder bosqichida qolishi kerak" bash -c '! docker run --rm --entrypoint go bc09/slim version'
eq "SIDECAR_OUTPUT to'g'ri" "--network container:bc09-slim bilan boshqa konteynerdan localhost:8080 ga so'rov yubor" \
  "BOOTCAMP-09: men scratch ichidagi yolg'iz binarman" "$(answer SIDECAR_OUTPUT)"

summary
