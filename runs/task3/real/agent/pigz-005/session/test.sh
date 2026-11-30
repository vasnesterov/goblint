#!/bin/bash
# Best effort: the write thread aborts (ENOSPC) while main thread allocates.
# Note: the given $BIN is built without PIGZ_DEBUG, so log_free()/yarn_mem()
# are never called and the claimed race cannot occur with it.
head -c 3000000 /dev/urandom > in
for i in 1 2 3; do
  "$BIN" -p 8 -b 32 -c in > /dev/full 2>/dev/null
done
exit 0
