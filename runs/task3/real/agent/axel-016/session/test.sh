#!/bin/bash
# Stress axel's reconnect / reactivate / resume paths under TSan.
W=$(pwd)
export HOME=$W
PORT=$((20000 + RANDOM % 20000))
cat > srv.py <<'EOF'
import socket, threading, sys, time, re, os, random
SIZE = int(sys.argv[2])
data = bytes((i * 7) & 0xff for i in range(SIZE))
cnt = [0]
lk = threading.Lock()
def handle(c):
    try:
        req = b''
        while b'\r\n\r\n' not in req:
            d = c.recv(4096)
            if not d:
                return
            req += d
        with lk:
            cnt[0] += 1
            n_req = cnt[0]
        m = re.search(rb'Range: bytes=(\d+)-(\d*)', req, re.I)
        if m:
            a = int(m.group(1)); b = int(m.group(2)) if m.group(2) else SIZE - 1
            b = min(b, SIZE - 1)
            hdr = 'HTTP/1.1 206 Partial Content\r\nContent-Length: %d\r\nContent-Range: bytes %d-%d/%d\r\nAccept-Ranges: bytes\r\nConnection: close\r\n\r\n' % (b - a + 1, a, b, SIZE)
        else:
            a, b = 0, SIZE - 1
            hdr = 'HTTP/1.1 200 OK\r\nContent-Length: %d\r\nAccept-Ranges: bytes\r\nConnection: close\r\n\r\n' % SIZE
        mode = random.random()
        if n_req > 1 and mode < 0.3:
            time.sleep(random.random() * 0.5)
        c.sendall(hdr.encode())
        if req.startswith(b'HEAD'):
            return
        pos = a
        stop = b + 1
        if n_req > 1 and mode < 0.5:
            stop = min(stop, a + random.randint(0, 200000))
        while pos < stop:
            n = min(8192, stop - pos)
            c.sendall(data[pos:pos + n])
            pos += n
            time.sleep(0.002)
        if stop <= b and random.random() < 0.5:
            time.sleep(3)
    except Exception:
        pass
    finally:
        try: c.close()
        except Exception: pass
s = socket.socket()
s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
s.bind(('127.0.0.1', int(sys.argv[1])))
s.listen(128)
while True:
    c, _ = s.accept()
    threading.Thread(target=handle, args=(c,), daemon=True).start()
EOF
cat > .axelrc <<'EOF'
connection_timeout = 1
reconnect_delay = 0
EOF
python3 srv.py $PORT 3000000 &
SP=$!
sleep 0.5
for k in 1 2 3 4 5 6; do
  rm -f out.bin out.bin.st
  timeout -s INT 2 "$BIN" -n 6 -v -o out.bin http://127.0.0.1:$PORT/f.bin >>out.txt 2>>log.txt
  timeout -s INT 6 "$BIN" -n 6 -v -o out.bin http://127.0.0.1:$PORT/f.bin >>out.txt 2>>log.txt
done
grep -c -E "Reactiv|timed out|closed" out.txt >&2
cat log.txt >&2
kill $SP
