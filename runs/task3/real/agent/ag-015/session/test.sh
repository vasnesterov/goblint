#!/bin/bash
# Workers malloc file buffers (--nommap) of ~sizeof(ignores) bytes and read()
# into them, while the main thread mallocs/frees `ignores` structs for every
# directory: heap chunks get recycled between threads.
mkdir -p t
python3 - <<'EOF'
import os
for d in range(400):
    p = "t/d%03d" % d
    os.makedirs(p, exist_ok=True)
    for s in range(3):
        os.makedirs("%s/s%d" % (p, s), exist_ok=True)
        with open("%s/s%d/a.txt" % (p, s), "w") as f:
            f.write(("x" * (100 + (d + s) % 40)) + "\n")
    for i in range(4):
        with open("%s/f%d.txt" % (p, i), "w") as f:
            f.write(("y" * (104 + (i * 9 + d) % 36)) + "\n")
EOF
for k in 1 2 3; do
  "$BIN" --nommap --workers 4 'qqq' t >/dev/null 2>>err.txt
  "$BIN" --nommap --workers 8 'qqq' t >/dev/null 2>>err.txt
done
cat err.txt >&2
