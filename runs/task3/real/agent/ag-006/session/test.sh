#!/bin/bash
mkdir -p d
python3 - <<'PY'
import gzip
for i in range(400):
    data = ''.join('line %d foo bar baz %d\n' % (j, i) for j in range(20 + i % 7)).encode()
    with gzip.open('d/f%d.gz' % i, 'wb') as f:
        f.write(data)
PY
for k in 1 2 3 4; do
  "$BIN" -z --workers 16 foo d/f1.gz d/f2.gz d/f3.gz d/f4.gz d/f5.gz d d/f6.gz d/f7.gz > /dev/null || true
done
