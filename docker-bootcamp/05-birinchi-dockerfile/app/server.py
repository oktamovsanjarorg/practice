from http.server import BaseHTTPRequestHandler, HTTPServer


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        body = b"BOOTCAMP-05: salom, konteyner ichidan!\n"
        self.send_response(200)
        self.send_header("Content-Type", "text/plain; charset=utf-8")
        self.end_headers()
        self.wfile.write(body)


if __name__ == "__main__":
    print("Server 0.0.0.0:8000 da tinglayapti", flush=True)
    HTTPServer(("0.0.0.0", 8000), Handler).serve_forever()
