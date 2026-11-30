#!/bin/bash
cat > srv.py <<'PYEOF'
import socket, threading, sys
port = int(sys.argv[1])
SIZE = 5000
def handle(c):
    try:
        data = b''
        while b'\r\n\r\n' not in data:
            d = c.recv(65536)
            if not d: break
            data += d
        first = data.split(b'\r\n', 1)[0]
        if b'filesearching' in data.split(b'\r\n\r\n')[0][:4096] and b'cgi-bin' in first:
            lines = ''.join('<a href=http://127.0.0.1:%d/m%d/file.bin>x</a>\n' % (port, i) for i in range(14))
            body = ('<html><pre class=list>\n' + lines + '</pre></html>').encode()
            c.sendall(b'HTTP/1.0 200 OK\r\nContent-Length: %d\r\nConnection: close\r\n\r\n' % len(body) + body)
        else:
            rng = b'Range: bytes=' in data or b'range: bytes=' in data
            if rng:
                hdr = b'HTTP/1.0 206 Partial Content\r\nContent-Range: bytes 1-%d/%d\r\nContent-Length: %d\r\nConnection: close\r\n\r\n' % (SIZE-1, SIZE, SIZE-1)
                body = b'a' * (SIZE-1)
            else:
                hdr = b'HTTP/1.0 200 OK\r\nContent-Length: %d\r\nConnection: close\r\n\r\n' % SIZE
                body = b'a' * SIZE
            if first.startswith(b'HEAD'):
                body = b''
            c.sendall(hdr + body)
    except Exception:
        pass
    finally:
        try: c.close()
        except Exception: pass
s = socket.socket()
s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
s.bind(('127.0.0.1', port))
s.listen(128)
open('ready', 'w').close()
while True:
    c, _ = s.accept()
    threading.Thread(target=handle, args=(c,), daemon=True).start()
PYEOF
PORT=$((20000 + RANDOM % 20000))
python3 -I ./srv.py $PORT &
SP=$!
for i in $(seq 100); do [ -f ready ] && break; sleep 0.05; done
for r in 1 2 3; do
  http_proxy=http://127.0.0.1:$PORT timeout 20 "$BIN" -S -v -n 1 -o out$r.bin "http://127.0.0.1:$PORT/orig/file.bin" </dev/null
done
kill $SP 2>/dev/null
wait 2>/dev/null
exit 0
