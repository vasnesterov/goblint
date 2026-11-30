#!/bin/bash
mkdir -p www
echo hello > www/index.html
PORT=$((20000 + RANDOM % 20000))
busybox httpd -f -p 127.0.0.1:$PORT -h www &
SRV=$!
sleep 0.5
"$BIN" -t8 -c32 -d4s http://127.0.0.1:$PORT/index.html
kill $SRV 2>/dev/null
wait 2>/dev/null
exit 0
