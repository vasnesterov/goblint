#!/bin/bash
cat > srv.py <<'PY'
import http.server, socketserver, time, re, sys
SIZE = 1024*1024
DATA = b'x'*SIZE
class H(http.server.BaseHTTPRequestHandler):
    protocol_version = 'HTTP/1.0'
    def log_message(self, *a): pass
    def do_HEAD(self): self.go(False)
    def do_GET(self): self.go(True)
    def go(self, body):
        r = self.headers.get('Range')
        s, e = 0, SIZE-1
        if r:
            m = re.match(r'bytes=(\d+)-(\d*)', r)
            s = int(m.group(1)); e = int(m.group(2)) if m.group(2) else SIZE-1
        if s > 0:
            time.sleep(15)
        self.send_response(206 if r else 200)
        self.send_header('Content-Length', str(e-s+1))
        if r: self.send_header('Content-Range', 'bytes %d-%d/%d' % (s, e, SIZE))
        self.send_header('Accept-Ranges', 'bytes')
        self.end_headers()
        if body:
            try: self.wfile.write(DATA[s:e+1])
            except Exception: pass
class S(socketserver.ThreadingMixIn, http.server.HTTPServer):
    daemon_threads = True
    allow_reuse_address = True
srv = S(('127.0.0.1', int(sys.argv[1])), H)
srv.serve_forever()
PY
PORT=$((20000 + RANDOM % 20000))
python3 srv.py $PORT &
SP=$!
for i in $(seq 50); do (echo > /dev/tcp/127.0.0.1/$PORT) 2>/dev/null && break; sleep 0.1; done
"$BIN" -n 2 -q -o out.bin http://127.0.0.1:$PORT/f.bin
kill $SP 2>/dev/null
wait 2>/dev/null
exit 0
