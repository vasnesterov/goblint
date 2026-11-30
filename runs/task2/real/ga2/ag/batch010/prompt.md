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
C073  opts.color_match
    /usr/include/x86_64-linux-gnu/bits/stdio.h:120   write; locks held: {}; thread: ; exp: (char ** __restrict  )__lineptr
    /usr/include/x86_64-linux-gnu/bits/stdio.h:120   write; locks held: {}; thread: ; exp: (char ** __restrict  )__lineptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   write; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   call; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   spawn; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    src/util.c:66   free; locks held: {}; thread: ; exp: strs
    src/print.c:250   read; locks held: {print_mtx}; thread: ; exp: & opts.color_match
    src/print.c:250   read; locks held: {print_mtx}; thread: ; exp: & opts.color_match
    src/print.c:289   read; locks held: {print_mtx}; thread: ; exp: & opts.color_match
    src/print.c:289   read; locks held: {print_mtx}; thread: ; exp: & opts.color_match
    src/options.c:181   read; locks held: {}; thread: ; exp: & opts.color_match
C074  opts.color_path
    /usr/include/x86_64-linux-gnu/bits/stdio.h:120   write; locks held: {}; thread: ; exp: (char ** __restrict  )__lineptr
    /usr/include/x86_64-linux-gnu/bits/stdio.h:120   write; locks held: {}; thread: ; exp: (char ** __restrict  )__lineptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   write; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   call; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   spawn; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    src/util.c:66   free; locks held: {}; thread: ; exp: strs
    src/print.c:115   read; locks held: {}; thread: ; exp: & opts.color_path
    src/print.c:115   read; locks held: {}; thread: ; exp: & opts.color_path
    src/print.c:115   read; locks held: {print_mtx}; thread: ; exp: & opts.color_path
    src/print.c:115   read; locks held: {print_mtx}; thread: ; exp: & opts.color_path
    src/options.c:180   read; locks held: {}; thread: ; exp: & opts.color_path
C075  opts.match_found
    src/search.c:208   write; locks held: {}; thread: ; exp: & opts.match_found
    src/search.c:208   write; locks held: {}; thread: ; exp: & opts.match_found
    src/search.c:422   write; locks held: {}; thread: ; exp: & opts.match_found
    src/search.c:422   write; locks held: {}; thread: ; exp: & opts.match_found
    src/search.c:639   write; locks held: {}; thread: ; exp: & opts.match_found
    src/main.c:239   read; locks held: {}; thread: ; exp: & opts.match_found
C076  opts.pager
    /usr/include/x86_64-linux-gnu/bits/stdio.h:120   write; locks held: {}; thread: ; exp: (char ** __restrict  )__lineptr
    src/main.c:221   read; locks held: {}; thread: ; exp: & opts.pager
C077  opts.print_line_numbers
    src/search.c:589   write; locks held: {}; thread: ; exp: & opts.print_line_numbers
    src/print.c:335   read; locks held: {}; thread: ; exp: & opts.print_line_numbers
    src/print.c:335   read; locks held: {print_mtx}; thread: ; exp: & opts.print_line_numbers
C078  opts.print_path
    src/print.c:162   write; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/print.c:162   write; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/print.c:164   write; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/print.c:164   write; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/search.c:585   write; locks held: {}; thread: ; exp: & opts.print_path
    src/print.c:88   read; locks held: {}; thread: ; exp: & opts.print_path
    src/print.c:88   read; locks held: {}; thread: ; exp: & opts.print_path
    src/print.c:88   read; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/print.c:104   read; locks held: {}; thread: ; exp: & opts.print_path
    src/print.c:104   read; locks held: {}; thread: ; exp: & opts.print_path
    src/print.c:104   read; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/print.c:161   read; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/print.c:163   read; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/print.c:167   read; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/print.c:196   read; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/print.c:221   read; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/print.c:280   read; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/search.c:584   read; locks held: {}; thread: ; exp: & opts.print_path
    src/search.c:584   read; locks held: {}; thread: ; exp: & opts.print_path
    src/search.c:588   read; locks held: {}; thread: ; exp: & opts.print_path
C079  opts.query
    /usr/include/x86_64-linux-gnu/bits/stdio.h:120   write; locks held: {}; thread: ; exp: (char ** __restrict  )__lineptr
    /usr/include/x86_64-linux-gnu/bits/stdio.h:120   write; locks held: {}; thread: ; exp: (char ** __restrict  )__lineptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   write; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   call; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   spawn; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    src/util.c:66   free; locks held: {}; thread: ; exp: strs
    src/options.c:184   read; locks held: {}; thread: ; exp: & opts.query
    src/options.c:185   read; locks held: {}; thread: ; exp: & opts.query
    src/search.c:54   read; locks held: {}; thread: ; exp: & opts.query
    src/search.c:54   read; locks held: {}; thread: ; exp: & opts.query
    src/search.c:68   read; locks held: {}; thread: ; exp: & opts.query
    src/search.c:68   read; locks held: {}; thread: ; exp: & opts.query
    src/search.c:70   read; locks held: {}; thread: ; exp: & opts.query
    src/search.c:70   read; locks held: {}; thread: ; exp: & opts.query
    src/search.c:325   read; locks held: {}; thread: ; exp: & opts.query
    src/search.c:325   read; locks held: {}; thread: ; exp: & opts.query
    src/main.c:185   read; locks held: {}; thread: ; exp: & opts.query
C080  opts.stream_line_num
    src/search.c:240   write; locks held: {}; thread: ; exp: & opts.stream_line_num
    src/search.c:240   write; locks held: {}; thread: ; exp: & opts.stream_line_num

## Goblint
The candidates above are the warnings of the static analyser Goblint, run with its `large-program` configuration
(a coarse configuration; the default one did not finish on this program; these are the warnings left with the more precise settings `config=large-program ana.activated+=threadid ana.activated+=threadflag ana.activated+=threadJoins ana.activated+=mhp ana.activated+=threadreturn ana.activated+=symb_locks ana.activated+=var_eq ana.activated+=region ana.activated+=expRelation ana.base.privatization=protection-read ana.malloc.wrappers+=ag_malloc ana.malloc.wrappers+=ag_realloc ana.malloc.wrappers+=ag_calloc ana.malloc.wrappers+=ag_strndup ana.activated+=pthreadMutexType ana.activated+=mallocFresh`). Goblint is sound: a location it does not warn about has no race (under the assumptions it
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
