#!/bin/bash
cat > srv.py <<'PY'
import socket, threading, time, sys, os, random
SIZE=10*1024*1024
mode=sys.argv[1]
s=socket.socket(); s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR,1)
s.bind(('127.0.0.1',0)); s.listen(128)
open('port.tmp','w').write(str(s.getsockname()[1]))
os.rename('port.tmp','port')
def h(c):
    d=b''
    try:
        while b'\r\n\r\n' not in d:
            x=c.recv(4096)
            if not x: return
            d+=x
        if b'Range: bytes=0-\r\n' in d:
            c.sendall(b'HTTP/1.1 206 Partial Content\r\nContent-Length: %d\r\nContent-Range: bytes 0-%d/%d\r\n\r\n'%(SIZE,SIZE-1,SIZE))
            c.close(); return
        if mode=='close':
            c.close(); return
        if mode=='bad':
            c.sendall(b'HTTP/1.1 500 X\r\n\r\n'); c.close(); return
        time.sleep(30)
    except Exception: pass
while True:
    c,_=s.accept(); threading.Thread(target=h,args=(c,),daemon=True).start()
PY
for mode in close bad stall; do
  rm -f port
  python3 srv.py $mode & SP=$!
  while [ ! -s port ]; do sleep 0.05; done
  P=$(cat port)
  for d in 0.2 0.6 1.2; do
    rm -f out out.st
    "$BIN" -n 16 -q -o out "http://127.0.0.1:$P/f.bin" & AP=$!
    sleep $d
    kill -INT $AP
    wait $AP
  done
  kill $SP
done
