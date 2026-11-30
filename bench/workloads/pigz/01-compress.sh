head -c 30M /dev/urandom >rand.bin
"$BIN" -p 8 -k -f rand.bin && "$BIN" -t rand.bin.gz
