#!/bin/bash
# The claimed race on data2Value cannot happen: every access (prog.c:2805, 2824)
# is made while holding data2Lock. This just runs the program.
"$BIN" 99 5
