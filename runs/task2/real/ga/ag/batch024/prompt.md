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
C185  opts.match_files
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:436   write; locks held: {}; thread: ; exp: & opts.match_files
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/search.c:634   read; locks held: {}; thread: ; exp: & opts.match_files
C186  opts.match_found
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/search.c:208   write; locks held: {}; thread: ; exp: & opts.match_found
    src/search.c:422   write; locks held: {}; thread: ; exp: & opts.match_found
    src/search.c:639   write; locks held: {}; thread: ; exp: & opts.match_found
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/main.c:239   read; locks held: {}; thread: ; exp: & opts.match_found
C187  opts.max_matches_per_file
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:157   write; locks held: {}; thread: ; exp: & opts.max_matches_per_file
    src/options.c:465   write; locks held: {}; thread: ; exp: & opts.max_matches_per_file
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/search.c:109   read; locks held: {}; thread: ; exp: & opts.max_matches_per_file
    src/search.c:109   read; locks held: {}; thread: ; exp: & opts.max_matches_per_file
    src/search.c:132   read; locks held: {}; thread: ; exp: & opts.max_matches_per_file
    src/search.c:132   read; locks held: {}; thread: ; exp: & opts.max_matches_per_file
    src/search.c:164   read; locks held: {}; thread: ; exp: & opts.max_matches_per_file
    src/search.c:164   read; locks held: {}; thread: ; exp: & opts.max_matches_per_file
C188  opts.max_search_depth
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:158   write; locks held: {}; thread: ; exp: & opts.max_search_depth
    src/options.c:530   write; locks held: {}; thread: ; exp: & opts.max_search_depth
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/search.c:658   read; locks held: {}; thread: ; exp: & opts.max_search_depth
    src/search.c:658   read; locks held: {}; thread: ; exp: & opts.max_search_depth
    src/search.c:670   read; locks held: {}; thread: ; exp: & opts.max_search_depth
C189  opts.mmap
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:163   write; locks held: {}; thread: ; exp: & opts.mmap
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/search.c:26   read; locks held: {}; thread: ; exp: & opts.mmap
    src/search.c:358   read; locks held: {}; thread: ; exp: & opts.mmap
    src/search.c:430   read; locks held: {}; thread: ; exp: & opts.mmap
C190  opts.multiline
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:165   write; locks held: {}; thread: ; exp: & opts.multiline
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/search.c:116   read; locks held: {}; thread: ; exp: & opts.multiline
C191  opts.one_dev
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/search.c:608   read; locks held: {}; thread: ; exp: & opts.one_dev
    src/main.c:193   read; locks held: {}; thread: ; exp: & opts.one_dev
C192  opts.only_matching
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:475   write; locks held: {}; thread: ; exp: & opts.only_matching
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/print.c:261   read; locks held: {print_mtx}; thread: ; exp: & opts.only_matching
    src/print.c:279   read; locks held: {print_mtx}; thread: ; exp: & opts.only_matching
    src/print.c:296   read; locks held: {print_mtx}; thread: ; exp: & opts.only_matching
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/search.c:588   read; locks held: {}; thread: ; exp: & opts.only_matching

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
