# Task: make a static analyser more precise on this program

The program is a C program that uses POSIX threads. Its source is in `/repo/third_party/real/pigz` (read-only).

The static analyser Goblint looks for data races. It is sound: a memory location it calls safe has no race
(under the assumptions it prints). It is often imprecise: many of the locations it calls unsafe are false alarms.
On this program Goblint was run with its `large-program` configuration (a coarse configuration; the default one did not finish on this program) and reports:

    32 safe, 3 vulnerable, 354 unsafe memory locations

**This step.** Find Goblint settings under which the analysis still finishes and reports as few unsafe memory
locations as you can. Only settings that change precision are accepted, so every location that stops being
unsafe is one that Goblint itself proves race-free. A later step looks at the warnings that remain.

You can run Goblint on the whole program:

    ./goblint config=<default|large-program> [key=value ...] [key+=value ...]

for example `./goblint config=large-program ana.activated+=threadflag ana.activated+=threadJoins`. It prints
whether the analysis finished and how many locations are safe and unsafe. `./goblint options <regex>` lists
Goblint's options that match a regular expression, with their descriptions. Each run is limited to
600 seconds and results are cached. Accepted keys start with: ana.activated, ana.path_sens, ana.ctx_insens, ana.ctx_sens, ana.base., ana.int., ana.float., ana.apron., ana.relation., ana.context., ana.thread., ana.malloc., ana.var_eq., ana.mutex., ana.widen., ana.autotune., ana.opt., solvers.; list-valued keys take `+=`
only.
The `large-program` configuration activates only these analyses: base, mallocWrapper, escape, mutex,
mutexEvents, access, race, assert. The default configuration also has, among others: threadid, threadflag,
threadreturn, mhp, threadJoins, symb_locks, var_eq, region, expRelation, and a more precise treatment of
globals (privatization). Reading the source helps to choose: for example, a program with its own allocation
wrappers needs them declared (`ana.malloc.wrappers`).

**Your answer:** the exact arguments of your best run (`goblint_args`), the number of unsafe locations it
reported, and a short note on what helped.

**Limits.** You have 30 minutes of wall-clock time; the session is killed at the limit, so answer in
time. Runs that do not finish cost you their whole time limit: add precision step by step.
