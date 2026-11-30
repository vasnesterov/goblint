#!/bin/bash
for i in 1 2 3; do
  "$BIN" -n 32 -f 4 -h 3 -v
done
