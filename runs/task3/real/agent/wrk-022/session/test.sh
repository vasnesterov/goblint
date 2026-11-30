#!/bin/bash
mkdir -p www; echo hello > www/index.html
busybox httpd -f -p 127.0.0.1:18080 -h www &
HP=$!
sleep 0.3
"$BIN" -t 8 -c 16 -d 1 http://127.0.0.1:18080/index.html
"$BIN" -t 8 -c 8 -d 1 http://127.0.0.1:18080/index.html
kill $HP
