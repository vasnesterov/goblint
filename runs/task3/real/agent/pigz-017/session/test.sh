#!/bin/bash
mkdir -p d
for i in $(seq 1 30); do
  mkdir -p d/s$i
  for j in $(seq 1 20); do head -c $((RANDOM*4)) /dev/urandom > d/s$i/f$j; done
done
"$BIN" -r -p 8 -b 32 d 2>&1 | head -50
"$BIN" -d -r -p 8 d 2>&1 | head -50
