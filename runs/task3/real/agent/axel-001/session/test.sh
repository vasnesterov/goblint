#!/bin/bash
cat > srv.py <<'PY'
import socket, threading, sys, time
s = socket.socket(); s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
s.bind(('127.0.0.1', 0)); s.listen(128)
open('port.tmp', 'w').write(str(s.getsockname()[1]))
import os; os.rename('port.tmp', 'port')
N = 15
cnt = [0]
def handle(c):
    try:
        d = b''
        c.settimeout(5)
        while b'\r\n\r\n' not in d:
            x = c.recv(4096)
            if not x: break
            d += x
        line = d.split(b'\n', 1)[0].decode('latin1')
        if 'filesearching' in line:
            body = '<pre class=list><a href=http://m0.test/f.bin>\n'
            for i in range(1, N):
                body += '<a href=http://m%d.test/f.bin>\n' % i
            body += '</pre>\n'
            resp = 'HTTP/1.0 200 OK\r\nContent-Length: %d\r\n\r\n%s' % (len(body), body)
        elif 'orig.test' in line:
            resp = 'HTTP/1.0 200 OK\r\nContent-Length: 100\r\n\r\n' + 'a' * 100
        elif 'dest' in line:
            time.sleep(0.05)
            resp = 'HTTP/1.0 200 OK\r\nContent-Length: 50\r\n\r\n' + 'b' * 50
        else:
            cnt[0] += 1
            resp = 'HTTP/1.0 302 Found\r\nLocation: http://dest%d.test/f.bin\r\nContent-Length: 0\r\n\r\n' % cnt[0]
        c.sendall(resp.encode())
    except Exception:
        pass
    c.close()
while True:
    c, _ = s.accept()
    threading.Thread(target=handle, args=(c,), daemon=True).start()
PY
python3 srv.py & SP=$!
for i in $(seq 100); do [ -s port ] && break; sleep 0.05; done
P=$(cat port)
export HOME=$PWD
printf 'search_threads = 8\nsearch_amount = 15\n' > .axelrc
for r in 1 2 3; do
  http_proxy=http://127.0.0.1:$P timeout 12 "$BIN" -S -H 'Authorization: Bearer x' -H 'X-Foo: y' -o out http://orig.test/f.bin >/dev/null </dev/null
  rm -f out out.st
done
kill $SP
