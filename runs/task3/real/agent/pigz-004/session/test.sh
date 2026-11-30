#!/bin/bash
head -c 100000000 /dev/urandom > in.dat
for i in 1 2 3; do
  "$BIN" -vvv -p 8 -b 32 -c in.dat > /dev/null 2>err$i.txt &
  pid=$!
  sleep 0.$((3 + i))
  kill -INT $pid
  wait $pid
  sed -n '/^==================$/,/^==================$/p' err$i.txt >&2
done
