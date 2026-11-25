#!/usr/bin/env bash
source "$(dirname "$0")/../lib/check.sh"; title

section "1. Tag"
check "bc02/nginx:v1 mavjud" "docker tag nginx:alpine bc02/nginx:v1" docker image inspect bc02/nginx:v1
eq "bc02/nginx:v1 aynan nginx:alpine (bir xil ID)" "Tag nusxa emas, ko'rsatkich. Boshqa imijga tag bermadingmi?" \
  "$(docker image inspect -f '{{.Id}}' nginx:alpine 2>/dev/null)" "$(docker image inspect -f '{{.Id}}' bc02/nginx:v1 2>/dev/null)"

section "2. Qatlamlar"
eq "LAYERS to'g'ri" "docker image inspect -f '{{len .RootFS.Layers}}' ..." \
  "$(docker image inspect -f '{{len .RootFS.Layers}}' nginx:alpine 2>/dev/null)" "$(answer LAYERS)"

section "3. Digest"
real="$(docker image inspect -f '{{range .RepoDigests}}{{println .}}{{end}}' nginx:alpine 2>/dev/null | sed -n 's/.*@//p' | head -1)"
given="$(answer DIGEST | sed 's/.*@//')"
eq "DIGEST to'g'ri" "RepoDigests ichidagi sha256:... qismi" "$real" "$given"

summary
