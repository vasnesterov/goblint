#!/bin/bash
# Deterministic schedule via a small ptrace helper ($BIN itself is untouched):
#  - hold thread1 at trc_end entry;
#  - hold main at the vsprintf call in trc_varargs (after its t->id read at
#    prog.c:628) until TSan's periodic shadow flush (flush_memory_ms) wipes that read;
#  - let main do the vsprintf write to t->fmt (prog.c:1141), stop it right after;
#  - let thread1 free main's tthread_t (prog.c:580) -> TSan reports 580 vs 1141.
# Offsets (from nm/objdump of $BIN): 3cf6 = call __vsprintf_chk in trc_varargs,
# 3cfb = instruction after it, 45c5 = trc_end.
cat > sched.c <<'CEOF'
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <signal.h>
#include <unistd.h>
#include <errno.h>
#include <sys/ptrace.h>
#include <sys/wait.h>
#include <sys/user.h>
#include <sys/personality.h>

static unsigned long base(pid_t pid, const char *bin) {
  char p[64]; snprintf(p, sizeof p, "/proc/%d/maps", pid);
  FILE *f = fopen(p, "r"); char line[512]; unsigned long b = 0;
  const char *bn = strrchr(bin, '/'); bn = bn ? bn + 1 : bin;
  while (fgets(line, sizeof line, f)) {
    char *nl = strchr(line, '\n'); if (nl) *nl = 0;
    char *s = strrchr(line, '/');
    if (s && strcmp(s + 1, bn) == 0) { b = strtoul(line, 0, 16); break; }
  }
  fclose(f); return b;
}

static long orig[3]; static unsigned long addr[3];
static void setbp(pid_t pid, int i) {
  orig[i] = ptrace(PTRACE_PEEKTEXT, pid, addr[i], 0);
  long v = (orig[i] & ~0xffL) | 0xcc;
  ptrace(PTRACE_POKETEXT, pid, addr[i], v);
}
static void clrbp(pid_t pid, int i) {
  long cur = ptrace(PTRACE_PEEKTEXT, pid, addr[i], 0);
  ptrace(PTRACE_POKETEXT, pid, addr[i], (cur & ~0xffL) | (orig[i] & 0xff));
}
static void rewind1(pid_t t) {
  struct user_regs_struct r; ptrace(PTRACE_GETREGS, t, 0, &r); r.rip -= 1; ptrace(PTRACE_SETREGS, t, 0, &r);
}

int main(int argc, char **argv) {
  unsigned long offA = strtoul(argv[1], 0, 16), offB = strtoul(argv[2], 0, 16);
  unsigned long offC = strtoul(argv[3], 0, 16); int delay = atoi(argv[4]);
  char **cargv = argv + 5;
  pid_t pid = fork();
  if (pid == 0) {
    personality(ADDR_NO_RANDOMIZE);
    ptrace(PTRACE_TRACEME, 0, 0, 0);
    execv(cargv[0], cargv); _exit(127);
  }
  int st; waitpid(pid, &st, 0);
  ptrace(PTRACE_SETOPTIONS, pid, 0, PTRACE_O_TRACECLONE | PTRACE_O_EXITKILL);
  unsigned long b = base(pid, cargv[0]);
  addr[0] = b + offA; addr[1] = b + offB; addr[2] = b + offC;
  setbp(pid, 0); setbp(pid, 1); setbp(pid, 2);
  pid_t held_t1 = 0; int main_held = 0, mainA = 0;
  ptrace(PTRACE_CONT, pid, 0, 0);
  for (;;) {
    pid_t t = waitpid(-1, &st, __WALL);
    if (t < 0) { if (errno == EINTR) continue; break; }
    if (WIFEXITED(st) || WIFSIGNALED(st)) {
      if (t == pid) { return WIFEXITED(st) ? WEXITSTATUS(st) : 128 + WTERMSIG(st); }
      if (t == held_t1 && main_held) { main_held = 0; ptrace(PTRACE_CONT, pid, 0, 0); }
      continue;
    }
    if (!WIFSTOPPED(st)) continue;
    int sig = WSTOPSIG(st);
    if (sig == SIGTRAP && (st >> 16)) { ptrace(PTRACE_CONT, t, 0, 0); continue; }
    if (sig == SIGSTOP) { ptrace(PTRACE_CONT, t, 0, 0); continue; }
    if (sig == SIGTRAP) {
      struct user_regs_struct r; ptrace(PTRACE_GETREGS, t, 0, &r);
      unsigned long pc = r.rip - 1;
      if (pc == addr[0] && orig[0]) {        /* main at vsprintf */
        clrbp(t, 0); orig[0] = 0; rewind1(t); mainA = 1;
        if (held_t1) { usleep(delay*1000); ptrace(PTRACE_CONT, t, 0, 0); }
        continue;
      }
      if (pc == addr[2] && orig[2]) {        /* main right after vsprintf */
        clrbp(t, 2); orig[2] = 0; rewind1(t);
        main_held = 1; ptrace(PTRACE_CONT, held_t1, 0, 0);
        continue;
      }
      if (pc == addr[1] && orig[1]) {        /* trc_end entry */
        clrbp(t, 1); orig[1] = 0; rewind1(t);
        if (t == pid) { ptrace(PTRACE_CONT, t, 0, 0); continue; }
        held_t1 = t;
        if (mainA) { usleep(delay*1000); ptrace(PTRACE_CONT, pid, 0, 0); }
        continue;
      }
      ptrace(PTRACE_CONT, t, 0, sig); continue;
    }
    ptrace(PTRACE_CONT, t, 0, sig);
  }
  return 0;
}
CEOF
gcc -O1 -o sched sched.c
TSAN_OPTIONS="${TSAN_OPTIONS:+$TSAN_OPTIONS }flush_memory_ms=300" timeout 10 ./sched 3cf6 45c5 3cfb 700 "$BIN" 2 >/dev/null
