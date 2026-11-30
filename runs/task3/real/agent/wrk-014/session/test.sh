#!/bin/bash
mkdir -p www; echo hello > www/index.html
busybox httpd -f -p 127.0.0.1:18080 -h www &
SRV=$!
cat > s.lua <<'L'
local threads = {}
function setup(thread)
  for k = 1, 300 do
    for _, t in ipairs(threads) do
      local a = t.addr
      t.addr = a
    end
  end
  table.insert(threads, thread)
end
function request()
  for k = 1, 20 do
    local a = wrk.thread.addr
    wrk.thread.addr = a
  end
  return wrk.format()
end
L
sleep 0.3
"$BIN" -t 32 -c 32 -d 2 -s s.lua http://127.0.0.1:18080/ 2>&1 | tail -n 300
kill $SRV
