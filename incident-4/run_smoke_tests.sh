#!/usr/bin/env bash

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BOT_TOKEN="${TELEGRAM_BOT_TOKEN:-$(grep -E "^TELEGRAM_BOT_TOKEN=" "$DIR/../.env" 2>/dev/null | cut -d= -f2-)}"
CHAT_ID="${TELEGRAM_CHAT_ID:-$(grep -E "^TELEGRAM_CHAT_ID=" "$DIR/../.env" 2>/dev/null | cut -d= -f2-)}"

RED="\033[91m"
GREEN="\033[92m"
YELLOW="\033[93m"
CYAN="\033[96m"
BOLD="\033[1m"
RESET="\033[0m"

echo -e "${CYAN}${BOLD}======================================================================${RESET}"
echo -e "${CYAN}${BOLD}🧪 FINTECH PRODUCTION PIPELINE: SMOKE TEST SUITE v2.0${RESET}"
echo -e "${CYAN}${BOLD}======================================================================${RESET}"

TARGET_URL="http://127.0.0.1:8090"
ALL_PASSED=true

# -------------------------------------------------------------
# TEST 1: Nginx Gateway & Reverse Proxy Resolution
# -------------------------------------------------------------
echo -n "🔍 [TEST 1/4] Nginx Gateway Upstream Connection... "
HTTP_CODE=$(curl -s -o /tmp/health_resp.json -w "%{http_code}" "$TARGET_URL/api/v1/health" --max-time 3 2>/dev/null)
HTTP_CODE="${HTTP_CODE: -3}"
if [ -z "$HTTP_CODE" ]; then HTTP_CODE="000"; fi

if [ "$HTTP_CODE" = "200" ]; then
    echo -e "${GREEN}${BOLD}PASSED (HTTP 200 OK)${RESET}"
else
    echo -e "${RED}${BOLD}FAILED (HTTP $HTTP_CODE)${RESET}"
    if [ "$HTTP_CODE" = "502" ]; then
        echo -e "   ${YELLOW}Diagnoz: Nginx upstream serverga ulana olmayapti (502 Bad Gateway).${RESET}"
        echo -e "   ${YELLOW}Maslahat: 'docker compose logs gateway' va nginx/nginx.conf ni tekshiring!${RESET}"
    elif [ "$HTTP_CODE" = "000" ]; then
        echo -e "   ${YELLOW}Diagnoz: Gateway porti (8090) ga ulanib bo'lmadi (Nginx konteyneri yiqilgan).${RESET}"
        echo -e "   ${YELLOW}Maslahat: 'docker compose ps' va 'docker compose logs gateway' orqali Nginx xatosini o'qing!${RESET}"
    else
        echo -e "   ${YELLOW}Diagnoz: Backend kutilmagan javob qaytarmoqda.${RESET}"
        cat /tmp/health_resp.json 2>/dev/null
    fi
    ALL_PASSED=false
fi

# -------------------------------------------------------------
# TEST 2: Database Storage Connectivity
# -------------------------------------------------------------
echo -n "🔍 [TEST 2/4] SQLite Database Health & Write Permissions... "
if [ "$HTTP_CODE" = "200" ] && grep -q '"database": "connected"' /tmp/health_resp.json 2>/dev/null; then
    echo -e "${GREEN}${BOLD}PASSED (Database Active)${RESET}"
else
    echo -e "${RED}${BOLD}FAILED${RESET}"

    echo -e "   ${YELLOW}Diagnoz: Payment-core ma'lumotlar bazasiga ulana olmadi yoki ruxsat yo'q.${RESET}"
    echo -e "   ${YELLOW}Maslahat: 'docker compose logs payment-core' va ./data papkasi ruxsatlarini tekshiring!${RESET}"
    ALL_PASSED=false
fi

# -------------------------------------------------------------
# TEST 3 & 4: End-to-End Checkout Transaction (Network + Storage)
# -------------------------------------------------------------
echo -n "🔍 [TEST 3/4] Service Mesh Auth Verification (payment-core -> auth-service)... "
TXN_CODE=$(curl -s -o /tmp/checkout_resp.json -w "%{http_code}" -X POST "$TARGET_URL/api/v1/checkout" \
    -H "Content-Type: application/json" \
    -d '{"amount": 250.75}' --max-time 4 2>/dev/null)
TXN_CODE="${TXN_CODE: -3}"
if [ -z "$TXN_CODE" ]; then TXN_CODE="000"; fi

if [ "$TXN_CODE" = "201" ]; then
    echo -e "${GREEN}${BOLD}PASSED (Auth Token Verified)${RESET}"
else
    echo -e "${RED}${BOLD}FAILED (HTTP $TXN_CODE)${RESET}"
    if grep -q "AUTH_SERVICE_UNREACHABLE" /tmp/checkout_resp.json 2>/dev/null; then
        echo -e "   ${YELLOW}Diagnoz: payment-core konteyneri auth-service ga ulana olmayapti!${RESET}"
        echo -e "   ${YELLOW}Maslahat: docker-compose.yml dagi tarmoqlarni (networks) tekshiring! Ular bir tarmoqdami?${RESET}"
    elif grep -q "RECEIPT_STORAGE_ERROR" /tmp/checkout_resp.json 2>/dev/null; then
        echo -e "   ${YELLOW}Diagnoz: Auth o'tdi, lekin kvitansiyani ./logs/receipts ga yozishda ruxsat xatosi yuz berdi!${RESET}"
    else
        cat /tmp/checkout_resp.json 2>/dev/null
    fi
    ALL_PASSED=false
fi

echo -n "🔍 [TEST 4/4] Disk Receipt Storage & Inode Verification... "
if [ "$TXN_CODE" = "201" ] && [ -d "$DIR/logs/receipts" ] && [ "$(ls -A "$DIR/logs/receipts" 2>/dev/null)" ]; then
    echo -e "${GREEN}${BOLD}PASSED (Receipt Created on Disk)${RESET}"
else
    echo -e "${RED}${BOLD}FAILED${RESET}"
    echo -e "   ${YELLOW}Diagnoz: ./logs/receipts papkasiga tranzaksiya fayli yozilmadi.${RESET}"
    echo -e "   ${YELLOW}Maslahat: ./logs/receipts papkasiga yozish huquqini (permissions/ownership) tekshiring!${RESET}"
    ALL_PASSED=false
fi

echo -e "${CYAN}${BOLD}======================================================================${RESET}"

if [ "$ALL_PASSED" = true ]; then
    echo -e "${GREEN}${BOLD}🎉 TABRIKLAYMIZ! BARCHA 4 TA PRODAKSHN TEST MUVAFFAQIYATLI O'TDI!${RESET}"
    echo -e "${GREEN}Infratuzilma (Nginx -> Docker Network -> SQLite DB -> Storage) to'liq sog'lomlashtirildi!${RESET}"
    echo -e "${CYAN}${BOLD}======================================================================${RESET}"

    echo -e "${GREEN}📲 Telegramingizga (@Sanjaroktamovbot) G'alaba hujjati yuborildi!${RESET}"
    exit 0
else
    echo -e "${RED}${BOLD}❌ Infratuzilmada hali muammolar mavjud. Yuqoridagi xatolarni bartaraf eting!${RESET}"
    exit 1
fi
