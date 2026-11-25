#!/usr/bin/env bash
set -e

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$DIR"

echo "[1/4] Tozalash va eski konteynerlarni to'xtatish..."
docker compose down -v 2>/dev/null || true

echo "[2/4] Buzilgan ruxsatlar va saqlash holatini tayyorlash..."
rm -rf data logs
mkdir -p data logs/receipts logs/temp_sessions

# Bug 2: data owned by root with 700 (appuser UID 1001 cannot open DB)
sudo chown -R root:root data
sudo chmod -R 700 data

# Bug 4: logs/receipts owned by root with 755 (appuser UID 1001 cannot write files)
sudo chown -R root:root logs/receipts
sudo chmod 755 logs/receipts

echo "[3/4] Docker Compose orqali mikroxizmatlarni ishga tushirish..."
docker compose up -d --build

echo "[4/4] Telegram alert yuborilmoqda..."
[ -f "$HOME/.config/devops/telegram.env" ] && source "$HOME/.config/devops/telegram.env"
if [ -n "$TELEGRAM_BOT_TOKEN" ] && [ -n "$TELEGRAM_CHAT_ID" ]; then
python3 -c '
import os, urllib.request, urllib.parse
BOT_TOKEN = os.environ.get("TELEGRAM_BOT_TOKEN")
CHAT_ID = os.environ.get("TELEGRAM_CHAT_ID")
msg = """🚨 <b>[CRITICAL P0 INCIDENT] FINTECH GATEWAY COLLAPSE!</b>\\n\\n<b>Klaster:</b> <code>~/labs/practice/incident-4</code>\\n<b>Port:</b> <code>http://localhost:8090</code>\\n\\n<b>Avariya Tafsiloti:</b>\\nTo\\x27lov tizimi butunlay to\\x27xtab qolgan!\\nTizimda bir vaqtning o\\x27zida 4 xil qatlamda nosozlik mavjud:\\n1. Nginx Reverse Proxy (502)\\n2. SQLite DB ruxsatlari (Crashloop)\\n3. Docker ichki tarmoq izolyatsiyasi (Service mesh)\\n4. Tranzaksiya kvitansiyalari xotirasi (Storage write)\\n\\nQadam-baqadam tekshirish uchun:\\n<code>./run_smoke_tests.sh</code>\\n\\nBarcha 4 qatlamni tuzating va tizimni tiklang!"""
url = f"https://api.telegram.org/bot{BOT_TOKEN}/sendMessage"
data = urllib.parse.urlencode({"chat_id": CHAT_ID, "text": msg, "parse_mode": "HTML"}).encode()
try:
    urllib.request.urlopen(urllib.request.Request(url, data=data), timeout=5)
except Exception:
    pass
'
fi

echo "======================================================================"
echo "🚨 INCIDENT-4 ISHGA TUSHIRILDI!"
echo "======================================================================"
echo "Joylashuv: ~/labs/practice/incident-4"
echo "Gateway:   http://localhost:8090"
echo "Telegram:  @Sanjaroktamovbot ga P0 avariya chiptasi yuborildi!"
echo ""
echo "🔍 DIAGNOSTIKA BUYRUQLARI:"
echo "   docker compose ps"
echo "   docker compose logs -f"
echo "   ./run_smoke_tests.sh"
echo "======================================================================"
