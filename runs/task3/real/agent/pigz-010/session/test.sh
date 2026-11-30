#!/bin/bash
python3 -c "
import random
random.seed(1)
w=[b'alpha',b'beta',b'gamma',b'delta',b'eps',b'zeta',b'\n',b' ',b'0123',b'xyz']
open('in.dat','wb').write(b''.join(random.choice(w) for _ in range(60000)))
"
timeout 50 "$BIN" -11 -I 1 -p 8 -b 32 -k -c in.dat > out.gz
