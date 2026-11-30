#!/bin/bash
# Conn 0 is served immediately; conn 1's response headers are delayed, so its
# setup thread holds conn[1].lock (after reading conn->lastbyte in conn_setup,
# conn.c:315) while the main thread finishes conn 0 and reactivate_connection()
# rewrites conn[1].lastbyte (axel.c:346) without conn[1]'s lock.
# io_sync=0: TSan by default treats every socket send->recv as a global
# release/acquire pair, which hides this (real) unsynchronised access pair.
export TSAN_OPTIONS="${TSAN_OPTIONS:+$TSAN_OPTIONS }io_sync=0"
cat > server.py <<'EOF'
import http.server, socketserver, sys, time, re, os
SIZE = 1024 * 1024
DATA = os.urandom(SIZE)
class H(http.server.BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.0"
    def log_message(self, *a): pass
    def do_GET(self):
        r = self.headers.get("Range")
        start, end = 0, SIZE - 1
        if r:
            m = re.match(r"bytes=(\d+)-(\d*)", r)
            start = int(m.group(1))
            if m.group(2): end = min(int(m.group(2)), SIZE - 1)
            if start > 1000:
                time.sleep(10)
            self.send_response(206)
            self.send_header("Content-Range", "bytes %d-%d/%d" % (start, end, SIZE))
        else:
            self.send_response(200)
        self.send_header("Content-Length", str(end - start + 1))
        self.send_header("Connection", "close")
        self.end_headers()
        try:
            self.wfile.write(DATA[start:end + 1])
        except Exception:
            pass
class S(socketserver.ThreadingMixIn, http.server.HTTPServer):
    daemon_threads = True
    allow_reuse_address = True
s = S(("127.0.0.1", int(sys.argv[1])), H)
s.serve_forever()
EOF
PORT=$((20000 + RANDOM % 20000))
python3 server.py $PORT &
SPID=$!
for i in $(seq 50); do
  python3 -c "import socket;socket.create_connection(('127.0.0.1',$PORT))" 2>/dev/null && break
  sleep 0.1
done
# Conn 0 finishes quickly; once the race window has passed, stop.
timeout 4 "$BIN" -n 2 -o out.bin "http://127.0.0.1:$PORT/file.bin" </dev/null
kill $SPID 2>/dev/null
wait 2>/dev/null
exit 0
