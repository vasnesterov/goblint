#!/bin/bash
mkdir -p www; echo hello > www/index.html
busybox httpd -f -p 127.0.0.1:18080 -h www &
HP=$!
sleep 0.3
cat > s.lua <<'L'
function setup(thread)
  local t = os.clock()
  while os.clock() - t < 0.02 do end
end
function request()
  wrk.thread:stop()
  return wrk.format()
end
L
for i in 1 2 3; do
  timeout 20 "$BIN" -t 40 -c 40 -d 2 -s s.lua http://127.0.0.1:18080/ >/dev/null 2>>err.txt
done
cat err.txt >&2
kill $HP
