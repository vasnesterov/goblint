#!/bin/bash
# Race: main thread's Lua setup() for thread i re-assigns thread.addr of
# already-running threads (zfree/zrealloc/memcpy on t->addr in main), while
# each worker thread's request() does wrk.thread.addr = wrk.thread.addr
# (same zfree/zrealloc/memcpy on its own t->addr) concurrently.
mkdir -p www
head -c 200 /dev/urandom | base64 > www/index.html
PORT=$((20000 + RANDOM % 20000))
busybox httpd -f -p 127.0.0.1:$PORT -h www &
HP=$!

cat > race.lua <<'EOF'
threads = {}
function setup(thread)
  local a = thread.addr
  if #threads > 0 then
    for k = 1, 30000 do
      for _, t in ipairs(threads) do t.addr = a end
    end
  end
  table.insert(threads, thread)
end
function request()
  for k = 1, 20 do
    wrk.thread.addr = wrk.thread.addr
  end
  return wrk.format()
end
EOF
sleep 0.5
for r in 1 2; do
  timeout 25 "$BIN" -t4 -c4 -d2s -s race.lua http://127.0.0.1:$PORT/index.html
done
kill $HP 2>/dev/null
wait 2>/dev/null
exit 0
