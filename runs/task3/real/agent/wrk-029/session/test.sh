#!/bin/bash
mkdir -p www
echo hello > www/index.html
PORT=$((20000 + RANDOM % 20000))
busybox httpd -f -p 127.0.0.1:$PORT -h www &
HP=$!
sleep 0.5
cat > d.lua <<'L'
function delay()
  return 0
end
L
"$BIN" -t ${T:-4} -c ${C:-100} -d ${D:-6} -s d.lua http://127.0.0.1:$PORT/ 2>&1 | tail -80
kill $HP 2>/dev/null
wait
