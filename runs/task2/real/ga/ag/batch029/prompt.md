# Task: decide which of these possible data races are real

The program is a C program that uses POSIX threads. Its source is in `/repo/third_party/real/ag` (read-only).

**Definition.** A data race: two threads access the same memory location, at least one access is a write, and
nothing orders the two accesses (the same mutex held at both, thread creation or join, a condition variable
hand-over, atomic operations, and so on). A race counts if it can happen in some run of the program, with some
inputs, command-line options and thread interleaving. ThreadSanitizer is the reference: a real race is one that
ThreadSanitizer could report on this program.

**Scoring.** For each memory location: a correct `race` or a correct `no race` is a correct answer; a wrong
`race` (a false claim) or a wrong `no race` (a missed race) is a wrong answer and costs far more than `unknown`,
which is neutral. Answer `race` or `no race` only when you are sure; otherwise answer `unknown`.

Give every access as a file path relative to `/repo/third_party/real/ag` and the line number of the statement that performs the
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
C225  out_fd
    src/options.c:549   write; locks held: {}; thread: ; exp: & out_fd
    src/options.c:644   write; locks held: {}; thread: ; exp: & out_fd
    src/main.c:57   write; locks held: {}; thread: ; exp: & out_fd
    src/log.c:48   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:93   read; locks held: {}; thread: ; exp: & out_fd
    src/print.c:93   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:94   read; locks held: {}; thread: ; exp: & out_fd
    src/print.c:94   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:110   read; locks held: {}; thread: ; exp: & out_fd
    src/print.c:110   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:112   read; locks held: {}; thread: ; exp: & out_fd
    src/print.c:112   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:115   read; locks held: {}; thread: ; exp: & out_fd
    src/print.c:115   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:117   read; locks held: {}; thread: ; exp: & out_fd
    src/print.c:117   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:127   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:129   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:139   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:145   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:180   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:200   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:229   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:232   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:232   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:250   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:256   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:262   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:269   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:271   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:289   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:298   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:304   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:324   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:330   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:339   read; locks held: {}; thread: ; exp: & out_fd
    src/print.c:339   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:341   read; locks held: {}; thread: ; exp: & out_fd
    src/print.c:341   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:351   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/print.c:356   read; locks held: {print_mtx}; thread: ; exp: & out_fd
    src/options.c:645   read; locks held: {}; thread: ; exp: & out_fd
    src/search.c:210   read; locks held: {}; thread: ; exp: & out_fd
    src/main.c:222   read; locks held: {}; thread: ; exp: & out_fd
C226  readdir
    src/scandir.c:27   call; locks held: {}; thread: ; exp: readdir
C227  root_ignores
    src/main.c:56   write; locks held: {}; thread: ; exp: & root_ignores
    src/ignore.c:168   read; locks held: {}; thread: ; exp: & root_ignores
    src/options.c:353   read; locks held: {}; thread: ; exp: & root_ignores
    src/options.c:472   read; locks held: {}; thread: ; exp: & root_ignores
    src/options.c:537   read; locks held: {}; thread: ; exp: & root_ignores
    src/options.c:540   read; locks held: {}; thread: ; exp: & root_ignores
    src/options.c:691   read; locks held: {}; thread: ; exp: & root_ignores
    src/options.c:723   read; locks held: {}; thread: ; exp: & root_ignores
    src/main.c:187   read; locks held: {}; thread: ; exp: & root_ignores
    src/main.c:228   read; locks held: {}; thread: ; exp: & root_ignores
C228  stats
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/main.c:62   read; locks held: {}; thread: ; exp: & stats
C229  stats.time_end
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/main.c:212   write; locks held: {}; thread: ; exp: (struct timeval * __restrict  )(& stats.time_end)
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/main.c:62   read; locks held: {}; thread: ; exp: & stats
C230  stats.time_end.tv_sec
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/main.c:212   write; locks held: {}; thread: ; exp: (struct timeval * __restrict  )(& stats.time_end)
    src/main.c:213   read; locks held: {}; thread: ; exp: & stats.time_end.tv_sec
C231  stats.time_end.tv_usec
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/main.c:212   write; locks held: {}; thread: ; exp: (struct timeval * __restrict  )(& stats.time_end)
    src/main.c:213   read; locks held: {}; thread: ; exp: & stats.time_end.tv_usec
C232  stats.time_start
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/main.c:63   write; locks held: {}; thread: ; exp: (struct timeval * __restrict  )(& stats.time_start)
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/main.c:62   read; locks held: {}; thread: ; exp: & stats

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
