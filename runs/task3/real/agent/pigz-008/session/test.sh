#!/bin/bash
head -c 3000000 /dev/urandom > in.bin
for i in 1 2 3 4 5 6; do
  "$BIN" -p 8 -b 32 -c in.bin > out.gz 2>/dev/null
  "$BIN" -d -c out.gz > /dev/null
done
