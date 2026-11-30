#!/bin/bash
mkdir -p d
for i in $(seq 1 200); do
  seq 1 2000 | sed "s/^/line $i foo /" | gzip > d/f$i.gz
done
for i in $(seq 1 20); do printf '\x1f\x9bfoo bar\n' > d/z$i.Z; done
for r in 1 2 3 4 5; do
  "$BIN" -z --workers 8 foo d > /dev/null 2>&1
done
true
