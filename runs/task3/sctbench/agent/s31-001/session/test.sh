#!/bin/bash
# Claimed race: main writes c.swaptype/c.es/c.cmp (prog.c:262-266) after the
# worker threads are created; worker T2 reads them in qsort_algo (prog.c:350-352).
# Normally T2 synchronises with main through qs->mtx_st, but allocate_thread()
# sets pool[1].st = ts_work *before* locking pool[1].mtx_st. If T2 takes its
# first lock of mtx_st inside that window, it sees ts_work without any
# happens-before edge to main and reads c->es etc. racily.
# The window is tiny, so we run many short instances (2 threads, 8 elements,
# fork threshold 1 so the first partition hands work to T2), each pinned to a
# single CPU (this gives both high throughput and a good preemption rate).
H=${H:-2}; N=${N:-8}; F=${F:-1}; SECS=${SECS:-13}
NC=$(nproc)
PAR=${PAR:-$NC}
end=$((SECONDS+SECS))
for j in $(seq 0 $((PAR-1))); do
  cpu=$((j % NC))
  (
    while [ $SECONDS -lt $end ]; do
      taskset -c $cpu "$BIN" -n $N -f $F -h $H >/dev/null 2>&1
    done
  ) &
done
wait
exit 0
