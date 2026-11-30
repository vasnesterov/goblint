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
C281  g.level
    pigz.c:4331   write; locks held: {}; thread: ; exp: & g.level
    pigz.c:4462   write; locks held: {}; thread: ; exp: & g.level
    pigz.c:4466   write; locks held: {}; thread: ; exp: & g.level
    pigz.c:1155   read; locks held: {}; thread: ; exp: & g.level
    pigz.c:1155   read; locks held: {}; thread: ; exp: & g.level
    pigz.c:1155   read; locks held: {}; thread: ; exp: & g.level
    pigz.c:1155   read; locks held: {}; thread: ; exp: & g.level
    pigz.c:1166   read; locks held: {}; thread: ; exp: & g.level
    pigz.c:1166   read; locks held: {}; thread: ; exp: & g.level
    pigz.c:2321   read; locks held: {}; thread: ; exp: & g.level
    pigz.c:2324   read; locks held: {}; thread: ; exp: & g.level
    pigz.c:2345   read; locks held: {}; thread: ; exp: & g.level
    pigz.c:2373   read; locks held: {}; thread: ; exp: & g.level
    pigz.c:2412   read; locks held: {}; thread: ; exp: & g.level
    pigz.c:4464   read; locks held: {}; thread: ; exp: & g.level
    pigz.c:4464   read; locks held: {}; thread: ; exp: & g.level
    pigz.c:4466   read; locks held: {}; thread: ; exp: & g.level
    pigz.c:4468   read; locks held: {}; thread: ; exp: & g.level
    pigz.c:4468   read; locks held: {}; thread: ; exp: & g.level
C282  g.list
    pigz.c:4359   write; locks held: {}; thread: ; exp: & g.list
    pigz.c:4519   write; locks held: {}; thread: ; exp: & g.list
    pigz.c:2964   read; locks held: {}; thread: ; exp: & g.list
    pigz.c:3598   read; locks held: {}; thread: ; exp: & g.list
    pigz.c:3625   read; locks held: {}; thread: ; exp: & g.list
    pigz.c:3941   read; locks held: {}; thread: ; exp: & g.list
    pigz.c:4018   read; locks held: {}; thread: ; exp: & g.list
    pigz.c:4025   read; locks held: {}; thread: ; exp: & g.list
    pigz.c:4047   read; locks held: {}; thread: ; exp: & g.list
    pigz.c:4057   read; locks held: {}; thread: ; exp: & g.list
    pigz.c:4076   read; locks held: {}; thread: ; exp: & g.list
    pigz.c:4718   read; locks held: {}; thread: ; exp: & g.list
C283  g.load_state
    pigz.c:2583   write; locks held: {}; thread: ; exp: & g.load_state
    pigz.c:2557   read; locks held: {}; thread: ; exp: & g.load_state
    pigz.c:2558   read; locks held: {}; thread: ; exp: & g.load_state
    pigz.c:2559   read; locks held: {}; thread: ; exp: & g.load_state
    pigz.c:2605   read; locks held: {}; thread: ; exp: & g.load_state
    pigz.c:2638   read; locks held: {}; thread: ; exp: & g.load_state
    pigz.c:2639   read; locks held: {}; thread: ; exp: & g.load_state
    pigz.c:2640   read; locks held: {}; thread: ; exp: & g.load_state
    pigz.c:2644   read; locks held: {}; thread: ; exp: & g.load_state
C284  g.load_thread
    yarn.c:258   write; locks held: {threads_lock.mutex}; thread: ; exp: & *prior
    yarn.c:354   write; locks held: {threads_lock.mutex}; thread: ; exp: & *prior
    yarn.c:390   write; locks held: {threads_lock.mutex}; thread: ; exp: & *prior
    yarn.c:247   read; locks held: {threads_lock.mutex}; thread: ; exp: & *prior
    yarn.c:343   read; locks held: {threads_lock.mutex}; thread: ; exp: & *prior
    yarn.c:376   read; locks held: {threads_lock.mutex}; thread: ; exp: & *prior
    pigz.c:2584   write; locks held: {}; thread: ; exp: & g.load_thread
    pigz.c:2604   read; locks held: {}; thread: ; exp: & g.load_thread
    pigz.c:2643   read; locks held: {}; thread: ; exp: & g.load_thread
C285  g.magic1
    pigz.c:2829   write; locks held: {}; thread: ; exp: & g.magic1
    pigz.c:2829   write; locks held: {}; thread: ; exp: & g.magic1
    pigz.c:2831   write; locks held: {}; thread: ; exp: & g.magic1
    pigz.c:2834   read; locks held: {}; thread: ; exp: & g.magic1
    pigz.c:3303   read; locks held: {}; thread: ; exp: & g.magic1
    pigz.c:3304   read; locks held: {}; thread: ; exp: & g.magic1
C286  g.mtime
    pigz.c:3928   write; locks held: {}; thread: ; exp: & g.mtime
    pigz.c:3928   write; locks held: {}; thread: ; exp: & g.mtime
    pigz.c:4042   write; locks held: {}; thread: ; exp: & g.mtime
    pigz.c:4042   write; locks held: {}; thread: ; exp: & g.mtime
    pigz.c:1122   read; locks held: {}; thread: ; exp: & g.mtime
    pigz.c:1140   read; locks held: {}; thread: ; exp: & g.mtime
    pigz.c:1166   read; locks held: {}; thread: ; exp: & g.mtime
    pigz.c:1202   read; locks held: {}; thread: ; exp: & g.mtime
    pigz.c:1236   read; locks held: {}; thread: ; exp: & g.mtime
C287  g.name
    pigz.c:4707   write; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4711   write; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4622   read; locks held: {}; thread: ; exp: & *(argv + 0)
    pigz.c:4623   read; locks held: {}; thread: ; exp: & *(argv + 0)
    pigz.c:4705   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4710   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4717   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4722   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4722   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:3927   write; locks held: {}; thread: ; exp: & g.name
    pigz.c:4041   write; locks held: {}; thread: ; exp: & g.name
    pigz.c:4041   write; locks held: {}; thread: ; exp: & g.name
    pigz.c:1122   read; locks held: {}; thread: ; exp: & g.name
    pigz.c:1122   read; locks held: {}; thread: ; exp: & g.name
    pigz.c:1136   read; locks held: {}; thread: ; exp: & g.name
    pigz.c:1136   read; locks held: {}; thread: ; exp: & g.name
    pigz.c:1136   read; locks held: {}; thread: ; exp: & g.name
    pigz.c:1136   read; locks held: {}; thread: ; exp: & g.name
    pigz.c:1166   read; locks held: {}; thread: ; exp: & g.name
    pigz.c:1176   read; locks held: {}; thread: ; exp: & g.name
    pigz.c:1177   read; locks held: {}; thread: ; exp: & g.name
    pigz.c:1177   read; locks held: {}; thread: ; exp: & g.name
    pigz.c:1202   read; locks held: {}; thread: ; exp: & g.name
    pigz.c:1202   read; locks held: {}; thread: ; exp: & g.name
    pigz.c:1223   read; locks held: {}; thread: ; exp: & g.name
    pigz.c:1223   read; locks held: {}; thread: ; exp: & g.name
    pigz.c:1223   read; locks held: {}; thread: ; exp: & g.name
    pigz.c:1223   read; locks held: {}; thread: ; exp: & g.name
C288  g.out_check
    pigz.c:3448   write; locks held: {}; thread: ; exp: & g.out_check
    pigz.c:3448   write; locks held: {}; thread: ; exp: & g.out_check
    pigz.c:3478   write; locks held: {}; thread: ; exp: & g.out_check
    pigz.c:3478   write; locks held: {}; thread: ; exp: & g.out_check
    pigz.c:3016   read; locks held: {}; thread: ; exp: & g.out_check
    pigz.c:3448   read; locks held: {}; thread: ; exp: & g.out_check
    pigz.c:3448   read; locks held: {}; thread: ; exp: & g.out_check
    pigz.c:3516   read; locks held: {}; thread: ; exp: & g.out_check
    pigz.c:3568   read; locks held: {}; thread: ; exp: & g.out_check
    pigz.c:3583   read; locks held: {}; thread: ; exp: & g.out_check
    pigz.c:3591   read; locks held: {}; thread: ; exp: & g.out_check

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
