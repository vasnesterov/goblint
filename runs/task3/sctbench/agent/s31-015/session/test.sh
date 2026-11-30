#!/bin/bash
for i in 1 2 3 4; do
  timeout 3 "$BIN" -n 200000 -f 8 -h 8 -v
  timeout 3 "$BIN" -n 20000 -f 4 -h 16 -v
done
exit 0
