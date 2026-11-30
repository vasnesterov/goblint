# Task: decide which of these possible data races are real

The program is a C program that uses POSIX threads. Its source is in `/repo/data/sctbench/items/s31/src` (read-only); it is one small file.

**Definition.** A data race: two threads access the same memory location, at least one access is a write, and
nothing orders the two accesses (the same mutex held at both, thread creation or join, a condition variable
hand-over, atomic operations, and so on). A race counts if it can happen in some run of the program, with some
inputs, command-line options and thread interleaving. ThreadSanitizer is the reference: a real race is one that
ThreadSanitizer could report on this program.

**Scoring.** For each memory location: a correct `race` or a correct `no race` is a correct answer; a wrong
`race` (a false claim) or a wrong `no race` (a missed race) is a wrong answer and costs far more than `unknown`,
which is neutral. Answer `race` or `no race` only when you are sure; otherwise answer `unknown`.

Give every access as a file path relative to `/repo/data/sctbench/items/s31/src` and the line number of the statement that performs the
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
C001  (alloc@sid:101@tid:[main])[?].a
    prog.c:273   write; locks held: {}; thread: [main]; exp: & qs->a
    prog.c:436   write; locks held: {}; thread: ; exp: & qs2->a
    prog.c:436   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & qs2->a
    prog.c:442   write; locks held: {}; thread: ; exp: & qs->a
    prog.c:442   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & qs->a
    prog.c:353   read; locks held: {}; thread: ; exp: & qs->a
    prog.c:353   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & qs->a
    prog.c:296   free; locks held: {}; thread: [main]; exp: c.pool
C002  (alloc@sid:101@tid:[main])[?].common
    prog.c:251   write; locks held: {}; thread: [main]; exp: & qs->common
    prog.c:349   read; locks held: {}; thread: ; exp: & qs->common
    prog.c:349   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & qs->common
    prog.c:465   read; locks held: {}; thread: ; exp: & qs->common
    prog.c:465   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & qs->common
    prog.c:296   free; locks held: {}; thread: [main]; exp: c.pool
C003  (alloc@sid:101@tid:[main])[?].id
    prog.c:252   write; locks held: {}; thread: [main]; exp: (pthread_t * __restrict  )(& qs->id)
    prog.c:252   write; locks held: {}; thread: [main]; exp: & *((pthread_t * __restrict  )(& qs->id))
    prog.c:348   read; locks held: {}; thread: ; exp: & qs->id
    prog.c:348   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & qs->id
    prog.c:464   read; locks held: {}; thread: ; exp: & qs->id
    prog.c:464   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & qs->id
    prog.c:296   free; locks held: {}; thread: [main]; exp: c.pool
C004  (alloc@sid:101@tid:[main])[?].n
    prog.c:274   write; locks held: {}; thread: [main]; exp: & qs->n
    prog.c:437   write; locks held: {}; thread: ; exp: & qs2->n
    prog.c:437   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & qs2->n
    prog.c:443   write; locks held: {}; thread: ; exp: & qs->n
    prog.c:443   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & qs->n
    prog.c:354   read; locks held: {}; thread: ; exp: & qs->n
    prog.c:354   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & qs->n
    prog.c:296   free; locks held: {}; thread: [main]; exp: c.pool
C005  (alloc@sid:101@tid:[main])[?].st
    prog.c:250   write; locks held: {}; thread: [main]; exp: & qs->st
    prog.c:275   write; locks held: {}; thread: [main]; exp: & qs->st
    prog.c:288   write; locks held: {}; thread: [main]; exp: & qs->st
    prog.c:324   write; locks held: {}; thread: ; exp: & (c->pool + i)->st
    prog.c:324   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & (c->pool + i)->st
    prog.c:482   write; locks held: {}; thread: ; exp: & qs->st
    prog.c:482   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & qs->st
    prog.c:492   write; locks held: {}; thread: ; exp: & qs2->st
    prog.c:492   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & qs2->st
    prog.c:322   read; locks held: {}; thread: ; exp: & (c->pool + i)->st
    prog.c:322   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & (c->pool + i)->st
    prog.c:470   read; locks held: {}; thread: ; exp: & qs->st
    prog.c:470   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & qs->st
    prog.c:473   read; locks held: {}; thread: ; exp: & qs->st
    prog.c:473   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & qs->st
    prog.c:477   read; locks held: {}; thread: ; exp: & qs->st
    prog.c:477   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & qs->st
    prog.c:296   free; locks held: {}; thread: [main]; exp: c.pool
C006  (alloc@sid:811@tid:[main])
    prog.c:132   write; locks held: {}; thread: ; exp: & *tmp
    prog.c:132   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *tmp
    prog.c:132   write; locks held: {}; thread: ; exp: & *tmp___0
    prog.c:132   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *tmp___0
    prog.c:134   write; locks held: {}; thread: ; exp: & *tmp___1
    prog.c:134   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *tmp___1
    prog.c:134   write; locks held: {}; thread: ; exp: & *tmp___2
    prog.c:134   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *tmp___2
    prog.c:385   write; locks held: {}; thread: ; exp: & *((long *)a)
    prog.c:385   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)a)
    prog.c:385   write; locks held: {}; thread: ; exp: & *((long *)pm)
    prog.c:385   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)pm)
    prog.c:132   read; locks held: {}; thread: ; exp: & *pi
    prog.c:132   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *pi
    prog.c:132   read; locks held: {}; thread: ; exp: & *pj
    prog.c:132   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *pj
    prog.c:134   read; locks held: {}; thread: ; exp: & *pi___0
    prog.c:134   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *pi___0
    prog.c:134   read; locks held: {}; thread: ; exp: & *pj___0
    prog.c:134   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *pj___0
    prog.c:385   read; locks held: {}; thread: ; exp: & *((long *)a)
    prog.c:385   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)a)
    prog.c:385   read; locks held: {}; thread: ; exp: & *((long *)pm)
    prog.c:385   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)pm)
C007  (alloc@sid:811@tid:[main])[?]
    prog.c:132   write; locks held: {}; thread: ; exp: & *tmp
    prog.c:132   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *tmp
    prog.c:132   write; locks held: {}; thread: ; exp: & *tmp___0
    prog.c:132   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *tmp___0
    prog.c:134   write; locks held: {}; thread: ; exp: & *tmp___1
    prog.c:134   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *tmp___1
    prog.c:134   write; locks held: {}; thread: ; exp: & *tmp___2
    prog.c:134   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *tmp___2
    prog.c:370   write; locks held: {}; thread: ; exp: & *((long *)pl)
    prog.c:370   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)pl)
    prog.c:370   write; locks held: {}; thread: ; exp: & *((long *)(pl - es))
    prog.c:370   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)(pl - es))
    prog.c:385   write; locks held: {}; thread: ; exp: & *((long *)a)
    prog.c:385   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)a)
    prog.c:385   write; locks held: {}; thread: ; exp: & *((long *)pm)
    prog.c:385   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)pm)
    prog.c:393   write; locks held: {}; thread: ; exp: & *((long *)pa)
    prog.c:393   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)pa)
    prog.c:393   write; locks held: {}; thread: ; exp: & *((long *)pb)
    prog.c:393   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)pb)
    prog.c:401   write; locks held: {}; thread: ; exp: & *((long *)pc)
    prog.c:401   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)pc)
    prog.c:401   write; locks held: {}; thread: ; exp: & *((long *)pd)
    prog.c:401   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)pd)
    prog.c:408   write; locks held: {}; thread: ; exp: & *((long *)pb)
    prog.c:408   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)pb)
    prog.c:408   write; locks held: {}; thread: ; exp: & *((long *)pc)
    prog.c:408   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)pc)
    prog.c:418   write; locks held: {}; thread: ; exp: & *((long *)pl)
    prog.c:418   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)pl)
    prog.c:418   write; locks held: {}; thread: ; exp: & *((long *)(pl - es))
    prog.c:418   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)(pl - es))
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:25   write; locks held: {}; thread: [main]; exp: & *a
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:26   write; locks held: {}; thread: [main]; exp: & *b
    prog.c:132   read; locks held: {}; thread: ; exp: & *pi
    prog.c:132   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *pi
    prog.c:132   read; locks held: {}; thread: ; exp: & *pj
    prog.c:132   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *pj
    prog.c:134   read; locks held: {}; thread: ; exp: & *pi___0
    prog.c:134   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *pi___0
    prog.c:134   read; locks held: {}; thread: ; exp: & *pj___0
    prog.c:134   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *pj___0
    prog.c:370   read; locks held: {}; thread: ; exp: & *((long *)pl)
    prog.c:370   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)pl)
    prog.c:370   read; locks held: {}; thread: ; exp: & *((long *)(pl - es))
    prog.c:370   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)(pl - es))
    prog.c:385   read; locks held: {}; thread: ; exp: & *((long *)a)
    prog.c:385   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)a)
    prog.c:385   read; locks held: {}; thread: ; exp: & *((long *)pm)
    prog.c:385   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)pm)
    prog.c:393   read; locks held: {}; thread: ; exp: & *((long *)pa)
    prog.c:393   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)pa)
    prog.c:393   read; locks held: {}; thread: ; exp: & *((long *)pb)
    prog.c:393   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)pb)
    prog.c:401   read; locks held: {}; thread: ; exp: & *((long *)pc)
    prog.c:401   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)pc)
    prog.c:401   read; locks held: {}; thread: ; exp: & *((long *)pd)
    prog.c:401   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)pd)
    prog.c:408   read; locks held: {}; thread: ; exp: & *((long *)pb)
    prog.c:408   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)pb)
    prog.c:408   read; locks held: {}; thread: ; exp: & *((long *)pc)
    prog.c:408   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)pc)
    prog.c:418   read; locks held: {}; thread: ; exp: & *((long *)pl)
    prog.c:418   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)pl)
    prog.c:418   read; locks held: {}; thread: ; exp: & *((long *)(pl - es))
    prog.c:418   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & *((long *)(pl - es))
    prog.c:511   read; locks held: {}; thread: [main]; exp: & *((uint32_t *)a)
    prog.c:511   read; locks held: {}; thread: [main]; exp: & *((uint32_t *)b)
    prog.c:517   read; locks held: {}; thread: [main]; exp: & *((char **)a)
    prog.c:517   read; locks held: {}; thread: [main]; exp: & *((char **)b)
    prog.c:646   read; locks held: {}; thread: [main]; exp: & *(int_elem + i)
    prog.c:646   read; locks held: {}; thread: [main]; exp: & *(int_elem + (i - 1))
    prog.c:647   read; locks held: {}; thread: [main]; exp: & *(int_elem + i)
    prog.c:647   read; locks held: {}; thread: [main]; exp: & *(int_elem + (i - 1))
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:24   read; locks held: {}; thread: [main]; exp: & *a
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:25   read; locks held: {}; thread: [main]; exp: & *b
C008  (struct common).idlethreads
    prog.c:323   write; locks held: {}; thread: ; exp: & c->idlethreads
    prog.c:323   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & c->idlethreads
    prog.c:483   write; locks held: {}; thread: ; exp: & c->idlethreads
    prog.c:483   write; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & c->idlethreads
    prog.c:323   read; locks held: {}; thread: ; exp: & c->idlethreads
    prog.c:323   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & c->idlethreads
    prog.c:483   read; locks held: {}; thread: ; exp: & c->idlethreads
    prog.c:483   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & c->idlethreads
    prog.c:485   read; locks held: {}; thread: ; exp: & c->idlethreads
    prog.c:485   read; locks held: {}; thread: [main, qsort_thread@/src/s31/prog.c:252:7-252:58]; exp: & c->idlethreads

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
