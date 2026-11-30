#!/bin/bash
# Two threads (thread1, thread2 with arg 'b') both run trc_end() concurrently and
# free the same tthread_t entry (allocated by main) at prog.c:580. The window is
# tiny, so run many instances in parallel and emit only the reports that hit.
DUR=${DUR:-12}
NP=${NP:-16}
end=$(( $(date +%s) + DUR ))
worker() {
  local w=$1 n=0
  while [ "$(date +%s)" -lt "$end" ]; do
    n=$((n+1))
    "$BIN" b > "out.$w" 2>&1
    if [ "$(grep -c 'trc_end /src/s30/prog.c:580 ' "out.$w")" -ge 2 ] || grep -q 'prog.c:723 ' "out.$w"; then
      cat "out.$w" >&2
      touch "hit.$w"
    fi
  done
  echo "$n" > "cnt.$w"
}
for w in $(seq 1 "$NP"); do worker "$w" & done
wait
total=$(cat cnt.* | awk '{s+=$1} END{print s}')
echo "runs: $total hits: $(ls hit.* 2>/dev/null | wc -l)" >&2
rm -f out.* cnt.* hit.*
