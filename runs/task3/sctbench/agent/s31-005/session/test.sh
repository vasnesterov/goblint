#!/bin/bash
# Race: allocate_thread() sets pool[i].st = ts_work (line 324) before taking
# pool[i].mtx_st, so a worker that just went idle can see ts_work, skip the
# wait and run qsort_algo() on its *stale* qs->a/qs->n. That stale range can
# contain a sub-range that another worker is still sorting, so both threads
# do swap(a, pm) at line 385 on the same element.
# String mode (-s) gives es == sizeof(long) -> swaptype 0, so the swap is the
# inline macro and TSan attributes the access to line 385 itself.
end=$((SECONDS + 12))
while [ $SECONDS -lt $end ]; do
  timeout -s KILL 1 "$BIN" -s -n 2000 -f 2 -h 16
done
exit 0
