#!/bin/bash
# Pauses main (hardware breakpoint via ptrace, main thread only) at trc_varargs,
# i.e. right after it passed the `if(_trc)` check of TRC_PRINT. thread1 is held
# back by a nearly-full stdout pipe until main is paused, then runs trc_end and
# frees main's tthread_t; main then resumes and writes t->wspace (use after free).
cat > ./run_helper.py <<'PYEOF'
import os, sys, time, ctypes, subprocess, threading

binp = os.environ["BIN"]
libc = ctypes.CDLL(None, use_errno=True)
libc.ptrace.restype = ctypes.c_long
libc.ptrace.argtypes = [ctypes.c_long, ctypes.c_long, ctypes.c_void_p, ctypes.c_void_p]
PTRACE_TRACEME, PTRACE_CONT, PTRACE_POKEUSER, PTRACE_DETACH = 0, 7, 6, 17
DR_OFF = 848  # offsetof(struct user, u_debugreg) on x86_64

def symoff(name, default):
    try:
        out = subprocess.run(["nm", binp], capture_output=True, text=True).stdout
        for l in out.splitlines():
            p = l.split()
            if len(p) == 3 and p[2] == name:
                return int(p[0], 16)
    except Exception:
        pass
    return default

off = symoff("trc_varargs", 0x3bc0)

def base_of(pid):
    with open("/proc/%d/maps" % pid) as f:
        for l in f:
            parts = l.split()
            if len(parts) >= 6 and os.path.realpath(parts[5]) == os.path.realpath(binp):
                return int(parts[0].split("-")[0], 16) - int(parts[2], 16)
    return 0x555555554000

# stdout pipe nearly full: main's first line fits, thread1's printf blocks
r, w = os.pipe()
os.set_blocking(w, False)
target = 65536 - len("In main function\n")
filled = 0
while filled < target:
    filled += os.write(w, b"x" * min(4096, target - filled))
os.set_blocking(w, True)

env = dict(os.environ)
env["LD_PRELOAD"] = "/usr/libexec/coreutils/libstdbuf.so"
env["_STDBUF_O"] = "0"

pid = os.fork()
if pid == 0:
    os.dup2(w, 1)
    os.close(r)
    libc.ptrace(PTRACE_TRACEME, 0, None, None)
    os.execve(binp, [binp, "2"], env)
    os._exit(127)
os.close(w)

def drain():
    while True:
        try:
            d = os.read(r, 65536)
        except OSError:
            break
        if not d:
            break

_, st = os.waitpid(pid, 0)  # exec stop
if os.WIFSTOPPED(st):
    addr = base_of(pid) + off
    libc.ptrace(PTRACE_POKEUSER, pid, ctypes.c_void_p(DR_OFF), ctypes.c_void_p(addr))
    libc.ptrace(PTRACE_POKEUSER, pid, ctypes.c_void_p(DR_OFF + 7 * 8), ctypes.c_void_p(1))
    libc.ptrace(PTRACE_CONT, pid, None, None)
    hit = False
    while True:
        _, st = os.waitpid(pid, 0)
        if os.WIFEXITED(st) or os.WIFSIGNALED(st):
            break
        sig = os.WSTOPSIG(st)
        if sig == 5:  # SIGTRAP: breakpoint in main at trc_varargs
            hit = True
            threading.Thread(target=drain, daemon=True).start()
            time.sleep(0.5)
            libc.ptrace(PTRACE_POKEUSER, pid, ctypes.c_void_p(DR_OFF + 7 * 8), ctypes.c_void_p(0))
            libc.ptrace(PTRACE_DETACH, pid, None, None)
            break
        libc.ptrace(PTRACE_CONT, pid, None, ctypes.c_void_p(sig))
    if not hit:
        sys.stderr.write("breakpoint not hit\n")
threading.Thread(target=drain, daemon=True).start()
t0 = time.time()
while time.time() - t0 < 10:
    p, st = os.waitpid(pid, os.WNOHANG)
    if p:
        break
    time.sleep(0.02)
else:
    os.kill(pid, 9)
    os.waitpid(pid, 0)
PYEOF
python3 -I ./run_helper.py
