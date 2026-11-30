mkdir www; head -c 8M /dev/urandom >www/a.bin
busybox httpd -f -p 127.0.0.1:8000 -h www & srv=$!; sleep 1
"$BIN" -n 3 -v -a -o a.out http://127.0.0.1:8000/a.bin >/dev/null; rc=$?
kill $srv; exit $rc
