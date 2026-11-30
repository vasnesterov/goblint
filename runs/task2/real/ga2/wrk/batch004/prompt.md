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
C025  (struct aeFiredEvent).fd
    src/ae_epoll.c:126   write; locks held: {}; thread: ; exp: & (eventLoop->fired + j)->fd
    src/ae_epoll.c:126   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & (eventLoop->fired + j)->fd
    src/ae.c:402   read; locks held: {}; thread: ; exp: & (eventLoop->fired + j)->fd
    src/ae.c:402   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & (eventLoop->fired + j)->fd
    src/ae.c:404   read; locks held: {}; thread: ; exp: & (eventLoop->fired + j)->fd
    src/ae.c:404   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & (eventLoop->fired + j)->fd
C026  (struct aeFiredEvent).mask
    src/ae_epoll.c:127   write; locks held: {}; thread: ; exp: & (eventLoop->fired + j)->mask
    src/ae_epoll.c:127   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & (eventLoop->fired + j)->mask
    src/ae.c:403   read; locks held: {}; thread: ; exp: & (eventLoop->fired + j)->mask
    src/ae.c:403   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & (eventLoop->fired + j)->mask
C027  (struct aeTimeEvent).id
    src/ae.c:327   write; locks held: {}; thread: ; exp: & te->id
    src/ae.c:327   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & te->id
    src/ae.c:210   read; locks held: {}; thread: ; exp: & *te
    src/ae.c:210   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & *te
    src/ae.c:293   read; locks held: {}; thread: ; exp: & te->id
    src/ae.c:293   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & te->id
    src/ae.c:311   read; locks held: {}; thread: ; exp: & te->id
    src/ae.c:311   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & te->id
    src/ae.c:321   read; locks held: {}; thread: ; exp: & te->id
    src/ae.c:321   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & te->id
C028  (struct aeTimeEvent).next
    src/ae.c:298   write; locks held: {}; thread: ; exp: & prev->next
    src/ae.c:298   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & prev->next
    src/ae.c:210   read; locks held: {}; thread: ; exp: & *te
    src/ae.c:210   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & *te
    src/ae.c:256   read; locks held: {}; thread: ; exp: & te->next
    src/ae.c:256   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & te->next
    src/ae.c:280   read; locks held: {}; thread: ; exp: & te->next
    src/ae.c:280   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & te->next
    src/ae.c:294   read; locks held: {}; thread: ; exp: & te->next
    src/ae.c:294   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & te->next
    src/ae.c:296   read; locks held: {}; thread: ; exp: & te->next
    src/ae.c:296   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & te->next
    src/ae.c:298   read; locks held: {}; thread: ; exp: & te->next
    src/ae.c:298   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & te->next
    src/ae.c:312   read; locks held: {}; thread: ; exp: & te->next
    src/ae.c:312   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & te->next
    src/ae.c:331   read; locks held: {}; thread: ; exp: & te->next
    src/ae.c:331   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & te->next
C029  (struct aeTimeEvent).when_sec
    src/ae.c:279   write; locks held: {}; thread: ; exp: & te->when_sec
    src/ae.c:279   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & te->when_sec
    src/ae.c:210   read; locks held: {}; thread: ; exp: & *te
    src/ae.c:210   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & *te
    src/ae.c:252   read; locks held: {}; thread: ; exp: & te->when_sec
    src/ae.c:252   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & te->when_sec
    src/ae.c:252   read; locks held: {}; thread: ; exp: & nearest->when_sec
    src/ae.c:252   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & nearest->when_sec
    src/ae.c:252   read; locks held: {}; thread: ; exp: & te->when_sec
    src/ae.c:252   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & te->when_sec
    src/ae.c:252   read; locks held: {}; thread: ; exp: & nearest->when_sec
    src/ae.c:252   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & nearest->when_sec
    src/ae.c:316   read; locks held: {}; thread: ; exp: & te->when_sec
    src/ae.c:316   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & te->when_sec
    src/ae.c:316   read; locks held: {}; thread: ; exp: & te->when_sec
    src/ae.c:316   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & te->when_sec
    src/ae.c:376   read; locks held: {}; thread: ; exp: & shortest->when_sec
    src/ae.c:376   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & shortest->when_sec
C030  (struct connection).delayed
    src/wrk.c:220   write; locks held: {}; thread: ; exp: & c->delayed
    src/wrk.c:220   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & c->delayed
C031  (struct connection).fd
    src/wrk.c:256   write; locks held: {}; thread: ; exp: & c->fd
    src/wrk.c:256   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & c->fd
C032  (struct connection).length
    src/wrk.c:219   write; locks held: {}; thread: ; exp: & c->length
    src/wrk.c:219   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & c->length

## Goblint
The candidates above are the warnings of the static analyser Goblint, run with its `default` configuration
(its most precise standard configuration; these are the warnings left with the more precise settings `config=default ana.malloc.wrappers+=zmalloc ana.malloc.wrappers+=zcalloc ana.malloc.wrappers+=zrealloc ana.malloc.wrappers+=zmalloc_no_tcache ana.malloc.wrappers+=stats_alloc ana.activated+=threadJoins ana.activated+=var_eq ana.activated+=symb_locks ana.activated+=region ana.activated+=mallocFresh`). Goblint is sound: a location it does not warn about has no race (under the assumptions it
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
