#!/bin/bash
mkdir -p d
python3 - <<'PY'
import gzip, lzma, os
for i in range(300):
    data = (("line %d foo bar\n" % i) * (2000 + i*37)).encode()
    if i % 2:
        open("d/f%03d.gz" % i, "wb").write(gzip.compress(data))
    else:
        open("d/f%03d.xz" % i, "wb").write(lzma.compress(data))
PY
for r in 1 2 3; do
"$BIN" -z --workers 16 foo d > /dev/null
done
