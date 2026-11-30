#!/bin/bash
python3 -c '
import http.server,socketserver
class H(http.server.BaseHTTPRequestHandler):
    protocol_version="HTTP/1.1"
    def do_GET(s):
        s.send_response(200); s.send_header("Content-Length","2"); s.end_headers(); s.wfile.write(b"ok")
    def log_message(s,*a): pass
class S(socketserver.ThreadingMixIn,http.server.HTTPServer):
    daemon_threads=True; request_queue_size=1024
S(("127.0.0.1",18080),H).serve_forever()
' &
SRV=$!
sleep 1
cat > s.lua <<'L'
local ts = {}
function setup(thread)
  table.insert(ts, thread)
  local a = wrk.lookup("127.0.0.1", "18080")[1]
  for k = 1, 20 do
    for _, t in ipairs(ts) do t.addr = a end
  end
end
L
ulimit -n 65536 2>/dev/null
"$BIN" -t 40 -c 2000 -d 2s -s s.lua http://127.0.0.1:18080/ >/dev/null
kill $SRV 2>/dev/null
wait 2>/dev/null
exit 0
