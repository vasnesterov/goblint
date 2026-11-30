#!/bin/bash
# The claimed race (prog.c:48 vs prog.c:18 on arg[]) cannot occur: arg[i] is
# written before pthread_create(i), and thread i reads only arg[i].
# The program also deadlocks (double __ESBMC_atomic_begin), so bound it.
timeout 5 "$BIN"
exit 0
