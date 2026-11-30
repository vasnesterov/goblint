# Task: decide which of these possible data races are real

The program is a C program that uses POSIX threads. Its source is in `/repo/data/sctbench/items/s30/src` (read-only); it is one small file.

**Definition.** A data race: two threads access the same memory location, at least one access is a write, and
nothing orders the two accesses (the same mutex held at both, thread creation or join, a condition variable
hand-over, atomic operations, and so on). A race counts if it can happen in some run of the program, with some
inputs, command-line options and thread interleaving. ThreadSanitizer is the reference: a real race is one that
ThreadSanitizer could report on this program.

**Scoring.** For each memory location: a correct `race` or a correct `no race` is a correct answer; a wrong
`race` (a false claim) or a wrong `no race` (a missed race) is a wrong answer and costs far more than `unknown`,
which is neutral. Answer `race` or `no race` only when you are sure; otherwise answer `unknown`.

Give every access as a file path relative to `/repo/data/sctbench/items/s30/src` and the line number of the statement that performs the
access.


**This step.** Below are 8 candidate memory locations of this program, each with the access lines that may
race. For each candidate give a verdict:
- `race`: you are convinced the race is real. Name the two racing accesses (`access_lines`, exactly two) and
  say in one or two sentences how they come to run at the same time.
- `no race`: you are convinced no two of the accesses can race. Say why (for example: the write happens before
  the threads are created; every access holds the same mutex; the data belongs to one thread). You may give this verdict only if a Goblint run no longer warns about the candidate: put the exact arguments of that run in `goblint_args`. The run is repeated to check; if Goblint still warns, your verdict is recorded as `unknown`.
- `unknown`: you cannot decide.

If, while reading, you find a real race on a memory location that is not among the candidates, add it to
`extra_races` (two access lines and a reason). This is optional.

## Candidates
C001  (alloc@sid:188@tid:[main])
    prog.c:580   free; locks held: {}; thread: [main, thread1@/src/s30/prog.c:1362:6-1362:45]; exp: cur
    prog.c:580   free; locks held: {}; thread: [main, thread2@/src/s30/prog.c:1365:6-1365:45]; exp: cur
    prog.c:723   free; locks held: {}; thread: [main]; exp: cur
C002  (alloc@sid:188@tid:[main]).fmt[?]
    prog.c:1141   write; locks held: {}; thread: [main]; exp: (char * __restrict  )(t->fmt)
    prog.c:1202   read; locks held: {}; thread: [main]; exp: s
    prog.c:1208   read; locks held: {}; thread: [main]; exp: s
    prog.c:580   free; locks held: {}; thread: [main, thread1@/src/s30/prog.c:1362:6-1362:45]; exp: cur
    prog.c:580   free; locks held: {}; thread: [main, thread2@/src/s30/prog.c:1365:6-1365:45]; exp: cur
C003  (alloc@sid:188@tid:[main]).id
    prog.c:628   read; locks held: {}; thread: [main]; exp: & t->id
    prog.c:720   read; locks held: {}; thread: [main]; exp: & (_thread[i])->id
    prog.c:580   free; locks held: {}; thread: [main, thread1@/src/s30/prog.c:1362:6-1362:45]; exp: cur
    prog.c:580   free; locks held: {}; thread: [main, thread2@/src/s30/prog.c:1365:6-1365:45]; exp: cur
C004  (alloc@sid:188@tid:[main]).level
    prog.c:1183   read; locks held: {}; thread: [main]; exp: & t->level
    prog.c:580   free; locks held: {}; thread: [main, thread1@/src/s30/prog.c:1362:6-1362:45]; exp: cur
    prog.c:580   free; locks held: {}; thread: [main, thread2@/src/s30/prog.c:1365:6-1365:45]; exp: cur
C005  (alloc@sid:188@tid:[main]).name[?]
    prog.c:1194   read; locks held: {}; thread: [main]; exp: t->name
    prog.c:580   free; locks held: {}; thread: [main, thread1@/src/s30/prog.c:1362:6-1362:45]; exp: cur
    prog.c:580   free; locks held: {}; thread: [main, thread2@/src/s30/prog.c:1365:6-1365:45]; exp: cur
C006  (alloc@sid:188@tid:[main]).next
    prog.c:722   read; locks held: {}; thread: [main]; exp: & cur->next
    prog.c:579   read; locks held: {}; thread: [main, thread1@/src/s30/prog.c:1362:6-1362:45]; exp: & cur->next
    prog.c:579   read; locks held: {}; thread: [main, thread2@/src/s30/prog.c:1365:6-1365:45]; exp: & cur->next
    prog.c:627   read; locks held: {}; thread: [main]; exp: & t->next
    prog.c:730   read; locks held: {}; thread: [main]; exp: & cur->next
    prog.c:729   read; locks held: {}; thread: [main]; exp: & cur->next
    prog.c:580   free; locks held: {}; thread: [main, thread1@/src/s30/prog.c:1362:6-1362:45]; exp: cur
    prog.c:580   free; locks held: {}; thread: [main, thread2@/src/s30/prog.c:1365:6-1365:45]; exp: cur
    prog.c:723   free; locks held: {}; thread: [main]; exp: cur
C007  (alloc@sid:188@tid:[main]).on
    prog.c:1183   read; locks held: {}; thread: [main]; exp: & t->on
    prog.c:580   free; locks held: {}; thread: [main, thread1@/src/s30/prog.c:1362:6-1362:45]; exp: cur
    prog.c:580   free; locks held: {}; thread: [main, thread2@/src/s30/prog.c:1365:6-1365:45]; exp: cur
C008  (alloc@sid:188@tid:[main]).trace[?]
    prog.c:1194   write; locks held: {}; thread: [main]; exp: (char * __restrict  )(t->trace)
    prog.c:1202   write; locks held: {}; thread: [main]; exp: (char * __restrict  )(t->trace + n)
    prog.c:1208   write; locks held: {}; thread: [main]; exp: (char * __restrict  )(t->trace + n)
    prog.c:1231   read; locks held: {}; thread: [main]; exp: t->trace
    prog.c:580   free; locks held: {}; thread: [main, thread1@/src/s30/prog.c:1362:6-1362:45]; exp: cur
    prog.c:580   free; locks held: {}; thread: [main, thread2@/src/s30/prog.c:1365:6-1365:45]; exp: cur

## Goblint
The candidates above are the warnings of the static analyser Goblint, run with its `default` configuration
(its most precise standard configuration). Goblint is sound: a location it does not warn about has no race (under the assumptions it
prints). It is often imprecise: many warnings are false alarms. For each access it shows the locks it knows are
held and the thread it attributes the access to.

You can run Goblint again on the whole program with other settings:

    ./goblint config=<default|large-program> [key=value ...] [key+=value ...]

for example `./goblint config=large-program ana.activated+=threadflag ana.activated+=threadJoins`. It prints
whether the analysis finished and, for each of your candidates, whether Goblint still warns about it.
`./goblint options <regex>` lists Goblint's options that match a regular expression, with their descriptions.
Each run is limited to 120 seconds; results are cached, so repeating a run is free. Only settings that
change precision are accepted (keys starting with: ana.activated, ana.path_sens, ana.ctx_insens, ana.ctx_sens, ana.base., ana.int., ana.float., ana.apron., ana.relation., ana.context., ana.thread., ana.malloc., ana.var_eq., ana.mutex., ana.widen., ana.autotune., ana.opt., solvers.); list-valued keys take `+=` only.
The `large-program` configuration activates only these analyses: base, mallocWrapper, escape, mutex,
mutexEvents, access, race, assert. The default configuration also has, among others: threadid, threadflag,
threadreturn, mhp, threadJoins, symb_locks, var_eq, region, expRelation, and a more precise treatment of
globals (privatization).

**Limits.** You have 4 minutes of wall-clock time; the session is killed at the limit and unanswered
candidates then count as `unknown`, so answer in time. You can only read the source; you cannot compile or run
the program.
