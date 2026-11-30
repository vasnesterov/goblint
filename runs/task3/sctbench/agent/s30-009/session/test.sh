#!/bin/bash
# Schedule forcing:
#  - stdout is a line-buffered pipe that is exactly full after main's
#    "In main function\n", so thread1 blocks in its printf before trc_end().
#  - TZ points to a FIFO, so main blocks inside localtime() in trc_trace(),
#    i.e. after looking up its tthread entry but before sprintf(t->name).
#  - at T1 we drain stdout -> thread1 runs trc_end() and frees the entry.
#  - at T2 we release the TZ FIFO -> main's sprintf reads freed t->name.
cat > drive.py <<'EOF'
import os, sys, time, fcntl, subprocess
F_SETPIPE_SZ = 1031
binp = os.environ["BIN"]
fifo = os.path.abspath("tzfifo")
for it in range(int(sys.argv[1])):
    try: os.unlink(fifo)
    except FileNotFoundError: pass
    os.mkfifo(fifo)
    tzfd = os.open(fifo, os.O_RDWR | os.O_NONBLOCK)
    r, w = os.pipe()
    try:
        fcntl.fcntl(w, F_SETPIPE_SZ, 4096)
        cap = fcntl.fcntl(w, 1032)
    except OSError:
        cap = 65536
    os.set_blocking(w, False)
    first = b"In main function\n"
    os.write(w, b"x" * (cap - len(first)))
    os.set_blocking(w, True)
    env = dict(os.environ)
    env["TZ"] = ":" + fifo
    p = subprocess.Popen(["stdbuf", "-oL", binp, "2"], stdout=w, env=env)
    os.close(w)
    time.sleep(0.3)
    os.set_blocking(r, False)
    # drain stdout -> thread1 proceeds to trc_end()
    t0 = time.time()
    while time.time() - t0 < 0.3:
        try:
            d = os.read(r, 65536)
            if not d: break
        except BlockingIOError:
            time.sleep(0.005)
    # release localtime() in main
    os.close(tzfd)
    t0 = time.time()
    while p.poll() is None and time.time() - t0 < 3:
        try:
            d = os.read(r, 65536)
            if not d: break
        except BlockingIOError:
            time.sleep(0.005)
    try: p.wait(timeout=3)
    except subprocess.TimeoutExpired: p.kill(); p.wait()
    os.close(r)
    os.unlink(fifo)
EOF
python3 -I drive.py ${N:-6}
