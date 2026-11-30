#!/bin/bash
export HOME=$PWD
cat > srv.py <<'EOF'
import socket, threading, time, sys
SIZE = 8*1024*1024
data = b'x' * 65536
def serve(s, stall):
    while True:
        c, _ = s.accept()
        threading.Thread(target=h, args=(c, stall), daemon=True).start()
def h(c, stall):
    try:
        if stall:
            time.sleep(60); return
        req = b''
        while b'\r\n\r\n' not in req:
            d = c.recv(4096)
            if not d: return
            req += d
        start, end = 0, SIZE - 1
        rng = None
        for line in req.split(b'\r\n'):
            if line.lower().startswith(b'range:'):
                rng = line.split(b'=')[1]
        if rng:
            a, b = rng.split(b'-')
            start = int(a); end = int(b) if b.strip() else SIZE - 1
        if rng:
            hdr = 'HTTP/1.1 206 Partial Content\r\nContent-Length: %d\r\nContent-Range: bytes %d-%d/%d\r\nAccept-Ranges: bytes\r\n\r\n' % (end-start+1, start, end, SIZE)
        else:
            hdr = 'HTTP/1.1 200 OK\r\nContent-Length: %d\r\nAccept-Ranges: bytes\r\n\r\n' % SIZE
        c.sendall(hdr.encode())
        if req.startswith(b'HEAD'): return
        pos = start
        while pos <= end:
            n = min(65536, end - pos + 1)
            c.sendall(data[:n]); pos += n
            time.sleep(0.05)
    except Exception:
        pass
    finally:
        try: c.close()
        except: pass
ports = []
for stall in (False, True):
    s = socket.socket(); s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    s.bind(('127.0.0.1', 0)); s.listen(256)
    ports.append(s.getsockname()[1])
    threading.Thread(target=serve, args=(s, stall), daemon=True).start()
open('port.tmp', 'w').write('%d %d' % tuple(ports))
import os; os.rename('port.tmp', 'port')
while True: time.sleep(100)
EOF
python3 srv.py & SP=$!
for i in $(seq 50); do [ -s port ] && break; sleep 0.1; done
read P1 P2 < port
export TSAN_OPTIONS="ignore_noninstrumented_modules=1 $TSAN_OPTIONS"
for t in 1 1.5 2; do
  rm -f f.bin f.bin.st
  "$BIN" -n 4 -q -o f.bin "http://127.0.0.1:$P1/f.bin" "https://127.0.0.1:$P2/f.bin" & AP=$!
  sleep $t
  kill -INT $AP
  wait $AP
done
kill $SP
