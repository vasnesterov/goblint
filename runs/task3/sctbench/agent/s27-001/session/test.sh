#!/bin/bash
# Multiple funcA threads: one reads data1Value at line 24 (holding only data2Lock)
# while another writes it at line 20 (holding only data1Lock).
for i in 1 2 3; do "$BIN" 8 1; done
exit 0
