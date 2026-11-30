#!/bin/bash
# Threads stream-search gz files via fopencookie; one thread hits a truncated
# gz file and calls exit(1), whose stdio cleanup (_IO_unbuffer_all) touches
# other threads' cookie FILEs (zfile_seek -> cleanup/init) while they inflate.
mkdir -p d
python3 - <<'PY'
import gzip, random
random.seed(1)
words = [''.join(random.choice('abcdefghij') for _ in range(random.randint(3,9))) for _ in range(500)]
for i in range(6):
    lines = []
    for j in range(60000):
        lines.append(' '.join(random.choice(words) for _ in range(8)))
    data = ('\n'.join(lines) + '\n').encode()
    with open('d/a%d.gz' % i, 'wb') as f:
        f.write(gzip.compress(data, 1))
    if i == 0:
        full = gzip.compress(data, 1)
for k in range(6):
    with open('d/z%d.gz' % k, 'wb') as f:
        f.write(full[:20000 + 7000 * k])
PY
for k in 1 2 3 4 5 6; do
  "$BIN" -z --mmap --workers 6 needle d >/dev/null 2>&1
done
true
