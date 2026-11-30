#!/bin/bash
# Resume from a state file where conn 1 is already finished and conn 0 is not:
# axel_start() starts conn 0's setup thread (reads conn[0].lastbyte in
# conn_setup) and then, unlocked w.r.t. conn 0, reactivate_connection(1)
# steals work from conn 0 (accessing conn[0].lastbyte).
W=$(pwd)
mkdir -p www
SIZE=2097152
HALF=$((SIZE/2))
head -c $SIZE /dev/urandom > www/f.bin
PORT=$((20000 + RANDOM % 20000))
busybox httpd -f -p 127.0.0.1:$PORT -h "$W/www" &
HP=$!
sleep 0.5

for k in 1 2 3 4 5; do
  rm -f out.bin out.bin.st
  head -c $SIZE /dev/zero > out.bin
  python3 - "$SIZE" "$HALF" <<'EOF'
import struct, sys
size=int(sys.argv[1]); half=int(sys.argv[2])
with open("out.bin.st","wb") as f:
    f.write(struct.pack("<H", 2))
    f.write(struct.pack("<q", half))
    f.write(struct.pack("<qq", 0, half))
    f.write(struct.pack("<qq", size, size))
EOF
  timeout 20 "$BIN" -n 2 -q -o out.bin "http://127.0.0.1:$PORT/f.bin" >/dev/null 2>log.$k
  grep -q "data race" log.$k && cat log.$k >&2
done
kill $HP 2>/dev/null
wait 2>/dev/null
exit 0
