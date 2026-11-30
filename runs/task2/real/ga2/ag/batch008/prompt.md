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
C057  (struct zfile).logic_offset
    src/zfile.c:258   write; locks held: {}; thread: ; exp: & cookie->logic_offset
    src/zfile.c:258   write; locks held: {}; thread: ; exp: & cookie->logic_offset
    src/zfile.c:358   write; locks held: {}; thread: ; exp: & cookie->logic_offset
    src/zfile.c:82   read; locks held: {}; thread: ; exp: & cookie->logic_offset
    src/zfile.c:224   read; locks held: {}; thread: ; exp: & cookie->logic_offset
    src/zfile.c:224   read; locks held: {}; thread: ; exp: & cookie->logic_offset
    src/zfile.c:258   read; locks held: {}; thread: ; exp: & cookie->logic_offset
    src/zfile.c:258   read; locks held: {}; thread: ; exp: & cookie->logic_offset
    src/zfile.c:341   read; locks held: {}; thread: ; exp: & cookie->logic_offset
    src/zfile.c:351   read; locks held: {}; thread: ; exp: & cookie->logic_offset
    src/zfile.c:361   read; locks held: {}; thread: ; exp: & cookie->logic_offset
    src/zfile.c:367   read; locks held: {}; thread: ; exp: & cookie->logic_offset
    src/zfile.c:368   read; locks held: {}; thread: ; exp: & cookie->logic_offset
    src/zfile.c:379   read; locks held: {}; thread: ; exp: & cookie->logic_offset
    src/zfile.c:386   read; locks held: {}; thread: ; exp: & cookie->logic_offset
    src/zfile.c:398   free; locks held: {}; thread: ; exp: cookie
C058  (struct zfile).outbuf
    src/zfile.c:99   read; locks held: {}; thread: ; exp: & cookie->outbuf
    src/zfile.c:113   read; locks held: {}; thread: ; exp: & cookie->outbuf
    src/zfile.c:305   read; locks held: {}; thread: ; exp: & cookie->outbuf
    src/zfile.c:305   read; locks held: {}; thread: ; exp: & cookie->outbuf
    src/zfile.c:308   read; locks held: {}; thread: ; exp: & cookie->outbuf
    src/zfile.c:308   read; locks held: {}; thread: ; exp: & cookie->outbuf
    src/zfile.c:398   free; locks held: {}; thread: ; exp: cookie
C059  (struct zfile).outbuf_start
    src/zfile.c:122   write; locks held: {}; thread: ; exp: & cookie->outbuf_start
    src/zfile.c:256   write; locks held: {}; thread: ; exp: & cookie->outbuf_start
    src/zfile.c:256   write; locks held: {}; thread: ; exp: & cookie->outbuf_start
    src/zfile.c:310   write; locks held: {}; thread: ; exp: & cookie->outbuf_start
    src/zfile.c:310   write; locks held: {}; thread: ; exp: & cookie->outbuf_start
    src/zfile.c:231   read; locks held: {}; thread: ; exp: & cookie->outbuf_start
    src/zfile.c:231   read; locks held: {}; thread: ; exp: & cookie->outbuf_start
    src/zfile.c:233   read; locks held: {}; thread: ; exp: & cookie->outbuf_start
    src/zfile.c:233   read; locks held: {}; thread: ; exp: & cookie->outbuf_start
    src/zfile.c:250   read; locks held: {}; thread: ; exp: & cookie->outbuf_start
    src/zfile.c:250   read; locks held: {}; thread: ; exp: & cookie->outbuf_start
    src/zfile.c:256   read; locks held: {}; thread: ; exp: & cookie->outbuf_start
    src/zfile.c:256   read; locks held: {}; thread: ; exp: & cookie->outbuf_start
    src/zfile.c:272   read; locks held: {}; thread: ; exp: & cookie->outbuf_start
    src/zfile.c:272   read; locks held: {}; thread: ; exp: & cookie->outbuf_start
    src/zfile.c:398   free; locks held: {}; thread: ; exp: cookie
C060  (struct zfile).stream.gz
    src/zfile.c:91   write; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:313   write; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:313   write; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:91   read; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:313   read; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:313   read; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:132   free; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:132   free; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:90   read; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:398   free; locks held: {}; thread: ; exp: cookie
C061  (struct zfile).stream.gz.avail_in
    src/zfile.c:91   write; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:313   write; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:313   write; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:91   read; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:313   read; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:313   read; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:132   free; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:132   free; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:97   write; locks held: {}; thread: ; exp: & cookie->stream.gz.avail_in
    src/zfile.c:297   write; locks held: {}; thread: ; exp: & cookie->stream.gz.avail_in
    src/zfile.c:297   write; locks held: {}; thread: ; exp: & cookie->stream.gz.avail_in
    src/zfile.c:90   read; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:282   read; locks held: {}; thread: ; exp: & cookie->stream.gz.avail_in
    src/zfile.c:282   read; locks held: {}; thread: ; exp: & cookie->stream.gz.avail_in
    src/zfile.c:398   free; locks held: {}; thread: ; exp: cookie
C062  (struct zfile).stream.gz.avail_out
    src/zfile.c:91   write; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:313   write; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:313   write; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:91   read; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:313   read; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:313   read; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:132   free; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:132   free; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:99   write; locks held: {}; thread: ; exp: & cookie->stream.gz.avail_out
    src/zfile.c:308   write; locks held: {}; thread: ; exp: & cookie->stream.gz.avail_out
    src/zfile.c:308   write; locks held: {}; thread: ; exp: & cookie->stream.gz.avail_out
    src/zfile.c:90   read; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:398   free; locks held: {}; thread: ; exp: cookie
C063  (struct zfile).stream.gz.msg
    src/zfile.c:91   write; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:313   write; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:313   write; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:91   read; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:313   read; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:313   read; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:132   free; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:132   free; locks held: {}; thread: ; exp: & cookie->stream.gz
    /usr/include/x86_64-linux-gnu/bits/stdio.h:120   write; locks held: {}; thread: ; exp: (char ** __restrict  )__lineptr
    /usr/include/x86_64-linux-gnu/bits/stdio.h:120   write; locks held: {}; thread: ; exp: (char ** __restrict  )__lineptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   write; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdio.h:120   read; locks held: {}; thread: ; exp: (char ** __restrict  )__lineptr
    /usr/include/x86_64-linux-gnu/bits/stdio.h:120   read; locks held: {}; thread: ; exp: (char ** __restrict  )__lineptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   read; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   call; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   spawn; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    src/print.c:75   write; locks held: {}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/print.c:75   write; locks held: {}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/print.c:75   write; locks held: {print_mtx}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/print.c:75   write; locks held: {print_mtx}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/ignore.c:217   read; locks held: {}; thread: ; exp: & *(ig->names + match_pos)
    src/ignore.c:217   read; locks held: {}; thread: ; exp: & *(ig->names + match_pos)
    src/ignore.c:233   read; locks held: {}; thread: ; exp: & *(ig->names + match_pos)
    src/ignore.c:233   read; locks held: {}; thread: ; exp: & *(ig->names + match_pos)
    src/ignore.c:240   read; locks held: {}; thread: ; exp: & *(ig->slash_names + match_pos)
    src/ignore.c:240   read; locks held: {}; thread: ; exp: & *(ig->slash_names + match_pos)
    src/ignore.c:246   read; locks held: {}; thread: ; exp: & *(ig->names + i)
    src/ignore.c:246   read; locks held: {}; thread: ; exp: & *(ig->names + i)
    src/ignore.c:248   read; locks held: {}; thread: ; exp: & *(ig->names + i)
    src/ignore.c:248   read; locks held: {}; thread: ; exp: & *(ig->names + i)
    src/ignore.c:250   read; locks held: {}; thread: ; exp: & *(ig->names + i)
    src/ignore.c:250   read; locks held: {}; thread: ; exp: & *(ig->names + i)
    src/ignore.c:255   read; locks held: {}; thread: ; exp: & *(ig->names + i)
    src/ignore.c:255   read; locks held: {}; thread: ; exp: & *(ig->names + i)
    src/ignore.c:259   read; locks held: {}; thread: ; exp: & *(ig->slash_regexes + i)
    src/ignore.c:259   read; locks held: {}; thread: ; exp: & *(ig->slash_regexes + i)
    src/ignore.c:260   read; locks held: {}; thread: ; exp: & *(ig->slash_regexes + i)
    src/ignore.c:260   read; locks held: {}; thread: ; exp: & *(ig->slash_regexes + i)
    src/ignore.c:264   read; locks held: {}; thread: ; exp: & *(ig->slash_regexes + i)
    src/ignore.c:264   read; locks held: {}; thread: ; exp: & *(ig->slash_regexes + i)
    src/ignore.c:269   read; locks held: {}; thread: ; exp: & *(ig->invert_regexes + i)
    src/ignore.c:269   read; locks held: {}; thread: ; exp: & *(ig->invert_regexes + i)
    src/ignore.c:270   read; locks held: {}; thread: ; exp: & *(ig->invert_regexes + i)
    src/ignore.c:270   read; locks held: {}; thread: ; exp: & *(ig->invert_regexes + i)
    src/ignore.c:274   read; locks held: {}; thread: ; exp: & *(ig->invert_regexes + i)
    src/ignore.c:274   read; locks held: {}; thread: ; exp: & *(ig->invert_regexes + i)
    src/ignore.c:278   read; locks held: {}; thread: ; exp: & *(ig->regexes + i)
    src/ignore.c:278   read; locks held: {}; thread: ; exp: & *(ig->regexes + i)
    src/ignore.c:279   read; locks held: {}; thread: ; exp: & *(ig->regexes + i)
    src/ignore.c:279   read; locks held: {}; thread: ; exp: & *(ig->regexes + i)
    src/ignore.c:283   read; locks held: {}; thread: ; exp: & *(ig->regexes + i)
    src/ignore.c:283   read; locks held: {}; thread: ; exp: & *(ig->regexes + i)
    src/ignore.c:353   read; locks held: {}; thread: ; exp: & *(ig->extensions + match_pos)
    src/ignore.c:353   read; locks held: {}; thread: ; exp: & *(ig->extensions + match_pos)
    src/print.c:60   read; locks held: {}; thread: ; exp: & *(print_context.context_prev_lines + i)
    src/print.c:60   read; locks held: {}; thread: ; exp: & *(print_context.context_prev_lines + i)
    src/print.c:61   read; locks held: {}; thread: ; exp: & *(print_context.context_prev_lines + i)
    src/print.c:61   read; locks held: {}; thread: ; exp: & *(print_context.context_prev_lines + i)
    src/print.c:72   read; locks held: {}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/print.c:72   read; locks held: {}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/print.c:72   read; locks held: {print_mtx}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/print.c:72   read; locks held: {print_mtx}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/print.c:73   read; locks held: {}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/print.c:73   read; locks held: {}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/print.c:73   read; locks held: {print_mtx}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/print.c:73   read; locks held: {print_mtx}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/print.c:195   read; locks held: {print_mtx}; thread: ; exp: & *(print_context.context_prev_lines + print_context.prev_line)
    src/print.c:195   read; locks held: {print_mtx}; thread: ; exp: & *(print_context.context_prev_lines + print_context.prev_line)
    src/print.c:200   read; locks held: {print_mtx}; thread: ; exp: & *(print_context.context_prev_lines + print_context.prev_line)
    src/print.c:200   read; locks held: {print_mtx}; thread: ; exp: & *(print_context.context_prev_lines + print_context.prev_line)
    src/util.c:64   read; locks held: {}; thread: ; exp: & *(strs + i)
    src/util.c:64   read; locks held: {}; thread: ; exp: & *(strs + i)
    src/util.c:431   read; locks held: {}; thread: ; exp: & *(haystack + mid)
    src/util.c:431   read; locks held: {}; thread: ; exp: & *(haystack + mid)
    src/zfile.c:90   read; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/print.c:64   free; locks held: {}; thread: ; exp: print_context.context_prev_lines
    src/print.c:64   free; locks held: {}; thread: ; exp: print_context.context_prev_lines
    src/util.c:66   free; locks held: {}; thread: ; exp: strs
    src/zfile.c:398   free; locks held: {}; thread: ; exp: cookie
C064  (struct zfile).stream.gz.next_in
    src/zfile.c:91   write; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:313   write; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:313   write; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:91   read; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:313   read; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:313   read; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:132   free; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:132   free; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:96   write; locks held: {}; thread: ; exp: & cookie->stream.gz.next_in
    src/zfile.c:298   write; locks held: {}; thread: ; exp: & cookie->stream.gz.next_in
    src/zfile.c:298   write; locks held: {}; thread: ; exp: & cookie->stream.gz.next_in
    src/zfile.c:90   read; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:398   free; locks held: {}; thread: ; exp: cookie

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
