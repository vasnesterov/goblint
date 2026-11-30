#!/bin/bash
# Arg 'b' makes thread2 also call trc_end(), racing thread1 on _trc (prog.c:569).
for i in 1 2 3; do
  "$BIN" b >/dev/null 2>>err.log
done
cat err.log >&2
exit 0
