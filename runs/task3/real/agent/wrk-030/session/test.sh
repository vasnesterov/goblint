#!/bin/bash
mkdir -p www; head -c 2000 /dev/zero > www/index.html
busybox httpd -f -p 127.0.0.1:18080 -h www &
HP=$!
sleep 0.5
"$BIN" -t 8 -c 64 -d 3 http://127.0.0.1:18080/index.html
kill $HP
