#!/bin/bash
# Fake HTTP proxy that answers the filesearching.com search and all mirror requests.
cat > proxy.py <<'EOF'
import socket, threading, sys, time
SIZE = 1000
PAD = "a" * 1100
def listing():
    lines = []
    for k in range(8):
        lines.append("<a href=http://mirror%d.test/%s" % (k, PAD))
    return "<html><pre class=list>" + "\n".join(lines) + "\n</pre><a href=x></html>\n"
def handle(c):
    try:
        data = b""
        while b"\r\n\r\n" not in data:
            d = c.recv(65536)
            if not d: return
            data += d
        req = data.decode("latin1")
        first = req.split("\r\n")[0]
        if "filesearching" in first:
            body = listing().encode()
            c.sendall(b"HTTP/1.0 200 OK\r\nContent-Type: text/html\r\nContent-Length: %d\r\nConnection: close\r\n\r\n" % len(body) + body)
        else:
            if "mirror" in first:
                time.sleep(0.02)
            body = b"x" * SIZE
            c.sendall(b"HTTP/1.0 206 Partial Content\r\nContent-Length: %d\r\nContent-Range: bytes 0-%d/%d\r\nAccept-Ranges: bytes\r\nConnection: close\r\n\r\n" % (SIZE, SIZE-1, SIZE) + body)
    except Exception:
        pass
    finally:
        try: c.close()
        except Exception: pass
s = socket.socket(); s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
s.bind(("127.0.0.1", int(sys.argv[1]))); s.listen(64)
open("ready", "w").close()
while True:
    c, _ = s.accept()
    threading.Thread(target=handle, args=(c,), daemon=True).start()
EOF
PORT=$((20000 + RANDOM % 20000))
python3 proxy.py $PORT &
PP=$!
for i in $(seq 100); do [ -f ready ] && break; sleep 0.05; done
export http_proxy=http://127.0.0.1:$PORT
for r in 1 2 3; do
  rm -f out.bin*
  timeout 20 "$BIN" -S4 -n 1 -T 5 -o out.bin http://orig.test/file.bin </dev/null >log.txt
done
kill $PP 2>/dev/null
wait 2>/dev/null
exit 0
