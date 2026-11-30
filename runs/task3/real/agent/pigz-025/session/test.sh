#!/bin/bash
python3 -c "
import random
random.seed(1)
w=[''.join(random.choice('abcdefghijklmnop') for _ in range(random.randint(2,8))) for _ in range(300)]
print(' '.join(random.choice(w) for _ in range(150000)))
" > in.txt
end=$((SECONDS+45))
while [ $SECONDS -lt $end ]; do
"$BIN" -11 -p 16 -b 32 -I 1 -c in.txt > out.gz 2>>err.txt
if grep -q 'deflate.c:518' err.txt; then cat err.txt >&2; break; fi
done
cat err.txt >&2
