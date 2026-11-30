#!/bin/bash
# Best effort: arg "b" makes both worker threads run trc_end concurrently.
# (The claimed race on .next is not reportable by TSan; see explanation.)
for i in 1 2 3; do "$BIN" b; done
