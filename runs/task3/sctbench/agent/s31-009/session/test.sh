#!/bin/bash
end=$((SECONDS+11))
while [ $SECONDS -lt $end ]; do
  out=$("$BIN" -n 20000 -f 4 -h 8 -v 2>&1)
  echo "$out" >&2
  if echo "$out" | grep -q 'prog.c:353'; then break; fi
done
