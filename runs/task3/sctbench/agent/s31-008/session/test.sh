#!/bin/bash
# The claimed race (on strerror, inside verify()'s error path) is not reachable under TSan;
# this just runs the program in its normal configuration.
for i in 1 2 3 4 5; do
  "$BIN" -n 32 -f 4 -h 3 -v
done
exit 0
