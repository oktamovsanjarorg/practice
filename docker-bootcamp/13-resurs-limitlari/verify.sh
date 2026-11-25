#!/usr/bin/env bash
source "$(dirname "$0")/../lib/check.sh"; title

section "1. Limitlar"
check "bc13-limited ishlab turibdi" "docker run -d --name bc13-limited --memory ... --cpus ... nginx:alpine" running bc13-limited
eq "CPU limiti 0.5" "--cpus 0.5" "500000000" "$(insp bc13-limited '{{.HostConfig.NanoCpus}}')"

section "2. OOM"
eq "bc13-oom limiti 32 MB" "--memory 32m" "33554432" "$(insp bc13-oom '{{.HostConfig.Memory}}')"
eq "bc13-oom yadro tomonidan o'ldirilgan (OOMKilled)" "200 MB ni RAM'da ushlab turish kerak" "true" "$(insp bc13-oom '{{.State.OOMKilled}}')"
eq "exit kodi 137" "" "137" "$(insp bc13-oom '{{.State.ExitCode}}')"

section "3. Jonli o'zgartirish"
eq "bc13-limited RAM limiti endi 128 MB" "docker update --memory 128m --memory-swap 128m bc13-limited" \
  "134217728" "$(insp bc13-limited '{{.HostConfig.Memory}}')"
check "limit docker update bilan o'zgartirilgan" "Konteynerni qayta yaratma: docker update ishlat" \
  bash -c 'timeout 3 docker events --since 72h --until "$(date +%s)" --filter container=bc13-limited --filter event=update | grep -q update'

summary
