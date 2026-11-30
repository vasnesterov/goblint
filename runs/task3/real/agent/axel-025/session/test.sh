#!/bin/bash
cat > srv.py <<'PYEOF'
import socket, threading, re, sys, time, random
P = int(sys.argv[1]); N = 1000; K = int(sys.argv[2]) if len(sys.argv) > 2 else 20
def handle(c):
    try:
        c.settimeout(10)
        d = b''
        while b'\r\n\r\n' not in d:
            x = c.recv(65536)
            if not x: break
            d += x
        line = d.split(b'\n', 1)[0].decode('latin1')
        if 'filesearching' in line:
            body = '<pre class=list\n' + ''.join('<a href=http://127.0.0.1:%d/r/%d/0 x\n' % (P, i) for i in range(1, 15)) + '</pre>'
            c.sendall(('HTTP/1.0 200 OK\r\nContent-Length: %d\r\n\r\n' % len(body)).encode() + body.encode())
            return
        m = re.search(r'/r/(\d+)/(\d+)', line)
        if m:
            i, n = int(m.group(1)), int(m.group(2))
            if n < (K if i % 2 else 3 * i):
                c.sendall(('HTTP/1.0 302 Found\r\nLocation: http://127.0.0.1:%d/r/%d/%d/%s\r\nContent-Length: 0\r\n\r\n' % (P, i, n + 1, 'z' * (n + 1))).encode())
                return
        c.sendall(('HTTP/1.0 200 OK\r\nContent-Length: %d\r\n\r\n' % N).encode() + b'a' * N)
    except Exception:
        pass
    finally:
        try: c.close()
        except Exception: pass
s = socket.socket(); s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
s.bind(('127.0.0.1', P)); s.listen(256)
while True:
    c, _ = s.accept()
    threading.Thread(target=handle, args=(c,), daemon=True).start()
PYEOF
P=$((20000 + RANDOM % 20000))
python3 srv.py $P ${K:-1000000} &
SP=$!
sleep 0.5
export HOME=$PWD
cat > .axelrc <<EOC
search_timeout = 1
search_threads = 14
search_amount = 15
max_redirect = 100000
EOC
export http_proxy=http://127.0.0.1:$P
for k in $(seq ${ITER:-3}); do
  timeout 15 "$BIN" -S -q -o out$k http://127.0.0.1:$P/file.bin >/dev/null
done
kill $SP
