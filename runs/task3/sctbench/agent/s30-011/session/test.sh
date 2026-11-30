#!/bin/bash
# Deterministic schedule for the race on main's tthread_t->wspace:
#  1. stdout is a pty whose buffer has room for exactly "In main function\n",
#     so thread1 blocks in its printf before calling TRC_END.
#  2. main is traced with a hardware read/write watchpoint on _trc; it stops
#     right after reading _trc at prog.c:1368 (TRC_PRINT), i.e. before it
#     touches its tthread_t.
#  3. the pty is drained: thread1 runs trc_end and frees main's tthread_t
#     (prog.c:580).
#  4. main is resumed and writes t->wspace at prog.c:1195 -> TSan report.
cat > wp.py <<'PYEOF'
import os, pty, tty, time, fcntl, sys, select, ctypes, signal

libc = ctypes.CDLL(None, use_errno=True)
libc.ptrace.restype = ctypes.c_long
libc.ptrace.argtypes = [ctypes.c_long, ctypes.c_long, ctypes.c_void_p, ctypes.c_void_p]
TRACEME, PEEKUSER, POKEUSER, CONT, DETACH = 0, 3, 6, 7, 17
DR_OFF = 848
TRC_ADDR = int(os.environ.get('TRC_ADDR', '0x55555555b040'), 16)
DBG = os.environ.get('DBG')

def log(*a):
    if DBG:
        print('[wp]', *a, file=sys.stderr, flush=True)

def measure():
    m, s = pty.openpty()
    tty.setraw(s)
    fl = fcntl.fcntl(s, fcntl.F_GETFL); fcntl.fcntl(s, fcntl.F_SETFL, fl | os.O_NONBLOCK)
    n = 0
    while True:
        try:
            os.write(s, b'x'); n += 1
        except BlockingIOError:
            time.sleep(0.01)
            try:
                os.write(s, b'x'); n += 1; continue
            except BlockingIOError:
                break
    os.close(m); os.close(s)
    return n

free = 17
N = measure()
m, s = pty.openpty()
tty.setraw(s)
fl = fcntl.fcntl(s, fcntl.F_GETFL)
fcntl.fcntl(s, fcntl.F_SETFL, fl | os.O_NONBLOCK)
for i in range(N - free):
    try:
        os.write(s, b'x')
    except BlockingIOError:
        time.sleep(0.01)
        os.write(s, b'x')
time.sleep(0.02)
fcntl.fcntl(s, fcntl.F_SETFL, fl)

binp = os.environ['BIN']
arg = sys.argv[1] if len(sys.argv) > 1 else '2'
pid = os.fork()
if pid == 0:
    os.dup2(s, 1)
    os.close(s); os.close(m)
    libc.ptrace(TRACEME, 0, None, None)
    os.execv(binp, ['p', arg])
os.close(s)
fcntl.fcntl(m, fcntl.F_SETFL, fcntl.fcntl(m, fcntl.F_GETFL) | os.O_NONBLOCK)

def drain(t):
    end = time.time() + t
    while True:
        rem = end - time.time()
        if rem <= 0:
            break
        r, _, _ = select.select([m], [], [], min(rem, 0.02))
        if r:
            try:
                os.read(m, 65536)
            except OSError:
                pass

def peek(off):
    return libc.ptrace(PEEKUSER, pid, ctypes.c_void_p(off), None)

def poke(off, val):
    r = libc.ptrace(POKEUSER, pid, ctypes.c_void_p(off), ctypes.c_void_p(val))
    if r != 0:
        log('poke fail', off, ctypes.get_errno())

_, st = os.waitpid(pid, 0)  # exec stop
poke(DR_OFF + 0, TRC_ADDR)
poke(DR_OFF + 7 * 8, 1 | (3 << 16) | (3 << 18))
libc.ptrace(CONT, pid, None, None)
done = False
while True:
    _, st = os.waitpid(pid, 0)
    if os.WIFEXITED(st) or os.WIFSIGNALED(st):
        break
    if not os.WIFSTOPPED(st):
        continue
    sig = os.WSTOPSIG(st)
    if sig == signal.SIGTRAP and not done:
        rip = peek(128)
        ntask = len(os.listdir('/proc/%d/task' % pid))
        log('trap rip=%x tasks=%d' % (rip & 0xffffffffffffffff, ntask))
        if ntask >= 3:
            drain(float(os.environ.get('HOLD', '0.4')))
            poke(DR_OFF + 7 * 8, 0)
            done = True
            libc.ptrace(DETACH, pid, None, None)
            break
        poke(DR_OFF + 6 * 8, 0)
        libc.ptrace(CONT, pid, None, None)
        continue
    libc.ptrace(CONT, pid, None, ctypes.c_void_p(sig if sig != signal.SIGTRAP else 0))

if done:
    while True:
        try:
            r = os.waitpid(pid, os.WNOHANG)
        except ChildProcessError:
            break
        if r[0] == pid:
            break
        drain(0.05)
drain(0.05)
PYEOF
for i in 1 2; do timeout 6 python3 wp.py 2; done
