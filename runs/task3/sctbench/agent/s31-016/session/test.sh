#!/bin/bash
# Race: stale-work bug in qsort_thread lets a thread re-sort a region while a
# farmed-out child is still sorting its left part; both do swap(a, pm) at
# prog.c:385. Use -s (8-byte elements) so swap() is the inline long swap.
end=$(( $(date +%s) + 10 ))
while [ "$(date +%s)" -lt "$end" ]; do
  timeout -s INT 3 "$BIN" -n 20000 -f 4 -h 64 -s >out.txt 2>&1
  cat out.txt >&2
  python3 - out.txt <<'EOF' && break
import sys,re
t=open(sys.argv[1]).read()
for r in t.split("WARNING: ThreadSanitizer")[1:]:
    parts=re.split(r"\n  (?:Previous )?(?:[Ww]rite|[Rr]ead|[Aa]tomic)",r)
    if len(parts)<3: continue
    ok=True
    for p in parts[1:3]:
        m=re.search(r"/s31/(prog\.c:\d+)",p)
        if not m or m.group(1)!="prog.c:385": ok=False
    if ok: sys.exit(0)
sys.exit(1)
EOF
done
exit 0
