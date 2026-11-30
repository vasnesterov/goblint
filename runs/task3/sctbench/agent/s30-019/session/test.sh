#!/bin/bash
for i in 1 2 3 4 5 6 7 8; do
  "$BIN" b >/dev/null
  "$BIN" 2 >/dev/null
done
