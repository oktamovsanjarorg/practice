#!/usr/bin/env bash
cd "$(dirname "$0")" || exit 1
docker rm -f bc12-broken >/dev/null 2>&1
docker run -d --name bc12-broken -p 8813:8000 -v "$PWD/app:/app:ro" -w /app python:3.12-alpine python server.py >/dev/null
echo "🚧 bc12-broken ishga tushdi: curl localhost:8813 — ishlayaptimi?"
