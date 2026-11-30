#!/bin/bash
mkdir -p www; echo hello > www/index.html
busybox httpd -f -p 127.0.0.1:8080 -h www &
HP=$!
sleep 0.5
for i in 1 2 3; do
  "$BIN" -t 8 -c 16 -d 2s http://127.0.0.1:8080/index.html
done
kill $HP
