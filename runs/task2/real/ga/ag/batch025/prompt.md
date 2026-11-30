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
C193  opts.pager
    /usr/include/x86_64-linux-gnu/bits/stdio.h:120   write; locks held: {}; thread: ; exp: (char ** __restrict  )__lineptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   write; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdio.h:120   read; locks held: {}; thread: ; exp: (char ** __restrict  )__lineptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   read; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   call; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   spawn; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    src/print.c:75   write; locks held: {}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/print.c:75   write; locks held: {print_mtx}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/ignore.c:217   read; locks held: {}; thread: ; exp: & *(ig->names + match_pos)
    src/ignore.c:233   read; locks held: {}; thread: ; exp: & *(ig->names + match_pos)
    src/ignore.c:240   read; locks held: {}; thread: ; exp: & *(ig->slash_names + match_pos)
    src/ignore.c:246   read; locks held: {}; thread: ; exp: & *(ig->names + i)
    src/ignore.c:248   read; locks held: {}; thread: ; exp: & *(ig->names + i)
    src/ignore.c:250   read; locks held: {}; thread: ; exp: & *(ig->names + i)
    src/ignore.c:255   read; locks held: {}; thread: ; exp: & *(ig->names + i)
    src/ignore.c:259   read; locks held: {}; thread: ; exp: & *(ig->slash_regexes + i)
    src/ignore.c:260   read; locks held: {}; thread: ; exp: & *(ig->slash_regexes + i)
    src/ignore.c:264   read; locks held: {}; thread: ; exp: & *(ig->slash_regexes + i)
    src/ignore.c:269   read; locks held: {}; thread: ; exp: & *(ig->invert_regexes + i)
    src/ignore.c:270   read; locks held: {}; thread: ; exp: & *(ig->invert_regexes + i)
    src/ignore.c:274   read; locks held: {}; thread: ; exp: & *(ig->invert_regexes + i)
    src/ignore.c:278   read; locks held: {}; thread: ; exp: & *(ig->regexes + i)
    src/ignore.c:279   read; locks held: {}; thread: ; exp: & *(ig->regexes + i)
    src/ignore.c:283   read; locks held: {}; thread: ; exp: & *(ig->regexes + i)
    src/ignore.c:353   read; locks held: {}; thread: ; exp: & *(ig->extensions + match_pos)
    src/print.c:60   read; locks held: {}; thread: ; exp: & *(print_context.context_prev_lines + i)
    src/print.c:61   read; locks held: {}; thread: ; exp: & *(print_context.context_prev_lines + i)
    src/print.c:72   read; locks held: {}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/print.c:72   read; locks held: {print_mtx}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/print.c:73   read; locks held: {}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/print.c:73   read; locks held: {print_mtx}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/print.c:195   read; locks held: {print_mtx}; thread: ; exp: & *(print_context.context_prev_lines + print_context.prev_line)
    src/print.c:200   read; locks held: {print_mtx}; thread: ; exp: & *(print_context.context_prev_lines + print_context.prev_line)
    src/options.c:777   read; locks held: {}; thread: ; exp: & *(argv + 0)
    src/options.c:782   read; locks held: {}; thread: ; exp: & *(argv + 0)
    src/options.c:813   read; locks held: {}; thread: ; exp: & *(argv + i)
    src/util.c:64   read; locks held: {}; thread: ; exp: & *(strs + i)
    src/util.c:431   read; locks held: {}; thread: ; exp: & *(haystack + mid)
    src/print.c:64   free; locks held: {}; thread: ; exp: print_context.context_prev_lines
    src/util.c:66   free; locks held: {}; thread: ; exp: strs
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:550   write; locks held: {}; thread: ; exp: & opts.pager
    src/options.c:553   write; locks held: {}; thread: ; exp: & opts.pager
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/options.c:643   read; locks held: {}; thread: ; exp: & opts.pager
    src/options.c:644   read; locks held: {}; thread: ; exp: & opts.pager
    src/main.c:221   read; locks held: {}; thread: ; exp: & opts.pager
C194  opts.parallel
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:755   read; locks held: {}; thread: ; exp: & opts.parallel
C195  opts.passthrough
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/search.c:209   read; locks held: {}; thread: ; exp: & opts.passthrough
C196  opts.path_sep
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:167   write; locks held: {}; thread: ; exp: & opts.path_sep
    src/options.c:523   write; locks held: {}; thread: ; exp: & opts.path_sep
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/print.c:169   read; locks held: {print_mtx}; thread: ; exp: & opts.path_sep
    src/print.c:171   read; locks held: {print_mtx}; thread: ; exp: & opts.path_sep
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/search.c:198   read; locks held: {print_mtx}; thread: ; exp: & opts.path_sep
    src/search.c:200   read; locks held: {print_mtx}; thread: ; exp: & opts.path_sep
    src/search.c:420   read; locks held: {print_mtx}; thread: ; exp: & opts.path_sep
    src/search.c:637   read; locks held: {print_mtx}; thread: ; exp: & opts.path_sep
C197  opts.path_to_ignore
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:471   write; locks held: {}; thread: ; exp: & opts.path_to_ignore
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/ignore.c:315   read; locks held: {}; thread: ; exp: & opts.path_to_ignore
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
C198  opts.paths_len
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:808   write; locks held: {}; thread: ; exp: & opts.paths_len
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/search.c:582   read; locks held: {}; thread: ; exp: & opts.paths_len
C199  opts.print_all_paths
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:170   write; locks held: {}; thread: ; exp: & opts.print_all_paths
    src/options.c:556   write; locks held: {}; thread: ; exp: & opts.print_all_paths
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/search.c:191   read; locks held: {}; thread: ; exp: & opts.print_all_paths
C200  opts.print_break
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:168   write; locks held: {}; thread: ; exp: & opts.print_break
    src/options.c:742   write; locks held: {}; thread: ; exp: & opts.print_break
    src/options.c:749   write; locks held: {}; thread: ; exp: & opts.print_break
    src/options.c:761   write; locks held: {}; thread: ; exp: & opts.print_break
    src/options.c:764   write; locks held: {}; thread: ; exp: & opts.print_break
    src/options.c:769   write; locks held: {}; thread: ; exp: & opts.print_break
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/print.c:355   read; locks held: {print_mtx}; thread: ; exp: & opts.print_break
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/options.c:759   read; locks held: {}; thread: ; exp: & opts.print_break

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
