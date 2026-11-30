#!/bin/bash
# Target: thread1 and thread2 (arg 'b') both run trc_end() concurrently and
# free the same list node (prog.c:580). TSan only reports this when the two
# frees overlap almost exactly, so run many parallel instances and stop early
# on a hit.
d=$(mktemp -d)
cat > $d/hit.py <<'EOF'
import sys, re
txt = open(sys.argv[1], errors='replace').read()
for rep in txt.split('==================')[1:]:
    if 'data race' not in rep: continue
    fr = []
    for b in re.split(r'\n\s*\n', rep):
        if re.search(r'(Write|Read|Atomic).*by (thread|main)', b):
            m = re.search(r'prog\.c:(\d+)', b); fr.append(m.group(1) if m else None)
    if fr[:2] == ['580', '580']: sys.exit(0)
sys.exit(1)
EOF
start=$(date +%s)
n=0; hit=
while [ $(( $(date +%s) - start )) -lt 11 ] && [ -z "$hit" ]; do
  for j in $(seq 12); do
    n=$((n+1)); "$BIN" b >/dev/null 2>$d/e.$n &
  done
  wait
  for f in $d/e.*; do
    if python3 -I $d/hit.py "$f"; then hit=$f; break; fi
    rm -f "$f"
  done
done
[ -n "$hit" ] && cat "$hit" >&2
rm -rf $d
exit 0
