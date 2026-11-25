#!/usr/bin/env bash
source "$(dirname "$0")/../lib/check.sh"; title

section "1. SIGTERM vs SIGKILL"
eq "bc04-slow exit kodi 137 (SIGKILL)" "alpine sleep 300, keyin docker stop. O'chirma" "137" "$(insp bc04-slow '{{.State.ExitCode}}')"
eq "bc04-fast --init bilan yaratilgan" "docker run --init ..." "true" "$(insp bc04-fast '{{.HostConfig.Init}}')"
eq "bc04-fast exit kodi 143 (SIGTERM)" "--init bilan stop qilinganda 128+15" "143" "$(insp bc04-fast '{{.State.ExitCode}}')"

section "2. Crashloop"
eq "bc04-crashloop siyosati on-failure:3" "--restart on-failure:3" "on-failure:3" \
  "$(insp bc04-crashloop '{{.HostConfig.RestartPolicy.Name}}:{{.HostConfig.RestartPolicy.MaximumRetryCount}}')"
wait_for 15 bash -c '[ "$(docker inspect -f "{{.RestartCount}}{{.State.Status}}" bc04-crashloop)" = 3exited ]'
eq "3 marta qayta urindi va to'xtadi" "Biroz kut va qayta tekshir" "3 exited" "$(insp bc04-crashloop '{{.RestartCount}} {{.State.Status}}')"

section "3. To'g'ri restart siyosati"
eq "bc04-web siyosati unless-stopped" "always emas: u qo'lda stop'dan keyin daemon qayta yonganda ham qaytadi" \
  "unless-stopped" "$(insp bc04-web '{{.HostConfig.RestartPolicy.Name}}')"
check "bc04-web ishlab turibdi" "docker start bc04-web" running bc04-web

summary
