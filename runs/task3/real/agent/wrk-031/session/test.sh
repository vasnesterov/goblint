#!/bin/bash
mkdir -p www; echo hello > www/index.html
busybox httpd -f -p 127.0.0.1:18080 -h www &
HP=$!
cat > s.lua <<'LUA'
-- worker thread runs wrk.request() once at start (static mode); it builds
-- a fresh string in its own lua_State. The main thread, while creating
-- later threads, reads that string via thread:get() -> unsynchronised.
function wrk.init(args)
  wrk.request = function()
    c = (c or 0) + 1
    x = "val" .. c .. string.rep("z", 200) .. tostring(os.clock())
    return "GET /index.html HTTP/1.1\r\nHost: 127.0.0.1\r\n\r\n"
  end
end

local threads = {}
function setup(thread)
  for idx, t in ipairs(threads) do
    local want = (idx == 1) and 2 or 1
    for k = 1, 20000 do
      if t:get("c") == want then break end
      local s = 0
      for j = 1, 200 do s = s + j end
    end
    local v = t:get("x")
  end
  table.insert(threads, thread)
end
LUA
sleep 0.3
"$BIN" -t 6 -c 6 -d 1 -s s.lua http://127.0.0.1:18080/index.html
kill $HP
wait
