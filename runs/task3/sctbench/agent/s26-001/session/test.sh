#!/bin/bash
for i in 1 2 3 4 5; do
  "$BIN" 99 1 2>&1
done
exit 0
