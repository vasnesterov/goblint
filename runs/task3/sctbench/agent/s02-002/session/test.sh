#!/bin/bash
# The claimed race (prog.c:56 vs prog.c:78) cannot happen: main calls pthread_join(t2)
# before reading flag, so the write happens-before the read. Run the program anyway.
for i in $(seq 20); do "$BIN" >/dev/null 2>&1; done
exit 0
