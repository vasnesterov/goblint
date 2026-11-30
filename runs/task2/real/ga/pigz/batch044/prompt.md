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
C345  outb_write_more
    pigz.c:3406   write; locks held: {}; thread: ; exp: & outb_write_more
    pigz.c:3434   write; locks held: {}; thread: ; exp: & outb_write_more
    pigz.c:3405   read; locks held: {}; thread: ; exp: & outb_write_more
    pigz.c:3415   read; locks held: {}; thread: ; exp: & outb_write_more
    pigz.c:3416   read; locks held: {}; thread: ; exp: & outb_write_more
    pigz.c:3424   read; locks held: {}; thread: ; exp: & outb_write_more
    pigz.c:3429   read; locks held: {}; thread: ; exp: & outb_write_more
    pigz.c:3433   read; locks held: {}; thread: ; exp: & outb_write_more
C346  readdir
    pigz.c:3993   call; locks held: {}; thread: ; exp: readdir
C347  strerror
    pigz.c:1007   call; locks held: {}; thread: ; exp: strerror
    pigz.c:1026   call; locks held: {}; thread: ; exp: strerror
    pigz.c:3909   call; locks held: {}; thread: ; exp: strerror
    pigz.c:4038   call; locks held: {}; thread: ; exp: strerror
    pigz.c:4165   call; locks held: {}; thread: ; exp: strerror
    pigz.c:4212   call; locks held: {}; thread: ; exp: strerror
C348  strm
    pigz.c:2292   write; locks held: {}; thread: ; exp: & strm
    pigz.c:2305   write; locks held: {}; thread: ; exp: & strm
    pigz.c:2286   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2287   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2288   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2298   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2306   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2307   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2308   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2309   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2323   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2324   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2343   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2362   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2374   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2378   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2380   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2416   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2420   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2421   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2421   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2422   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2422   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2422   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2422   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2422   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2422   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2427   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2429   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2429   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2435   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2435   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2435   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2435   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2435   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2435   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2436   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2438   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2438   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2438   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2438   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2438   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2438   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2441   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2443   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2445   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2445   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2445   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2445   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2445   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2445   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2449   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2449   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2449   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2449   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2449   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2449   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2454   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2454   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2454   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2454   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2454   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2454   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2457   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2457   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2457   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2457   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2457   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2457   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2466   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2503   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2503   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2504   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2507   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2507   read; locks held: {}; thread: ; exp: & strm
    pigz.c:2508   read; locks held: {}; thread: ; exp: & strm
C349  sufs[?]
    pigz.c:4707   write; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4711   write; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:3944   read; locks held: {}; thread: ; exp: & *sufx
    pigz.c:3946   read; locks held: {}; thread: ; exp: & *tmp___1
C350  threads_lock.value
    yarn.c:151   write; locks held: {}; thread: ; exp: & bolt->value
    yarn.c:153   write; locks held: {}; thread: ; exp: & bolt->value
    yarn.c:153   read; locks held: {}; thread: ; exp: & bolt->value
    yarn.c:168   read; locks held: {}; thread: ; exp: & bolt->value
    yarn.c:175   read; locks held: {}; thread: ; exp: & bolt->value
    yarn.c:198   read; locks held: {}; thread: ; exp: & bolt->value
    yarn.c:153   write; locks held: {threads_lock.mutex}; thread: ; exp: & bolt->value
    yarn.c:353   write; locks held: {threads_lock.mutex}; thread: ; exp: & threads_lock.value
    yarn.c:389   write; locks held: {threads_lock.mutex}; thread: ; exp: & threads_lock.value
    yarn.c:153   read; locks held: {threads_lock.mutex}; thread: ; exp: & bolt->value
    yarn.c:175   read; locks held: {threads_lock.mutex}; thread: ; exp: & bolt->value
    yarn.c:353   read; locks held: {threads_lock.mutex}; thread: ; exp: & threads_lock.value
    yarn.c:389   read; locks held: {threads_lock.mutex}; thread: ; exp: & threads_lock.value
C351  try_key_
    try.c:21   write; locks held: {}; thread: ; exp: & try_key_
    try.c:21   write; locks held: {threads_lock.mutex}; thread: ; exp: & try_key_
    try.c:40   read; locks held: {}; thread: ; exp: & try_key_
    try.c:40   read; locks held: {threads_lock.mutex}; thread: ; exp: & try_key_
    try.c:41   read; locks held: {}; thread: ; exp: & try_key_
    try.c:41   read; locks held: {threads_lock.mutex}; thread: ; exp: & try_key_
    try.c:42   read; locks held: {}; thread: ; exp: & try_key_
    try.c:42   read; locks held: {threads_lock.mutex}; thread: ; exp: & try_key_
    try.c:43   read; locks held: {}; thread: ; exp: & try_key_
    try.c:43   read; locks held: {threads_lock.mutex}; thread: ; exp: & try_key_
    try.c:44   read; locks held: {}; thread: ; exp: & try_key_
    try.c:44   read; locks held: {threads_lock.mutex}; thread: ; exp: & try_key_
    try.c:62   read; locks held: {}; thread: ; exp: & try_key_
    try.c:62   read; locks held: {threads_lock.mutex}; thread: ; exp: & try_key_
    try.c:66   read; locks held: {}; thread: ; exp: & try_key_
    try.c:66   read; locks held: {threads_lock.mutex}; thread: ; exp: & try_key_
    try.c:67   read; locks held: {}; thread: ; exp: & try_key_
    try.c:67   read; locks held: {threads_lock.mutex}; thread: ; exp: & try_key_
    try.c:72   read; locks held: {}; thread: ; exp: & try_key_
    try.c:72   read; locks held: {threads_lock.mutex}; thread: ; exp: & try_key_
    pigz.c:4071   read; locks held: {}; thread: ; exp: & try_key_
    pigz.c:4071   read; locks held: {}; thread: ; exp: & try_key_
    pigz.c:4082   read; locks held: {}; thread: ; exp: & try_key_
    pigz.c:4084   read; locks held: {}; thread: ; exp: & try_key_
    pigz.c:4084   read; locks held: {}; thread: ; exp: & try_key_
    pigz.c:4084   read; locks held: {}; thread: ; exp: & try_key_
    pigz.c:4173   read; locks held: {}; thread: ; exp: & try_key_
    pigz.c:4173   read; locks held: {}; thread: ; exp: & try_key_
    pigz.c:4181   read; locks held: {}; thread: ; exp: & try_key_
    pigz.c:4183   read; locks held: {}; thread: ; exp: & try_key_
    pigz.c:4183   read; locks held: {}; thread: ; exp: & try_key_
    pigz.c:4183   read; locks held: {}; thread: ; exp: & try_key_
    pigz.c:4608   read; locks held: {}; thread: ; exp: & try_key_
    pigz.c:4608   read; locks held: {}; thread: ; exp: & try_key_
    pigz.c:4730   read; locks held: {}; thread: ; exp: & try_key_
    pigz.c:4736   read; locks held: {}; thread: ; exp: & try_key_
C352  wr
    yarn.c:258   write; locks held: {threads_lock.mutex}; thread: ; exp: & *prior
    yarn.c:354   write; locks held: {threads_lock.mutex}; thread: ; exp: & *prior
    yarn.c:390   write; locks held: {threads_lock.mutex}; thread: ; exp: & *prior
    yarn.c:247   read; locks held: {threads_lock.mutex}; thread: ; exp: & *prior
    yarn.c:343   read; locks held: {threads_lock.mutex}; thread: ; exp: & *prior
    yarn.c:376   read; locks held: {threads_lock.mutex}; thread: ; exp: & *prior
    pigz.c:3408   write; locks held: {}; thread: ; exp: & wr
    pigz.c:3431   read; locks held: {}; thread: ; exp: & wr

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
