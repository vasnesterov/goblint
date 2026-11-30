#!/bin/bash
# Flaky HTTP server: every ranged request gets a short body then a close,
# so axel's setup threads call tcp_connect (getaddrinfo/freeaddrinfo) concurrently and repeatedly.
cat > srv.py <<'PYEOF'
import socket, threading, sys, re
SIZE = 100000000
port = int(sys.argv[1])
s = socket.socket(socket.AF_INET6 if ':' in sys.argv[2] else socket.AF_INET)
s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
s.bind((sys.argv[2], port))
s.listen(512)
CHUNK = b'x' * 4096
def h(c):
    try:
        data = b''
        while b'\r\n\r\n' not in data:
            d = c.recv(4096)
            if not d:
                return
            data += d
        m = re.search(rb'Range: bytes=(\d+)-(\d*)', data, re.I)
        start = int(m.group(1)) if m else 0
        end = int(m.group(2)) if m and m.group(2) else SIZE - 1
        hdr = ('HTTP/1.1 206 Partial Content\r\nContent-Length: %d\r\n'
               'Content-Range: bytes %d-%d/%d\r\nAccept-Ranges: bytes\r\n'
               'Connection: close\r\n\r\n' % (end - start + 1, start, end, SIZE))
        c.sendall(hdr.encode())
        c.sendall(CHUNK if start > 0 else CHUNK * 4)
    except Exception:
        pass
    finally:
        try: c.close()
        except Exception: pass
while True:
    c, _ = s.accept()
    threading.Thread(target=h, args=(c,), daemon=True).start()
PYEOF
python3 srv.py 8089 127.0.0.1 &
P1=$!
python3 srv.py 8088 ::1 &
P2=$!
sleep 0.7
timeout 15 "$BIN" -q -n 48 -o out1 http://localhost:8089/f.bin http://localhost:8088/f.bin >/dev/null
timeout 10 "$BIN" -q -n 16 -T 1 -o out2 http://localhost:8089/f.bin >/dev/null
kill $P1 $P2 2>/dev/null
rm -f out1* out2*
exit 0
