#!/usr/bin/env bash
# Bootcamp tekshiruv yordamchilari. verify.sh fayllari shuni `source` qiladi.
set -u

G="\033[32m"; R="\033[31m"; Y="\033[33m"; B="\033[1m"; D="\033[2m"; N="\033[0m"
PASS=0; FAIL=0
MOD_DIR="$(cd "$(dirname "${BASH_SOURCE[1]}")" && pwd)"
MOD_ID="$(basename "$MOD_DIR" | cut -c1-2)"
ANSWERS="$MOD_DIR/javoblar.txt"
PROGRESS_DIR="$(cd "$MOD_DIR/.." && pwd)/.progress"

title() { echo -e "\n${B}🧪 Modul $MOD_ID tekshiruvi${N}\n"; }
section() { echo -e "${B}$1${N}"; }
ok()   { echo -e "  ${G}✅ $1${N}"; PASS=$((PASS+1)); }
bad()  { echo -e "  ${R}❌ $1${N}"; [ -n "${2:-}" ] && echo -e "     ${Y}💡 $2${N}"; FAIL=$((FAIL+1)); }

# check "tavsif" "maslahat" buyruq...   — buyruq muvaffaqiyatli bo'lsa ✅
check() {
  local desc="$1" hint="$2"; shift 2
  if "$@" >/dev/null 2>&1; then ok "$desc"; else bad "$desc" "$hint"; fi
}

# eq "tavsif" "maslahat" kutilgan haqiqiy
eq() {
  if [ -n "$3" ] && [ "$3" = "$4" ]; then ok "$1"; else bad "$1" "$2"; fi
}

# answer KALIT  — javoblar.txt dan KALIT=qiymat ni o'qiydi
answer() {
  [ -f "$ANSWERS" ] || { echo ""; return; }
  grep -E "^$1=" "$ANSWERS" | tail -1 | cut -d= -f2- | sed -e 's/^[[:space:]"]*//' -e 's/[[:space:]"]*$//'
}

insp()   { docker inspect -f "$2" "$1" 2>/dev/null; }
exists() { docker inspect "$1" >/dev/null 2>&1; }
running(){ [ "$(insp "$1" '{{.State.Running}}')" = "true" ]; }

# wait_for N buyruq... — N soniyagacha buyruq muvaffaqiyatli bo'lishini kutadi
wait_for() {
  local n="$1"; shift
  for _ in $(seq "$n"); do "$@" >/dev/null 2>&1 && return 0; sleep 1; done
  return 1
}

healthy() { [ "$(insp "$1" '{{if .State.Health}}{{.State.Health.Status}}{{end}}')" = "healthy" ]; }

summary() {
  echo
  if [ "$FAIL" -eq 0 ]; then
    mkdir -p "$PROGRESS_DIR"; date '+%F %T' > "$PROGRESS_DIR/$MOD_ID.done"
    echo -e "${G}${B}🎉 Modul $MOD_ID topshirildi! ($PASS/$PASS)${N}"
    echo -e "${D}Endi README dagi 🧠 savollarga ovoz chiqarib javob ber. Keyin keyingi modulga o't.${N}"
  else
    echo -e "${R}${B}$FAIL ta tekshiruv o'tmadi.${N} ${D}($PASS/$((PASS+FAIL)))${N} Xato matnini o'qi, tuzat va qayta tekshir."
    exit 1
  fi
}
