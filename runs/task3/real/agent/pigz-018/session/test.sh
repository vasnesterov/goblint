#!/bin/bash
head -c 3000000 /dev/urandom > a; seq 1 300000 >> a
gzip -c a > a.gz; cp a.gz b.gz; gzip -c a | cat - a.gz > c.gz
"$BIN" -p 8 -dc a.gz b.gz c.gz > /dev/null
"$BIN" -p 8 -t a.gz b.gz c.gz
"$BIN" -p 4 -dc < c.gz > /dev/null
