#!/bin/bash
cat > tgk.c <<'C'
#include <unistd.h>
#include <sys/syscall.h>
#include <stdlib.h>
#include <signal.h>
int main(int c,char**v){return syscall(SYS_tgkill,atoi(v[1]),atoi(v[2]),SIGINT);}
C
gcc -o tgk tgk.c
mkdir -p www; echo hello > www/index.html
busybox httpd -f -p 127.0.0.1:18080 -h www &
HP=$!
sleep 0.3
export TSAN_OPTIONS="${TSAN_OPTIONS:+$TSAN_OPTIONS }suppress_equal_addresses=0 suppress_equal_stacks=0"
for run in 1 2 3 4; do
"$BIN" -t 4 -c 8 -d 2s http://127.0.0.1:18080/index.html &
P=$!
sleep 0.6
for i in 1 2 3 4 5; do
for t in $(ls /proc/$P/task 2>/dev/null); do
  [ "$t" = "$P" ] && continue
  ./tgk $P $t
done
sleep 0.25
done
wait $P
done
kill $HP
