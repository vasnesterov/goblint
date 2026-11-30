#!/bin/bash
python3 -c "
import random
random.seed(1)
w=[''.join(random.choice('abcdefgh') for _ in range(random.randint(2,8))) for _ in range(300)]
print(' '.join(random.choice(w) for _ in range(250000)))
" > in.txt
head -c 1500000 in.txt > in2.txt
"$BIN" -11 -I 1 -p 32 -b 32 -k -c in2.txt > out.gz
"$BIN" -11 -I 1 -p 16 -b 32 -i -k -c in2.txt > out2.gz
