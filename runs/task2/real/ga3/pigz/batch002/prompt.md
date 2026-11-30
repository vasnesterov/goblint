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
C009  g.decode
    pigz.c:3446   read; locks held: {}; thread: ; exp: & g.decode
    pigz.c:4358   write; locks held: {}; thread: ; exp: & g.decode
    pigz.c:4514   write; locks held: {}; thread: ; exp: & g.decode
    pigz.c:4526   write; locks held: {}; thread: ; exp: & g.decode
    pigz.c:4689   write; locks held: {}; thread: ; exp: & g.decode
    pigz.c:4694   write; locks held: {}; thread: ; exp: & g.decode
C010  g.form
    pigz.c:2840   write; locks held: {}; thread: ; exp: & g.form
    pigz.c:2844   write; locks held: {}; thread: ; exp: & g.form
    pigz.c:2894   write; locks held: {}; thread: ; exp: & g.form
    pigz.c:2946   write; locks held: {}; thread: ; exp: & g.form
    pigz.c:3448   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:4364   write; locks held: {}; thread: ; exp: & g.form
    pigz.c:4481   write; locks held: {}; thread: ; exp: & g.form
    pigz.c:4529   write; locks held: {}; thread: ; exp: & g.form
C011  g.in_short
    pigz.c:2570   read; locks held: {}; thread: ; exp: & g.in_short
    pigz.c:2618   write; locks held: {}; thread: ; exp: & g.in_short
    pigz.c:2649   write; locks held: {}; thread: ; exp: & g.in_short
    pigz.c:2661   write; locks held: {}; thread: ; exp: & g.in_short
    pigz.c:3252   read; locks held: {}; thread: ; exp: & g.in_short
C012  g.in_which
    pigz.c:2555   read; locks held: {}; thread: ; exp: & g.in_which
    pigz.c:2581   read; locks held: {}; thread: ; exp: & g.in_which
    pigz.c:2582   write; locks held: {}; thread: ; exp: & g.in_which
    pigz.c:2591   read; locks held: {}; thread: ; exp: & g.in_which
    pigz.c:2606   write; locks held: {}; thread: ; exp: & g.in_which
    pigz.c:2635   read; locks held: {}; thread: ; exp: & g.in_which
    pigz.c:2645   write; locks held: {}; thread: ; exp: & g.in_which
    pigz.c:2664   write; locks held: {}; thread: ; exp: & g.in_which
C013  g.ind
    pigz.c:2613   read; locks held: {}; thread: ; exp: & g.ind
    pigz.c:3926   write; locks held: {}; thread: ; exp: & g.ind
    pigz.c:4036   write; locks held: {}; thread: ; exp: & g.ind
C014  g.load_state
    pigz.c:2557   read; locks held: {}; thread: ; exp: & g.load_state
    pigz.c:2558   read; locks held: {}; thread: ; exp: & g.load_state
    pigz.c:2559   read; locks held: {}; thread: ; exp: & g.load_state
    pigz.c:2583   write; locks held: {}; thread: ; exp: & g.load_state
    pigz.c:2605   read; locks held: {}; thread: ; exp: & g.load_state
    pigz.c:2638   read; locks held: {}; thread: ; exp: & g.load_state
    pigz.c:2639   read; locks held: {}; thread: ; exp: & g.load_state
    pigz.c:2640   read; locks held: {}; thread: ; exp: & g.load_state
    pigz.c:2644   read; locks held: {}; thread: ; exp: & g.load_state
C015  g.out_check
    pigz.c:3448   read; locks held: {}; thread: ; exp: & g.out_check
    pigz.c:3448   write; locks held: {}; thread: ; exp: & g.out_check
    pigz.c:3478   write; locks held: {}; thread: ; exp: & g.out_check
    pigz.c:3016   read; locks held: {}; thread: ; exp: & g.out_check
    pigz.c:3516   read; locks held: {}; thread: ; exp: & g.out_check
    pigz.c:3568   read; locks held: {}; thread: ; exp: & g.out_check
    pigz.c:3583   read; locks held: {}; thread: ; exp: & g.out_check
    pigz.c:3591   read; locks held: {}; thread: ; exp: & g.out_check
C016  g.procs
    pigz.c:2579   read; locks held: {}; thread: ; exp: & g.procs
    pigz.c:3403   read; locks held: {}; thread: ; exp: & g.procs
    pigz.c:4347   write; locks held: {}; thread: ; exp: & g.procs
    pigz.c:4558   write; locks held: {}; thread: ; exp: & g.procs

## Goblint
The candidates above are the warnings of the static analyser Goblint, run with its `large-program` configuration
(a coarse configuration; the default one did not finish on this program; these are the warnings left with the more precise settings `config=large-program ana.activated+=threadid ana.activated+=threadflag ana.activated+=threadJoins ana.activated+=mhp ana.activated+=threadreturn`; warnings on the same accesses are shown as one candidate, because Goblint reports one object as several locations). Goblint is sound: a location it does not warn about has no race (under the assumptions it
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
