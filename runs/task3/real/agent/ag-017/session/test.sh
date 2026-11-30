#!/bin/bash
# Exercise ag's compressed-stream search path (zfile.c: fopencookie, memset/memcpy/fread
# on heap cookies) concurrently from many worker threads, mixed with plain files.
mkdir -p d/sub1 d/sub2
python3 - <<'PY'
import gzip, lzma
for i in range(60):
    data = ''.join('line %d foo bar baz match%d\n' % (j, j % 7) for j in range(4000))
    sub = 'd/sub%d' % (i % 2 + 1)
    with gzip.open('%s/f%d.txt.gz' % (sub, i), 'wt') as f:
        f.write(data)
    with lzma.open('%s/x%d.txt.xz' % (sub, i), 'wt') as f:
        f.write(data)
    with open('d/p%d.txt' % i, 'w') as f:
        f.write(''.join('plain %d match\n' % j for j in range(500)))
PY
printf '*.log\nignored_dir\n' > d/.gitignore
for k in 1 2 3; do
  "$BIN" -z --workers 8 match d > /dev/null 2>&1
  "$BIN" -z --workers 8 -c match d > /dev/null 2>&1
  "$BIN" -z --workers 4 -l foo d > /dev/null 2>&1
done
exit 0
