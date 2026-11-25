#!/usr/bin/env bash
source "$(dirname "$0")/../lib/check.sh"; title
REG=localhost:5016
ACC='application/vnd.oci.image.index.v1+json,application/vnd.docker.distribution.manifest.list.v2+json,application/vnd.docker.distribution.manifest.v2+json,application/vnd.oci.image.manifest.v1+json'

section "1. Registry"
check "bc16-registry ishlab turibdi" "docker run -d --name bc16-registry -p 5016:5000 ... registry:2" running bc16-registry
check "registry API javob beradi" "curl localhost:5016/v2/" curl -sf $REG/v2/
check "ma'lumot bc16-registry-data volume'ida" "-v bc16-registry-data:/var/lib/registry" \
  bash -c 'docker inspect -f "{{range .Mounts}}{{.Name}}:{{.Destination}} {{end}}" bc16-registry | grep -q "bc16-registry-data:/var/lib/registry"'
eq "restart siyosati unless-stopped yoki always" "--restart unless-stopped" "ok" \
  "$(insp bc16-registry '{{.HostConfig.RestartPolicy.Name}}' | grep -qE '^(always|unless-stopped)$' && echo ok)"

section "2. Push"
tags="$(curl -s $REG/v2/bootcamp/alpine/tags/list)"
check "registry'da 3.20 va stable taglari bor" "docker tag + docker push (ikkala tag)" \
  bash -c "echo '$tags' | grep -q '\"3.20\"' && echo '$tags' | grep -q '\"stable\"'"

section "3. Digest bo'yicha pull"
d1="$(curl -sI -H "Accept: $ACC" $REG/v2/bootcamp/alpine/manifests/3.20 | tr -d '\r' | sed -n 's/^[Dd]ocker-[Cc]ontent-[Dd]igest: //p')"
given="$(answer DIGEST | sed 's/.*@//')"
eq "DIGEST registry'dagi 3.20 digestiga teng" "docker image ls --digests yoki docker pull natijasidagi Digest:" "$d1" "$given"
check "local'da imij digest bo'yicha olingan" "docker pull $REG/bootcamp/alpine@sha256:..." \
  bash -c "docker image ls --digests --format '{{.Repository}}@{{.Digest}}' | grep -q '^$REG/bootcamp/alpine@$given$'"

summary
