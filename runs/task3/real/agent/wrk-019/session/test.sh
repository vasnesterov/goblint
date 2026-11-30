#!/bin/bash
mkdir -p www; echo hello > www/index.html
busybox httpd -f -p 127.0.0.1:8080 -h www &
HP=$!
cat > stop.lua <<'EOF'
response = function(status, headers, body)
   wrk.thread:stop()
end
EOF
sleep 0.5
T=${T:-64}
"$BIN" -t $T -c ${C:-$T} -d 2 -s stop.lua http://127.0.0.1:8080/index.html
kill $HP
