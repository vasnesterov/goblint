#!/bin/bash
# FTP server: first control connection behaves normally (so axel learns the
# size); every later connection gets an endless multi-line greeting so the
# setup threads stay busy inside ftp_wait() when they are asynchronously
# cancelled (by restart_connections' reconnect_delay and by axel_close()).
cat > srv.py <<'PY'
import socket, threading, time, os
s = socket.socket(); s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
s.bind(('127.0.0.1', 0)); s.listen(200)
open('port.tmp','w').write(str(s.getsockname()[1]))
os.rename('port.tmp','port')
first = [True]
def serve(c):
    f = c.makefile('rb')
    c.sendall(b'220 hi\r\n')
    for line in f:
        cmd = line.decode().strip().split(' ')[0].upper()
        if cmd in ('USER','PASS'): c.sendall(b'230 ok\r\n')
        elif cmd == 'TYPE': c.sendall(b'200 ok\r\n')
        elif cmd == 'CWD': c.sendall(b'250 ok\r\n')
        elif cmd == 'SIZE': c.sendall(b'213 10000000\r\n')
        elif cmd == 'REST': c.sendall(b'350 ok\r\n')
        else:
            time.sleep(1000)
def flood(c):
    try:
        c.sendall(b'220-')
        chunk = b'x' * 64
        while True:
            c.sendall(chunk)
            time.sleep(0.0005)
    except Exception:
        pass
while True:
    c, _ = s.accept()
    if first[0]:
        first[0] = False
        threading.Thread(target=serve, args=(c,), daemon=True).start()
    else:
        threading.Thread(target=flood, args=(c,), daemon=True).start()
PY
mkdir -p home
printf 'reconnect_delay = 1\n' > home/.axelrc
for r in $(seq ${RUNS:-8}); do
  rm -f out out.st port
  python3 srv.py &
  SP=$!
  for i in $(seq 50); do [ -s port ] && break; sleep 0.1; done
  PORT=$(cat port)
  HOME=$PWD/home "$BIN" -n ${NC:-24} -q -o out "ftp://localhost:$PORT/dir/file.bin" >/dev/null &
  AP=$!
  sleep $(python3 -c "import random;print(1.0+random.random()*1.5)")
  kill -INT $AP 2>/dev/null
  sleep 2
  kill -KILL $AP 2>/dev/null
  wait $AP
  kill $SP; wait $SP 2>/dev/null
done
