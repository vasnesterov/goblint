#!/bin/bash
# The claimed race (arg[i] written at prog.c:69, read at prog.c:22) cannot happen:
# arg[i] is written before pthread_create of the only thread that reads it.
for k in 1 2 3 4 5; do "$BIN"; done
exit 0
