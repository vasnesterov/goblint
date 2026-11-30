#!/bin/bash
cat > srv.py <<'PY'
import socket, threading, re, sys, time
SIZE=1000
def handle(c):
    try:
        data=b''
        c.settimeout(5)
        while b'\r\n\r\n' not in data:
            d=c.recv(65536)
            if not d: break
            data+=d
        t=data.decode('latin1')
        m=re.search(r'http://([^/:\s]+)', t)
        host=m.group(1) if m else ''
        sys.stderr.write("REQ %s\n" % host)
        if 'filesearching' in host:
            body='<html><pre class=list\n'+''.join('x <a href=http://m%d.test/f.bin\n'%i for i in range(1,15))+'</pre>\n'
            body=body.encode()
            c.sendall(b'HTTP/1.0 200 OK\r\nContent-Length: %d\r\n\r\n'%len(body)+body)
        elif host.startswith('m'):
            time.sleep(0.05)
            c.sendall(('HTTP/1.0 302 Found\r\nLocation: http://r%s/f.bin\r\nContent-Length: 0\r\n\r\n'%host).encode())
        else:
            rm=re.search(r'Range: bytes=(\d+)-(\d*)', t)
            if rm:
                a=int(rm.group(1)); b=int(rm.group(2)) if rm.group(2) else SIZE-1
                b=min(b,SIZE-1)
                c.sendall(b'HTTP/1.0 206 Partial\r\nContent-Length: %d\r\nContent-Range: bytes %d-%d/%d\r\n\r\n'%(b-a+1,a,b,SIZE)+b'a'*(b-a+1))
            else:
                c.sendall(b'HTTP/1.0 200 OK\r\nContent-Length: %d\r\n\r\n'%SIZE+b'a'*SIZE)
    except Exception as e:
        pass
    finally:
        c.close()
s=socket.socket(); s.setsockopt(socket.SOL_SOCKET,socket.SO_REUSEADDR,1)
s.bind(('127.0.0.1',int(sys.argv[1]))); s.listen(64)
open('ready','w').close()
while True:
    c,_=s.accept(); threading.Thread(target=handle,args=(c,),daemon=True).start()
PY
PORT=$((20000 + RANDOM % 20000))
python3 srv.py $PORT &
SP=$!
for i in $(seq 50); do [ -f ready ] && break; sleep 0.1; done
for k in 1 2 3; do
  http_proxy=http://127.0.0.1:$PORT timeout 25 "$BIN" -S -H "Authorization: Basic eDp5" -o out$k http://orig.test/f.bin </dev/null
done
kill $SP
