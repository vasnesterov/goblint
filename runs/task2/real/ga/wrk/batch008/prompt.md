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
C057  (struct addrinfo).ai_protocol
    src/script.c:462   free; locks held: {}; thread: ; exp: addrs
    src/script.c:462   free; locks held: {}; thread: ; exp: addrs
    src/script.c:462   free; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: addrs
    src/script.c:462   free; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: addrs
    src/script.c:310   write; locks held: {}; thread: ; exp: & *dst
    src/script.c:310   write; locks held: {}; thread: ; exp: & *dst
    src/script.c:310   write; locks held: {}; thread: ; exp: & *dst
    src/script.c:310   write; locks held: {}; thread: ; exp: & *dst
    src/script.c:310   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: & *dst
    src/script.c:310   write; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: & *dst
    src/script.c:310   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: & *dst
    src/script.c:310   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: & *dst
    src/script.c:469   read; locks held: {}; thread: ; exp: & addr->ai_protocol
    src/script.c:469   read; locks held: {}; thread: ; exp: & addr->ai_protocol
    src/script.c:469   read; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:541:17-541:66]; exp: & addr->ai_protocol
    src/script.c:469   read; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:547:17-547:58]; exp: & addr->ai_protocol
    src/wrk.c:241   read; locks held: {}; thread: ; exp: & addr->ai_protocol
    src/wrk.c:241   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & addr->ai_protocol
C058  (struct addrinfo).ai_socktype
    src/script.c:462   free; locks held: {}; thread: ; exp: addrs
    src/script.c:462   free; locks held: {}; thread: ; exp: addrs
    src/script.c:462   free; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: addrs
    src/script.c:462   free; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: addrs
    src/script.c:310   write; locks held: {}; thread: ; exp: & *dst
    src/script.c:310   write; locks held: {}; thread: ; exp: & *dst
    src/script.c:310   write; locks held: {}; thread: ; exp: & *dst
    src/script.c:310   write; locks held: {}; thread: ; exp: & *dst
    src/script.c:310   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: & *dst
    src/script.c:310   write; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: & *dst
    src/script.c:310   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: & *dst
    src/script.c:310   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: & *dst
    src/script.c:469   read; locks held: {}; thread: ; exp: & addr->ai_socktype
    src/script.c:469   read; locks held: {}; thread: ; exp: & addr->ai_socktype
    src/script.c:469   read; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:541:17-541:66]; exp: & addr->ai_socktype
    src/script.c:469   read; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:547:17-547:58]; exp: & addr->ai_socktype
    src/wrk.c:241   read; locks held: {}; thread: ; exp: & addr->ai_socktype
    src/wrk.c:241   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & addr->ai_socktype
C059  (struct aeEventLoop).lastTime
    src/ae.c:283   write; locks held: {}; thread: ; exp: & eventLoop->lastTime
    src/ae.c:283   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & eventLoop->lastTime
    src/ae.c:67   read; locks held: {}; thread: [main]; exp: & *eventLoop
    src/ae.c:276   read; locks held: {}; thread: ; exp: & eventLoop->lastTime
    src/ae.c:276   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & eventLoop->lastTime
C060  (struct aeEventLoop).maxfd
    src/ae.c:151   write; locks held: {}; thread: ; exp: & eventLoop->maxfd
    src/ae.c:151   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & eventLoop->maxfd
    src/ae.c:67   read; locks held: {}; thread: [main]; exp: & *eventLoop
    src/ae.c:150   read; locks held: {}; thread: ; exp: & eventLoop->maxfd
    src/ae.c:150   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & eventLoop->maxfd
    src/ae.c:360   read; locks held: {}; thread: ; exp: & eventLoop->maxfd
    src/ae.c:360   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & eventLoop->maxfd
C061  (struct aeEventLoop).stop
    src/ae.c:132   write; locks held: {}; thread: ; exp: & eventLoop->stop
    src/ae.c:132   write; locks held: {}; thread: ; exp: & eventLoop->stop
    src/ae.c:132   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_stop@/src/wrk/src/script.c:420:31-420:75]; exp: & eventLoop->stop
    src/ae.c:451   write; locks held: {}; thread: ; exp: & eventLoop->stop
    src/ae.c:451   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & eventLoop->stop
    src/ae.c:67   read; locks held: {}; thread: [main]; exp: & *eventLoop
    src/ae.c:452   read; locks held: {}; thread: ; exp: & eventLoop->stop
    src/ae.c:452   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & eventLoop->stop
C062  (struct aeEventLoop).timeEventHead
    src/ae.c:218   write; locks held: {}; thread: ; exp: & eventLoop->timeEventHead
    src/ae.c:218   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & eventLoop->timeEventHead
    src/ae.c:296   write; locks held: {}; thread: ; exp: & eventLoop->timeEventHead
    src/ae.c:296   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & eventLoop->timeEventHead
    src/ae.c:67   read; locks held: {}; thread: [main]; exp: & *eventLoop
    src/ae.c:217   read; locks held: {}; thread: ; exp: & eventLoop->timeEventHead
    src/ae.c:217   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & eventLoop->timeEventHead
    src/ae.c:248   read; locks held: {}; thread: ; exp: & eventLoop->timeEventHead
    src/ae.c:248   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & eventLoop->timeEventHead
    src/ae.c:277   read; locks held: {}; thread: ; exp: & eventLoop->timeEventHead
    src/ae.c:277   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & eventLoop->timeEventHead
    src/ae.c:286   read; locks held: {}; thread: ; exp: & eventLoop->timeEventHead
    src/ae.c:286   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & eventLoop->timeEventHead
C063  (struct aeEventLoop).timeEventNextId
    src/ae.c:207   write; locks held: {}; thread: ; exp: & eventLoop->timeEventNextId
    src/ae.c:207   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & eventLoop->timeEventNextId
    src/ae.c:67   read; locks held: {}; thread: [main]; exp: & *eventLoop
    src/ae.c:207   read; locks held: {}; thread: ; exp: & eventLoop->timeEventNextId
    src/ae.c:207   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & eventLoop->timeEventNextId
    src/ae.c:207   read; locks held: {}; thread: ; exp: & eventLoop->timeEventNextId
    src/ae.c:207   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & eventLoop->timeEventNextId
    src/ae.c:287   read; locks held: {}; thread: ; exp: & eventLoop->timeEventNextId
    src/ae.c:287   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & eventLoop->timeEventNextId
C064  (struct aeFileEvent).clientData
    src/ae.c:149   write; locks held: {}; thread: ; exp: & fe->clientData
    src/ae.c:149   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & fe->clientData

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
Each run is limited to 600 seconds; results are cached, so repeating a run is free. Only settings that
change precision are accepted (keys starting with: ana.activated, ana.path_sens, ana.ctx_insens, ana.ctx_sens, ana.base., ana.int., ana.float., ana.apron., ana.relation., ana.context., ana.thread., ana.malloc., ana.var_eq., ana.mutex., ana.widen., ana.autotune., ana.opt., solvers.); list-valued keys take `+=` only.
The `large-program` configuration activates only these analyses: base, mallocWrapper, escape, mutex,
mutexEvents, access, race, assert. The default configuration also has, among others: threadid, threadflag,
threadreturn, mhp, threadJoins, symb_locks, var_eq, region, expRelation, and a more precise treatment of
globals (privatization).

**Limits.** You have 15 minutes of wall-clock time; the session is killed at the limit and unanswered
candidates then count as `unknown`, so answer in time. You can only read the source; you cannot compile or run
the program.
