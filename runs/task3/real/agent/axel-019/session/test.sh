#!/bin/bash
cat > srv.py <<'PY'
import socket, threading, sys, time, os
mode = sys.argv[1]
s = socket.socket(); s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
s.bind(('127.0.0.1', 0)); s.listen(256)
with open('port.tmp','w') as f: f.write(str(s.getsockname()[1]))
os.rename('port.tmp', 'port')
n = [0]
SIZE = 10000000
HDR = ("HTTP/1.1 206 Partial Content\r\nContent-Range: bytes 0-%d/%d\r\nContent-Length: %d\r\nAccept-Ranges: bytes\r\n\r\n" % (SIZE-1, SIZE, SIZE)).encode()
def h(c, k):
    try:
        c.recv(65536)
        if k == 0:
            c.sendall(HDR); c.close()
        elif mode == 'hang':
            time.sleep(100)
        else:
            c.sendall(HDR); c.close()
    except Exception: pass
while True:
    c, _ = s.accept()
    threading.Thread(target=h, args=(c, n[0]), daemon=True).start()
    n[0] += 1
PY
export HOME=$PWD
printf 'reconnect_delay = 0\nconnection_timeout = 1\n' > .axelrc
for r in 1 2 3; do
  rm -f out out.st port
  python3 srv.py close & SP=$!
  while [ ! -s port ]; do sleep 0.05; done
  PORT=$(cat port)
  "$BIN" -n 16 -q -o out "http://127.0.0.1:$PORT/f" & AP=$!
  sleep 8
  kill -INT $AP
  sleep 2; kill -9 $AP 2>/dev/null
  wait $AP
  kill $SP; wait $SP
done
