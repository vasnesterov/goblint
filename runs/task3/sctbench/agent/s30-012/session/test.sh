#!/bin/bash
# Best effort: run both trc_end paths concurrently. Line 722 is unreachable (see analysis).
for i in 1 2 3; do "$BIN" b; done
