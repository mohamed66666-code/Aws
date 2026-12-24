import json
import os
import secrets
import socket
import time
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer


def trace(path, status, start):
    """Send one X-Ray segment to the sidecar (UDP 2000, no SDK needed)."""
    segment = {
        "name": "secure-app-service",
        "id": secrets.token_hex(8),
        "trace_id": f"1-{int(start):08x}-{secrets.token_hex(12)}",
        "start_time": start,
        "end_time": time.time(),
        "http": {"request": {"method": "GET", "url": path}, "response": {"status": status}},
    }
    message = '{"format":"json","version":1}\n' + json.dumps(segment)
    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as udp:
        udp.sendto(message.encode(), ("127.0.0.1", 2000))


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        start = time.time()
        ok = self.path in ("/", "/health")
        self.send_response(200 if ok else 404)
        self.send_header("Content-Type", "text/plain")
        self.send_header("X-Content-Type-Options", "nosniff")
        self.end_headers()
        # The injected secret is checked for presence only and never returned or logged.
        state = "loaded" if os.environ.get("APP_SECRET") else "missing"
        self.wfile.write(f"ok, secret {state}\n".encode() if ok else b"not found\n")
        trace(self.path, 200 if ok else 404, start)


ThreadingHTTPServer(("0.0.0.0", 8080), Handler).serve_forever()
