#!/bin/bash
for i in 1 2 3 4 5 6; do
"$BIN" -n 32 -f 4 -h 3 -v
"$BIN" -n 2000 -f 2 -h 8 -v
done
