#!/bin/bash
# Local FTPS mirrors + fake search proxy; speed-test threads run ftp_wait/ftp_size over
# TLS concurrently and get async-cancelled (search_timeout=1) at random points.
RUNS=${RUNS:-40}; NCERT=${NCERT:-10}; PST=${PST:-0.5}
openssl req -x509 -newkey ec -pkeyopt ec_paramgen_curve:prime256v1 -nodes -keyout key.pem -out cert.pem -days 30 -subj /CN=127.0.0.1 >/dev/null 2>&1
for i in $(seq 1 $NCERT); do openssl req -new -x509 -key key.pem -days 30 -subj "/CN=extra$i/O=Org$i" 2>/dev/null >> cert.pem; done
cat > srv.py <<'EOF'
import socket, threading, ssl, sys, time, random
FTP=int(sys.argv[1]); PROXYPORT=int(sys.argv[2]); N=int(sys.argv[3]); PST=float(sys.argv[4])
SIZE=4096
ctx=ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER); ctx.load_cert_chain('cert.pem','key.pem')
def readhdr(c):
    data=b''
    while b'\r\n\r\n' not in data:
        r=c.recv(4096)
        if not r: break
        data+=r
    return data
def ftp_client(c0, secure):
    c=c0
    try:
        stall = random.random() < PST
        stall_at = random.randint(0, 9)
        n = 0
        if secure: c=ctx.wrap_socket(c0,server_side=True)
        f=c.makefile('rb')
        def send(s): c.sendall((s+"\r\n").encode())
        send("220-hello\r\n220-there\r\n220 hi")
        pasv=None
        while True:
            line=f.readline()
            if not line: break
            n += 1
            if stall and n >= stall_at:
                time.sleep(random.uniform(0.6, 1.3))
            cmd=line.decode(errors='replace').strip().split(' ')[0].upper()
            if cmd in ('USER','PASS'): send("230-ok\r\n230 ok")
            elif cmd=='TYPE': send("200 ok")
            elif cmd=='CWD': send("250 ok")
            elif cmd=='SIZE': send("502 no")
            elif cmd=='PASV':
                pasv=socket.socket(); pasv.bind(('127.0.0.1',0)); pasv.listen(1)
                p=pasv.getsockname()[1]
                box=[]; ev=threading.Event()
                def acc(ps=pasv, box=box, ev=ev):
                    try:
                        d,_=ps.accept(); ps.close()
                        if secure: d=ctx.wrap_socket(d,server_side=True)
                        box.append(d)
                    except Exception: pass
                    ev.set()
                threading.Thread(target=acc,daemon=True).start()
                send("227 Entering Passive Mode (127,0,0,1,%d,%d)"%(p//256,p%256))
            elif cmd=='LIST':
                send("150 here")
                ev.wait(10)
                if not box: break
                d=box[0]
                body="drwxr-xr-x   2 user group 4096 Jan 01 2020 dir\r\n"*random.randint(0,60)
                body+="-rw-r--r--   1 user group %d Jan 01 2020 file.bin\r\n"%SIZE
                d.sendall(body.encode()); d.close()
                send("226 done")
            elif cmd=='RETR':
                send("150 here")
                ev.wait(10)
                if not box: break
                d=box[0]
                d.sendall(b'x'*SIZE); d.close()
                send("226 done")
            elif cmd=='QUIT': send("221 bye"); break
            else: send("500 what")
    except Exception: pass
    finally: c0.close()
def http_client(c):
    try:
        readhdr(c)
        body="<pre class=list>\n"
        for i in range(N):
            body+="<a href=ftps://127.0.0.1:%d/d%d/file.bin%s\n"%(FTP,i," "*1100)
        body+="</pre>\n"
        c.sendall(("HTTP/1.0 200 OK\r\nContent-Type: text/html\r\nContent-Length: %d\r\n\r\n"%len(body)).encode()+body.encode())
    except Exception: pass
    finally: c.close()
def serve(port, h, *a):
    s=socket.socket(); s.setsockopt(socket.SOL_SOCKET,socket.SO_REUSEADDR,1)
    s.bind(('127.0.0.1',port)); s.listen(200)
    while True:
        c,_=s.accept(); threading.Thread(target=h,args=(c,)+a,daemon=True).start()
threading.Thread(target=serve,args=(FTP,ftp_client,True),daemon=True).start()
threading.Thread(target=serve,args=(2121,ftp_client,False),daemon=True).start()
serve(PROXYPORT,http_client)
EOF
python3 srv.py 2990 8080 14 $PST >/dev/null 2>&1 &
SP=$!
mkdir -p home
cat > home/.axelrc <<R
search_timeout = 1
search_threads = ${THR:-8}
search_amount = 15
insecure = 1
no_proxy = 127.0.0.1
R
sleep 0.7
START=$SECONDS
for i in $(seq 1 $RUNS); do
  [ $((SECONDS-START)) -gt 48 ] && break
  HOME=$PWD/home http_proxy=http://localhost:8080 timeout ${TMO:-4} "$BIN" -k -S3 -q -o out$i ${ORIG:-ftp://127.0.0.1:2121/file.bin} >log$i 2>&1
done
kill $SP
