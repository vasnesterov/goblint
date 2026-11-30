#!/bin/bash
mkdir -p www; echo hello > www/index.html
busybox httpd -f -p 127.0.0.1:18080 -h www &
HP=$!
sleep 0.5
cat > s.lua <<'L'
local threads = {}
function setup(thread)
  if #threads > 0 then
    local t0 = os.clock()
    while os.clock() - t0 < 1.5 do
      for _, t in ipairs(threads) do
        t.addr = wrk.addrs[1]
      end
    end
  end
  table.insert(threads, thread)
end
L
"$BIN" -t 3 -c 6 -d 2 -s s.lua http://127.0.0.1:18080/ 2>&1 | tail -n 3
kill $HP 2>/dev/null
wait 2>/dev/null
exit 0
