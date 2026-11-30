#!/bin/bash
mkdir -p www
echo hello > www/index.html
busybox httpd -f -p 127.0.0.1:18080 -h www &
SRV=$!
cat > s.lua <<'L'
local threads = {}
local cnt = 0
function setup(thread)
  if #threads > 0 then
    local t0 = os.clock()
    while os.clock() - t0 < 0.15 do end
    for i = 1, 30 do
      for _, t in ipairs(threads) do
        t:set("yv" .. #threads .. "_" .. i, "val" .. i)
      end
    end
  end
  table.insert(threads, thread)
end
function init(args)
  local reqstr = wrk.format()
  setmetatable(_G, {
    __index = function(t, k)
      cnt = cnt + 1
      local s = "idx" .. tostring(k) .. cnt .. "abcdefghijklmnop"
      if k == "request" then return function() return reqstr end end
      return nil
    end,
    __newindex = function(t, k, v)
      cnt = cnt + 1
      local s = "idx" .. tostring(k) .. cnt .. "abcdefghijklmnop"
      rawset(t, k, v)
    end,
  })
end
L
sleep 0.3
"$BIN" -t 4 -c 8 -d 1 -s s.lua http://127.0.0.1:18080/index.html
kill $SRV
wait
