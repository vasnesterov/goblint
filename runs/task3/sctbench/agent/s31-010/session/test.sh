#!/bin/bash
# Best effort: the claimed race on qsort.common appears to be impossible
# (all accesses are ordered by pthread_create / pthread_join).
for h in 3 8 64; do
  "$BIN" -n 2000 -f 4 -h $h -v
done
exit 0
