#!/bin/bash
# Claimed race: free(nodes)@katajainen.c:260 vs malloc(leaves)@185 in another thread.
# Under correct TSan v3 semantics this needs stale shadow after a TSan reset
# (DoReset), so force frequent resets and randomise schedules with rr chaos.
python3 -c "
import random
random.seed(1)
out=bytearray()
for seg in range(20):
    k=random.randint(4,20)
    w=[bytes(random.choice(b'abcdefghijklmnopqrstuvwxyz'[:k]) for _ in range(random.randint(2,7))) for _ in range(random.randint(5,200))]
    for _ in range(1500): out+=random.choice(w)
open('in.bin','wb').write(out)
"
export TSAN_OPTIONS="flush_memory_ms=1 $TSAN_OPTIONS"
export _RR_TRACE_DIR=$PWD/rr
mkdir -p rr
timeout 25 rr record --chaos "$BIN" -11 -I 1 -p 8 -b 32 -k -c in.bin > /dev/null
rm -rf rr
timeout 25 "$BIN" -11 -I 1 -p 32 -b 32 -k -c in.bin > /dev/null
