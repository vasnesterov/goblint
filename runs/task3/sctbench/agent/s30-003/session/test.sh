#!/bin/bash
# thread1 calls trc_end() right away (writes _trc at prog.c:569) while main
# runs TRC_PRINT (reads _trc at prog.c:1368) with no synchronisation in between.
# Running it a few times makes sure at least one run overlaps them.
for i in 1 2 3 4 5 6 7 8; do
  timeout 1.5 "$BIN" 2
done
exit 0
