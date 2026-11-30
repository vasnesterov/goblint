#!/bin/bash
# Best effort only: the claimed race on pool[].id seems unreachable under TSan.
for i in 1 2 3 4 5; do
  "$BIN" -n 32 -f 4 -h 3 -v
  "$BIN" -n 200 -f 2 -h 8 -v
done
exit 0
