#!/bin/bash
cat > proxy.py <<'PY'
import socket, threading, re, sys
s = socket.socket(); s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
s.bind(("127.0.0.1", 0)); s.listen(64)
open("port.tmp", "w").write(str(s.getsockname()[1]))
import os; os.rename("port.tmp", "port")
N = 12
bar = threading.Barrier(3)
def handle(c):
    try:
        c.settimeout(5)
        d = b""
        while b"\r\n\r\n" not in d:
            x = c.recv(4096)
            if not x: break
            d += x
        t = d.decode("latin1")
        m = re.search(r"http://(?:[^/@\s]*@)?([^/:@\s]+)", t)
        host = m.group(1) if m else ""
        if host == "www.filesearching.com":
            body = "<html><pre class=list>" + "\n".join(
                "<a href=http://u@m%d/f.bin?" % i for i in range(N)) + "\n</pre><a href=http://zz/ </html>"
            c.sendall(("HTTP/1.0 200 OK\r\nContent-Length: %d\r\n\r\n%s" % (len(body), body)).encode())
        elif host.startswith("m"):
            try:
                bar.wait(timeout=1.5)
            except Exception:
                pass
            c.sendall(("HTTP/1.0 302 Found\r\nLocation: http://u@r%s/f.bin\r\nContent-Length: 0\r\n\r\n" % host[1:]).encode())
        else:
            c.sendall(b"HTTP/1.0 206 Partial Content\r\nContent-Range: bytes 1-999/1000\r\nContent-Length: 999\r\n\r\n" + b"x"*999)
    except Exception:
        pass
    finally:
        c.close()
while True:
    c, _ = s.accept()
    threading.Thread(target=handle, args=(c,), daemon=True).start()
PY
python3 proxy.py &
PP=$!
for i in $(seq 100); do [ -s port ] && break; sleep 0.05; done
PORT=$(cat port)
export http_proxy=http://127.0.0.1:$PORT
export TSAN_OPTIONS="${TSAN_OPTIONS:+$TSAN_OPTIONS }suppress_equal_addresses=0"
for k in 1 2 3 4 5 6 7 8; do
  timeout 15 "$BIN" -S -n 2 -o out$k http://orig/f.bin < /dev/null
done
kill $PP
true
