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
C257  dict_pool.made
    pigz.c:1462   write; locks held: {}; thread: ; exp: & pool->made
    pigz.c:1490   write; locks held: {}; thread: ; exp: & pool->made
    pigz.c:1490   read; locks held: {}; thread: ; exp: & pool->made
    pigz.c:1561   read; locks held: {}; thread: ; exp: & pool->made
C258  dict_pool.size
    pigz.c:1460   write; locks held: {}; thread: ; exp: & pool->size
    pigz.c:1494   read; locks held: {}; thread: ; exp: & pool->size
    pigz.c:1495   read; locks held: {}; thread: ; exp: & pool->size
C259  g.alias
    pigz.c:4707   write; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4711   write; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4622   read; locks held: {}; thread: ; exp: & *(argv + 0)
    pigz.c:4623   read; locks held: {}; thread: ; exp: & *(argv + 0)
    pigz.c:4705   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4710   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4717   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4722   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4722   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4579   write; locks held: {}; thread: ; exp: & g.alias
    pigz.c:4615   write; locks held: {}; thread: ; exp: & g.alias
    pigz.c:1122   read; locks held: {}; thread: ; exp: & g.alias
    pigz.c:1136   read; locks held: {}; thread: ; exp: & g.alias
    pigz.c:1136   read; locks held: {}; thread: ; exp: & g.alias
    pigz.c:1202   read; locks held: {}; thread: ; exp: & g.alias
    pigz.c:1223   read; locks held: {}; thread: ; exp: & g.alias
    pigz.c:1223   read; locks held: {}; thread: ; exp: & g.alias
C260  g.block
    pigz.c:4342   write; locks held: {}; thread: ; exp: & g.block
    pigz.c:4544   write; locks held: {}; thread: ; exp: & g.block
    pigz.c:1397   read; locks held: {}; thread: ; exp: & g.block
    pigz.c:1619   read; locks held: {}; thread: ; exp: & g.block
    pigz.c:1620   read; locks held: {}; thread: ; exp: & g.block
    pigz.c:1622   read; locks held: {}; thread: ; exp: & g.block
    pigz.c:2301   read; locks held: {}; thread: ; exp: & g.block
    pigz.c:2301   read; locks held: {}; thread: ; exp: & g.block
    pigz.c:2302   read; locks held: {}; thread: ; exp: & g.block
    pigz.c:2303   read; locks held: {}; thread: ; exp: & g.block
    pigz.c:2331   read; locks held: {}; thread: ; exp: & g.block
    pigz.c:2355   read; locks held: {}; thread: ; exp: & g.block
    pigz.c:2368   read; locks held: {}; thread: ; exp: & g.block
    pigz.c:2382   read; locks held: {}; thread: ; exp: & g.block
    pigz.c:2382   read; locks held: {}; thread: ; exp: & g.block
    pigz.c:2390   read; locks held: {}; thread: ; exp: & g.block
    pigz.c:2405   read; locks held: {}; thread: ; exp: & g.block
    pigz.c:4343   read; locks held: {}; thread: ; exp: & g.block
    pigz.c:4546   read; locks held: {}; thread: ; exp: & g.block
    pigz.c:4548   read; locks held: {}; thread: ; exp: & g.block
    pigz.c:4550   read; locks held: {}; thread: ; exp: & g.block
    pigz.c:4550   read; locks held: {}; thread: ; exp: & g.block
    pigz.c:4550   read; locks held: {}; thread: ; exp: & g.block
    pigz.c:4550   read; locks held: {}; thread: ; exp: & g.block
C261  g.comment
    pigz.c:4707   write; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4711   write; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4622   read; locks held: {}; thread: ; exp: & *(argv + 0)
    pigz.c:4623   read; locks held: {}; thread: ; exp: & *(argv + 0)
    pigz.c:4705   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4710   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4717   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4722   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4722   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4357   write; locks held: {}; thread: ; exp: & g.comment
    pigz.c:4582   write; locks held: {}; thread: ; exp: & g.comment
    pigz.c:1152   read; locks held: {}; thread: ; exp: & g.comment
    pigz.c:1166   read; locks held: {}; thread: ; exp: & g.comment
    pigz.c:1178   read; locks held: {}; thread: ; exp: & g.comment
    pigz.c:1179   read; locks held: {}; thread: ; exp: & g.comment
    pigz.c:1179   read; locks held: {}; thread: ; exp: & g.comment
    pigz.c:1202   read; locks held: {}; thread: ; exp: & g.comment
    pigz.c:1202   read; locks held: {}; thread: ; exp: & g.comment
    pigz.c:1244   read; locks held: {}; thread: ; exp: & g.comment
    pigz.c:1245   read; locks held: {}; thread: ; exp: & g.comment
    pigz.c:1245   read; locks held: {}; thread: ; exp: & g.comment
C262  g.decode
    pigz.c:4358   write; locks held: {}; thread: ; exp: & g.decode
    pigz.c:4514   write; locks held: {}; thread: ; exp: & g.decode
    pigz.c:4526   write; locks held: {}; thread: ; exp: & g.decode
    pigz.c:4689   write; locks held: {}; thread: ; exp: & g.decode
    pigz.c:4694   write; locks held: {}; thread: ; exp: & g.decode
    pigz.c:3146   read; locks held: {}; thread: ; exp: & g.decode
    pigz.c:3160   read; locks held: {}; thread: ; exp: & g.decode
    pigz.c:3446   read; locks held: {}; thread: ; exp: & g.decode
    pigz.c:3625   read; locks held: {}; thread: ; exp: & g.decode
    pigz.c:3828   read; locks held: {}; thread: ; exp: & g.decode
    pigz.c:3839   read; locks held: {}; thread: ; exp: & g.decode
    pigz.c:3941   read; locks held: {}; thread: ; exp: & g.decode
    pigz.c:4018   read; locks held: {}; thread: ; exp: & g.decode
    pigz.c:4025   read; locks held: {}; thread: ; exp: & g.decode
    pigz.c:4047   read; locks held: {}; thread: ; exp: & g.decode
    pigz.c:4054   read; locks held: {}; thread: ; exp: & g.decode
    pigz.c:4057   read; locks held: {}; thread: ; exp: & g.decode
    pigz.c:4070   read; locks held: {}; thread: ; exp: & g.decode
    pigz.c:4100   read; locks held: {}; thread: ; exp: & g.decode
    pigz.c:4109   read; locks held: {}; thread: ; exp: & g.decode
    pigz.c:4172   read; locks held: {}; thread: ; exp: & g.decode
    pigz.c:4223   read; locks held: {}; thread: ; exp: & g.decode
    pigz.c:4514   read; locks held: {}; thread: ; exp: & g.decode
    pigz.c:4687   read; locks held: {}; thread: ; exp: & g.decode
    pigz.c:4692   read; locks held: {}; thread: ; exp: & g.decode
    pigz.c:4699   read; locks held: {}; thread: ; exp: & g.decode
    pigz.c:4718   read; locks held: {}; thread: ; exp: & g.decode
C263  g.first
    pigz.c:3141   write; locks held: {}; thread: ; exp: & g.first
    pigz.c:4617   write; locks held: {}; thread: ; exp: & g.first
    pigz.c:3136   read; locks held: {}; thread: ; exp: & g.first
C264  g.force
    pigz.c:4361   write; locks held: {}; thread: ; exp: & g.force
    pigz.c:4515   write; locks held: {}; thread: ; exp: & g.force
    pigz.c:3625   read; locks held: {}; thread: ; exp: & g.force
    pigz.c:3972   read; locks held: {}; thread: ; exp: & g.force
    pigz.c:4018   read; locks held: {}; thread: ; exp: & g.force
    pigz.c:4057   read; locks held: {}; thread: ; exp: & g.force
    pigz.c:4100   read; locks held: {}; thread: ; exp: & g.force
    pigz.c:4131   read; locks held: {}; thread: ; exp: & g.force
    pigz.c:4217   read; locks held: {}; thread: ; exp: & g.force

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
