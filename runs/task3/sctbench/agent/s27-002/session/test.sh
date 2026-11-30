#!/bin/bash
# Multiple funcA threads: line 24 reads data1Value under data2Lock only,
# racing with another funcA thread's write at line 20 under data1Lock.
for i in 1 2 3; do "$BIN" 8 4; done
