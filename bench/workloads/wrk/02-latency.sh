mkdir www; echo hello >www/index.html
busybox httpd -f -p 127.0.0.1:8000 -h www & srv=$!; sleep 1
"$BIN" -t2 -c8 -d2s --latency --timeout 1s http://127.0.0.1:8000/index.html >/dev/null; rc=$?
kill $srv; exit $rc
