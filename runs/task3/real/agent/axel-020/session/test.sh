#!/bin/bash
cat > srv.py <<'PY'
import socket, threading, time, sys
s = socket.socket(); s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
s.bind(('127.0.0.1', 0)); s.listen(100)
open('port.tmp','w').write(str(s.getsockname()[1]))
import os; os.rename('port.tmp','port')
n = [0]
def h(c):
    n[0] += 1
    k = n[0]
    try:
        c.recv(4096)
        if k == 1:
            c.sendall(b"HTTP/1.1 206 Partial Content\r\nContent-Length: 10000000\r\nContent-Range: bytes 0-9999999/10000000\r\nAccept-Ranges: bytes\r\n\r\n")
            time.sleep(0.05); c.close(); return
        time.sleep(30)
    except Exception: pass
while True:
    c, _ = s.accept()
    threading.Thread(target=h, args=(c,), daemon=True).start()
PY
python3 srv.py & SP=$!
for i in $(seq 50); do [ -s port ] && break; sleep 0.1; done
P=$(cat port)
for r in 1 2 3; do
  "$BIN" -n 16 -T 1 -o out$r http://127.0.0.1:$P/f & AP=$!
  sleep 0.$((RANDOM%9+1))
  kill -INT $AP
  wait $AP
done
kill $SP
