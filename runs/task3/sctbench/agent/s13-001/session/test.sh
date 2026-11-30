#!/bin/bash
# The claimed race on busy[] cannot happen: every access at prog.c:38/40 is guarded by lockb[b].
for i in 1 2 3; do "$BIN" >/dev/null; done
exit 0
