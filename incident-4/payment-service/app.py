from http.server import HTTPServer, BaseHTTPRequestHandler
import sqlite3
import json
import urllib.request
import urllib.error
import time
import os
import sys

DB_PATH = "/app/data/payments.db"
RECEIPTS_DIR = "/app/logs/receipts"

print(f"[BOOT] Payment Core API starting under UID: {os.getuid()}", flush=True)

# 1. Database Initialization
def init_db():
    print(f"[DB] Initializing SQLite database at {DB_PATH}...", flush=True)
    try:
        conn = sqlite3.connect(DB_PATH)
        c = conn.cursor()
        c.execute('''
            CREATE TABLE IF NOT EXISTS transactions (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                txn_id TEXT UNIQUE,
                amount REAL,
                status TEXT,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
            )
        ''')
        conn.commit()
        conn.close()
        print("[DB] Database initialized successfully!", flush=True)
        return True
    except Exception as e:
        print(f"[FATAL DB ERROR] Failed to connect or create table in {DB_PATH}: {e}", file=sys.stderr, flush=True)
        return False

# Initialize DB at boot (if fails, server fails fast or logs loudly)
if not init_db():
    print("[CRITICAL] Exiting due to database initialization failure.", file=sys.stderr, flush=True)
    sys.exit(1)

class PaymentHandler(BaseHTTPRequestHandler):
    def log_message(self, format, *args):
        print(f"[HTTP] {self.address_string()} - {format % args}", flush=True)

    def do_GET(self):
        if self.path == "/api/v1/health":
            try:
                conn = sqlite3.connect(DB_PATH, timeout=2)
                c = conn.cursor()
                c.execute("SELECT COUNT(*) FROM transactions")
                count = c.fetchone()[0]
                conn.close()
                self.send_response(200)
                self.send_header('Content-Type', 'application/json')
                self.end_headers()
                self.wfile.write(json.dumps({
                    "status": "healthy",
                    "database": "connected",
                    "total_transactions": count
                }).encode())
            except Exception as e:
                self.send_response(500)
                self.send_header('Content-Type', 'application/json')
                self.end_headers()
                self.wfile.write(json.dumps({
                    "status": "degraded",
                    "database_error": str(e)
                }).encode())
        else:
            self.send_response(404)
            self.end_headers()
            self.wfile.write(json.dumps({"error": "NOT_FOUND"}).encode())

    def do_POST(self):
        if self.path == "/api/v1/checkout":
            content_length = int(self.headers.get('Content-Length', 0))
            post_data = self.rfile.read(content_length)
            try:
                body = json.loads(post_data.decode('utf-8')) if post_data else {}
            except Exception:
                body = {}

            amount = body.get('amount', 50.0)

            # Step A: Auth Token Verification with Internal Auth Service
            auth_url = "http://auth-service:6000/verify-token"
            try:
                req = urllib.request.Request(auth_url, headers={"User-Agent": "PaymentCore/1.0"})
                with urllib.request.urlopen(req, timeout=3) as resp:
                    auth_res = json.loads(resp.read().decode('utf-8'))
                    if not auth_res.get("token_valid"):
                        self.send_response(403)
                        self.send_header('Content-Type', 'application/json')
                        self.end_headers()
                        self.wfile.write(json.dumps({"error": "AUTH_REJECTED"}).encode())
                        return
            except Exception as e:
                print(f"[AUTH_FAIL] Cannot communicate with auth-service: {e}", file=sys.stderr, flush=True)
                self.send_response(502)
                self.send_header('Content-Type', 'application/json')
                self.end_headers()
                self.wfile.write(json.dumps({
                    "error": "AUTH_SERVICE_UNREACHABLE",
                    "target": auth_url,
                    "detail": str(e)
                }).encode())
                return

            # Step B: Record Transaction to SQLite
            txn_id = f"TXN-{int(time.time()*1000)}"
            try:
                conn = sqlite3.connect(DB_PATH)
                c = conn.cursor()
                c.execute("INSERT INTO transactions (txn_id, amount, status) VALUES (?, ?, ?)",
                          (txn_id, amount, "APPROVED"))
                conn.commit()
                conn.close()
            except Exception as e:
                print(f"[DB_FAIL] Failed to insert transaction: {e}", file=sys.stderr, flush=True)
                self.send_response(500)
                self.send_header('Content-Type', 'application/json')
                self.end_headers()
                self.wfile.write(json.dumps({"error": "DATABASE_WRITE_ERROR", "detail": str(e)}).encode())
                return

            # Step C: Write File Receipt to Receipts Directory
            receipt_file = os.path.join(RECEIPTS_DIR, f"{txn_id}.json")
            try:
                with open(receipt_file, "w") as rf:
                    json.dump({"txn_id": txn_id, "amount": amount, "timestamp": time.time()}, rf)
            except Exception as e:
                print(f"[STORAGE_FAIL] Failed to save receipt file to {receipt_file}: {e}", file=sys.stderr, flush=True)
                self.send_response(500)
                self.send_header('Content-Type', 'application/json')
                self.end_headers()
                self.wfile.write(json.dumps({"error": "RECEIPT_STORAGE_ERROR", "detail": str(e)}).encode())
                return

            # Step D: All successful!
            self.send_response(201)
            self.send_header('Content-Type', 'application/json')
            self.end_headers()
            self.wfile.write(json.dumps({
                "status": "APPROVED",
                "transaction_id": txn_id,
                "amount": amount,
                "auth": "verified",
                "db_synced": True,
                "receipt_saved": True
            }).encode())
        else:
            self.send_response(404)
            self.end_headers()

if __name__ == '__main__':
    print("[READY] Payment Core listening on port 5000...", flush=True)
    server = HTTPServer(('0.0.0.0', 5000), PaymentHandler)
    server.serve_forever()
