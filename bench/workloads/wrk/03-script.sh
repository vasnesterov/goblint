mkdir www; echo hello >www/index.html
cat >s.lua <<'LUA'
request = function() return wrk.format("GET", "/index.html") end
done = function(summary, latency, requests) io.write(summary.requests, "\n") end
LUA
busybox httpd -f -p 127.0.0.1:8000 -h www & srv=$!; sleep 1
"$BIN" -t4 -c8 -d2s -s s.lua http://127.0.0.1:8000/index.html >/dev/null; rc=$?
kill $srv; exit $rc
