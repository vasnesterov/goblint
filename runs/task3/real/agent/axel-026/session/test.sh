#!/bin/bash
# Search mode (-S): a fake "filesearching.com" (via http_proxy) returns many
# FTPS mirrors; search_getspeeds() then runs conn_info()/ftp_size() on them
# in parallel threads (SSL_read in tcp_read, LIST reply parsing in ftp_size).
PROTO=${PROTO:-ftps}
openssl req -x509 -newkey rsa:2048 -nodes -keyout key.pem -out cert.pem \
	-days 2 -subj /CN=127.0.0.1 >/dev/null 2>&1
cat > srv.py <<'PYEOF'
import ssl, sys, socket, threading, time
FP = int(sys.argv[1]); HP = int(sys.argv[2]); PROTO = sys.argv[3]; NM = int(sys.argv[4])
ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
ctx.load_cert_chain('cert.pem', 'key.pem')
SIZE = 2000000
DATA = b'x' * SIZE
LISTING = b''.join(b'-rw-r--r-- 1 u g %d Jan 1 00:00 f%d.bin\r\n' % (SIZE, 0) for i in range(1))
LISTING = (b'drwxr-xr-x 2 u g 4096 Jan 1 00:00 d\r\n' * 30) + LISTING

def wrap(s):
    if PROTO == 'ftps':
        return ctx.wrap_socket(s, server_side=True)
    return s

def acceptor(ls, holder, ev):
    try:
        ls.settimeout(10)
        d, _ = ls.accept()
        holder.append(wrap(d))
    except Exception:
        pass
    ls.close()
    ev.set()

def send_data(h, payload):
    holder, ev = h
    ev.wait(10)
    if not holder:
        return
    d = holder[0]
    try:
        for i in range(0, len(payload), 16384):
            d.sendall(payload[i:i+16384])
        d.close()
    except Exception:
        pass

def ftp_client(c):
    try:
        c = wrap(c)
        f = c.makefile('rb')
        c.sendall(b'220 hi\r\n')
        ls = None; rest = 0
        while True:
            line = f.readline()
            if not line:
                break
            line = line.decode('latin1').rstrip('\r\n')
            cmd = line.split(' ', 1)[0]
            if not cmd.isalpha() or not cmd.isupper():
                continue
            if cmd == 'USER': c.sendall(b'230 ok\r\n')
            elif cmd == 'PASS': c.sendall(b'230 ok\r\n')
            elif cmd == 'TYPE': c.sendall(b'200 ok\r\n')
            elif cmd == 'REST':
                rest = int(line.split()[1]); c.sendall(b'350 ok\r\n')
            elif cmd == 'CWD': c.sendall(b'250 ok\r\n')
            elif cmd == 'SIZE': c.sendall(b'502 no\r\n')
            elif cmd == 'PASV':
                ls = socket.socket(); ls.bind(('127.0.0.1', 0)); ls.listen(1)
                p = ls.getsockname()[1]
                hold = []; ev = threading.Event()
                threading.Thread(target=acceptor, args=(ls, hold, ev), daemon=True).start()
                ls = (hold, ev)
                c.sendall(b'227 Entering Passive Mode (127,0,0,1,%d,%d)\r\n' % (p // 256, p % 256))
            elif cmd in ('LIST', 'RETR'):
                c.sendall(b'150 here\r\n')
                payload = LISTING if cmd == 'LIST' else DATA[rest:]
                if ls is not None:
                    send_data(ls, payload); ls = None
                c.sendall(b'226 done\r\n')
            elif cmd == 'QUIT':
                c.sendall(b'221 bye\r\n'); break
            else:
                c.sendall(b'500 what\r\n')
    except Exception:
        pass
    try: c.close()
    except Exception: pass

def http_client(c):
    try:
        c.settimeout(5)
        buf = b''
        while b'\r\n\r\n' not in buf:
            x = c.recv(4096)
            if not x: break
            buf += x
        body = b'<pre class=list>\n'
        for i in range(NM):
            body += b'<a href=%s://127.0.0.%d:%d/f*.bin\n' % (PROTO.encode(), i + 2, FP)
        body += b'</pre>\n'
        c.sendall(b'HTTP/1.0 200 OK\r\nContent-Length: %d\r\n\r\n' % len(body) + body)
        c.close()
    except Exception:
        pass

def serve(port, fn):
    s = socket.socket(); s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    s.bind(('0.0.0.0', port)); s.listen(64)
    while True:
        c, _ = s.accept()
        threading.Thread(target=fn, args=(c,), daemon=True).start()

threading.Thread(target=serve, args=(HP, http_client), daemon=True).start()
serve(FP, ftp_client)
PYEOF
FP=$((20000 + RANDOM % 20000))
HP=$((FP + 1))
NM=${NM:-14}
python3 srv.py $FP $HP $PROTO $NM &
SP=$!
for i in $(seq 50); do
	python3 -c "import socket;socket.create_connection(('127.0.0.1',$HP))" 2>/dev/null && break
	sleep 0.1
done
mkdir -p home
cat > home/.axelrc <<EOF
http_proxy = http://127.0.0.1:$HP
no_proxy = 127.0.0
search_threads = ${ST:-8}
search_amount = 15
search_timeout = 20
EOF
for r in $(seq ${RUNS:-2}); do
	rm -f f0.bin f0.bin.st 'f*.bin' 'f*.bin.st' out.bin out.bin.st
	HOME=$PWD/home timeout 25 "$BIN" -k -S -n 2 -q -o out.bin "$PROTO://127.0.0.1:$FP/f*.bin" </dev/null >/dev/null
done
kill $SP 2>/dev/null
wait 2>/dev/null
exit 0
