#!/bin/bash
# Local FTP server where some setup connections hang; axel runs (partly under
# rr chaos scheduling) and is interrupted so axel_close cancels blocked setup
# threads; reruns resume from the state file with other connection counts.
cat > ftpd.py <<'PYEOF'
import socket, threading, sys, time, random, os

PORT = int(sys.argv[1])
SIZE = int(sys.argv[2])
DELAY = float(sys.argv[3]) if len(sys.argv) > 3 else 0.0
HANG = float(sys.argv[4]) if len(sys.argv) > 4 else 0.0
DATA = bytes((i * 7) & 0xff for i in range(SIZE))


def handle(c):
    f = c.makefile('rb')
    def send(s):
        c.sendall((s + '\r\n').encode())
    rest = 0
    pasv = None
    try:
        send('220 hi')
        while True:
            line = f.readline()
            if not line:
                break
            line = line.decode(errors='replace').strip()
            cmd = line.split(' ', 1)[0].upper()
            arg = line[len(cmd) + 1:]
            if DELAY:
                time.sleep(random.random() * DELAY)
            if cmd == 'USER':
                send('331 pass')
            elif cmd == 'PASS':
                send('230 ok')
            elif cmd == 'TYPE':
                send('200 ok')
            elif cmd == 'CWD':
                send('250 ok')
            elif cmd == 'PWD':
                send('257 "/"')
            elif cmd == 'SIZE':
                send('213 %d' % SIZE)
            elif cmd == 'REST':
                rest = int(arg)
                send('350 ok')
            elif cmd == 'PASV' and HANG and random.random() < HANG:
                time.sleep(30)
                break
            elif cmd == 'PASV':
                pasv = socket.socket()
                pasv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
                pasv.bind(('127.0.0.1', 0))
                pasv.listen(1)
                p = pasv.getsockname()[1]
                send('227 Entering Passive Mode (127,0,0,1,%d,%d)' % (p // 256, p % 256))
            elif cmd == 'RETR':
                send('150 go')
                d, _ = pasv.accept()
                pasv.close()
                def push(d=d, off=rest):
                    try:
                        pos = off
                        while pos < SIZE:
                            d.sendall(DATA[pos:pos + 4096])
                            pos += 4096
                            if DELAY:
                                time.sleep(0.01)
                                if random.random() < 0.01:
                                    time.sleep(3)
                    except Exception:
                        pass
                    d.close()
                threading.Thread(target=push, daemon=True).start()
                rest = 0
            elif cmd == 'QUIT':
                send('221 bye')
                break
            else:
                send('500 unknown')
    except Exception:
        pass
    c.close()


s = socket.socket()
s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
s.bind(('127.0.0.1', PORT))
s.listen(100)
while True:
    c, _ = s.accept()
    threading.Thread(target=handle, args=(c,), daemon=True).start()
PYEOF
PORT=$((20000 + RANDOM % 20000))
python3 ftpd.py $PORT 20000000 0.02 0.3 &
SRV=$!
for i in $(seq 50); do
  (echo > /dev/tcp/127.0.0.1/$PORT) 2>/dev/null && break
  sleep 0.1
done
mkdir -p home
cat > home/.axelrc <<EOF
reconnect_delay = 0
connection_timeout = 1
EOF
export HOME=$PWD/home
export _RR_TRACE_DIR=$PWD/rrtrace
run() {  # $1=conns $2=seconds before SIGINT $3=prefix
  $3 "$BIN" -n $1 -o f.bin ftp://127.0.0.1:$PORT/f.bin >>out.txt 2>&1 &
  P=$!
  sleep $2
  pkill -INT -f "$BIN" 2>/dev/null
  sleep 3
  pkill -9 -f "$BIN" 2>/dev/null
  kill -9 $P 2>/dev/null
  wait $P 2>/dev/null
  rm -rf rrtrace
}
rm -f f.bin f.bin.st
run 8 7 "rr record --chaos"
run 4 3 ""
run 10 7 "rr record --chaos"
run 3 3 ""
kill $SRV 2>/dev/null
cat out.txt >&2
exit 0
