#!/bin/bash
for i in 1 2 3; do
  rm -f in in.gz
  mkfifo in
  "$BIN" -n -p 2 in &
  pid=$!
  exec 3>in
  sleep 0.5
  kill -INT $pid
  wait $pid
  exec 3>&-
done
exit 0
