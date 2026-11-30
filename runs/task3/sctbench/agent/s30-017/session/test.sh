#!/bin/bash
# Race: main's TRC_PRINT (trc_trace writes t->trace) vs thread1's trc_end freeing
# main's tthread struct. Needs main to pass the _trc check before thread1 clears it;
# pinning to one CPU makes that happen in a few % of runs, so repeat until a hit.
end=$((SECONDS + 12))
while [ $SECONDS -lt $end ]; do
  out=$(taskset -c 0 "$BIN" 2 2>&1 >/dev/null)
  if grep -q "prog.c:580" <<<"$out"; then
    printf '%s\n' "$out" >&2
    break
  fi
done
