#!/bin/bash
mkdir -p d
for i in $(seq 1 40); do
  for j in $(seq 1 300); do echo "line $j foo bar baz"; done > d/f$i.txt
  gzip -f d/f$i.txt
done
for k in 1 2 3; do
  "$BIN" -z --workers 8 nomatchxyz d >/dev/null || true
done
