#!/bin/bash
python3 -c "
import random
random.seed(1)
w=[bytes(random.choice(b'abcdefghij') for _ in range(random.randint(2,9))) for _ in range(500)]
open('in','wb').write(b' '.join(random.choice(w) for _ in range(150000)))
"
"$BIN" -11 -p 8 -b 32 -k -c in > out.gz
