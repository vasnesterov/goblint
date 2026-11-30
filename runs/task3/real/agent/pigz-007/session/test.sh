#!/bin/bash
# Race: SIGINT handler cut_short() (pigz.c:930-933) runs in a compress worker
# thread (delivered with tgkill) while the main thread has, without any
# synchronisation with that worker, built g.outf for the second file
# (memcpy/strcpy at pigz.c:4128-4130 -> string_fortified.h).  The handler's
# unlink(g.outf)/RELEASE(g.outf) at pigz.c:931/932 races with those writes.
head -c 300000 /dev/urandom > a
mkfifo b

"$BIN" -k -p 2 -b 32 a b 2>err.txt &
pid=$!

# writer for the fifo: open it, hold it open without writing for a while
( exec 3>b; sleep 4; echo data >&3 ) &
wpid=$!

# wait until the main thread has created b.gz (g.outf set for file 2)
for i in $(seq 1 400); do
    [ -e b.gz ] && break
    sleep 0.02
done
sleep 0.2

python3 -I - "$pid" <<'EOF'
import ctypes, os, sys, signal, time
pid = int(sys.argv[1])
libc = ctypes.CDLL(None, use_errno=True)
SYS_tgkill = 234
try:
    tids = sorted(int(t) for t in os.listdir('/proc/%d/task' % pid))
except Exception:
    sys.exit(0)
for t in tids:
    if t == pid:
        continue
    libc.syscall(SYS_tgkill, pid, t, signal.SIGINT)
    time.sleep(0.3)
    if not os.path.exists('/proc/%d' % pid):
        break
EOF

wait "$pid" 2>/dev/null
kill "$wpid" 2>/dev/null
wait 2>/dev/null
cat err.txt >&2
exit 0
