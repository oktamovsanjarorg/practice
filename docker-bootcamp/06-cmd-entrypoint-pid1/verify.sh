#!/usr/bin/env bash
source "$(dirname "$0")/../lib/check.sh"; title
IMG=bc06/worker:v1

section "1. Imij tuzilishi"
check "$IMG mavjud" "cd app && docker build -t $IMG ." docker image inspect $IMG
ep="$(docker image inspect -f '{{json .Config.Entrypoint}}' $IMG 2>/dev/null)"
cmd="$(docker image inspect -f '{{json .Config.Cmd}}' $IMG 2>/dev/null)"
check "ENTRYPOINT exec formda va worker.py ni ishga tushiradi" "ENTRYPOINT [\"python\", \"worker.py\"]. Hozir: $ep" \
  bash -c "echo '$ep' | grep -q worker.py && ! echo '$ep' | grep -q '\"/bin/sh\",\"-c\"'"
check "CMD standart argument: --name dunyo" "CMD [\"--name\", \"dunyo\"]. Hozir: $cmd" bash -c "echo '$cmd' | grep -q dunyo"

section "2. Graceful shutdown"
docker rm -f bc06-test >/dev/null 2>&1
docker run -d --name bc06-test $IMG >/dev/null 2>&1; sleep 2
t0=$(date +%s); docker stop bc06-test >/dev/null 2>&1; dt=$(( $(date +%s) - t0 ))
check "docker stop ${dt}s davom etdi (< 3s)" "PID 1 python bo'lishi kerak: docker exec ... ps" test "$dt" -lt 3
check "loglarda GRACEFUL-SHUTDOWN bor" "SIGTERM python'ga yetib bormayapti" bash -c 'docker logs bc06-test 2>&1 | grep -q GRACEFUL-SHUTDOWN'
docker rm -f bc06-test >/dev/null 2>&1

section "3. CMD ni almashtirish"
docker rm -f bc06-args >/dev/null 2>&1
docker run -d --name bc06-args $IMG --name Sanjar >/dev/null 2>&1; sleep 2
out="$(docker logs bc06-args 2>&1 | head -1)"
docker rm -f bc06-args >/dev/null 2>&1
eq "'--name Sanjar' argumenti ishladi" "Chiqdi: '$out'" "Salom, Sanjar! Worker ishlayapti." "$out"

summary
