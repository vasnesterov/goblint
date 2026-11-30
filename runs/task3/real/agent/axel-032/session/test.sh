#!/bin/bash
# Server: requests whose range starts near 0 answered at once; others delayed,
# so conn 0 finishes and steals from a conn whose setup thread is still
# blocked in conn_exec (holding its lock, after reading lastbyte in conn_setup).
cat > srv.py <<'EOF'
import http.server, socketserver, sys, time, re
SIZE = 4*1024*1024
DATA = bytes(i % 251 for i in range(SIZE))
class H(http.server.BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.0"
    def log_message(self, *a): pass
    def do_GET(self):
        r = self.headers.get("Range")
        start, end = 0, SIZE - 1
        if r:
            m = re.match(r"bytes=(\d*)-(\d*)", r)
            if m.group(1): start = int(m.group(1))
            if m.group(2): end = min(int(m.group(2)), SIZE - 1)
        if start > 1:
            time.sleep(2.5)
        body = DATA[start:end+1]
        try:
            if r:
                self.send_response(206)
                self.send_header("Content-Range", "bytes %d-%d/%d" % (start, end, SIZE))
            else:
                self.send_response(200)
            self.send_header("Content-Length", str(len(body)))
            self.send_header("Accept-Ranges", "bytes")
            self.end_headers()
            self.wfile.write(body)
        except Exception:
            pass
class S(socketserver.ThreadingMixIn, http.server.HTTPServer):
    daemon_threads = True
    allow_reuse_address = True
s = S(("127.0.0.1", int(sys.argv[1])), H)
s.serve_forever()
EOF
PORT=$((20000 + RANDOM % 20000))
python3 srv.py $PORT &
SP=$!
for i in $(seq 50); do
  python3 -c "import socket;socket.create_connection(('127.0.0.1',$PORT))" 2>/dev/null && break
  sleep 0.1
done
# TSan's default io_sync=1 makes all socket I/O synchronise through one
# shared object, which hides the race; disable it.
export TSAN_OPTIONS="${TSAN_OPTIONS:+$TSAN_OPTIONS }io_sync=0"
"$BIN" -n 4 -q -o out.bin "http://127.0.0.1:$PORT/f.bin" </dev/null
kill $SP 2>/dev/null
wait 2>/dev/null
exit 0
