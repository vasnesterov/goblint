#!/bin/bash
# Argument 'b' makes thread2 call TRC_END() concurrently with thread1,
# so both threads write _initialised = 0 (prog.c:591) without synchronisation.
for i in 1 2 3 4 5; do
  "$BIN" b >/dev/null 2>&1
done
true
