#!/usr/bin/env bash
cd "$(dirname "$0")/leaky" || exit 1
pw="Pw-$(head -c6 /dev/urandom | od -An -tx1 | tr -d ' \n')"
docker build -q --build-arg DB_PASSWORD="$pw" -t bc07/leaky . >/dev/null && \
  echo "🔓 bc07/leaky build qilindi. Parol 'o'chirilgan'. Haqiqatan ham shundaymi?"
