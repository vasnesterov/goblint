#!/bin/bash
mkdir -p www; echo hi > www/index.html
busybox httpd -f -p 127.0.0.1:18080 -h www &
HP=$!
sleep 0.5
cat > s.lua <<'L'
threads = {}
setup = function(thread)
  table.insert(threads, thread)
  for i=1,300 do
    for _, t in ipairs(threads) do
      local a = t.addr
    end
  end
end
init = function(args)
  for i=1,200 do
    local a = wrk.thread.addr
    wrk.thread.addr = a
  end
end
request = function()
  for i=1,20 do
    local a = wrk.thread.addr
    wrk.thread.addr = a
  end
  return wrk.format("GET", "/")
end
L
timeout 40 "$BIN" -t8 -c8 -d2s -s s.lua http://127.0.0.1:18080/ 2>&1 | head -c 400000
kill $HP
