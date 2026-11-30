#!/bin/bash
# Race: allocate_thread sets st=ts_work under mtx_al only (line 324) before
# locking the worker's mtx_st; a worker re-entering its wait loop can see
# ts_work, skip waiting, and read qs->n (354) while the allocator writes it (437).
end=$((SECONDS+11))
for i in $(seq 40); do
  [ $SECONDS -ge $end ] && break
  "$BIN" -n 5000 -f 2 -h 16 -v
done
exit 0
