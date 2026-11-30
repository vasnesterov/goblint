#!/bin/bash
mkdir -p www; echo hi > www/index.html
busybox httpd -f -p 127.0.0.1:18080 -h www &
HP=$!
sleep 0.3
cat > s.lua <<'L'
local prev = nil
function setup(t)
  if prev then
    local t0 = os.clock()
    while os.clock() - t0 < 0.4 do end
    prev:stop()
  end
  prev = t
end
L
export TSAN_OPTIONS="${TSAN_OPTIONS:+$TSAN_OPTIONS:}flush_memory_ms=50"
"$BIN" -t 6 -c 6 -d 1s -s s.lua http://127.0.0.1:18080/
kill $HP
