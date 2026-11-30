#!/bin/bash
D=$(cd "$(dirname "$0")" && pwd)
FP=$((20000 + RANDOM % 20000))
HP=$((FP + 1))
python3 -I "$D/srv.py" $FP $HP 14 &
SP=$!
sleep 0.7
export HOME=$PWD
cat > .axelrc <<EOF
search_threads = 8
search_amount = 15
search_timeout = 1
EOF
export http_proxy="http://127.0.0.1:$HP"
export no_proxy="127.0.0.1"
for i in 1 2 3; do
  timeout 25 "$BIN" -S -n 4 -q -o out$i "ftp://127.0.0.1:$FP/orig/file.bin" > log$i 2>&1
done
kill $SP 2>/dev/null
cat log1 >&2 || true
exit 0
