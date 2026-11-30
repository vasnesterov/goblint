#!/bin/bash
for i in $(seq 1 30); do
  "$BIN" -n 2000 -f 4 -h 8 -v 2>&1
done
