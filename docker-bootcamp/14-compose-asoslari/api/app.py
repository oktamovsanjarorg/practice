import json
import os
from http.server import BaseHTTPRequestHandler, HTTPServer

DATA = os.environ.get("DATA_DIR", "/data")
GREETING = os.environ.get("GREETING", "salom")


def bump():
    os.makedirs(DATA, exist_ok=True)
    path = os.path.join(DATA, "count.txt")
    n = int(open(path).read()) if os.path.exists(path) else 0
    n += 1
    with open(path, "w") as f:
        f.write(str(n))
    return n


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        body = json.dumps({"app": "BOOTCAMP-14", "greeting": GREETING, "visits": bump()})
        self.send_response(200)
        self.send_header("Content-Type", "application/json")
        self.end_headers()
        self.wfile.write(body.encode() + b"\n")


print("api 0.0.0.0:8000", flush=True)
HTTPServer(("0.0.0.0", 8000), Handler).serve_forever()
