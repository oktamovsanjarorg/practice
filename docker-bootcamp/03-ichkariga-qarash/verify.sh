#!/usr/bin/env bash
source "$(dirname "$0")/../lib/check.sh"; title
exists bc03-mystery || { bad "bc03-mystery yo'q" "Avval: ./bootcamp.sh start 03"; summary; }

section "1. Fayl ichidagi kod"
eq "SECRET_CODE to'g'ri" "docker exec ... cat yoki docker cp" \
  "$(docker exec bc03-mystery cat /var/secret/code.txt 2>/dev/null)" "$(answer SECRET_CODE)"

section "2. Muhit o'zgaruvchisi"
eq "MISSION_KEY to'g'ri" "docker inspect -f '{{.Config.Env}}' bc03-mystery" \
  "$(insp bc03-mystery '{{range .Config.Env}}{{println .}}{{end}}' | sed -n 's/^MISSION_KEY=//p')" "$(answer MISSION_KEY)"

section "3. O'lgan konteyner"
eq "CRASH_FILE to'g'ri" "docker logs bc03-crashed (stderr ham ko'rinadi)" "/etc/app/config.yaml" "$(answer CRASH_FILE)"
eq "CRASH_EXIT to'g'ri" "docker inspect -f '{{.State.ExitCode}}' ..." "$(insp bc03-crashed '{{.State.ExitCode}}')" "$(answer CRASH_EXIT)"

summary
