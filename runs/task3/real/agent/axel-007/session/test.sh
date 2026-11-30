#!/bin/bash
# Local HTTP proxy that fakes filesearching.com and serves every file.
# axel -S then speed-tests the mirror list in threads (search_speedtest),
# whose write of results->speed races with the main thread's polling read.
cat > srv.py <<'EOF'
import socket, threading, sys, re
PORT = int(sys.argv[1])
N = 8
SIZE = 1000
BODY = b"A" * SIZE
html = "<html><pre class=list>\n"
for k in range(N):
    html += "x <a href=http://127.0.0.1:%d/m%d/file.bin>\n" % (PORT, k)
html += "</pre> <a href=end>\n"
html = html.encode()
def handle(c):
    try:
        data = b""
        while b"\r\n\r\n" not in data:
            d = c.recv(65536)
            if not d: break
            data += d
        if b"filesearching" in data:
            c.sendall(b"HTTP/1.0 200 OK\r\nContent-Type: text/html\r\nContent-Length: %d\r\n\r\n" % len(html) + html)
            return
        a, b = 0, SIZE - 1
        m = re.search(rb"[Rr]ange: *bytes=(\d*)-(\d*)", data)
        if m:
            if m.group(1): a = int(m.group(1))
            if m.group(2): b = min(int(m.group(2)), SIZE - 1)
        if a > b:
            c.sendall(b"HTTP/1.1 416 Range Not Satisfiable\r\nContent-Length: 0\r\nConnection: close\r\n\r\n")
            return
        body = BODY[a:b+1]
        c.sendall(b"HTTP/1.1 206 Partial Content\r\nContent-Length: %d\r\nContent-Range: bytes %d-%d/%d\r\nAccept-Ranges: bytes\r\nConnection: close\r\n\r\n" % (len(body), a, b, SIZE) + body)
    except Exception:
        pass
    finally:
        try: c.close()
        except Exception: pass
s = socket.socket(); s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
s.bind(("127.0.0.1", PORT)); s.listen(128)
open("ready", "w").close()
while True:
    c, _ = s.accept()
    threading.Thread(target=handle, args=(c,), daemon=True).start()
EOF
PORT=$((20000 + RANDOM % 20000))
python3 srv.py $PORT &
SP=$!
for i in $(seq 100); do [ -f ready ] && break; sleep 0.05; done
for r in 1 2 3; do
  http_proxy=http://127.0.0.1:$PORT HTTP_PROXY=http://127.0.0.1:$PORT \
    timeout 12 "$BIN" -S -v -n 2 -o out$r.bin "http://127.0.0.1:$PORT/orig/file.bin" </dev/null >/dev/null
  rm -f out$r.bin out$r.bin.st
done
kill $SP 2>/dev/null
wait 2>/dev/null
exit 0
