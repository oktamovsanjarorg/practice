#!/usr/bin/env bash
source "$(dirname "$0")/../lib/check.sh"; title
IMG=bc07/app:2.0.0
envof() { docker run --rm --entrypoint printenv "$1" "$2" 2>/dev/null; }

section "1. ARG → ENV va LABEL"
check "$IMG mavjud" "docker build --build-arg APP_VERSION=2.0.0 -t $IMG app" docker image inspect $IMG
eq "konteynerda APP_VERSION=2.0.0" "ARG APP_VERSION + ENV APP_VERSION=\$APP_VERSION" "2.0.0" "$(envof $IMG APP_VERSION)"
eq "label versiyasi 2.0.0" "LABEL org.opencontainers.image.version=\$APP_VERSION" "2.0.0" \
  "$(docker image inspect -f '{{index .Config.Labels "org.opencontainers.image.version"}}' $IMG 2>/dev/null)"
check "Dockerfile'da versiya qattiq yozilmagan" "2.0.0 ni Dockerfile'ga yozma, --build-arg bilan ber" \
  bash -c "! grep -q '2\.0\.0' '$MOD_DIR/app/Dockerfile'"

section "2. Ishlash vaqtidagi sozlama"
eq "imijda standart APP_ENV=dev" "ENV APP_ENV=dev" "dev" "$(envof $IMG APP_ENV)"
check "bc07-prod ishlab turibdi" "docker run -d --name bc07-prod -e ... $IMG" running bc07-prod
eq "bc07-prod da APP_ENV=prod" "-e APP_ENV=prod" "prod" "$(docker exec bc07-prod printenv APP_ENV 2>/dev/null)"
eq "bc07-prod aynan $IMG dan" "Qayta build qilma: bir imij, har xil muhit" \
  "$(docker image inspect -f '{{.Id}}' $IMG 2>/dev/null)" "$(insp bc07-prod '{{.Image}}')"

section "3. Sizib chiqqan sir"
pw="$(answer LEAKED_PASSWORD)"
check "bc07/leaky mavjud" "./bootcamp.sh start 07" docker image inspect bc07/leaky
check "LEAKED_PASSWORD to'g'ri" "docker history --no-trunc bc07/leaky" \
  bash -c "[ -n '$pw' ] && docker history --no-trunc bc07/leaky | grep -q -- 'DB_PASSWORD=$pw'"

summary
