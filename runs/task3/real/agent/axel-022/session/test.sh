#!/bin/bash
grep -q filesearching /etc/hosts 2>/dev/null || echo "127.0.0.1 www.filesearching.com" >> /etc/hosts
cat > srv.py <<'PY'
import socket, threading, time, sys, random
SIZE = 1_000_000
def mk(port):
    s = socket.socket(); s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    s.bind(('127.0.0.1', port)); s.listen(256); return s
fs = mk(0); P = fs.getsockname()[1]
ss = mk(80)
NURL = int(sys.argv[1]) if len(sys.argv) > 1 else 40
def search(c):
    try:
        c.recv(4096)
        body = "<pre class=list>\n" + "".join(
            "x <a href=http://127.0.0.1:%d/g%d>f</a>\n" % (P, i) for i in range(NURL)) + "</pre><a href=\n"
        c.sendall(b"HTTP/1.0 200 OK\r\nContent-Length: %d\r\n\r\n" % len(body) + body.encode())
        time.sleep(0.2); c.close()
    except Exception: pass
def fileh(c):
    try:
        req = c.recv(4096)
        if b"GET /f " in req:
            c.sendall(b"HTTP/1.1 206 Partial Content\r\nContent-Range: bytes 0-%d/%d\r\nContent-Length: %d\r\n\r\n" % (SIZE-1, SIZE, SIZE))
            time.sleep(0.3); c.close(); return
        c.sendall(b"HTTP/1.1 206 Partial Content\r\nX-A: ")
        for _ in range(random.randint(0, 3000)):
            c.sendall(b"a"); time.sleep(0.0005)
        c.sendall(b"\r\nContent-Range: bytes 0-%d/%d\r\nContent-Length: %d\r\n\r\n" % (SIZE-1, SIZE, SIZE))
        time.sleep(1); c.close()
    except Exception: pass
def loop(s, f):
    while True:
        c, _ = s.accept()
        threading.Thread(target=f, args=(c,), daemon=True).start()
threading.Thread(target=loop, args=(ss, search), daemon=True).start()
open('port','w').write(str(P))
loop(fs, fileh)
PY
python3 srv.py ${NURL:-40} & SP=$!
for i in $(seq 50); do [ -s port ] && break; sleep 0.1; done
P=$(cat port)
export HOME=$PWD
printf 'search_timeout = %s\nsearch_threads = %s\n' "${ST:-1}" "${TH:-8}" > .axelrc
timeout -s TERM ${DUR:-30} "$BIN" -S${NS:-40} -n 1 -o out http://127.0.0.1:$P/f > log 2>&1
grep -A30 "WARNING: ThreadSanitizer" log | head -80
kill $SP
