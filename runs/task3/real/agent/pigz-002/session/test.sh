#!/bin/bash
# Best effort only: the target lines are inside #ifdef PIGZ_DEBUG, which the
# provided $BIN was not compiled with, so this cannot trigger the claimed race.
head -c 20000000 /dev/urandom > in
"$BIN" -vvv -p 8 -b 32 -c in > /dev/full 2>err || true
"$BIN" -vvv -p 8 -b 32 -c in > out 2>>err &
pid=$!
sleep 0.5
kill -INT $pid 2>/dev/null
wait $pid 2>/dev/null
exit 0
