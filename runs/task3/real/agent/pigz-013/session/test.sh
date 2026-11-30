#!/bin/bash
head -c 40000 /dev/urandom > a
seq 1 12000 > c
cat a c a > d
timeout 12 "$BIN" -11 -I 1 -p 8 -b 32 -c d a c > o1.gz 2>>err.txt
timeout 12 "$BIN" -11 -I 1 -i -p 8 -b 32 -c d a c > o2.gz 2>>err.txt
timeout 12 "$BIN" -11 -I 1 -R -p 8 -b 32 -c d c > o3.gz 2>>err.txt
timeout 12 "$BIN" -11 -I 1 -p 3 -b 32 -k d a c 2>>err.txt
cat err.txt >&2
exit 0
