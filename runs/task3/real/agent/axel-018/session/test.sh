#!/bin/bash
export HOME=$PWD
cat > .axelrc <<'EOF'
connection_timeout = 1
reconnect_delay = 1
EOF
cat > srv.py <<'EOF'
import socket, threading, sys, time, re, random
SIZE = int(sys.argv[2])
data = bytes((i * 7) & 0xff for i in range(SIZE))
s = socket.socket(); s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
s.bind(('127.0.0.1', int(sys.argv[1]))); s.listen(128)
cnt = [0]
def h(c):
    try:
        req = b''
        while b'\r\n\r\n' not in req:
            d = c.recv(4096)
            if not d: return
            req += d
        cnt[0] += 1
        n = cnt[0]
        m = re.search(rb'Range: bytes=(\d+)-(\d*)', req)
        st = int(m.group(1)) if m else 0
        en = int(m.group(2)) if m and m.group(2) else SIZE - 1
        if n > 1:
            r = random.random()
            if r < 0.3:
                time.sleep(30); return
        body = data[st:en+1]
        hdr = (b'HTTP/1.1 206 Partial Content\r\nContent-Length: %d\r\nContent-Range: bytes %d-%d/%d\r\nAccept-Ranges: bytes\r\n\r\n' % (len(body), st, en, SIZE)) if m else (b'HTTP/1.1 200 OK\r\nContent-Length: %d\r\nAccept-Ranges: bytes\r\n\r\n' % SIZE)
        c.sendall(hdr)
        ch = 16384
        cut = len(body) if random.random() < 0.6 else random.randrange(0, max(1, len(body)))
        for i in range(0, cut, ch):
            c.sendall(body[i:min(i+ch, cut)])
            time.sleep(0.003)
        if cut < len(body):
            time.sleep(random.random()*2)
    except Exception:
        pass
    finally:
        c.close()
while True:
    c, _ = s.accept()
    threading.Thread(target=h, args=(c,), daemon=True).start()
EOF
PORT=$((20000 + RANDOM % 20000))
python3 srv.py $PORT 3000000 &
SP=$!
sleep 0.5
for k in 1 2 3 4 5 6; do
  "$BIN" -v -n 6 -o out$k "http://127.0.0.1:$PORT/file" >/dev/null &
  AP=$!
  sleep $((1 + k % 3)).$((RANDOM % 10))
  kill -TERM $AP 2>/dev/null
  wait $AP
done
kill $SP
