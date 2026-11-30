#!/bin/bash
# Deterministic schedule via a small ptrace scheduler (sched.py, embedded below):
# thread1 is held at entry until main has passed the `if(_trc)` check and
# entered trc_varargs; then main is held while thread1 runs trc_end (free of
# main's trace node, prog.c:580); then main resumes and vsprintf()s into the
# freed t->fmt (prog.c:1141) and later reads it in trc_trace (prog.c:1202/1208).
cat > sched.py <<'PYEOF'
import ctypes, os, sys, signal, subprocess

libc = ctypes.CDLL(None, use_errno=True)
libc.ptrace.restype = ctypes.c_long
libc.ptrace.argtypes = [ctypes.c_long, ctypes.c_long, ctypes.c_void_p, ctypes.c_void_p]

TRACEME, PEEKTEXT, POKETEXT, CONT, GETREGS, SETREGS, SETOPTIONS = 0, 1, 4, 7, 12, 13, 0x4200
O_TRACECLONE, O_EXITKILL = 0x8, 0x100000
EV_CLONE = 3
WALL = 0x40000000

class Regs(ctypes.Structure):
    _fields_ = [(n, ctypes.c_ulonglong) for n in (
        "r15 r14 r13 r12 rbp rbx r11 r10 r9 r8 rax rcx rdx rsi rdi orig_rax rip cs "
        "eflags rsp ss fs_base gs_base ds es fs gs").split()]

def sym(binp, name, default):
    try:
        out = subprocess.run(["nm", binp], capture_output=True, text=True).stdout
        for l in out.splitlines():
            p = l.split()
            if len(p) == 3 and p[2] == name:
                return int(p[0], 16)
    except Exception:
        pass
    return default

binp = sys.argv[1]
args = sys.argv[1:]
off_t1 = sym(binp, "thread1", 0x4931)
off_tv = sym(binp, "trc_varargs", 0x3bc0)

pid = os.fork()
if pid == 0:
    libc.ptrace(TRACEME, 0, None, None)
    os.execv(binp, args)
    os._exit(127)

os.waitpid(pid, WALL)
libc.ptrace(SETOPTIONS, pid, None, ctypes.c_void_p(O_TRACECLONE | O_EXITKILL))

base = None
rp = os.path.realpath(binp)
with open("/proc/%d/maps" % pid) as f:
    for l in f:
        if l.rstrip().endswith(rp) or l.rstrip().endswith(binp):
            base = int(l.split("-")[0], 16)
            break

bps = {}
def setbp(a):
    ctypes.set_errno(0)
    o = libc.ptrace(PEEKTEXT, pid, ctypes.c_void_p(a), None) & 0xFFFFFFFFFFFFFFFF
    bps[a] = o
    libc.ptrace(POKETEXT, pid, ctypes.c_void_p(a), ctypes.c_void_p((o & ~0xFF) | 0xCC))

def clearbp(a, who):
    libc.ptrace(POKETEXT, who, ctypes.c_void_p(a), ctypes.c_void_p(bps.pop(a)))

A_T1 = base + off_t1
A_TV = base + off_tv
setbp(A_T1)
setbp(A_TV)

def cont(t, sig=0):
    libc.ptrace(CONT, t, None, ctypes.c_void_p(sig))

held_t1 = None
t1_tid = None
held_main = False
main_released = False
cont(pid)
while True:
    try:
        t, st = os.waitpid(-1, WALL)
    except ChildProcessError:
        break
    if os.WIFEXITED(st) or os.WIFSIGNALED(st):
        if t == pid:
            break
        if t == t1_tid and held_main and not main_released:
            main_released = True
            cont(pid)
        continue
    if not os.WIFSTOPPED(st):
        continue
    sig = os.WSTOPSIG(st)
    ev = st >> 16
    if ev == EV_CLONE:
        cont(t)
        continue
    if sig == signal.SIGTRAP and ev == 0:
        r = Regs()
        libc.ptrace(GETREGS, t, None, ctypes.byref(r))
        a = r.rip - 1
        if a in bps:
            clearbp(a, t)
            r.rip = a
            libc.ptrace(SETREGS, t, None, ctypes.byref(r))
            if a == A_T1:
                t1_tid = t
                if held_main:
                    cont(t)
                else:
                    held_t1 = t
            elif a == A_TV and t == pid:
                held_main = True
                if held_t1 is not None:
                    cont(held_t1)
                    held_t1 = None
            else:
                cont(t)
            continue
        cont(t, sig)
        continue
    if sig == signal.SIGSTOP:
        cont(t)
        continue
    cont(t, sig)
PYEOF
for i in 1 2; do
  timeout 6 python3 -I sched.py "$BIN" 2 >/dev/null
done
