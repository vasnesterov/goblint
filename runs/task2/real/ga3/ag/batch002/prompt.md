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
C009  2 locations: (struct zfile).in; (struct zfile).inbuf
    src/zfile.c:283   read; locks held: {}; thread: ; exp: & cookie->in
    src/zfile.c:285   read; locks held: {}; thread: ; exp: & cookie->in
    src/zfile.c:289   read; locks held: {}; thread: ; exp: & cookie->in
    src/zfile.c:327   read; locks held: {}; thread: ; exp: & cookie->in
    src/zfile.c:398   free; locks held: {}; thread: ; exp: cookie
    src/zfile.c:397   read; locks held: {}; thread: ; exp: & cookie->in
C010  23 locations: (alloc@sid:5294@tid:search_file_worker); (alloc@sid:5294@tid:search_file_worker)[?]; (alloc@sid:5294@tid:search_file_worker)[?].end; (alloc@sid:5294@tid:search_file_worker)[?].start; (alloc@sid:3267@tid:search_file_worker); (alloc@sid:3267@tid:search_file_worker)[?] ...
    src/util.c:273   read; locks held: {}; thread: ; exp: & *(matches + match_read_index)
    src/search.c:220   free; locks held: {}; thread: ; exp: matches
    src/print.c:229   read; locks held: {print_mtx}; thread: ; exp: & (matches + print_context.last_printed_match)->end
    src/util.c:32   free; locks held: {}; thread: ; exp: ptr
    src/util.c:301   read; locks held: {}; thread: ; exp: & (matches + i)->end
    src/util.c:254   read; locks held: {}; thread: ; exp: & *(matches + 0)
    src/util.c:262   write; locks held: {}; thread: ; exp: & (matches + 0)->end
    src/util.c:277   write; locks held: {}; thread: ; exp: & (matches + inverted_match_count)->start
    src/util.c:278   write; locks held: {}; thread: ; exp: & (matches + inverted_match_count)->end
    src/util.c:285   write; locks held: {}; thread: ; exp: & (matches + inverted_match_count)->start
    src/util.c:286   write; locks held: {}; thread: ; exp: & (matches + inverted_match_count)->end
    src/search.c:102   write; locks held: {}; thread: ; exp: & (matches + matches_len)->start
    src/search.c:103   write; locks held: {}; thread: ; exp: & (matches + matches_len)->end
    src/search.c:128   write; locks held: {}; thread: ; exp: & (matches + matches_len)->start
    src/search.c:129   write; locks held: {}; thread: ; exp: & (matches + matches_len)->end
    src/search.c:160   write; locks held: {}; thread: ; exp: & (matches + matches_len)->start
    src/search.c:161   write; locks held: {}; thread: ; exp: & (matches + matches_len)->end
    src/util.c:32   read; locks held: {}; thread: ; exp: ptr
    src/util.c:261   write; locks held: {}; thread: ; exp: & (matches + 0)->start
    src/print.c:176   read; locks held: {print_mtx}; thread: ; exp: & (matches + cur_match)->start
    src/print.c:207   read; locks held: {print_mtx}; thread: ; exp: & (matches + cur_match)->end
    src/print.c:228   read; locks held: {print_mtx}; thread: ; exp: & (matches + print_context.last_printed_match)->start
    src/print.c:254   read; locks held: {print_mtx}; thread: ; exp: & (matches + print_context.last_printed_match)->end
    src/print.c:278   read; locks held: {print_mtx}; thread: ; exp: & (matches + print_context.last_printed_match)->start
    src/print.c:348   read; locks held: {print_mtx}; thread: ; exp: & (matches + last_printed_match)->start
    src/print.c:349   read; locks held: {print_mtx}; thread: ; exp: & (matches + last_printed_match)->start
    src/search.c:103   read; locks held: {}; thread: ; exp: & (matches + matches_len)->start
    src/search.c:104   read; locks held: {}; thread: ; exp: & (matches + matches_len)->end
    src/search.c:105   read; locks held: {}; thread: ; exp: & (matches + matches_len)->start
C011  40 locations: (alloc@sid:656@tid:main); (alloc@sid:656@tid:main)[?]; (alloc@sid:3233@tid:main); (alloc@sid:3233@tid:main)[?]; opts.color_line_number; opts.color_match ...
    src/print.c:75   write; locks held: {}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/print.c:72   read; locks held: {}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/print.c:73   read; locks held: {}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    /usr/include/x86_64-linux-gnu/bits/stdio.h:120   write; locks held: {}; thread: ; exp: (char ** __restrict  )__lineptr
    src/print.c:64   free; locks held: {}; thread: ; exp: print_context.context_prev_lines
    /usr/include/x86_64-linux-gnu/bits/stdio.h:120   read; locks held: {}; thread: ; exp: (char ** __restrict  )__lineptr
    src/print.c:60   read; locks held: {}; thread: ; exp: & *(print_context.context_prev_lines + i)
    src/print.c:61   read; locks held: {}; thread: ; exp: & *(print_context.context_prev_lines + i)
    src/print.c:195   read; locks held: {print_mtx}; thread: ; exp: & *(print_context.context_prev_lines + print_context.prev_line)
    src/print.c:200   read; locks held: {print_mtx}; thread: ; exp: & *(print_context.context_prev_lines + print_context.prev_line)
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:296   write; locks held: {}; thread: ; exp: (void * __restrict  )__ptr
    src/util.c:64   read; locks held: {}; thread: ; exp: & *(strs + i)
    src/zfile.c:398   free; locks held: {}; thread: ; exp: cookie
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   call; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   spawn; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   write; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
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
    src/util.c:431   read; locks held: {}; thread: ; exp: & *(haystack + mid)
    src/zfile.c:132   free; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:313   read; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/zfile.c:313   write; locks held: {}; thread: ; exp: & cookie->stream.gz
    src/util.c:66   free; locks held: {}; thread: ; exp: strs
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:291   read; locks held: {}; thread: ; exp: __ptr
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    ... and 99 more access lines
C012  opts.match_found
    src/search.c:208   write; locks held: {}; thread: ; exp: & opts.match_found
    src/search.c:422   write; locks held: {}; thread: ; exp: & opts.match_found
    src/main.c:239   read; locks held: {}; thread: ; exp: & opts.match_found
    src/search.c:639   write; locks held: {}; thread: ; exp: & opts.match_found
C013  opts.pager
    /usr/include/x86_64-linux-gnu/bits/stdio.h:120   write; locks held: {}; thread: ; exp: (char ** __restrict  )__lineptr
    src/main.c:221   read; locks held: {}; thread: ; exp: & opts.pager
C014  opts.print_line_numbers
    src/print.c:335   read; locks held: {}; thread: ; exp: & opts.print_line_numbers
    src/search.c:589   write; locks held: {}; thread: ; exp: & opts.print_line_numbers
C015  opts.print_path
    src/print.c:88   read; locks held: {}; thread: ; exp: & opts.print_path
    src/print.c:104   read; locks held: {}; thread: ; exp: & opts.print_path
    src/print.c:162   write; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/print.c:164   write; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/search.c:584   read; locks held: {}; thread: ; exp: & opts.print_path
    src/print.c:161   read; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/print.c:163   read; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/print.c:167   read; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/print.c:196   read; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/print.c:221   read; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/print.c:280   read; locks held: {print_mtx}; thread: ; exp: & opts.print_path
    src/search.c:585   write; locks held: {}; thread: ; exp: & opts.print_path
    src/search.c:588   read; locks held: {}; thread: ; exp: & opts.print_path
C016  opts.stream_line_num
    src/search.c:240   write; locks held: {}; thread: ; exp: & opts.stream_line_num

## Goblint
The candidates above are the warnings of the static analyser Goblint, run with its `large-program` configuration
(a coarse configuration; the default one did not finish on this program; these are the warnings left with the more precise settings `config=large-program ana.activated+=threadid ana.activated+=threadflag ana.activated+=threadJoins ana.activated+=mhp ana.malloc.wrappers+=ag_malloc ana.malloc.wrappers+=ag_calloc ana.malloc.wrappers+=ag_realloc ana.malloc.wrappers+=ag_strdup ana.malloc.wrappers+=ag_strndup ana.activated+=symb_locks ana.activated+=var_eq ana.activated+=region`; warnings on the same accesses are shown as one candidate, because Goblint reports one object as several locations). Goblint is sound: a location it does not warn about has no race (under the assumptions it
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
