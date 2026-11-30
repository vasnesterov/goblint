#!/bin/bash
ulimit -n 8192 2>/dev/null
mkdir -p www && echo hello > www/index.html
PORT=18$((RANDOM % 900 + 100))
busybox httpd -f -p 127.0.0.1:$PORT -h www &
SRV=$!
sleep 0.5
cat > s.lua <<'EOF'
local saved = {}
local n = 0
function setup(thread)
   n = n + 1
   for k = 1, 3000 do
      for _, t in ipairs(saved) do
         t.addr = wrk.addrs[1]
      end
   end
   table.insert(saved, thread)
end
EOF
"$BIN" -t 4 -c 800 -d 1 -s s.lua http://127.0.0.1:$PORT/ 2>&1 | tail -5
kill $SRV 2>/dev/null
wait 2>/dev/null
exit 0
