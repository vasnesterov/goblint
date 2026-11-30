#!/bin/bash
mkdir -p www
echo hello > www/index.html
busybox httpd -f -p 127.0.0.1:18080 -h www &
SRV=$!
sleep 0.3
cat > s.lua <<'EOF'
local prev = {}
function setup(thread)
  if #prev > 0 then
    local t0 = os.time()
    local n = 0
    while n < 200000 and os.time() - t0 < 2 do
      for _, p in ipairs(prev) do
        local a = p.addr
        p.addr = a
        local b = p.addr
      end
      n = n + 1
    end
  end
  table.insert(prev, thread)
end
function request()
  for i = 1, 200 do
    local a = wrk.thread.addr
    wrk.thread.addr = a
  end
  return wrk.format()
end
EOF
timeout 40 "$BIN" -t 4 -c 4 -d 1 -s s.lua http://127.0.0.1:18080/index.html 2>&1 | tail -50
kill $SRV
wait
