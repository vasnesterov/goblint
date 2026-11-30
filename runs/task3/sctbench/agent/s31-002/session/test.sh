#!/bin/bash
# Race: a freshly started worker (thread 1) may take its first lock of mtx_st
# while thread 0 is in allocate_thread (st=ts_work set under mtx_al only), so it
# starts sorting without ever synchronising with main -> its read of c->forkelem
# (prog.c:433) races with main's write (prog.c:267).  With -h 2 thread 1 is both
# the last created and the first allocated, so its start-up overlaps the first
# allocation.  Run many short instances in parallel.
NELEM=${NELEM:-32}
DUR=${DUR:-12}
JOBS=${JOBS:-$(nproc)}
[ "$JOBS" -gt 16 ] && JOBS=16
dir=$PWD
rm -f "$dir"/hit.*
worker() {
  local w=$1 end=$((SECONDS+DUR)) i=0
  while [ $SECONDS -lt $end ] && ! ls "$dir"/hit.* >/dev/null 2>&1; do
    i=$((i+1))
    out=$("$BIN" -n $NELEM -f 1 -h 2 -v 2>&1 >/dev/null)
    if grep -q "prog.c:267" <<<"$out"; then
      printf '%s\n' "$out" > "$dir/hit.$w.$i"
    fi
  done
}
for ((w=0; w<JOBS; w++)); do worker $w & done
wait
for f in "$dir"/hit.*; do
  [ -e "$f" ] && cat "$f" >&2
done
exit 0
