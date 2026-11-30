#!/bin/bash
# Argument 'b' makes thread2 call TRC_END too, so thread1 and thread2 both free
# the thread-list nodes (prog.c:580) with no happens-before ordering between them.
# Main also reads t->id (628 / 720) against those frees.
export TSAN_OPTIONS="${TSAN_OPTIONS:+$TSAN_OPTIONS:}halt_on_error=0:report_signal_unsafe=0"
for i in $(seq 1 10); do
  timeout 3 "$BIN" b >/dev/null 2>>log.txt
  timeout 3 "$BIN" 2 >/dev/null 2>>log.txt
done
cat log.txt >&2
