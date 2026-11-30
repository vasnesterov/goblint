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
C025  (struct connection).parser.data
    src/wrk.c:255   write; locks held: {}; thread: ; exp: & c->parser.data
C026  (struct connection).request
    src/wrk.c:218   write; locks held: {}; thread: ; exp: & c->request
    src/script.c:137   read; locks held: {}; thread: [main]; exp: & *(argv + i)
C027  (struct epoll_event)
    src/ae_epoll.c:112   write; locks held: {}; thread: ; exp: state->events
C028  (struct epoll_event).data.fd
    src/ae_epoll.c:112   write; locks held: {}; thread: ; exp: state->events
    src/ae_epoll.c:126   read; locks held: {}; thread: ; exp: & e->data.fd
C029  (struct epoll_event).events
    src/ae_epoll.c:112   write; locks held: {}; thread: ; exp: state->events
    src/ae_epoll.c:122   read; locks held: {}; thread: ; exp: & e->events
    src/ae_epoll.c:123   read; locks held: {}; thread: ; exp: & e->events
    src/ae_epoll.c:124   read; locks held: {}; thread: ; exp: & e->events
    src/ae_epoll.c:125   read; locks held: {}; thread: ; exp: & e->events
C030  2 locations: (struct connection).ssl; (struct ssl_ctx_st)
    src/wrk.c:217   write; locks held: {}; thread: ; exp: & c->ssl
    src/wrk.c:217   call; locks held: {}; thread: ; exp: cfg.ctx
    src/wrk.c:217   read; locks held: {}; thread: ; exp: cfg.ctx
    src/wrk.c:217   spawn; locks held: {}; thread: ; exp: cfg.ctx
C031  2 locations: (struct connection).thread; (struct __anonstruct_thread_238483422 *)
    src/script.c:389   read; locks held: {}; thread: ; exp: & *t
    src/script.c:117   write; locks held: {}; thread: [main]; exp: & *ptr
    src/wrk.c:216   write; locks held: {}; thread: ; exp: & c->thread
C032  3 locations: (void ); (alloc@sid:4875@tid:[main])[?]; (struct lua_State)
    src/script.c:503   call; locks held: {}; thread: ; exp: src
    src/script.c:503   read; locks held: {}; thread: ; exp: src
    src/script.c:503   spawn; locks held: {}; thread: ; exp: src
    src/script.c:503   write; locks held: {}; thread: ; exp: src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    src/script.c:387   call; locks held: {}; thread: ; exp: L
    src/script.c:387   read; locks held: {}; thread: ; exp: L
    src/script.c:387   spawn; locks held: {}; thread: ; exp: L
    src/script.c:387   write; locks held: {}; thread: ; exp: L
    src/script.c:388   call; locks held: {}; thread: ; exp: L
    src/script.c:388   read; locks held: {}; thread: ; exp: L
    src/script.c:388   spawn; locks held: {}; thread: ; exp: L
    src/script.c:388   write; locks held: {}; thread: ; exp: L
    src/script.c:480   call; locks held: {}; thread: ; exp: src
    src/script.c:480   read; locks held: {}; thread: ; exp: src
    src/script.c:480   spawn; locks held: {}; thread: ; exp: src
    src/script.c:480   write; locks held: {}; thread: ; exp: src
    src/script.c:486   call; locks held: {}; thread: ; exp: src
    src/script.c:486   read; locks held: {}; thread: ; exp: src
    src/script.c:486   spawn; locks held: {}; thread: ; exp: src
    src/script.c:486   write; locks held: {}; thread: ; exp: src
    src/script.c:489   call; locks held: {}; thread: ; exp: src
    src/script.c:489   read; locks held: {}; thread: ; exp: src
    src/script.c:489   spawn; locks held: {}; thread: ; exp: src
    src/script.c:489   write; locks held: {}; thread: ; exp: src
    src/zmalloc.c:200   free; locks held: {}; thread: ; exp: realptr
    src/script.c:304   call; locks held: {}; thread: ; exp: L
    src/script.c:304   read; locks held: {}; thread: ; exp: L
    src/script.c:304   spawn; locks held: {}; thread: ; exp: L
    src/script.c:304   write; locks held: {}; thread: ; exp: L
    src/script.c:305   call; locks held: {}; thread: ; exp: L
    src/script.c:305   read; locks held: {}; thread: ; exp: L
    src/script.c:305   spawn; locks held: {}; thread: ; exp: L
    src/script.c:305   write; locks held: {}; thread: ; exp: L
    src/script.c:346   call; locks held: {}; thread: ; exp: L
    src/script.c:346   read; locks held: {}; thread: ; exp: L
    src/script.c:346   spawn; locks held: {}; thread: ; exp: L
    src/script.c:346   write; locks held: {}; thread: ; exp: L
    src/script.c:347   call; locks held: {}; thread: ; exp: L
    ... and 437 more access lines

## Goblint
The candidates above are the warnings of the static analyser Goblint, run with its `default` configuration
(its most precise standard configuration; these are the warnings left with the more precise settings `config=default ana.malloc.wrappers+=zmalloc ana.malloc.wrappers+=zcalloc ana.malloc.wrappers+=zrealloc ana.malloc.wrappers+=zmalloc_no_tcache ana.activated+=mallocFresh`; warnings on the same accesses are shown as one candidate, because Goblint reports one object as several locations). Goblint is sound: a location it does not warn about has no race (under the assumptions it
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
