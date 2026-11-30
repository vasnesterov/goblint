#!/bin/bash
# Exercises the zopfli (-11) path with several threads. The claimed race on
# g.zopts.verbose is not expected to show up: the only write (util.c:29) runs
# in main() before any thread exists. Every other access only reads.
head -c 2000000 /dev/urandom | base64 > in.txt
"$BIN" -11 -p 4 -b 64 -k -f in.txt
