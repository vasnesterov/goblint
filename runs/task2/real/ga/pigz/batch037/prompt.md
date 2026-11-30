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
C289  g.out_tot
    pigz.c:3305   write; locks held: {}; thread: ; exp: & g.out_tot
    pigz.c:3310   write; locks held: {}; thread: ; exp: & g.out_tot
    pigz.c:3421   write; locks held: {}; thread: ; exp: & g.out_tot
    pigz.c:3449   write; locks held: {}; thread: ; exp: & g.out_tot
    pigz.c:3477   write; locks held: {}; thread: ; exp: & g.out_tot
    pigz.c:3674   write; locks held: {}; thread: ; exp: & g.out_tot
    pigz.c:3827   write; locks held: {}; thread: ; exp: & g.out_tot
    pigz.c:3838   write; locks held: {}; thread: ; exp: & g.out_tot
    pigz.c:3305   read; locks held: {}; thread: ; exp: & g.out_tot
    pigz.c:3310   read; locks held: {}; thread: ; exp: & g.out_tot
    pigz.c:3421   read; locks held: {}; thread: ; exp: & g.out_tot
    pigz.c:3449   read; locks held: {}; thread: ; exp: & g.out_tot
    pigz.c:3516   read; locks held: {}; thread: ; exp: & g.out_tot
    pigz.c:3570   read; locks held: {}; thread: ; exp: & g.out_tot
    pigz.c:3593   read; locks held: {}; thread: ; exp: & g.out_tot
    pigz.c:3600   read; locks held: {}; thread: ; exp: & g.out_tot
    pigz.c:3601   read; locks held: {}; thread: ; exp: & g.out_tot
    pigz.c:3601   read; locks held: {}; thread: ; exp: & g.out_tot
    pigz.c:3603   read; locks held: {}; thread: ; exp: & g.out_tot
    pigz.c:3827   read; locks held: {}; thread: ; exp: & g.out_tot
    pigz.c:3838   read; locks held: {}; thread: ; exp: & g.out_tot
    pigz.c:4078   read; locks held: {}; thread: ; exp: & g.out_tot
C290  g.outd
    pigz.c:933   write; locks held: {}; thread: ; exp: & g.outd
    pigz.c:4099   write; locks held: {}; thread: ; exp: & g.outd
    pigz.c:4131   write; locks held: {}; thread: ; exp: & g.outd
    pigz.c:4160   write; locks held: {}; thread: ; exp: & g.outd
    pigz.c:4189   write; locks held: {}; thread: ; exp: & g.outd
    pigz.c:4213   write; locks held: {}; thread: ; exp: & g.outd
    pigz.c:930   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:930   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:1122   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:1136   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:1140   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:1161   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:1166   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:1177   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:1179   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:1189   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:1202   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:1223   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:1228   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:1236   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:1245   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:1253   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:1272   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:1284   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:1288   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:2422   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:2435   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:2438   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:2445   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:2449   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:2454   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:2457   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:2479   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:2481   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:2482   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:2486   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:2490   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:2494   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:2497   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:2500   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:3305   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:3310   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:3447   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:3829   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:3840   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:3899   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:3906   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:4100   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:4135   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:4164   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:4187   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:4187   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:4188   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:4208   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:4208   read; locks held: {}; thread: ; exp: & g.outd
    pigz.c:4211   read; locks held: {}; thread: ; exp: & g.outd
C291  g.outf
    pigz.c:4707   write; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4711   write; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4622   read; locks held: {}; thread: ; exp: & *(argv + 0)
    pigz.c:4623   read; locks held: {}; thread: ; exp: & *(argv + 0)
    pigz.c:4705   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4710   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4717   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4722   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4722   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:932   write; locks held: {}; thread: ; exp: & g.outf
    pigz.c:4097   write; locks held: {}; thread: ; exp: & g.outf
    pigz.c:4127   write; locks held: {}; thread: ; exp: & g.outf
    pigz.c:4156   write; locks held: {}; thread: ; exp: & g.outf
    pigz.c:4191   write; locks held: {}; thread: ; exp: & g.outf
    pigz.c:4226   write; locks held: {}; thread: ; exp: & g.outf
    pigz.c:4616   write; locks held: {}; thread: ; exp: & g.outf
    pigz.c:931   read; locks held: {}; thread: ; exp: & g.outf
    pigz.c:932   read; locks held: {}; thread: ; exp: & g.outf
    pigz.c:932   read; locks held: {}; thread: ; exp: & g.outf
    pigz.c:4098   read; locks held: {}; thread: ; exp: & g.outf
    pigz.c:4128   read; locks held: {}; thread: ; exp: & g.outf
    pigz.c:4129   read; locks held: {}; thread: ; exp: & g.outf
    pigz.c:4130   read; locks held: {}; thread: ; exp: & g.outf
    pigz.c:4131   read; locks held: {}; thread: ; exp: & g.outf
    pigz.c:4140   read; locks held: {}; thread: ; exp: & g.outf
    pigz.c:4155   read; locks held: {}; thread: ; exp: & g.outf
    pigz.c:4156   read; locks held: {}; thread: ; exp: & g.outf
    pigz.c:4156   read; locks held: {}; thread: ; exp: & g.outf
    pigz.c:4160   read; locks held: {}; thread: ; exp: & g.outf
    pigz.c:4171   read; locks held: {}; thread: ; exp: & g.outf
    pigz.c:4190   read; locks held: {}; thread: ; exp: & g.outf
    pigz.c:4191   read; locks held: {}; thread: ; exp: & g.outf
    pigz.c:4191   read; locks held: {}; thread: ; exp: & g.outf
    pigz.c:4215   read; locks held: {}; thread: ; exp: & g.outf
    pigz.c:4224   read; locks held: {}; thread: ; exp: & g.outf
    pigz.c:4226   read; locks held: {}; thread: ; exp: & g.outf
    pigz.c:4226   read; locks held: {}; thread: ; exp: & g.outf
C292  g.pipeout
    pigz.c:4355   write; locks held: {}; thread: ; exp: & g.pipeout
    pigz.c:4513   write; locks held: {}; thread: ; exp: & g.pipeout
    pigz.c:4695   write; locks held: {}; thread: ; exp: & g.pipeout
    pigz.c:3625   read; locks held: {}; thread: ; exp: & g.pipeout
    pigz.c:3972   read; locks held: {}; thread: ; exp: & g.pipeout
    pigz.c:4025   read; locks held: {}; thread: ; exp: & g.pipeout
    pigz.c:4057   read; locks held: {}; thread: ; exp: & g.pipeout
    pigz.c:4095   read; locks held: {}; thread: ; exp: & g.pipeout
    pigz.c:4718   read; locks held: {}; thread: ; exp: & g.pipeout
C293  g.procs
    pigz.c:4347   write; locks held: {}; thread: ; exp: & g.procs
    pigz.c:4558   write; locks held: {}; thread: ; exp: & g.procs
    pigz.c:1619   read; locks held: {}; thread: ; exp: & g.procs
    pigz.c:2228   read; locks held: {}; thread: ; exp: & g.procs
    pigz.c:2579   read; locks held: {}; thread: ; exp: & g.procs
    pigz.c:3403   read; locks held: {}; thread: ; exp: & g.procs
    pigz.c:4196   read; locks held: {}; thread: ; exp: & g.procs
    pigz.c:4559   read; locks held: {}; thread: ; exp: & g.procs
    pigz.c:4561   read; locks held: {}; thread: ; exp: & g.procs
    pigz.c:4561   read; locks held: {}; thread: ; exp: & g.procs
C294  g.prog
    pigz.c:4707   write; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4711   write; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4622   read; locks held: {}; thread: ; exp: & *(argv + 0)
    pigz.c:4623   read; locks held: {}; thread: ; exp: & *(argv + 0)
    pigz.c:4705   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4710   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4717   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4722   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4722   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4624   write; locks held: {}; thread: ; exp: & g.prog
    pigz.c:4624   write; locks held: {}; thread: ; exp: & g.prog
    pigz.c:597   read; locks held: {}; thread: ; exp: & g.prog
    pigz.c:4629   read; locks held: {}; thread: ; exp: & g.prog
    pigz.c:4686   read; locks held: {}; thread: ; exp: & g.prog
    pigz.c:4686   read; locks held: {}; thread: ; exp: & g.prog
    pigz.c:4691   read; locks held: {}; thread: ; exp: & g.prog
    pigz.c:4691   read; locks held: {}; thread: ; exp: & g.prog
    pigz.c:4720   read; locks held: {}; thread: ; exp: & g.prog
C295  g.recurse
    pigz.c:4363   write; locks held: {}; thread: ; exp: & g.recurse
    pigz.c:4525   write; locks held: {}; thread: ; exp: & g.recurse
    pigz.c:3976   read; locks held: {}; thread: ; exp: & g.recurse
C296  g.ret
    pigz.c:606   write; locks held: {}; thread: ; exp: & g.ret
    pigz.c:4607   write; locks held: {}; thread: ; exp: & g.ret
    pigz.c:4742   read; locks held: {}; thread: ; exp: & g.ret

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
