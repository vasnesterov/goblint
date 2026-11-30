#!/bin/bash
cat > srv.py <<"PYEOF"
import socket, sys, threading

port = int(sys.argv[1])
n = int(sys.argv[2]) if len(sys.argv) > 2 else 12

LIST = "<html><pre class=list>\n"
for k in range(n):
    LIST += "<a href=http://mirror%d.test/d/a.bin\n" % k
LIST += "</pre>\n<a href=x>\n</html>\n"
LIST = LIST.encode()

def handle(c):
    try:
        c.settimeout(2)
        data = b""
        while b"\r\n\r\n" not in data:
            d = c.recv(65536)
            if not d:
                break
            data += d
        if b"filesearching" in data:
            c.sendall(b"HTTP/1.0 200 OK\r\nContent-Type: text/html\r\nContent-Length: %d\r\n\r\n" % len(LIST) + LIST)
        elif b"mirror" in data:
            pass  # close immediately -> failure
        else:
            body = b"x" * 1000
            c.sendall(b"HTTP/1.1 200 OK\r\nContent-Length: 1000\r\nConnection: close\r\n\r\n" + body)
    except Exception:
        pass
    finally:
        try:
            c.close()
        except Exception:
            pass

s = socket.socket()
s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
s.bind(("127.0.0.1", port))
s.listen(64)
print("ready", flush=True)
while True:
    c, _ = s.accept()
    threading.Thread(target=handle, args=(c,), daemon=True).start()
PYEOF
PORT=18080
python3 srv.py $PORT 12 > srv.log 2>&1 &
SP=$!
for i in $(seq 50); do grep -q ready srv.log && break; sleep 0.1; done
export http_proxy=http://127.0.0.1:$PORT/
timeout 40 "$BIN" -S -n 2 -o out.bin http://127.0.0.1:$PORT/d/a.bin </dev/null
kill $SP 2>/dev/null
wait 2>/dev/null
exit 0
