#!/usr/bin/env bash
source "$(dirname "$0")/../lib/check.sh"; title

section "1. bc01-sleeper"
check "bc01-sleeper ishlab turibdi" "docker run -d --name bc01-sleeper alpine sleep 3600" running bc01-sleeper
eq "u sleep 3600 bajaryapti" "Konteyner buyrug'i: sleep 3600" "sleep 3600" "$(insp bc01-sleeper '{{join .Config.Cmd " "}}')"

section "2. Ikki xil PID"
eq "HOST_PID to'g'ri" "docker inspect -f '{{.State.Pid}}' bc01-sleeper (konteyner qayta ishga tushsa PID o'zgaradi)" \
   "$(insp bc01-sleeper '{{.State.Pid}}')" "$(answer HOST_PID)"
eq "INSIDE_PID to'g'ri" "docker exec bc01-sleeper ps — sleep qaysi PID?" "1" "$(answer INSIDE_PID)"

section "3. bc01-exit"
check "bc01-exit mavjud va to'xtagan" "Konteyner o'chirilmasligi kerak (--rm ishlatma)" \
  bash -c '[ "$(docker inspect -f "{{.State.Status}}" bc01-exit)" = exited ]'
eq "exit kodi 3" "sh -c 'exit 3'" "3" "$(insp bc01-exit '{{.State.ExitCode}}')"

summary
