#!/bin/bash
# Make stdout a line-buffered, nearly-full one-page pipe: main's first printf fits,
# thread1's "Executing trace end 1" printf blocks, so main gets through
# trc_varargs -> trc_thread (prog.c:628) before thread1 frees the entries (prog.c:580).
cat > drive.py <<'EOF'
import os, sys, fcntl, subprocess, time
binp = sys.argv[1]
free = int(sys.argv[2]) if len(sys.argv) > 2 else 20
r, w = os.pipe()
fcntl.fcntl(w, 1031, 4096)  # F_SETPIPE_SZ -> one page slot
os.write(w, b"x" * (4096 - free))
p = subprocess.Popen(["stdbuf", "-oL", binp, "2"], stdout=w)
os.close(w)
time.sleep(1.0)
while True:
    d = os.read(r, 65536)
    if not d:
        break
p.wait()
EOF
python3 -I drive.py "$BIN" 20
