#!/bin/bash
cat > srv.py <<'PY'
import socket
s=socket.socket(); s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR,1)
s.bind(("127.0.0.1",18080)); s.listen(1024)
while True:
    c,_=s.accept(); c.close()
PY
python3 srv.py & SP=$!
sleep 0.5
cat > s.lua <<'LUA'
local threads = {}
function setup(thread)
  for k = 1, 20 do
    for i, t in ipairs(threads) do t.addr = wrk.addrs[1] end
  end
  table.insert(threads, thread)
end
LUA
"$BIN" -t 16 -c 64 -d 2s -s s.lua http://127.0.0.1:18080/ >/dev/null
kill $SP
