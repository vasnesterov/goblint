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
C161  log_threshold
    src/log.c:11   write; locks held: {}; thread: ; exp: & log_threshold
    src/log.c:43   read; locks held: {}; thread: ; exp: & log_threshold
    src/log.c:43   read; locks held: {print_mtx}; thread: ; exp: & log_threshold
C162  optarg
    /usr/include/x86_64-linux-gnu/bits/stdio.h:120   write; locks held: {}; thread: ; exp: (char ** __restrict  )__lineptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   write; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   call; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   spawn; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    src/print.c:75   write; locks held: {}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/print.c:75   write; locks held: {print_mtx}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/print.c:64   free; locks held: {}; thread: ; exp: print_context.context_prev_lines
    src/util.c:66   free; locks held: {}; thread: ; exp: strs
    src/options.c:385   read; locks held: {}; thread: ; exp: & optarg
    src/options.c:386   read; locks held: {}; thread: ; exp: & optarg
    src/options.c:387   read; locks held: {}; thread: ; exp: & optarg
    src/options.c:401   read; locks held: {}; thread: ; exp: & optarg
    src/options.c:402   read; locks held: {}; thread: ; exp: & optarg
    src/options.c:403   read; locks held: {}; thread: ; exp: & optarg
    src/options.c:413   read; locks held: {}; thread: ; exp: & optarg
    src/options.c:414   read; locks held: {}; thread: ; exp: & optarg
    src/options.c:415   read; locks held: {}; thread: ; exp: & optarg
    src/options.c:444   read; locks held: {}; thread: ; exp: & optarg
    src/options.c:465   read; locks held: {}; thread: ; exp: & optarg
    src/options.c:472   read; locks held: {}; thread: ; exp: & optarg
    src/options.c:514   read; locks held: {}; thread: ; exp: & optarg
    src/options.c:515   read; locks held: {}; thread: ; exp: & optarg
    src/options.c:527   read; locks held: {}; thread: ; exp: & optarg
    src/options.c:530   read; locks held: {}; thread: ; exp: & optarg
    src/options.c:537   read; locks held: {}; thread: ; exp: & optarg
    src/options.c:540   read; locks held: {}; thread: ; exp: & optarg
    src/options.c:553   read; locks held: {}; thread: ; exp: & optarg
    src/options.c:559   read; locks held: {}; thread: ; exp: & optarg
    src/options.c:563   read; locks held: {}; thread: ; exp: & optarg
    src/options.c:567   read; locks held: {}; thread: ; exp: & optarg
    src/options.c:571   read; locks held: {}; thread: ; exp: & optarg
C163  optind
    src/options.c:389   write; locks held: {}; thread: ; exp: & optind
    src/options.c:405   write; locks held: {}; thread: ; exp: & optind
    src/options.c:417   write; locks held: {}; thread: ; exp: & optind
    src/options.c:389   read; locks held: {}; thread: ; exp: & optind
    src/options.c:405   read; locks held: {}; thread: ; exp: & optind
    src/options.c:417   read; locks held: {}; thread: ; exp: & optind
    src/options.c:640   read; locks held: {}; thread: ; exp: & optind
    src/options.c:641   read; locks held: {}; thread: ; exp: & optind
C164  opts
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
C165  opts.ackmate
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/print.c:82   read; locks held: {}; thread: ; exp: & opts.ackmate
    src/print.c:82   read; locks held: {print_mtx}; thread: ; exp: & opts.ackmate
    src/print.c:109   read; locks held: {}; thread: ; exp: & opts.ackmate
    src/print.c:109   read; locks held: {print_mtx}; thread: ; exp: & opts.ackmate
    src/print.c:155   read; locks held: {print_mtx}; thread: ; exp: & opts.ackmate
    src/print.c:224   read; locks held: {print_mtx}; thread: ; exp: & opts.ackmate
    src/options.c:740   read; locks held: {}; thread: ; exp: & opts.ackmate
C166  opts.ackmate_dir_filter
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/util.c:320   write; locks held: {}; thread: ; exp: & *re
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/ignore.c:201   read; locks held: {}; thread: ; exp: & opts.ackmate_dir_filter
    src/ignore.c:205   read; locks held: {}; thread: ; exp: & opts.ackmate_dir_filter
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/options.c:194   read; locks held: {}; thread: ; exp: & opts.ackmate_dir_filter
    src/util.c:321   read; locks held: {}; thread: ; exp: & *re
    src/util.c:326   read; locks held: {}; thread: ; exp: & *re
C167  opts.ackmate_dir_filter_extra
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/util.c:326   write; locks held: {}; thread: ; exp: & *re_extra
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts
    src/options.c:197   read; locks held: {}; thread: ; exp: & opts.ackmate_dir_filter_extra
    src/util.c:327   read; locks held: {}; thread: ; exp: & *re_extra
C168  opts.after
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    src/options.c:386   write; locks held: {}; thread: ; exp: & opts.after
    src/options.c:390   write; locks held: {}; thread: ; exp: & opts.after
    src/options.c:393   write; locks held: {}; thread: ; exp: & opts.after
    src/options.c:737   write; locks held: {}; thread: ; exp: & opts.after
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    src/print.c:86   read; locks held: {}; thread: ; exp: & opts.after
    src/print.c:86   read; locks held: {print_mtx}; thread: ; exp: & opts.after
    src/print.c:153   read; locks held: {print_mtx}; thread: ; exp: & opts.after
    src/print.c:175   read; locks held: {print_mtx}; thread: ; exp: & opts.after
    src/print.c:179   read; locks held: {print_mtx}; thread: ; exp: & opts.after
    src/print.c:186   read; locks held: {print_mtx}; thread: ; exp: & opts.after
    src/options.c:150   read; locks held: {}; thread: ; exp: & opts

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
