#!/bin/bash
python3 -c "
import random
random.seed(1)
w=[''.join(random.choice('abcdefghij') for _ in range(random.randint(2,9))) for _ in range(3000)]
print(' '.join(random.choice(w) for _ in range(120000)))
" > in.txt
"$BIN" -11 -p 8 -b 32 -k -c in.txt > out.gz 2> err.txt
cat err.txt >&2
