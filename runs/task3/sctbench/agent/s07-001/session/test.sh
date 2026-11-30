#!/bin/bash
# Run several times; deadlock possible (opposite lock order), so bound each run.
for i in 1 2 3 4 5; do timeout 2 "$BIN"; done
exit 0
