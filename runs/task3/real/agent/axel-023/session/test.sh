#!/bin/bash
cat > srv.py <<'PY'
import socket, threading, time, sys, os
SIZE=100*1024*1024
s=socket.socket(); s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR,1)
s.bind(('127.0.0.1',0)); s.listen(256)
open('port.tmp','w').write(str(s.getsockname()[1]))
os.rename('port.tmp','port')
def h(c):
    try:
        d=b''
        while b'\r\n\r\n' not in d:
            x=c.recv(4096)
            if not x: return
            d+=x
        if b'bytes=1-\r\n' in d:
            c.sendall(b"HTTP/1.1 206 Partial Content\r\nContent-Range: bytes 1-%d/%d\r\nContent-Length: %d\r\n\r\n"%(SIZE-1,SIZE,SIZE-1))
            time.sleep(0.2); c.close(); return
        c.sendall(b"HTTP/1.1 206 Partial Content\r\n")
        while True:
            c.sendall(b"X-A: "+b"a"*100+b"\r\n"); time.sleep(0.003)
    except Exception: pass
while True:
    c,_=s.accept()
    threading.Thread(target=h,args=(c,),daemon=True).start()
PY
python3 srv.py & SP=$!
for i in $(seq 50); do [ -s port ] && break; sleep 0.1; done
P=$(cat port)
for r in $(seq 10); do
  rm -f out out.st
  "$BIN" -n 16 -q -o out http://127.0.0.1:$P/f > log 2>&1 &
  AP=$!
  sleep 0.$((RANDOM % 9 + 1))
  sleep 0.$((RANDOM % 9 + 1))
  kill -INT $AP
  ( sleep 4; kill -9 $AP 2>/dev/null ) &
  wait $AP
done
kill $SP
