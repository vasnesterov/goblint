#!/bin/bash
# Driver: stdout of the program is a line-buffered (via libstdbuf) 1-page pipe
# pre-filled so that main's first line fits but thread1's printf blocks before
# thread1 calls trc_end().  The driver releases thread1 at a randomised moment
# around main's TRC_PRINT/TRC_ERROR (anchored on thread2's lifecycle), so that
# thread1's pthread_mutex_destroy(&_hashmutex) (prog.c:584) lands next to main's
# HASH_READ_ENTER lock in trc_varargs (prog.c:1137).
cat > drv.c <<'CEOF'
#define _GNU_SOURCE
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <unistd.h>
#include <dirent.h>
#include <sys/wait.h>

static long long now_ns(void) {
    struct timespec ts; clock_gettime(CLOCK_MONOTONIC, &ts);
    return ts.tv_sec * 1000000000LL + ts.tv_nsec;
}

/* usage: drv mode delay_ns logfile ; mode 1 = after main wakes, 2 = after thread2 exits */
int main(int argc, char **argv) {
    int mode = atoi(argv[1]);
    long long delay = atoll(argv[2]);
    const char *log = argv[3];
    const char *bin = getenv("BIN");
    int p[2];
    if (pipe(p)) return 1;
    fcntl(p[1], F_SETPIPE_SZ, 4096);
    int sz = fcntl(p[1], F_GETPIPE_SZ);
    static char buf[65536];
    memset(buf, 'x', sizeof buf);
    if (write(p[1], buf, sz - 17) < 0) return 1;
    pid_t pid = fork();
    if (pid == 0) {
        dup2(p[1], 1);
        close(p[0]); close(p[1]);
        int fd = open(log, O_WRONLY | O_CREAT | O_APPEND, 0644);
        dup2(fd, 2); close(fd);
        setenv("LD_PRELOAD", "/usr/libexec/coreutils/libstdbuf.so", 1);
        setenv("_STDBUF_O", "L", 1);
        execl(bin, bin, "2", (char *)0);
        _exit(127);
    }
    close(p[1]);
    char path[64]; snprintf(path, sizeof path, "/proc/%d/task", pid);
    long long t0 = now_ns();
    int tb = 0, t1 = 0, t2 = 0, found = 0;
    /* wait for third non-main thread (tsan bg, thread1, thread2) */
    while (!found && now_ns() - t0 < 3000000000LL) {
        DIR *d = opendir(path);
        if (!d) break;
        struct dirent *e;
        while ((e = readdir(d))) {
            int t = atoi(e->d_name);
            if (t <= 0 || t == pid || t == tb || t == t1) continue;
            if (!tb) tb = t;
            else if (!t1) t1 = t;
            else { t2 = t; found = 1; break; }
        }
        closedir(d);
    }
    if (mode == 2) {
        found = 0;
        while (!found && now_ns() - t0 < 3000000000LL) {
            DIR *d = opendir(path);
            if (!d) break;
            struct dirent *e; int seen = 0;
            while ((e = readdir(d))) {
                int t = atoi(e->d_name);
                if (t == t2) seen = 1;
            }
            closedir(d);
            if (!seen) found = 1;
        }
    } else if (mode == 1) {
        char sp[64]; snprintf(sp, sizeof sp, "/proc/%d/task/%d/syscall", pid, pid);
        int fd = open(sp, O_RDONLY);
        int was_blocked = 0;
        char sb[256];
        while (fd >= 0 && now_ns() - t0 < 3000000000LL) {
            int r = pread(fd, sb, sizeof sb - 1, 0);
            if (r <= 0) break;
            sb[r] = 0;
            if (strncmp(sb, "202 ", 4) == 0) was_blocked = 1;
            else if (was_blocked) break;
        }
        if (fd >= 0) close(fd);
    }
    long long ta = now_ns();
    while (now_ns() - ta < delay) ;
    while (read(p[0], buf, sizeof buf) > 0) ;
    int st; waitpid(pid, &st, 0);
    return 0;
}
CEOF
gcc -O2 -o drv drv.c || exit 1

ishit() { grep -q "prog.c:584" "$1" && grep -q "prog.c:1137" "$1"; }

worker() {
  local w=$1 k=0
  while [ $SECONDS -lt $END ] && [ ! -e hit.flag ]; do
    k=$((k+1))
    local log=log.$w.$k
    local mode=$((1 + RANDOM % 2))
    local d=$(( (RANDOM*32768+RANDOM) % 100000 ))
    [ $mode = 2 ] && d=$((d/10))
    timeout -s KILL 3 ./drv $mode $d $log
    if ishit $log; then mv $log hit.$w.$k; touch hit.flag; break; fi
    [ $k -gt 1 ] && rm -f $log
  done
}

END=$((SECONDS+10))
for w in 1 2 3 4 5 6; do worker $w & done
wait

if ls hit.* >/dev/null 2>&1; then
  cat hit.* >&2
else
  cat log.1.1 >&2 2>/dev/null
fi
