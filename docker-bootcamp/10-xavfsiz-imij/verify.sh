#!/usr/bin/env bash
source "$(dirname "$0")/../lib/check.sh"; title

section "1. Non-root"
check "bc10/app mavjud" "docker build -t bc10/app app" docker image inspect bc10/app
uid="$(docker run --rm --entrypoint id bc10/app -u 2>/dev/null)"
check "imij root bo'lmagan user bilan ishlaydi (uid=$uid)" "Dockerfile'da USER" test -n "$uid" -a "$uid" != 0

section "2. Healthcheck"
check "imijda HEALTHCHECK bor" "HEALTHCHECK CMD ..." bash -c '[ -n "$(docker image inspect -f "{{if .Config.Healthcheck}}{{.Config.Healthcheck.Test}}{{end}}" bc10/app)" ]'
check "bc10-app ishlab turibdi" "docker run -d --name bc10-app bc10/app" running bc10-app
wait_for 30 healthy bc10-app
check "bc10-app healthy" "docker inspect -f '{{json .State.Health}}' bc10-app: oxirgi Output ni o'qi" healthy bc10-app

section "3. Qattiqlashtirilgan konteyner"
check "bc10-hard ishlab turibdi" "docker run -d --name bc10-hard ... bc10/app" running bc10-hard
eq "read-only root FS" "--read-only" "true" "$(insp bc10-hard '{{.HostConfig.ReadonlyRootfs}}')"
check "barcha capabilities olib tashlangan" "--cap-drop ALL" bash -c 'docker inspect -f "{{.HostConfig.CapDrop}}" bc10-hard | grep -qi all'
check "no-new-privileges" "--security-opt no-new-privileges" bash -c 'docker inspect -f "{{.HostConfig.SecurityOpt}}" bc10-hard | grep -q no-new-privileges'
wait_for 30 healthy bc10-hard
check "bc10-hard healthy" "Ilova biror joyga yozmoqchimi? --tmpfs /tmp" healthy bc10-hard

summary
