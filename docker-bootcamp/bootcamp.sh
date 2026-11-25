#!/usr/bin/env bash
# Docker Bootcamp boshqaruvchisi
cd "$(dirname "$0")" || exit 1
B="\033[1m"; G="\033[32m"; D="\033[2m"; N="\033[0m"

mod_dir() { ls -d "$1"-*/ 2>/dev/null | head -1 | sed 's:/$::'; }

usage() {
  cat <<U
Foydalanish: ./bootcamp.sh <buyruq> [modul]

  list           Barcha modullar va holati
  start  NN      Modul uchun muhitni tayyorlash (agar start.sh bo'lsa)
  verify NN      Modul natijasini tekshirish
  clean  NN      Modulning konteyner/imij/volume/tarmoqlarini o'chirish
  next           Navbatdagi topshirilmagan modul
U
}

clean() {
  local p="bc$1"
  local d; d="$(mod_dir "$1")"
  [ -n "$d" ] && [ -f "$d/compose.yaml" ] && (cd "$d" && docker compose -p "$p" down -v --remove-orphans 2>/dev/null)
  docker compose -p "$p" down -v --remove-orphans >/dev/null 2>&1
  docker ps -aq --filter "name=^${p}" | xargs -r docker rm -f >/dev/null
  docker images --format '{{.Repository}}:{{.Tag}}' | grep -E "^${p}[-/]" | xargs -r docker rmi -f >/dev/null
  docker images -q --filter "reference=localhost:50${1}/*/*" | sort -u | xargs -r docker rmi -f >/dev/null 2>&1
  docker volume ls -q --filter "name=^${p}" | xargs -r docker volume rm >/dev/null
  docker network ls -q --filter "name=^${p}" | xargs -r docker network rm >/dev/null
  echo "🧹 $p-* resurslari tozalandi"
}

case "${1:-}" in
  list)
    echo -e "${B}🐳 Docker Bootcamp${N}"
    for d in [0-9][0-9]-*/; do
      d=${d%/}; id=${d:0:2}; t=$(head -1 "$d/README.md" | sed 's/^# //')
      if [ -f ".progress/$id.done" ]; then echo -e "  ${G}✅ $t${N}"; else echo -e "  ⬜ $t"; fi
    done ;;
  next)
    for d in [0-9][0-9]-*/; do
      d=${d%/}; [ -f ".progress/${d:0:2}.done" ] || { echo "👉 Keyingi: $d/README.md"; exit 0; }
    done; echo "🏆 Hammasi topshirilgan!" ;;
  start|verify)
    d="$(mod_dir "${2:-}")"; [ -z "$d" ] && { echo "Modul topilmadi: ${2:-}"; exit 1; }
    f="$d/$1.sh"; [ -f "$f" ] || { echo "$d uchun $1.sh yo'q (kerak emas)."; exit 0; }
    bash "$f" ;;
  clean)
    [ -z "${2:-}" ] && { usage; exit 1; }; clean "$2" ;;
  *) usage ;;
esac
