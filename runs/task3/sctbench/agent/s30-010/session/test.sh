#!/bin/bash
# Make thread1's printf block on a nearly-full unbuffered stdout pipe so that
# main passes the _trc check and reads its node in trc_thread() before
# thread1's trc_end() frees it.
cat > drv.py <<'PY'
import os, fcntl, subprocess, time
r, w = os.pipe()
fcntl.fcntl(w, 1031, 4096)  # F_SETPIPE_SZ
msg = len("In main function\n")
os.write(w, b"x" * (4096 - msg))
p = subprocess.Popen(["setarch", "-R", "stdbuf", "-o0",os.environ["BIN"], "2"], stdout=w,
                     stderr=open("err.txt", "w"))
os.close(w)
time.sleep(1.0)
while os.read(r, 65536):
    pass
p.wait()
PY
python3 drv.py
cat err.txt >&2
