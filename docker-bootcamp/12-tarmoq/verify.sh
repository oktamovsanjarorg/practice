#!/usr/bin/env bash
source "$(dirname "$0")/../lib/check.sh"; title

section "1. User-defined bridge va DNS"
eq "bc12-net bridge tarmog'i" "docker network create bc12-net" "bridge" "$(docker network inspect -f '{{.Driver}}' bc12-net 2>/dev/null)"
check "bc12-api va bc12-client bc12-net da" "docker run --network bc12-net ..." \
  bash -c 'for c in bc12-api bc12-client; do docker inspect -f "{{json .NetworkSettings.Networks}}" $c | grep -q bc12-net || exit 1; done'
check "client API'ni nomi bilan ochadi" "docker exec bc12-client wget -qO- http://bc12-api" \
  bash -c 'docker exec bc12-client wget -qO- -T 3 http://bc12-api | grep -qi nginx'

section "2. Faqat localhost"
eq "bc12-private 127.0.0.1:8812 ga bog'langan" "-p 127.0.0.1:8812:80" "127.0.0.1:8812" \
  "$(insp bc12-private '{{range $p, $b := .HostConfig.PortBindings}}{{range $b}}{{.HostIp}}:{{.HostPort}}{{end}}{{end}}')"
check "localhost:8812 javob beradi" "Konteyner ishlayaptimi?" curl -sf localhost:8812

section "3. bc12-broken"
check "bc12-broken ishlab turibdi" "./bootcamp.sh start 12" running bc12-broken
check "localhost:8813 javob beradi" "Ilova qaysi manzilda tinglayapti? docker logs bc12-broken, app/server.py dagi BIND_HOST" \
  bash -c 'curl -s -m 3 localhost:8813 | grep -q BOOTCAMP-12'
check "kod o'zgartirilmagan" "Muammoni konteyner sozlamasi bilan hal qil" bash -c "grep -q '\"BIND_HOST\", \"127.0.0.1\"' '$MOD_DIR/app/server.py'"

summary
