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
C177  opts.context
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:414   write; locks held: {}; thread: ; exp: & opts.context
    src/options.c:418   write; locks held: {}; thread: ; exp: & opts.context
    src/options.c:421   write; locks held: {}; thread: ; exp: & opts.context
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/print.c:153   read; locks held: {print_mtx}; thread: ; exp: & opts.context
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/options.c:735   read; locks held: {}; thread: ; exp: & opts.context
    src/options.c:736   read; locks held: {}; thread: ; exp: & opts.context
    src/options.c:737   read; locks held: {}; thread: ; exp: & opts.context
C178  opts.file_search_regex
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/util.c:320   write; locks held: {}; thread: ; exp: & *re
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/options.c:201   read; locks held: {}; thread: ; exp: & opts.file_search_regex
    src/search.c:628   read; locks held: {}; thread: ; exp: & opts.file_search_regex
    src/search.c:629   read; locks held: {}; thread: ; exp: & opts.file_search_regex
    src/util.c:321   read; locks held: {}; thread: ; exp: & *re
    src/util.c:326   read; locks held: {}; thread: ; exp: & *re
C179  opts.file_search_regex_extra
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/util.c:326   write; locks held: {}; thread: ; exp: & *re_extra
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/options.c:204   read; locks held: {}; thread: ; exp: & opts.file_search_regex_extra
    src/util.c:327   read; locks held: {}; thread: ; exp: & *re_extra
C180  opts.follow_symlinks
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:432   write; locks held: {}; thread: ; exp: & opts.follow_symlinks
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/ignore.c:305   read; locks held: {}; thread: ; exp: & opts.follow_symlinks
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/search.c:622   read; locks held: {}; thread: ; exp: & opts.follow_symlinks
C181  opts.invert_match
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:503   write; locks held: {}; thread: ; exp: & opts.invert_match
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/search.c:39   read; locks held: {}; thread: ; exp: & opts.invert_match
    src/search.c:176   read; locks held: {}; thread: ; exp: & opts.invert_match
C182  opts.literal
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:479   write; locks held: {}; thread: ; exp: & opts.literal
    src/options.c:800   write; locks held: {}; thread: ; exp: & opts.literal
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/search.c:54   read; locks held: {}; thread: ; exp: & opts.literal
    src/search.c:60   read; locks held: {}; thread: ; exp: & opts.literal
    src/search.c:325   read; locks held: {}; thread: ; exp: & opts.literal
    src/search.c:333   read; locks held: {}; thread: ; exp: & opts.literal
    src/main.c:85   read; locks held: {}; thread: ; exp: & opts.literal
    src/main.c:115   read; locks held: {}; thread: ; exp: & opts.literal
C183  opts.literal_ends_wordchar
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/main.c:130   write; locks held: {}; thread: ; exp: & opts.literal_ends_wordchar
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/search.c:87   read; locks held: {}; thread: ; exp: & opts.literal_ends_wordchar
C184  opts.literal_starts_wordchar
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/main.c:129   write; locks held: {}; thread: ; exp: & opts.literal_starts_wordchar
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/search.c:87   read; locks held: {}; thread: ; exp: & opts.literal_starts_wordchar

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
