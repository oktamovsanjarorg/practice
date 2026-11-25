#!/usr/bin/env bash
source "$(dirname "$0")/../lib/check.sh"; title
TAR="$MOD_DIR/backup/bc11-data.tar.gz"

section "1. Named volume"
check "bc11-data volume mavjud" "docker volume create bc11-data" docker volume inspect bc11-data
check "kundalik.txt ichida BOOTCAMP-11" "docker run --rm -v bc11-data:/data alpine sh -c '...'" \
  bash -c 'docker run --rm -v bc11-data:/data alpine sh -c "find /data -name kundalik.txt -exec cat {} \;" | grep -q BOOTCAMP-11'
check "volume'ni ishlatayotgan konteyner qolmagan" "Konteynerni o'chir: volume baribir yashaydi" \
  bash -c '[ -z "$(docker ps -aq --filter volume=bc11-data)" ]'

section "2. Backup"
check "backup/bc11-data.tar.gz mavjud" "docker run --rm -v bc11-data:/data -v \"\$PWD/backup\":/backup alpine tar czf ..." test -s "$TAR"
check "arxivda kundalik.txt bor" "tar -tzf bilan tekshir" bash -c "tar -tzf '$TAR' | grep -q kundalik.txt"
eq "arxiv egasi sen (root emas)" "--user \"\$(id -u):\$(id -g)\" yoki chown" "$(id -un)" "$(stat -c %U "$TAR" 2>/dev/null)"

section "3. Restore"
check "bc11-restore ichida kundalik.txt (BOOTCAMP-11)" "Yangi volume + tar xzf" \
  bash -c 'docker run --rm -v bc11-restore:/r alpine sh -c "find /r -name kundalik.txt -exec cat {} \;" | grep -q BOOTCAMP-11'

summary
