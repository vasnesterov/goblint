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
C233  (struct try_s_).ball.free
    pigz.c:4071   write; locks held: {}; thread: ; exp: (void const   *)(& try_this_)
    pigz.c:4173   write; locks held: {}; thread: ; exp: (void const   *)(& try_this____0)
    pigz.c:4608   write; locks held: {}; thread: ; exp: (void const   *)(& try_this_)
    pigz.c:4071   write; locks held: {}; thread: ; exp: (void const   *)(& try_this_)
    pigz.c:4173   write; locks held: {}; thread: ; exp: (void const   *)(& try_this____0)
    pigz.c:4608   write; locks held: {}; thread: ; exp: (void const   *)(& try_this_)
    try.c:43   write; locks held: {}; thread: ; exp: & ((try_t_ *)tmp___3)->ball.free
    try.c:43   write; locks held: {threads_lock.mutex}; thread: ; exp: & ((try_t_ *)tmp___3)->ball.free
    try.c:66   write; locks held: {}; thread: ; exp: & ((try_t_ *)tmp___8)->ball.free
    try.c:66   write; locks held: {threads_lock.mutex}; thread: ; exp: & ((try_t_ *)tmp___8)->ball.free
    pigz.c:4084   write; locks held: {}; thread: ; exp: & ((try_t_ *)tmp___32)->ball
    pigz.c:4183   write; locks held: {}; thread: ; exp: & ((try_t_ *)tmp___55)->ball
C234  (struct try_s_).ball.ret
    pigz.c:4071   write; locks held: {}; thread: ; exp: (void const   *)(& try_this_)
    pigz.c:4173   write; locks held: {}; thread: ; exp: (void const   *)(& try_this____0)
    pigz.c:4608   write; locks held: {}; thread: ; exp: (void const   *)(& try_this_)
    pigz.c:4071   write; locks held: {}; thread: ; exp: (void const   *)(& try_this_)
    pigz.c:4173   write; locks held: {}; thread: ; exp: (void const   *)(& try_this____0)
    pigz.c:4608   write; locks held: {}; thread: ; exp: (void const   *)(& try_this_)
    try.c:41   write; locks held: {}; thread: ; exp: & ((try_t_ *)tmp___1)->ball.ret
    try.c:41   write; locks held: {threads_lock.mutex}; thread: ; exp: & ((try_t_ *)tmp___1)->ball.ret
    pigz.c:4084   write; locks held: {}; thread: ; exp: & ((try_t_ *)tmp___32)->ball
    pigz.c:4183   write; locks held: {}; thread: ; exp: & ((try_t_ *)tmp___55)->ball
C235  (struct try_s_).ball.why
    pigz.c:4071   write; locks held: {}; thread: ; exp: (void const   *)(& try_this_)
    pigz.c:4173   write; locks held: {}; thread: ; exp: (void const   *)(& try_this____0)
    pigz.c:4608   write; locks held: {}; thread: ; exp: (void const   *)(& try_this_)
    pigz.c:4071   write; locks held: {}; thread: ; exp: (void const   *)(& try_this_)
    pigz.c:4173   write; locks held: {}; thread: ; exp: (void const   *)(& try_this____0)
    pigz.c:4608   write; locks held: {}; thread: ; exp: (void const   *)(& try_this_)
    try.c:44   write; locks held: {}; thread: ; exp: & ((try_t_ *)tmp___4)->ball.why
    try.c:44   write; locks held: {threads_lock.mutex}; thread: ; exp: & ((try_t_ *)tmp___4)->ball.why
    try.c:62   write; locks held: {}; thread: ; exp: & ((try_t_ *)tmp___7)->ball.why
    try.c:62   write; locks held: {threads_lock.mutex}; thread: ; exp: & ((try_t_ *)tmp___7)->ball.why
    try.c:67   write; locks held: {}; thread: ; exp: & ((try_t_ *)tmp___9)->ball.why
    try.c:67   write; locks held: {threads_lock.mutex}; thread: ; exp: & ((try_t_ *)tmp___9)->ball.why
    pigz.c:4084   write; locks held: {}; thread: ; exp: & ((try_t_ *)tmp___32)->ball
    pigz.c:4183   write; locks held: {}; thread: ; exp: & ((try_t_ *)tmp___55)->ball
    pigz.c:4707   write; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4711   write; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4622   read; locks held: {}; thread: ; exp: & *(argv + 0)
    pigz.c:4623   read; locks held: {}; thread: ; exp: & *(argv + 0)
    pigz.c:4705   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4710   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4717   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4722   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4722   read; locks held: {}; thread: ; exp: & *(argv + n)
C236  (struct z_stream_s)
    pigz.c:3482   write; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3491   write; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3492   write; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3482   read; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3491   read; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3492   read; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3482   call; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3491   call; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3492   call; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3482   spawn; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3491   spawn; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3492   spawn; locks held: {}; thread: ; exp: & strm___0
C237  (struct z_stream_s).avail_in
    pigz.c:3482   write; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3491   write; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3492   write; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3482   read; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3491   read; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3492   read; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3482   call; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3491   call; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3492   call; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3482   spawn; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3491   spawn; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3492   spawn; locks held: {}; thread: ; exp: & strm___0
    pigz.c:2420   write; locks held: {}; thread: ; exp: & strm->avail_in
    pigz.c:2427   write; locks held: {}; thread: ; exp: & strm->avail_in
    pigz.c:2421   read; locks held: {}; thread: ; exp: & strm->avail_in
    pigz.c:2421   read; locks held: {}; thread: ; exp: & strm->avail_in
    pigz.c:2422   read; locks held: {}; thread: ; exp: & strm->avail_in
    pigz.c:2429   read; locks held: {}; thread: ; exp: & strm->avail_in
    pigz.c:2429   read; locks held: {}; thread: ; exp: & strm->avail_in
    pigz.c:2435   read; locks held: {}; thread: ; exp: & strm->avail_in
    pigz.c:2438   read; locks held: {}; thread: ; exp: & strm->avail_in
    pigz.c:2445   read; locks held: {}; thread: ; exp: & strm->avail_in
    pigz.c:2449   read; locks held: {}; thread: ; exp: & strm->avail_in
    pigz.c:2454   read; locks held: {}; thread: ; exp: & strm->avail_in
    pigz.c:2457   read; locks held: {}; thread: ; exp: & strm->avail_in
C238  (struct z_stream_s).avail_out
    pigz.c:3482   write; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3491   write; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3492   write; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3482   read; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3491   read; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3492   read; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3482   call; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3491   call; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3492   call; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3482   spawn; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3491   spawn; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3492   spawn; locks held: {}; thread: ; exp: & strm___0
    pigz.c:2422   write; locks held: {}; thread: ; exp: & strm->avail_out
    pigz.c:2435   write; locks held: {}; thread: ; exp: & strm->avail_out
    pigz.c:2438   write; locks held: {}; thread: ; exp: & strm->avail_out
    pigz.c:2445   write; locks held: {}; thread: ; exp: & strm->avail_out
    pigz.c:2449   write; locks held: {}; thread: ; exp: & strm->avail_out
    pigz.c:2454   write; locks held: {}; thread: ; exp: & strm->avail_out
    pigz.c:2457   write; locks held: {}; thread: ; exp: & strm->avail_out
    pigz.c:2422   read; locks held: {}; thread: ; exp: & strm->avail_out
    pigz.c:2422   read; locks held: {}; thread: ; exp: & strm->avail_out
    pigz.c:2435   read; locks held: {}; thread: ; exp: & strm->avail_out
    pigz.c:2435   read; locks held: {}; thread: ; exp: & strm->avail_out
    pigz.c:2438   read; locks held: {}; thread: ; exp: & strm->avail_out
    pigz.c:2438   read; locks held: {}; thread: ; exp: & strm->avail_out
    pigz.c:2445   read; locks held: {}; thread: ; exp: & strm->avail_out
    pigz.c:2445   read; locks held: {}; thread: ; exp: & strm->avail_out
    pigz.c:2449   read; locks held: {}; thread: ; exp: & strm->avail_out
    pigz.c:2449   read; locks held: {}; thread: ; exp: & strm->avail_out
    pigz.c:2454   read; locks held: {}; thread: ; exp: & strm->avail_out
    pigz.c:2454   read; locks held: {}; thread: ; exp: & strm->avail_out
    pigz.c:2457   read; locks held: {}; thread: ; exp: & strm->avail_out
    pigz.c:2457   read; locks held: {}; thread: ; exp: & strm->avail_out
C239  (struct z_stream_s).msg
    pigz.c:3482   write; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3491   write; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3492   write; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3482   read; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3491   read; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3492   read; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3482   call; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3491   call; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3492   call; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3482   spawn; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3491   spawn; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3492   spawn; locks held: {}; thread: ; exp: & strm___0
    pigz.c:4707   write; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4711   write; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4622   read; locks held: {}; thread: ; exp: & *(argv + 0)
    pigz.c:4623   read; locks held: {}; thread: ; exp: & *(argv + 0)
    pigz.c:4705   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4710   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4717   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4722   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4722   read; locks held: {}; thread: ; exp: & *(argv + n)
C240  (struct z_stream_s).next_in
    pigz.c:3482   write; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3491   write; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3492   write; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3482   read; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3491   read; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3492   read; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3482   call; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3491   call; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3492   call; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3482   spawn; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3491   spawn; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3492   spawn; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3323   write; locks held: {}; thread: ; exp: & *buf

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
