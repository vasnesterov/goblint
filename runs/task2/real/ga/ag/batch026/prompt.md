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
C201  opts.print_count
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:425   write; locks held: {}; thread: ; exp: & opts.print_count
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/print.c:168   read; locks held: {print_mtx}; thread: ; exp: & opts.print_count
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/search.c:197   read; locks held: {print_mtx}; thread: ; exp: & opts.print_count
C202  opts.print_filename_only
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:426   write; locks held: {}; thread: ; exp: & opts.print_filename_only
    src/options.c:461   write; locks held: {}; thread: ; exp: & opts.print_filename_only
    src/options.c:577   write; locks held: {}; thread: ; exp: & opts.print_filename_only
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/search.c:192   read; locks held: {}; thread: ; exp: & opts.print_filename_only
    src/search.c:196   read; locks held: {print_mtx}; thread: ; exp: & opts.print_filename_only
C203  opts.print_line_numbers
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:171   write; locks held: {}; thread: ; exp: & opts.print_line_numbers
    src/options.c:534   write; locks held: {}; thread: ; exp: & opts.print_line_numbers
    src/options.c:545   write; locks held: {}; thread: ; exp: & opts.print_line_numbers
    src/options.c:772   write; locks held: {}; thread: ; exp: & opts.print_line_numbers
    src/search.c:589   write; locks held: {}; thread: ; exp: & opts.print_line_numbers
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/print.c:335   read; locks held: {}; thread: ; exp: & opts.print_line_numbers
    src/print.c:335   read; locks held: {print_mtx}; thread: ; exp: & opts.print_line_numbers
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/options.c:771   read; locks held: {}; thread: ; exp: & opts.print_line_numbers
C204  opts.print_nonmatching_files
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:456   write; locks held: {}; thread: ; exp: & opts.print_nonmatching_files
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/search.c:191   read; locks held: {}; thread: ; exp: & opts.print_nonmatching_files
    src/search.c:418   read; locks held: {}; thread: ; exp: & opts.print_nonmatching_files
C205  opts.print_path
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/print.c:162   write; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/print.c:164   write; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/options.c:169   write; locks held: {}; thread: ; exp: & opts.print_path
    src/options.c:447   write; locks held: {}; thread: ; exp: & opts.print_path
    src/options.c:457   write; locks held: {}; thread: ; exp: & opts.print_path
    src/options.c:462   write; locks held: {}; thread: ; exp: & opts.print_path
    src/options.c:533   write; locks held: {}; thread: ; exp: & opts.print_path
    src/options.c:544   write; locks held: {}; thread: ; exp: & opts.print_path
    src/options.c:578   write; locks held: {}; thread: ; exp: & opts.print_path
    src/options.c:752   write; locks held: {}; thread: ; exp: & opts.print_path
    src/options.c:763   write; locks held: {}; thread: ; exp: & opts.print_path
    src/options.c:770   write; locks held: {}; thread: ; exp: & opts.print_path
    src/search.c:585   write; locks held: {}; thread: ; exp: & opts.print_path
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/print.c:88   read; locks held: {}; thread: ; exp: & opts.print_path
    src/print.c:88   read; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/print.c:104   read; locks held: {}; thread: ; exp: & opts.print_path
    src/print.c:104   read; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/print.c:161   read; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/print.c:163   read; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/print.c:167   read; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/print.c:196   read; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/print.c:221   read; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/print.c:280   read; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/options.c:759   read; locks held: {}; thread: ; exp: & opts.print_path
    src/search.c:584   read; locks held: {}; thread: ; exp: & opts.print_path
    src/search.c:584   read; locks held: {}; thread: ; exp: & opts.print_path
    src/search.c:588   read; locks held: {}; thread: ; exp: & opts.print_path
C206  opts.query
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
    src/options.c:779   write; locks held: {}; thread: ; exp: & opts.query
    src/options.c:782   write; locks held: {}; thread: ; exp: & opts.query
    src/options.c:788   write; locks held: {}; thread: ; exp: & opts.query
    src/main.c:140   write; locks held: {}; thread: ; exp: & opts.query
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/options.c:184   read; locks held: {}; thread: ; exp: & opts.query
    src/options.c:185   read; locks held: {}; thread: ; exp: & opts.query
    src/options.c:790   read; locks held: {}; thread: ; exp: & opts.query
    src/options.c:792   read; locks held: {}; thread: ; exp: & opts.query
    src/options.c:799   read; locks held: {}; thread: ; exp: & opts.query
    src/search.c:54   read; locks held: {}; thread: ; exp: & opts.query
    src/search.c:68   read; locks held: {}; thread: ; exp: & opts.query
    src/search.c:70   read; locks held: {}; thread: ; exp: & opts.query
    src/search.c:325   read; locks held: {}; thread: ; exp: & opts.query
    src/main.c:112   read; locks held: {}; thread: ; exp: & opts.query
    src/main.c:118   read; locks held: {}; thread: ; exp: & opts.query
    src/main.c:123   read; locks held: {}; thread: ; exp: & opts.query
    src/main.c:125   read; locks held: {}; thread: ; exp: & opts.query
    src/main.c:126   read; locks held: {}; thread: ; exp: & opts.query
    src/main.c:129   read; locks held: {}; thread: ; exp: & opts.query
    src/main.c:130   read; locks held: {}; thread: ; exp: & opts.query
    src/main.c:138   read; locks held: {}; thread: ; exp: & opts.query
    src/main.c:139   read; locks held: {}; thread: ; exp: & opts.query
    src/main.c:141   read; locks held: {}; thread: ; exp: & opts.query
    src/main.c:143   read; locks held: {}; thread: ; exp: & opts.query
    src/main.c:185   read; locks held: {}; thread: ; exp: & opts.query
C207  opts.query_len
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:790   write; locks held: {}; thread: ; exp: & opts.query_len
    src/main.c:141   write; locks held: {}; thread: ; exp: & opts.query_len
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/options.c:794   read; locks held: {}; thread: ; exp: & opts.query_len
    src/search.c:54   read; locks held: {}; thread: ; exp: & opts.query_len
    src/search.c:67   read; locks held: {}; thread: ; exp: & opts.query_len
    src/search.c:67   read; locks held: {}; thread: ; exp: & opts.query_len
    src/search.c:68   read; locks held: {}; thread: ; exp: & opts.query_len
    src/search.c:70   read; locks held: {}; thread: ; exp: & opts.query_len
    src/search.c:82   read; locks held: {}; thread: ; exp: & opts.query_len
    src/search.c:94   read; locks held: {}; thread: ; exp: & opts.query_len
    src/search.c:103   read; locks held: {}; thread: ; exp: & opts.query_len
    src/search.c:107   read; locks held: {}; thread: ; exp: & opts.query_len
    src/search.c:325   read; locks held: {}; thread: ; exp: & opts.query_len
    src/main.c:123   read; locks held: {}; thread: ; exp: & opts.query_len
    src/main.c:125   read; locks held: {}; thread: ; exp: & opts.query_len
    src/main.c:126   read; locks held: {}; thread: ; exp: & opts.query_len
    src/main.c:130   read; locks held: {}; thread: ; exp: & opts.query_len
C208  opts.re
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/util.c:320   write; locks held: {}; thread: ; exp: & *re
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/search.c:117   read; locks held: {}; thread: ; exp: & opts.re
    src/search.c:146   read; locks held: {}; thread: ; exp: & opts.re
    src/util.c:321   read; locks held: {}; thread: ; exp: & *re
    src/util.c:326   read; locks held: {}; thread: ; exp: & *re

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
