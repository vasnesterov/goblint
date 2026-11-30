#!/bin/bash
for i in 1 2 3 4; do
  "$BIN" -n 32 -f 4 -h 3 -v >/dev/null 2>&1
  "$BIN" -n 2000 -f 4 -h 3 -v >/dev/null 2>&1
  "$BIN" -n 20000 -f 8 -h 6 -v >/dev/null 2>&1
done
