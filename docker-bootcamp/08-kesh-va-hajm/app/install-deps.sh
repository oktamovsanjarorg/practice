#!/bin/sh
# Og'ir "pip install" / "npm ci" simulyatsiyasi: 15 soniya
echo "📦 Kutubxonalar o'rnatilmoqda (deps.txt)..."
sleep 15
mkdir -p /opt/deps && cp deps.txt /opt/deps/installed
echo "✅ O'rnatildi"
