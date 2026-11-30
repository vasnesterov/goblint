#!/bin/bash
python3 -c "
import random
random.seed(1)
w=[''.join(random.choice('abcdefgh') for _ in range(random.randint(2,8))) for _ in range(500)]
print(' '.join(random.choice(w) for _ in range(120000)))
" > in.txt
for i in 1 2 3; do
"$BIN" -11 -p 8 -b 32 -k -c in.txt > /dev/null
done
