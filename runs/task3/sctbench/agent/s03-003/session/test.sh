#!/bin/bash
# Runs $BIN unchanged under a tiny ptrace-based scheduler (python3 + ctypes)
# that forces the interleaving:
#   1. PnpStop thread is held at its entry (before stoppingFlag = TRUE)
#   2. main reads stoppingFlag == FALSE (prog.c:21) and is held right before
#      its pthread_mutex_lock in BCSP_IoIncrement
#   3. PnpStop thread runs: flag, lock/dec->0/unlock, stoppingEvent, stopped = TRUE (prog.c:67)
#   4. main is released: lock/inc/unlock, assert(!stopped) reads stopped (prog.c:52)
# No happens-before between 67 and 52 -> TSan reports the race.
cat > sched.py <<'PYEOF'
import ctypes, os, sys, signal

BIN = sys.argv[1]
OFF_A = int(sys.argv[2], 16)  # main: before pthread_mutex_lock in IoIncrement
OFF_B = int(sys.argv[3], 16)  # child: entry of BCSP_PnpStop
OFF_C = int(sys.argv[4], 16)  # child: after stopped = TRUE

libc = ctypes.CDLL(None, use_errno=True)
libc.ptrace.restype = ctypes.c_long
libc.ptrace.argtypes = [ctypes.c_long, ctypes.c_long, ctypes.c_void_p, ctypes.c_void_p]

PTRACE_TRACEME, PTRACE_PEEKDATA, PTRACE_POKEDATA = 0, 2, 5
PTRACE_CONT, PTRACE_GETREGS, PTRACE_SETREGS = 7, 12, 13
PTRACE_SETOPTIONS = 0x4200
O_TRACECLONE, O_EXITKILL = 0x8, 0x100000
WALL = 0x40000000

def pt(req, pid, addr=0, data=0):
    return libc.ptrace(req, pid, ctypes.c_void_p(addr), ctypes.c_void_p(data))

pid = os.fork()
if pid == 0:
    pt(PTRACE_TRACEME, 0)
    libc.personality(0x0040000)  # ADDR_NO_RANDOMIZE
    os.execv(BIN, [BIN])
    os._exit(127)

_, st = os.waitpid(pid, WALL)
pt(PTRACE_SETOPTIONS, pid, 0, O_TRACECLONE | O_EXITKILL)

real = os.path.realpath(BIN)
base = None
with open('/proc/%d/maps' % pid) as f:
    for line in f:
        parts = line.split()
        if len(parts) >= 6 and os.path.realpath(parts[5]) == real:
            a = int(parts[0].split('-')[0], 16)
            if base is None or a < base:
                base = a

bps = {}
def set_bp(addr):
    w = pt(PTRACE_PEEKDATA, pid, addr) & 0xffffffffffffffff
    bps[addr] = w & 0xff
    pt(PTRACE_POKEDATA, pid, addr, (w & ~0xff) | 0xcc)

def clear_bp(addr):
    w = pt(PTRACE_PEEKDATA, pid, addr) & 0xffffffffffffffff
    pt(PTRACE_POKEDATA, pid, addr, (w & ~0xff) | bps.pop(addr))

A, B, C = base + OFF_A, base + OFF_B, base + OFF_C
for a in (A, B, C):
    set_bp(a)

Regs = ctypes.c_ulonglong * 27
def get_regs(tid):
    r = Regs(); pt(PTRACE_GETREGS, tid, 0, ctypes.addressof(r)); return r
def rewind(tid, r):
    r[16] -= 1; pt(PTRACE_SETREGS, tid, 0, ctypes.addressof(r))
def cont(tid, sig=0):
    pt(PTRACE_CONT, tid, 0, sig)

held_main = held_child = None
cont(pid)
while True:
    try:
        tid, st = os.waitpid(-1, WALL)
    except ChildProcessError:
        break
    if os.WIFEXITED(st) or os.WIFSIGNALED(st):
        if tid == pid:
            sys.exit(os.WEXITSTATUS(st) if os.WIFEXITED(st) else 128 + os.WTERMSIG(st))
        if tid == held_child and held_main is not None:
            cont(held_main); held_main = None
        continue
    if not os.WIFSTOPPED(st):
        continue
    sig = os.WSTOPSIG(st)
    if sig == signal.SIGTRAP and (st >> 16) == 0:
        r = get_regs(tid)
        at = r[16] - 1
        if at in bps:
            clear_bp(at); rewind(tid, r)
            if at == B:
                held_child = tid
                if held_main is not None:
                    cont(held_child)
                continue
            if at == A:
                held_main = tid
                if held_child is not None:
                    cont(held_child)
                continue
            if at == C:
                cont(tid)
                if held_main is not None:
                    cont(held_main); held_main = None
                continue
        cont(tid)
        continue
    if sig == signal.SIGTRAP or sig == signal.SIGSTOP:
        cont(tid)
        continue
    cont(tid, sig)
PYEOF

# Offsets in the TSan build (from objdump -d of $BIN):
#   0x1314 : BCSP_IoIncrement, after the stoppingFlag check, before call pthread_mutex_lock
#   0x13b1 : BCSP_PnpStop entry
#   0x13fa : BCSP_PnpStop, just after "stopped = TRUE"
timeout 12 python3 -I sched.py "$BIN" 1314 13b1 13fa
exit 0
