#!/bin/bash
# Interrupt pigz (SIGINT -> cut_short writes g.outd) while the write thread
# is busy calling writen(g.outd, ...).
head -c 4000000 /dev/urandom > rnd
for i in $(seq 25); do cat rnd; done > in.bin
for d in 0.2 0.3 0.4 0.5 0.6 0.7 0.8 0.9 1.0 1.2; do
    rm -f in.bin.gz
    "$BIN" -k -f -p 4 -1 in.bin 2>/dev/null &
    pid=$!
    sleep $d
    kill -INT $pid 2>/dev/null
    wait $pid
done
rm -f in.bin in.bin.gz rnd
exit 0
