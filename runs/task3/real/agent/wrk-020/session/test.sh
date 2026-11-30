#!/bin/bash
# Best-effort exercise of the timer code paths (multiple threads, delay() timers).
# Note: analysis shows aeTimeEvent objects are confined to the owning thread's loop.
mkdir -p www; echo hi > www/index.html
busybox httpd -f -p 127.0.0.1:18080 -h www & S=$!
sleep 0.5
cat > d.lua <<'L'
function delay() return math.random(0,3) end
L
"$BIN" -t8 -c32 -d3 -s d.lua http://127.0.0.1:18080/index.html
kill $S
