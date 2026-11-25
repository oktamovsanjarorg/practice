import os
from http.server import BaseHTTPRequestHandler, HTTPServer

HOST = os.environ.get("BIND_HOST", "127.0.0.1")   # "xavfsizlik uchun" localhost


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.end_headers()
        self.wfile.write(f"BOOTCAMP-12: {HOST}:8000 da tinglayapman\n".encode())


print(f"Tinglash: {HOST}:8000", flush=True)
HTTPServer((HOST, 8000), Handler).serve_forever()
