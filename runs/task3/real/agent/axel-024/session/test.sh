#!/bin/bash
# Search mode (-S) through a local "proxy" that fakes the search engine.
# Speed-test threads call conn_set -> netrc_parse (cache hits read e->pass at
# netrc.c:391); redirect chains to fresh hosts make them hold the netrc lock
# for long lookups in a big netrc file, and search_timeout cancels them
# asynchronously.  main then frees the cache (netrc.c:209) in conf_free.
D=$PWD
export HOME=$D
PORT=${PORT:-18081}
NRES=${NRES:-12}

cat > srv.py <<'EOF'
import socket, threading, sys, re
port = int(sys.argv[1]); nres = int(sys.argv[2])
s = socket.socket(); s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
s.bind(('127.0.0.1', port)); s.listen(256)
cnt = [0]; lk = threading.Lock()
def h(c):
    try:
        data = b''
        while b'\r\n\r\n' not in data:
            d = c.recv(65536)
            if not d: break
            data += d
        if b'filesearching' in data:
            body = b'<pre class=list>\n'
            for i in range(nres):
                body += b'<a href=http://127.0.0.1:%d/m%d \n' % (port, i)
            body += b'</pre>\n<a href=x\n'
            c.sendall(b'HTTP/1.0 200 OK\r\nContent-Length: %d\r\n\r\n' % len(body) + body)
            return
        m = re.search(rb'http://([^/:\s]+)(?::\d+)?/(m\d+)', data)
        if m and (m.group(1) != b'127.0.0.1' or b'/m' in data[:40] or True):
            with lk:
                cnt[0] += 1; n = cnt[0]
            loc = b'http://r%d.example/%s' % (n, m.group(2))
            c.sendall(b'HTTP/1.0 302 Found\r\nLocation: ' + loc + b'\r\nContent-Length: 0\r\n\r\n')
            return
        c.sendall(b'HTTP/1.0 206 Partial Content\r\nContent-Length: 1\r\nContent-Range: bytes 0-0/1000\r\n\r\nx')
    except Exception:
        pass
    finally:
        try: c.close()
        except Exception: pass
while True:
    c, _ = s.accept()
    threading.Thread(target=h, args=(c,), daemon=True).start()
EOF

python3 srv.py $PORT $NRES &
SP=$!

python3 - <<EOF
with open('netrc','w') as f:
    f.write('machine 127.0.0.1 login u password secretpw\n')
    f.write('machine www.filesearching.com login a password b\n')
    for i in range(${NLINES:-60000}):
        f.write('machine host%d.invalid login user%d password pass%d\n' % (i, i, i))
EOF

for i in $(seq 50); do (echo > /dev/tcp/127.0.0.1/$PORT) 2>/dev/null && break; sleep 0.1; done

cat > .axelrc <<EOF
search_timeout = ${STO:-1}
search_threads = ${THREADS:-8}
search_amount = 15
http_proxy = http://127.0.0.1:$PORT
EOF

export http_proxy=http://127.0.0.1:$PORT
timeout ${TMO:-25} "$BIN" -S -R"$D/netrc" -n 1 -q -o out "http://127.0.0.1:$PORT/file.bin" > axel.out 2>&1
echo "axel exit $?"
grep -v '^Redirect\|^Too many' axel.out | head -c 20000
kill $SP 2>/dev/null
wait 2>/dev/null
exit 0
