#!/bin/bash
# opts.after = (size_t)-1 makes print_trailing_context's condition true for every
# line of a stream search, so print.c:88 reads opts.print_path without print_mtx.
# Main thread stream-searches big.gz (depth-0 file) while workers search dir/,
# where a match makes a worker write opts.print_path at print.c:162.
mkdir -p d
echo "zzzz needle" > d/m.txt
python3 -c "
import sys
for i in range(200000): sys.stdout.write('line %d nothing here\n' % i)
" | gzip -1 > big.gz
for k in 1 2 3; do
  "$BIN" --group -z --search-binary -A -1 --workers 4 needle d big.gz < /dev/null > /dev/null
done
true
