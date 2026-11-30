#!/bin/bash
python3 -c "
import random
random.seed(1)
w=[bytes(random.choice(b'abcdefghijklmnopqrstuvwxyz0123456789') for _ in range(random.randint(2,9))) for _ in range(2000)]
out=b' '.join(random.choice(w) for _ in range(60000))
open('in.dat','wb').write(out)
"
"$BIN" -11 -I 1 -p 32 -b 32 -k -c in.dat > out.gz
"$BIN" -11 -I 1 -p 16 -b 64 -k -c in.dat > out.gz
