#!/bin/bash
mkdir -p www && echo hello > www/index.html
busybox httpd -f -p 127.0.0.1:18080 -h www </dev/null >/dev/null 2>&1 &
SRV=$!
sleep 0.5
cat > s.lua <<'LUA'
local threads = {}
function setup(thread)
  table.insert(threads, thread)
  if #threads > 1 then
    for i = 1, 3000 do
      local a = threads[1].addr
    end
  end
end
function request()
  local t = wrk.thread
  for i = 1, 50 do t.addr = t.addr end
  return wrk.format()
end
LUA
timeout -s INT 30 "$BIN" -t 3 -c 3 -d 1 -s s.lua http://127.0.0.1:18080/ 2>&1 | tail -n 5
kill $SRV 2>/dev/null
wait 2>/dev/null
exit 0
