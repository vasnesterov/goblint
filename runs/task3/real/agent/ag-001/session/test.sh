#!/bin/bash
mkdir -p d
for i in $(seq 1 400); do echo "foo line $i" > d/f$i.txt; done
for r in 1 2 3; do
"$BIN" --workers 8 -l foo d > /dev/null 2>&1 || true
"$BIN" --workers 8 foo d > /dev/null 2>&1 || true
done
exit 0
