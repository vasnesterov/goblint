#!/bin/bash
mkdir -p www; echo hello > www/index.html
busybox httpd -f -p 127.0.0.1:18080 -h www &
SRV=$!
sleep 0.5
cat > s.lua <<'LUA'
threads = {}
function setup(thread)
  table.insert(threads, thread)
  local n = #threads
  if n >= 2 then
    local t0 = os.clock()
    while os.clock() - t0 < 0.4 do end
    -- reassign addr of the previous (already running) thread without reading it
    threads[n-1].addr = wrk.addrs[1]
  end
end
function init(args)
  myaddr = wrk.lookup("127.0.0.1", "18080")[1]
  done_set = false
end
function request()
  if not done_set then
    done_set = true
    wrk.thread.addr = myaddr
  end
  return wrk.format()
end
LUA
export TSAN_OPTIONS="${TSAN_OPTIONS:+$TSAN_OPTIONS }suppress_equal_addresses=0 suppress_equal_stacks=0"
"$BIN" -t 6 -c 6 -d 1 -s s.lua http://127.0.0.1:18080/index.html
kill $SRV 2>/dev/null
wait
exit 0
