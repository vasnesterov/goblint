#!/bin/bash
# Local keep-alive HTTP server + wrk with a delay() script so every request
# allocates/frees an aeTimeEvent in each worker thread.
cat > srv.py <<'EOF'
import socket, threading
s = socket.socket(); s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
s.bind(('127.0.0.1', 18089)); s.listen(512)
resp = b"HTTP/1.1 200 OK\r\nContent-Length: 2\r\nConnection: keep-alive\r\n\r\nok"
def h(c):
    buf = b""
    try:
        while True:
            d = c.recv(65536)
            if not d: break
            buf += d
            while b"\r\n\r\n" in buf:
                _, buf = buf.split(b"\r\n\r\n", 1)
                c.sendall(resp)
    except Exception: pass
    c.close()
while True:
    c, _ = s.accept()
    threading.Thread(target=h, args=(c,), daemon=True).start()
EOF
python3 srv.py &
SP=$!
for i in $(seq 50); do (exec 3<>/dev/tcp/127.0.0.1/18089) 2>/dev/null && break; sleep 0.1; done
cat > d.lua <<'EOF'
function delay()
  return 0
end
EOF
"$BIN" -t 8 -c 32 -d 4 -s d.lua http://127.0.0.1:18089/ 2>&1
kill $SP 2>/dev/null
wait 2>/dev/null
exit 0
