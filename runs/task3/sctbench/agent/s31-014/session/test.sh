#!/bin/bash
# Race: an idle worker can observe st==ts_work (set by allocate_thread) before the
# allocator writes qs->a/qs->n, so two threads may sort overlapping regions.
# Many threads + tiny fork threshold => many handoffs => many chances.
end=$((SECONDS + 10))
while [ $SECONDS -lt $end ]; do
  "$BIN" -n 20000 -f 1 -h 64 -v >/dev/null 2>&1
done
true
