#!/bin/bash
mkdir -p www
echo hello > www/index.html
busybox httpd -f -p 127.0.0.1:18080 -h www &
SPID=$!
sleep 0.5

cat > s.lua <<'EOF'
local threads = {}
function setup(thread)
  for i = 1, 200 do
    for _, t in ipairs(threads) do
      t.addr = wrk.addrs[1]
    end
  end
  table.insert(threads, thread)
  thread.addr = wrk.addrs[1]
end
function request()
  local a = wrk.thread.addr
  return wrk.format()
end
EOF

"$BIN" -t 16 -c 16 -d 2s -s s.lua http://127.0.0.1:18080/ 2>&1 | tail -n 5
kill $SPID 2>/dev/null
wait 2>/dev/null
exit 0
