#!/bin/bash
# funcA (dataLock) and funcB (thisLock) touch dataValue under different locks.
for i in 1 2 3; do
  "$BIN" 20 40
done
true
