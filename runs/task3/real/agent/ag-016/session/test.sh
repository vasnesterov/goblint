#!/bin/bash
mkdir -p t
cd t
for d in $(seq 1 30); do
  mkdir -p d$d/sub
  printf 'foo*\n*.bak\nbar%s\n/x\n' $d > d$d/.gitignore
  for f in $(seq 1 20); do
    printf 'hello world\nfoo hello\nzz hello hello\n' > d$d/f$f.txt
    printf 'hello\n' > d$d/sub/g$f.txt
  done
done
cd ..
for i in 1 2 3; do
"$BIN" --workers 8 -C 2 --stats hello t > /dev/null
"$BIN" --workers 8 hello t > /dev/null
done
