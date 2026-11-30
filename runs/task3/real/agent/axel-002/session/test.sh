#!/bin/bash
# Race: setup_thread writes conn->last_transfer (axel.c:773) after connect, while
# main thread reads it in alternate-progress output (text.c:723).
# Server: range starting at 0 streams slowly (progress updates); other ranges
# wait 4s before replying, so their setup threads sit in conn_exec holding the lock.
cat > server.py <<'EOF'
import socket, threading, time, sys, re
SIZE=1<<20
s=socket.socket(); s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR,1)
s.bind(('127.0.0.1',0)); s.listen(64)
print(s.getsockname()[1], flush=True)
def h(c):
    try:
        data=b''
        while b'\r\n\r\n' not in data:
            d=c.recv(4096)
            if not d: return
            data+=d
        req=data.decode('latin1')
        sys.stderr.write(req.split('\r\n')[0]+' '+repr(re.findall(r'Range: (.*)',req))+'\n')
        m=re.search(r'Range: bytes=(\d+)-(\d*)',req)
        start=0; end=SIZE-1
        if m:
            start=int(m.group(1))
            if m.group(2): end=int(m.group(2))
        slow = (start==0)
        if not slow and start>1: time.sleep(4)
        n=end-start+1
        if m:
            hdr='HTTP/1.1 206 Partial Content\r\nContent-Range: bytes %d-%d/%d\r\n'%(start,end,SIZE)
        else:
            hdr='HTTP/1.1 200 OK\r\n'
        hdr+='Content-Length: %d\r\nAccept-Ranges: bytes\r\nConnection: close\r\n\r\n'%n
        c.sendall(hdr.encode())
        if req.startswith('HEAD'): return
        while n>0:
            k=min(n,1024 if slow else 65536)
            c.sendall(b'x'*k); n-=k
            if slow: time.sleep(0.01)
    except Exception:
        pass
    finally:
        c.close()
while True:
    c,_=s.accept()
    threading.Thread(target=h,args=(c,),daemon=True).start()
EOF
cat > pty_run.py <<'EOF'
import os, pty, sys, fcntl, termios, struct
pid, fd = pty.fork()
if pid == 0:
    fcntl.ioctl(0, termios.TIOCSWINSZ, struct.pack('HHHH', 50, 120, 0, 0))
    os.execvp(sys.argv[1], sys.argv[1:])
out=b''
while True:
    try:
        d=os.read(fd,65536)
    except OSError:
        break
    if not d: break
    out+=d
os.waitpid(pid,0)
sys.stdout.write(out.decode('latin1'))
EOF
python3 -I server.py > port.txt 2>srv.log &
SP=$!
for i in $(seq 50); do [ -s port.txt ] && break; sleep 0.1; done
PORT=$(head -1 port.txt)
python3 -I pty_run.py "$BIN" -a -n 4 -o out.bin "http://127.0.0.1:$PORT/file.bin" > axel.out 2>&1
tr '\r' '\n' < axel.out | grep -v '^\[' >&2
cat srv.log >&2
kill $SP 2>/dev/null
wait 2>/dev/null
exit 0
