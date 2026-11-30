#!/bin/bash
# Fake filesearching.com via an HTTP proxy, plus local plain-FTP (original
# URL), HTTPS and implicit-FTPS servers acting as "mirrors".  axel -S then runs
# many concurrent search_speedtest threads that do TLS handshakes / SSL_read
# on 127.0.0.1 at the same time.
W=$PWD
NM=${NM:-60}
openssl req -x509 -newkey rsa:2048 -nodes -keyout key.pem -out cert.pem \
    -days 3650 -subj /CN=127.0.0.1 >/dev/null 2>&1
cat > srv.py <<'EOF'
import socket, threading, sys, time, random, ssl
NM = int(sys.argv[1]); DLY = float(sys.argv[2]); MODE = sys.argv[3]
SIZE = 100
DATA = b'x' * SIZE
ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
ctx.load_cert_chain('cert.pem', 'key.pem')

def listener(port, fn, tls):
    s = socket.socket(); s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    s.bind(('127.0.0.1', port)); s.listen(512)
    def loop():
        while True:
            c, _ = s.accept()
            threading.Thread(target=wrap, args=(c, fn, tls), daemon=True).start()
    threading.Thread(target=loop, daemon=True).start()

def wrap(c, fn, tls):
    try:
        c.settimeout(20)
        if tls:
            c = ctx.wrap_socket(c, server_side=True)
        fn(c, tls)
    except Exception:
        pass
    try: c.close()
    except Exception: pass

def mirror(i):
    m = MODE
    if m == 'mix': m = ['https', 'ftps'][i % 2]
    if m == 'https': return 'https://127.0.0.1:8443/m%d/file.bin' % i
    if m == 'ftps': return 'ftps://127.0.0.1:9990/m%d/file.bin' % i
    return 'ftp://127.0.0.1:2121/m%d/file.bin' % i

def proxy(c, tls):
    buf = b''
    while b'\r\n\r\n' not in buf:
        d = c.recv(4096)
        if not d: break
        buf += d
    lines = ''.join('<a href=%s\n' % mirror(i) for i in range(NM))
    body = ('<html><pre class=list>' + lines + '</pre><a href=x></html>\n').encode()
    c.sendall(b'HTTP/1.0 200 OK\r\nContent-Length: %d\r\n\r\n' % len(body) + body)

def http(c, tls):
    while True:
        buf = b''
        while b'\r\n\r\n' not in buf:
            d = c.recv(4096)
            if not d: return
            buf += d
        hdr = buf.lower()
        if b'range: bytes=' in hdr:
            st = int(hdr.split(b'range: bytes=')[1].split(b'-')[0])
            body = DATA[st:]
            c.sendall(b'HTTP/1.1 206 Partial Content\r\nContent-Range: bytes %d-%d/%d\r\nContent-Length: %d\r\nConnection: close\r\n\r\n' % (st, SIZE - 1, SIZE, len(body)) + body)
        else:
            c.sendall(b'HTTP/1.1 200 OK\r\nContent-Length: %d\r\nConnection: close\r\n\r\n' % SIZE + DATA)
        return

BANNER = ''.join('220-Welcome line %03d %s\r\n' % (i, 'y' * 60) for i in range(20)) + '220 ready\r\n'
def ssend(c, s):
    for ln in s.encode().split(b'\n'):
        if not ln: continue
        c.sendall(ln + b'\n')
        if DLY: time.sleep(random.random() * DLY)

def ftp(c, tls):
    ssend(c, BANNER)
    dsock = None
    while True:
        d = c.recv(4096)
        if not d: break
        cmd = d.split(b'\r\n')[0].decode(errors='replace')
        w = cmd.split(' ')[0].upper()
        if w == 'USER': r = '230-' + 'z'*100 + '\r\n230 ok\r\n'
        elif w == 'PASS': r = '230 ok\r\n'
        elif w == 'TYPE': r = '200 ok\r\n'
        elif w == 'REST': r = '350 ok\r\n'
        elif w == 'CWD': r = ''.join('250-cwd %d %s\r\n' % (i, 'q'*50) for i in range(10)) + '250 ok\r\n'
        elif w == 'SIZE': r = '213 %d\r\n' % SIZE
        elif w == 'PASV':
            if dsock: dsock.close()
            dsock = socket.socket(); dsock.bind(('127.0.0.1', 0)); dsock.listen(1)
            p = dsock.getsockname()[1]
            r = '227 Entering Passive Mode (127,0,0,1,%d,%d)\r\n' % (p // 256, p % 256)
        elif w in ('RETR', 'LIST'):
            c.sendall(b'150 ok\r\n')
            if dsock:
                dsock.settimeout(5)
                try:
                    dc, _ = dsock.accept()
                    if tls: dc = ctx.wrap_socket(dc, server_side=True)
                    if w == 'RETR': dc.sendall(DATA)
                    else: dc.sendall(b'-rw-r--r-- 1 u g %d Jan 1 2020 file.bin\r\n' % SIZE)
                    dc.close()
                except Exception: pass
                dsock.close(); dsock = None
            r = '226 done\r\n'
        elif w == 'QUIT': c.sendall(b'221 bye\r\n'); break
        else: r = '200 ok\r\n'
        ssend(c, r)

listener(8080, proxy, False)
listener(2121, ftp, False)
listener(9990, ftp, True)
listener(8443, http, True)
while True: time.sleep(100)
EOF
python3 srv.py "$NM" "${DLY:-0.0005}" "${MODE:-mix}" &
SP=$!
mkdir -p home
cat > home/.axelrc <<EOF
search_timeout = ${TMO:-0}
search_threads = ${THR:-30}
search_amount = $((NM+5))
search_top = 2
http_proxy = 127.0.0.1:8080
no_proxy = 127.0.0.1
EOF
for i in $(seq 50); do
  python3 -c 'import socket
for p in (2121,8080,9990,8443): socket.create_connection(("127.0.0.1",p)).close()' 2>/dev/null && break
  sleep 0.1
done
for r in $(seq ${RUNS:-4}); do
  rm -f file.bin file.bin.st
  HOME=$W/home timeout -s INT ${TO:-15} "$BIN" -k -S2 -q -o file.bin ftp://127.0.0.1:2121/orig/file.bin </dev/null
done
kill $SP 2>/dev/null
wait 2>/dev/null
