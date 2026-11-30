mkdir www; head -c 4096 /dev/urandom | base64 >www/index.html
busybox httpd -f -p 127.0.0.1:8000 -h www & srv=$!; sleep 1
"$BIN" -t4 -c16 -d3s http://127.0.0.1:8000/index.html >/dev/null; rc=$?
kill $srv; exit $rc
