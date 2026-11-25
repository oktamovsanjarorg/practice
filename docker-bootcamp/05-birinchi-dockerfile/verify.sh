#!/usr/bin/env bash
source "$(dirname "$0")/../lib/check.sh"; title

section "1. Imij"
check "bc05/app:v1 imiji mavjud" "cd app && docker build -t bc05/app:v1 ." docker image inspect bc05/app:v1
check "app/Dockerfile bor" "Dockerfile ni app/ ichida yoz" test -f "$MOD_DIR/app/Dockerfile"

section "2. Konteyner"
check "bc05-app ishlab turibdi" "docker run -d --name bc05-app -p 8085:8000 bc05/app:v1" running bc05-app
wait_for 10 curl -sf localhost:8085
check "localhost:8085 javob beryapti" "Port mapping HOST:KONTEYNER tartibida" bash -c 'curl -s localhost:8085 | grep -q BOOTCAMP-05'

section "3. .dockerignore"
files="$(docker run --rm --entrypoint sh bc05/app:v1 -c 'find / -xdev \( -name .secret-token -o -name test_server.py -o -name notes.md -o -name Dockerfile \) 2>/dev/null')"
check "imijda sir va keraksiz fayllar yo'q" "Topildi: $(echo $files). .dockerignore yozib QAYTA build qil" test -z "$files"
[ -z "$files" ] && check "imij app/server.py ni o'z ichiga oladi" "COPY server.py yoki COPY . ." \
  bash -c 'docker run --rm --entrypoint sh bc05/app:v1 -c "find / -xdev -name server.py -not -path \"/usr/*\"" | grep -q .'

summary
