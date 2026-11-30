#!/bin/bash
ulimit -n 65536 2>/dev/null
mkdir -p www
echo hello > www/index.html
PORT=18080
busybox httpd -f -p 127.0.0.1:$PORT -h www &
SRV=$!
python3 - <<'EOF' &
import socket
s=socket.socket(); s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR,1)
s.bind(('127.0.0.1',18081)); s.listen(4096)
while True:
    c,_=s.accept(); c.close()
EOF
SRV2=$!
sleep 0.5
cat > s.lua <<'EOF'
threads = {}
function setup(thread)
  table.insert(threads, thread)
  for i = 1, 300 do
    for _, t in ipairs(threads) do
      t.addr = wrk.addrs[1]
    end
  end
end
EOF
"$BIN" -t 24 -c 2400 -d 2s -s s.lua http://127.0.0.1:18081/ >/dev/null 2>&1 || true
"$BIN" -t 24 -c 2400 -d 2s -s s.lua http://127.0.0.1:$PORT/
kill $SRV $SRV2 2>/dev/null
wait 2>/dev/null
true
