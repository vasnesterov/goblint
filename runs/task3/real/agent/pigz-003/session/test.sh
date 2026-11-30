#!/bin/bash
# Best effort only: the given $BIN was built without -DPIGZ_DEBUG, so the
# trace-log code (log_add/log_dump, pigz.c:828/897) is not in the binary.
# This would be the trigger in a debug build: -vvv tracing in the compress threads
# while the write thread hits EPIPE -> THREADABORT -> cut_short -> log_dump.
head -c 8000000 /dev/urandom > in.bin
"$BIN" -vvv -p 8 -b 32 -c in.bin 2>/dev/null | head -c 1 >/dev/null
true
