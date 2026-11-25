from http.server import HTTPServer, BaseHTTPRequestHandler
import json

class AuthHandler(BaseHTTPRequestHandler):
    def log_message(self, format, *args):
        print(f"[AUTH_LOG] {self.address_string()} - {format % args}", flush=True)

    def do_GET(self):
        if self.path == "/health":
            self.send_response(200)
            self.send_header('Content-Type', 'application/json')
            self.end_headers()
            self.wfile.write(json.dumps({"status": "active", "service": "auth-vault"}).encode())
        elif self.path == "/verify-token":
            self.send_response(200)
            self.send_header('Content-Type', 'application/json')
            self.end_headers()
            self.wfile.write(json.dumps({
                "auth": "verified",
                "token_valid": True,
                "claims": {"role": "payment_broker", "security_tier": "P0_APPROVED"}
            }).encode())
        else:
            self.send_response(404)
            self.end_headers()
            self.wfile.write(json.dumps({"error": "NOT_FOUND"}).encode())

if __name__ == '__main__':
    print("[INIT] Auth Vault Service running on 0.0.0.0:6000", flush=True)
    server = HTTPServer(('0.0.0.0', 6000), AuthHandler)
    server.serve_forever()
