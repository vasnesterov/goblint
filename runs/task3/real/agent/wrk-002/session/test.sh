#!/bin/bash
mkdir -p www
echo hello > www/index.html
busybox httpd -f -p 127.0.0.1:18080 -h www &
HP=$!
sleep 0.5
"$BIN" -t4 -c8 -d2 http://127.0.0.1:18080/index.html
kill $HP 2>/dev/null
wait
