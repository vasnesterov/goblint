#!/bin/bash
# single_compress() only runs when g.procs == 1, where pigz never launches a
# thread, so its z_stream cannot be accessed concurrently. Best-effort run.
seq 1 200000 > a
cp a b
"$BIN" -p 1 -k -f a b
"$BIN" -p 1 -k -f -i -b 32 a
