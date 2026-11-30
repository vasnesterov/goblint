#!/bin/bash
# Many short runs with lots of threads and a small fork threshold: threads
# finishing a job and re-entering the wait loop race with allocate_thread()
# setting st=ts_work before taking mtx_st, so qsort_algo reads qs->n (354)
# while the allocator writes qs2->n (437).
for i in $(seq 25); do
  timeout 5 "$BIN" -n 2000 -f 4 -h 16 2>&1
done
exit 0
