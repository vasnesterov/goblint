# Task: decide which of these possible data races are real

The program is a C program that uses POSIX threads. Its source is in `/repo/third_party/real/pigz` (read-only).

**Definition.** A data race: two threads access the same memory location, at least one access is a write, and
nothing orders the two accesses (the same mutex held at both, thread creation or join, a condition variable
hand-over, atomic operations, and so on). A race counts if it can happen in some run of the program, with some
inputs, command-line options and thread interleaving. ThreadSanitizer is the reference: a real race is one that
ThreadSanitizer could report on this program.

**Scoring.** For each memory location: a correct `race` or a correct `no race` is a correct answer; a wrong
`race` (a false claim) or a wrong `no race` (a missed race) is a wrong answer and costs far more than `unknown`,
which is neutral. Answer `race` or `no race` only when you are sure; otherwise answer `unknown`.

Give every access as a file path relative to `/repo/third_party/real/pigz` and the line number of the statement that performs the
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
C313  g.zopts.verbose
    zopfli/src/zopfli/util.c:29   write; locks held: {}; thread: ; exp: & options->verbose
    zopfli/src/zopfli/deflate.c:722   read; locks held: {}; thread: ; exp: & options->verbose
    zopfli/src/zopfli/deflate.c:741   read; locks held: {}; thread: ; exp: & options->verbose
    zopfli/src/zopfli/blocksplitter.c:268   read; locks held: {}; thread: ; exp: & options->verbose
    zopfli/src/zopfli/squeeze.c:493   read; locks held: {}; thread: ; exp: & (s->options)->verbose
C314  g.zopts.verbose_more
    zopfli/src/zopfli/util.c:30   write; locks held: {}; thread: ; exp: & options->verbose_more
    zopfli/src/zopfli/squeeze.c:493   read; locks held: {}; thread: ; exp: & (s->options)->verbose_more
C315  get
    pigz.c:4471   write; locks held: {}; thread: ; exp: & get
    pigz.c:4472   write; locks held: {}; thread: ; exp: & get
    pigz.c:4478   write; locks held: {}; thread: ; exp: & get
    pigz.c:4479   write; locks held: {}; thread: ; exp: & get
    pigz.c:4495   write; locks held: {}; thread: ; exp: & get
    pigz.c:4512   write; locks held: {}; thread: ; exp: & get
    pigz.c:4523   write; locks held: {}; thread: ; exp: & get
    pigz.c:4583   write; locks held: {}; thread: ; exp: & get
    pigz.c:4416   read; locks held: {}; thread: ; exp: & get
    pigz.c:4417   read; locks held: {}; thread: ; exp: & get
    pigz.c:4447   read; locks held: {}; thread: ; exp: & get
    pigz.c:4448   read; locks held: {}; thread: ; exp: & get
    pigz.c:4451   read; locks held: {}; thread: ; exp: & get
    pigz.c:4539   read; locks held: {}; thread: ; exp: & get
    pigz.c:4542   read; locks held: {}; thread: ; exp: & get
    pigz.c:4556   read; locks held: {}; thread: ; exp: & get
    pigz.c:4568   read; locks held: {}; thread: ; exp: & get
    pigz.c:4574   read; locks held: {}; thread: ; exp: & get
    pigz.c:4576   read; locks held: {}; thread: ; exp: & get
    pigz.c:4578   read; locks held: {}; thread: ; exp: & get
    pigz.c:4581   read; locks held: {}; thread: ; exp: & get
C316  getenv
    pigz.c:4648   call; locks held: {}; thread: ; exp: getenv
    pigz.c:4667   call; locks held: {}; thread: ; exp: getenv
C317  helptext[?]
    pigz.c:4707   write; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4711   write; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4300   read; locks held: {}; thread: ; exp: & helptext
    pigz.c:4301   read; locks held: {}; thread: ; exp: & helptext[n]
C318  in
    pigz.c:3323   write; locks held: {}; thread: ; exp: & *buf
    pigz.c:2302   write; locks held: {}; thread: ; exp: & in
    pigz.c:2342   write; locks held: {}; thread: ; exp: & in
    pigz.c:2291   read; locks held: {}; thread: ; exp: & in
    pigz.c:2342   read; locks held: {}; thread: ; exp: & in
    pigz.c:2343   read; locks held: {}; thread: ; exp: & in
    pigz.c:2349   read; locks held: {}; thread: ; exp: & in
    pigz.c:2374   read; locks held: {}; thread: ; exp: & in
    pigz.c:2378   read; locks held: {}; thread: ; exp: & in
    pigz.c:2380   read; locks held: {}; thread: ; exp: & in
    pigz.c:2381   read; locks held: {}; thread: ; exp: & in
    pigz.c:2466   read; locks held: {}; thread: ; exp: & in
    pigz.c:2473   read; locks held: {}; thread: ; exp: & in
C319  in_pool.have
    pigz.c:1539   read; locks held: {}; thread: ; exp: & pool->have
    pigz.c:1542   read; locks held: {}; thread: ; exp: & pool->have
    pigz.c:1458   write; locks held: {}; thread: ; exp: & pool->have
    pigz.c:1471   read; locks held: {}; thread: ; exp: & pool->have
    pigz.c:1473   read; locks held: {}; thread: ; exp: & pool->have
    pigz.c:1491   read; locks held: {}; thread: ; exp: & pool->have
    pigz.c:1552   read; locks held: {}; thread: ; exp: & pool->have
    pigz.c:1562   read; locks held: {}; thread: ; exp: & pool->have
    pigz.c:1563   read; locks held: {}; thread: ; exp: & pool->have
C320  in_pool.head
    pigz.c:1541   write; locks held: {}; thread: ; exp: & pool->head
    pigz.c:1540   read; locks held: {}; thread: ; exp: & pool->head
    pigz.c:1459   write; locks held: {}; thread: ; exp: & pool->head
    pigz.c:1476   read; locks held: {}; thread: ; exp: & pool->head
    pigz.c:1554   read; locks held: {}; thread: ; exp: & pool->head

## Goblint
The candidates above are the warnings of the static analyser Goblint, run with its `large-program` configuration
(a coarse configuration; the default one did not finish on this program). Goblint is sound: a location it does not warn about has no race (under the assumptions it
prints). It is often imprecise: many warnings are false alarms. For each access it shows the locks it knows are
held and the thread it attributes the access to.

You can run Goblint again on the whole program with other settings:

    ./goblint config=<default|large-program> [key=value ...] [key+=value ...]

for example `./goblint config=large-program ana.activated+=threadflag ana.activated+=threadJoins`. It prints
whether the analysis finished and, for each of your candidates, whether Goblint still warns about it.
`./goblint options <regex>` lists Goblint's options that match a regular expression, with their descriptions.
Each run is limited to 600 seconds; results are cached, so repeating a run is free. Only settings that
change precision are accepted (keys starting with: ana.activated, ana.path_sens, ana.ctx_insens, ana.ctx_sens, ana.base., ana.int., ana.float., ana.apron., ana.relation., ana.context., ana.thread., ana.malloc., ana.var_eq., ana.mutex., ana.widen., ana.autotune., ana.opt., solvers.); list-valued keys take `+=` only.
The `large-program` configuration activates only these analyses: base, mallocWrapper, escape, mutex,
mutexEvents, access, race, assert. The default configuration also has, among others: threadid, threadflag,
threadreturn, mhp, threadJoins, symb_locks, var_eq, region, expRelation, and a more precise treatment of
globals (privatization).

**Limits.** You have 15 minutes of wall-clock time; the session is killed at the limit and unanswered
candidates then count as `unknown`, so answer in time. You can only read the source; you cannot compile or run
the program.
