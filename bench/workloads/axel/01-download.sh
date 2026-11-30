mkdir www; head -c 30M /dev/urandom >www/big.bin
busybox httpd -f -p 127.0.0.1:8000 -h www & srv=$!; sleep 1
"$BIN" -n 8 -q -o big.out http://127.0.0.1:8000/big.bin; rc=$?
kill $srv; cmp big.out www/big.bin && exit $rc
