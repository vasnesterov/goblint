#!/bin/bash
mkdir -p d
for i in $(seq 1 200); do
  printf 'foo line\nbar line %d\nbaz foo\nqux\n' $i > d/f$i.txt
done
printf 'foo\n*.log\n/abc\n!keep\n' > d/.gitignore
"$BIN" --workers 8 -B 2 foo d >/dev/null
"$BIN" --workers 8 -v -B 1 foo d >/dev/null
"$BIN" --workers 8 --ackmate fo+ d >/dev/null
"$BIN" --workers 8 -B 2 -Q foo d >/dev/null
