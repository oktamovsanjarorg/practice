"""Notes API: PostgreSQL bilan ishlaydigan kichik servis (bootcamp 15/17/18)."""
import json
import os
from http.server import BaseHTTPRequestHandler, HTTPServer
from urllib.parse import parse_qs, urlparse

import psycopg


def db_password():
    path = os.environ.get("DB_PASSWORD_FILE")
    if path:
        return open(path).read().strip()
    return os.environ["DB_PASSWORD"]


DSN = dict(
    host=os.environ.get("DB_HOST", "db"),
    dbname=os.environ.get("DB_NAME", "notes"),
    user=os.environ.get("DB_USER", "notes"),
    password=db_password(),
    connect_timeout=3,
)


def query(sql, args=(), fetch=False):
    with psycopg.connect(**DSN) as conn, conn.cursor() as cur:
        cur.execute(sql, args)
        return cur.fetchall() if fetch else None


class Handler(BaseHTTPRequestHandler):
    def reply(self, code, obj):
        body = json.dumps(obj, ensure_ascii=False).encode()
        self.send_response(code)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.end_headers()
        self.wfile.write(body + b"\n")

    def do_GET(self):
        path = urlparse(self.path).path.removeprefix("/api")
        if path == "/health":
            query("SELECT 1")
            return self.reply(200, {"status": "ok"})
        if path in ("/", "/notes"):
            rows = query("SELECT id, text FROM notes ORDER BY id", fetch=True)
            return self.reply(200, {"app": "notes-api", "notes": [{"id": i, "text": t} for i, t in rows]})
        if path == "/crash":
            print("💥 /crash chaqirildi: jarayon o'ldirilmoqda", flush=True)
            os._exit(1)
        self.reply(404, {"error": "topilmadi"})

    def do_POST(self):
        path = urlparse(self.path).path.removeprefix("/api")
        text = parse_qs(urlparse(self.path).query).get("text", [""])[0]
        if path == "/notes" and text:
            query("INSERT INTO notes (text) VALUES (%s)", (text,))
            return self.reply(201, {"saved": text})
        self.reply(400, {"error": "?text=... kerak"})


if __name__ == "__main__":
    # Baza tayyor bo'lmasa shu yerda yiqiladi: depends_on + healthcheck aynan shuning uchun kerak.
    query("CREATE TABLE IF NOT EXISTS notes (id SERIAL PRIMARY KEY, text TEXT NOT NULL)")
    host = os.environ.get("BIND_HOST", "0.0.0.0")
    port = int(os.environ.get("PORT", "8000"))
    print(f"notes-api {host}:{port} da tinglayapti", flush=True)
    HTTPServer((host, port), Handler).serve_forever()
