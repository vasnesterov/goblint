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
C217  opts.stats
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:579   write; locks held: {}; thread: ; exp: & opts.stats
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/search.c:180   read; locks held: {}; thread: ; exp: & opts.stats
    src/main.c:61   read; locks held: {}; thread: ; exp: & opts.stats
    src/main.c:104   read; locks held: {}; thread: ; exp: & opts.stats
    src/main.c:211   read; locks held: {}; thread: ; exp: & opts.stats
C218  opts.stdout_inode
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:378   write; locks held: {}; thread: ; exp: & opts.stdout_inode
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/print.c:329   read; locks held: {print_mtx}; thread: ; exp: & opts.stdout_inode
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/search.c:276   read; locks held: {}; thread: ; exp: & opts.stdout_inode
    src/search.c:276   read; locks held: {}; thread: ; exp: & opts.stdout_inode
    src/search.c:301   read; locks held: {}; thread: ; exp: & opts.stdout_inode
    src/search.c:301   read; locks held: {}; thread: ; exp: & opts.stdout_inode
C219  opts.stream_line_num
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/search.c:240   write; locks held: {}; thread: ; exp: & opts.stream_line_num
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
C220  opts.use_thread_affinity
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:176   write; locks held: {}; thread: ; exp: & opts.use_thread_affinity
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/main.c:156   read; locks held: {}; thread: ; exp: & opts.use_thread_affinity
C221  opts.vimgrep
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/print.c:82   read; locks held: {}; thread: ; exp: & opts.vimgrep
    src/print.c:82   read; locks held: {print_mtx}; thread: ; exp: & opts.vimgrep
    src/print.c:104   read; locks held: {}; thread: ; exp: & opts.vimgrep
    src/print.c:104   read; locks held: {print_mtx}; thread: ; exp: & opts.vimgrep
    src/print.c:111   read; locks held: {}; thread: ; exp: & opts.vimgrep
    src/print.c:111   read; locks held: {print_mtx}; thread: ; exp: & opts.vimgrep
    src/print.c:155   read; locks held: {print_mtx}; thread: ; exp: & opts.vimgrep
    src/print.c:235   read; locks held: {print_mtx}; thread: ; exp: & opts.vimgrep
    src/options.c:747   read; locks held: {}; thread: ; exp: & opts.vimgrep
C222  opts.width
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:166   write; locks held: {}; thread: ; exp: & opts.width
    src/options.c:514   write; locks held: {}; thread: ; exp: & opts.width
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/print.c:135   read; locks held: {print_mtx}; thread: ; exp: & opts.width
    src/print.c:135   read; locks held: {print_mtx}; thread: ; exp: & opts.width
    src/print.c:136   read; locks held: {print_mtx}; thread: ; exp: & opts.width
    src/print.c:267   read; locks held: {print_mtx}; thread: ; exp: & opts.width
    src/print.c:267   read; locks held: {print_mtx}; thread: ; exp: & opts.width
    src/print.c:297   read; locks held: {print_mtx}; thread: ; exp: & opts.width
    src/print.c:297   read; locks held: {print_mtx}; thread: ; exp: & opts.width
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
C223  opts.word_regexp
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:511   write; locks held: {}; thread: ; exp: & opts.word_regexp
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/options.c:616   read; locks held: {}; thread: ; exp: & opts.word_regexp
    src/search.c:80   read; locks held: {}; thread: ; exp: & opts.word_regexp
    src/main.c:127   read; locks held: {}; thread: ; exp: & opts.word_regexp
    src/main.c:136   read; locks held: {}; thread: ; exp: & opts.word_regexp
C224  opts.workers
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:559   write; locks held: {}; thread: ; exp: & opts.workers
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/main.c:88   read; locks held: {}; thread: ; exp: & opts.workers
    src/main.c:89   read; locks held: {}; thread: ; exp: & opts.workers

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
