#!/bin/bash
for i in 1 2 3 4 5 6 7 8; do
  timeout 3 "$BIN" 2 >/dev/null 2>>tsan.log
done
cat tsan.log >&2
exit 0
