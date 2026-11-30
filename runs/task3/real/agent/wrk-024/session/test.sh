#!/bin/bash
# Attempt: threads stop their own loops early (freeing aeFileEvent arrays)
# while the main thread is still slowly creating loops for later threads.
mkdir -p www; echo hi > www/index.html
busybox httpd -p 127.0.0.1:18080 -h www
sleep 0.3
cat > s.lua <<'L'
local n=0
function setup(t) local x=os.clock() while os.clock()-x<0.3 do end end
request = function() n=n+1 if n>2 then wrk.thread:stop() end return wrk.format(nil,"/") end
L
"$BIN" -t8 -c8 -d2s -s s.lua http://127.0.0.1:18080/ 2>&1 | tail -30
pkill -f "busybox httpd" || true
