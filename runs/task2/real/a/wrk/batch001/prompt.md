# Task: decide which of these possible data races are real

The program is a C program that uses POSIX threads. Its source is in `/repo/third_party/real/wrk` (read-only).

**Definition.** A data race: two threads access the same memory location, at least one access is a write, and
nothing orders the two accesses (the same mutex held at both, thread creation or join, a condition variable
hand-over, atomic operations, and so on). A race counts if it can happen in some run of the program, with some
inputs, command-line options and thread interleaving. ThreadSanitizer is the reference: a real race is one that
ThreadSanitizer could report on this program.

**Scoring.** For each memory location: a correct `race` or a correct `no race` is a correct answer; a wrong
`race` (a false claim) or a wrong `no race` (a missed race) is a wrong answer and costs far more than `unknown`,
which is neutral. Answer `race` or `no race` only when you are sure; otherwise answer `unknown`.

Give every access as a file path relative to `/repo/third_party/real/wrk` and the line number of the statement that performs the
access.


**This step.** Below are 6 candidate memory locations of this program, each with the access lines that may
race. For each candidate give a verdict:
- `race`: you are convinced the race is real. Name the two racing accesses (`access_lines`, exactly two) and
  say in one or two sentences how they come to run at the same time.
- `no race`: you are convinced no two of the accesses can race. Say why (for example: the write happens before
  the threads are created; every access holds the same mutex; the data belongs to one thread).
- `unknown`: you cannot decide.

If, while reading, you find a real race on a memory location that is not among the candidates, add it to
`extra_races` (two access lines and a reason). This is optional.

## Candidates
C001  aeEventLoop->stop of a worker thread's loop (set via Lua thread:stop() from main-thread setup())
    src/ae.c:132
    src/script.c:411
    src/ae.c:451
    src/ae.c:452
C002  global `stop` (volatile sig_atomic_t, wrk.c:38)
    src/wrk.c:147
    src/wrk.c:41
    src/wrk.c:286
C003  statistics.latency / statistics.requests -> stats->max (heap stats object)
    src/stats.c:29
    src/stats.c:27
C004  statistics.latency / statistics.requests -> stats->min (heap stats object)
    src/stats.c:28
    src/stats.c:26
C005  thread->addr (and the addrinfo it points to), set via Lua thread.addr = ... from main-thread setup() while an earlier worker runs
    src/script.c:431
    src/script.c:432
    src/script.c:430
    src/wrk.c:237
    src/wrk.c:241
C006  worker thread's Lua state t->L, accessed by main thread via thread:set()/get() in setup() while the worker uses it
    src/script.c:405
    src/script.c:395
    src/script.c:154
    src/script.c:168

**Limits.** You have 15 minutes of wall-clock time; the session is killed at the limit and unanswered
candidates then count as `unknown`, so answer in time. You can only read the source; you cannot compile or run
the program.
