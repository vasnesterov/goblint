mkdir www; head -c 3M /dev/urandom >www/a.bin
busybox httpd -f -p 127.0.0.1:8000 -h www & srv=$!; sleep 1
"$BIN" -n 4 -s 2000000 -o a.out http://127.0.0.1:8000/a.bin >/dev/null; rc=$?
kill $srv; exit $rc
