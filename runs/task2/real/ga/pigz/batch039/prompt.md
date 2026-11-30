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
C305  g.zip64
    pigz.c:2767   write; locks held: {}; thread: ; exp: & g.zip64
    pigz.c:2855   write; locks held: {}; thread: ; exp: & g.zip64
    pigz.c:3516   read; locks held: {}; thread: ; exp: & g.zip64
    pigz.c:3559   read; locks held: {}; thread: ; exp: & g.zip64
C306  g.zip_clen
    pigz.c:2774   write; locks held: {}; thread: ; exp: & g.zip_clen
    pigz.c:2868   write; locks held: {}; thread: ; exp: & g.zip_clen
    pigz.c:3512   write; locks held: {}; thread: ; exp: & g.zip_clen
    pigz.c:3552   write; locks held: {}; thread: ; exp: & g.zip_clen
    pigz.c:2773   read; locks held: {}; thread: ; exp: & g.zip_clen
    pigz.c:3209   read; locks held: {}; thread: ; exp: & g.zip_clen
    pigz.c:3516   read; locks held: {}; thread: ; exp: & g.zip_clen
    pigz.c:3551   read; locks held: {}; thread: ; exp: & g.zip_clen
    pigz.c:3570   read; locks held: {}; thread: ; exp: & g.zip_clen
C307  g.zip_crc
    pigz.c:2867   write; locks held: {}; thread: ; exp: & g.zip_crc
    pigz.c:3511   write; locks held: {}; thread: ; exp: & g.zip_crc
    pigz.c:3551   write; locks held: {}; thread: ; exp: & g.zip_crc
    pigz.c:3210   read; locks held: {}; thread: ; exp: & g.zip_crc
    pigz.c:3516   read; locks held: {}; thread: ; exp: & g.zip_crc
    pigz.c:3567   read; locks held: {}; thread: ; exp: & g.zip_crc
C308  g.zip_ulen
    pigz.c:2769   write; locks held: {}; thread: ; exp: & g.zip_ulen
    pigz.c:2869   write; locks held: {}; thread: ; exp: & g.zip_ulen
    pigz.c:3513   write; locks held: {}; thread: ; exp: & g.zip_ulen
    pigz.c:3553   write; locks held: {}; thread: ; exp: & g.zip_ulen
    pigz.c:3560   write; locks held: {}; thread: ; exp: & g.zip_ulen
    pigz.c:2768   read; locks held: {}; thread: ; exp: & g.zip_ulen
    pigz.c:3210   read; locks held: {}; thread: ; exp: & g.zip_ulen
    pigz.c:3516   read; locks held: {}; thread: ; exp: & g.zip_ulen
    pigz.c:3552   read; locks held: {}; thread: ; exp: & g.zip_ulen
    pigz.c:3570   read; locks held: {}; thread: ; exp: & g.zip_ulen
C309  g.zopts.blocksplitting
    pigz.c:4492   write; locks held: {}; thread: ; exp: & g.zopts.blocksplitting
    zopfli/src/zopfli/util.c:32   write; locks held: {}; thread: ; exp: & options->blocksplitting
    zopfli/src/zopfli/deflate.c:846   read; locks held: {}; thread: ; exp: & options->blocksplitting
    zopfli/src/zopfli/deflate.c:873   read; locks held: {}; thread: ; exp: & options->blocksplitting
C310  g.zopts.blocksplittinglast
    pigz.c:4474   write; locks held: {}; thread: ; exp: & g.zopts.blocksplittinglast
    zopfli/src/zopfli/util.c:33   write; locks held: {}; thread: ; exp: & options->blocksplittinglast
C311  g.zopts.blocksplittingmax
    pigz.c:4577   write; locks held: {}; thread: ; exp: & g.zopts.blocksplittingmax
    zopfli/src/zopfli/util.c:34   write; locks held: {}; thread: ; exp: & options->blocksplittingmax
    zopfli/src/zopfli/deflate.c:847   read; locks held: {}; thread: ; exp: & options->blocksplittingmax
    zopfli/src/zopfli/deflate.c:878   read; locks held: {}; thread: ; exp: & options->blocksplittingmax
C312  g.zopts.numiterations
    pigz.c:4575   write; locks held: {}; thread: ; exp: & g.zopts.numiterations
    zopfli/src/zopfli/util.c:31   write; locks held: {}; thread: ; exp: & options->numiterations
    zopfli/src/zopfli/deflate.c:862   read; locks held: {}; thread: ; exp: & options->numiterations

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
