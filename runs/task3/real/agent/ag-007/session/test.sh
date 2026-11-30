#!/bin/bash
# Churn symhash entries (main thread: HASH_ADD/HASH_DELETE, search.c:500/521)
# while worker threads malloc/read/free same-size-class buffers (no-mmap read
# path, is_binary, decompress magic checks, multiline pcre_exec).
mkdir -p t
python3 - <<'P'
import os, gzip
body = ("foo bar baz\n" * 6)[:72]          # ~ sizeof(symdir_t) size class
for d in range(200):
    p = f"t/d{d}"
    os.makedirs(p + "/a/b", exist_ok=True)
    for f in range(4):
        open(f"{p}/f{f}.txt", "w").write(body)
    open(f"{p}/a/x.txt", "w").write(body)
    open(f"{p}/a/b/y.txt", "w").write(body)
    with gzip.open(f"{p}/z.gz", "wb") as g:
        g.write(body.encode())
    open(f"{p}/a/pdf.txt", "w").write("%PDF-1.4 foo\n" * 5)
P
for i in 1 2 3 4; do
  "$BIN" --nommap --workers 8 --noaffinity foo t >/dev/null 2>&1
  "$BIN" --nommap --workers 8 --noaffinity -z foo t >/dev/null 2>&1
  "$BIN" --nommap --workers 4 --noaffinity -z 'foo\nbar' t >/dev/null 2>&1
  "$BIN" --workers 8 --noaffinity -z foo t >/dev/null 2>&1
done
true
