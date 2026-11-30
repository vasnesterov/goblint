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
C049  (alloc@sid:4760)[?]
    /usr/include/x86_64-linux-gnu/bits/stdio.h:120   write; locks held: {}; thread: ; exp: (char ** __restrict  )__lineptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   write; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdio.h:120   read; locks held: {}; thread: ; exp: (char ** __restrict  )__lineptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   read; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   call; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   spawn; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    src/print.c:75   write; locks held: {}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/print.c:75   write; locks held: {print_mtx}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/ignore.c:175   read; locks held: {}; thread: ; exp: (char const   * __restrict  )path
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
    src/util.c:273   read; locks held: {}; thread: ; exp: & *(matches + match_read_index)
    src/util.c:431   read; locks held: {}; thread: ; exp: & *(haystack + mid)
    src/print.c:64   free; locks held: {}; thread: ; exp: print_context.context_prev_lines
    src/options.c:724   free; locks held: {}; thread: ; exp: gitconfig_res
    src/util.c:66   free; locks held: {}; thread: ; exp: strs
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:296   write; locks held: {}; thread: ; exp: (void * __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   write; locks held: {}; thread: ; exp: __dest
    src/ignore.c:165   write; locks held: {}; thread: ; exp: & *(patterns + i)
    src/ignore.c:167   write; locks held: {}; thread: ; exp: & *(patterns + i)
    src/options.c:710   write; locks held: {}; thread: ; exp: & *(gitconfig_res + buf_len)
    src/options.c:831   write; locks held: {}; thread: ; exp: & *(base_path + base_path_len)
    src/options.c:832   write; locks held: {}; thread: ; exp: & *(base_path + (base_path_len + 1))
    src/lang.c:170   write; locks held: {}; thread: ; exp: & *(regex + tmp___2)
    src/lang.c:178   write; locks held: {}; thread: ; exp: & *(regex + tmp___3)
    src/lang.c:179   write; locks held: {}; thread: ; exp: & *(regex + tmp___4)
    src/lang.c:180   write; locks held: {}; thread: ; exp: & *(regex + tmp___5)
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:291   read; locks held: {}; thread: ; exp: __ptr
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    src/ignore.c:162   read; locks held: {}; thread: ; exp: & *(patterns + (i - 1))
    src/ignore.c:165   read; locks held: {}; thread: ; exp: & *(patterns + (i - 1))
    src/util.c:32   read; locks held: {}; thread: ; exp: ptr
    src/util.c:254   read; locks held: {}; thread: ; exp: & *(matches + 0)
    src/util.c:320   read; locks held: {}; thread: ; exp: (char const   *)q
    src/options.c:636   free; locks held: {}; thread: ; exp: lang_regex
    src/options.c:712   free; locks held: {}; thread: ; exp: gitconfig_res
    src/search.c:220   free; locks held: {}; thread: ; exp: matches
    src/util.c:32   free; locks held: {}; thread: ; exp: ptr
C050  (alloc@sid:4760)[?].end
    /usr/include/x86_64-linux-gnu/bits/stdio.h:120   write; locks held: {}; thread: ; exp: (char ** __restrict  )__lineptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   write; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdio.h:120   read; locks held: {}; thread: ; exp: (char ** __restrict  )__lineptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   read; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   call; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   spawn; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    src/print.c:75   write; locks held: {}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/print.c:75   write; locks held: {print_mtx}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/search.c:103   write; locks held: {}; thread: ; exp: & (matches + matches_len)->end
    src/search.c:129   write; locks held: {}; thread: ; exp: & (matches + matches_len)->end
    src/search.c:161   write; locks held: {}; thread: ; exp: & (matches + matches_len)->end
    src/util.c:262   write; locks held: {}; thread: ; exp: & (matches + 0)->end
    src/util.c:278   write; locks held: {}; thread: ; exp: & (matches + inverted_match_count)->end
    src/util.c:286   write; locks held: {}; thread: ; exp: & (matches + inverted_match_count)->end
    src/ignore.c:175   read; locks held: {}; thread: ; exp: (char const   * __restrict  )path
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
    src/print.c:207   read; locks held: {print_mtx}; thread: ; exp: & (matches + cur_match)->end
    src/print.c:229   read; locks held: {print_mtx}; thread: ; exp: & (matches + print_context.last_printed_match)->end
    src/print.c:254   read; locks held: {print_mtx}; thread: ; exp: & (matches + print_context.last_printed_match)->end
    src/options.c:777   read; locks held: {}; thread: ; exp: & *(argv + 0)
    src/options.c:782   read; locks held: {}; thread: ; exp: & *(argv + 0)
    src/options.c:813   read; locks held: {}; thread: ; exp: & *(argv + i)
    src/search.c:104   read; locks held: {}; thread: ; exp: & (matches + matches_len)->end
    src/util.c:64   read; locks held: {}; thread: ; exp: & *(strs + i)
    src/util.c:273   read; locks held: {}; thread: ; exp: & *(matches + match_read_index)
    src/util.c:301   read; locks held: {}; thread: ; exp: & (matches + i)->end
    src/util.c:431   read; locks held: {}; thread: ; exp: & *(haystack + mid)
    src/print.c:64   free; locks held: {}; thread: ; exp: print_context.context_prev_lines
    src/options.c:724   free; locks held: {}; thread: ; exp: gitconfig_res
    src/util.c:66   free; locks held: {}; thread: ; exp: strs
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:296   write; locks held: {}; thread: ; exp: (void * __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   write; locks held: {}; thread: ; exp: __dest
    src/ignore.c:165   write; locks held: {}; thread: ; exp: & *(patterns + i)
    src/ignore.c:167   write; locks held: {}; thread: ; exp: & *(patterns + i)
    src/options.c:710   write; locks held: {}; thread: ; exp: & *(gitconfig_res + buf_len)
    src/options.c:831   write; locks held: {}; thread: ; exp: & *(base_path + base_path_len)
    src/options.c:832   write; locks held: {}; thread: ; exp: & *(base_path + (base_path_len + 1))
    src/lang.c:170   write; locks held: {}; thread: ; exp: & *(regex + tmp___2)
    src/lang.c:178   write; locks held: {}; thread: ; exp: & *(regex + tmp___3)
    src/lang.c:179   write; locks held: {}; thread: ; exp: & *(regex + tmp___4)
    src/lang.c:180   write; locks held: {}; thread: ; exp: & *(regex + tmp___5)
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:291   read; locks held: {}; thread: ; exp: __ptr
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    src/ignore.c:162   read; locks held: {}; thread: ; exp: & *(patterns + (i - 1))
    src/ignore.c:165   read; locks held: {}; thread: ; exp: & *(patterns + (i - 1))
    src/util.c:32   read; locks held: {}; thread: ; exp: ptr
    src/util.c:254   read; locks held: {}; thread: ; exp: & *(matches + 0)
    src/util.c:320   read; locks held: {}; thread: ; exp: (char const   *)q
    src/options.c:636   free; locks held: {}; thread: ; exp: lang_regex
    src/options.c:712   free; locks held: {}; thread: ; exp: gitconfig_res
    src/search.c:220   free; locks held: {}; thread: ; exp: matches
    src/util.c:32   free; locks held: {}; thread: ; exp: ptr
C051  (alloc@sid:4760)[?].start
    /usr/include/x86_64-linux-gnu/bits/stdio.h:120   write; locks held: {}; thread: ; exp: (char ** __restrict  )__lineptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   write; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdio.h:120   read; locks held: {}; thread: ; exp: (char ** __restrict  )__lineptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   read; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   call; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   spawn; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    src/print.c:75   write; locks held: {}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/print.c:75   write; locks held: {print_mtx}; thread: ; exp: & *(print_context.context_prev_lines + print_context.last_prev_line)
    src/search.c:102   write; locks held: {}; thread: ; exp: & (matches + matches_len)->start
    src/search.c:128   write; locks held: {}; thread: ; exp: & (matches + matches_len)->start
    src/search.c:160   write; locks held: {}; thread: ; exp: & (matches + matches_len)->start
    src/util.c:277   write; locks held: {}; thread: ; exp: & (matches + inverted_match_count)->start
    src/util.c:285   write; locks held: {}; thread: ; exp: & (matches + inverted_match_count)->start
    src/ignore.c:175   read; locks held: {}; thread: ; exp: (char const   * __restrict  )path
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
    src/print.c:176   read; locks held: {print_mtx}; thread: ; exp: & (matches + cur_match)->start
    src/print.c:195   read; locks held: {print_mtx}; thread: ; exp: & *(print_context.context_prev_lines + print_context.prev_line)
    src/print.c:200   read; locks held: {print_mtx}; thread: ; exp: & *(print_context.context_prev_lines + print_context.prev_line)
    src/print.c:228   read; locks held: {print_mtx}; thread: ; exp: & (matches + print_context.last_printed_match)->start
    src/print.c:229   read; locks held: {print_mtx}; thread: ; exp: & (matches + print_context.last_printed_match)->start
    src/print.c:278   read; locks held: {print_mtx}; thread: ; exp: & (matches + print_context.last_printed_match)->start
    src/print.c:348   read; locks held: {print_mtx}; thread: ; exp: & (matches + last_printed_match)->start
    src/print.c:349   read; locks held: {print_mtx}; thread: ; exp: & (matches + last_printed_match)->start
    src/options.c:777   read; locks held: {}; thread: ; exp: & *(argv + 0)
    src/options.c:782   read; locks held: {}; thread: ; exp: & *(argv + 0)
    src/options.c:813   read; locks held: {}; thread: ; exp: & *(argv + i)
    src/search.c:103   read; locks held: {}; thread: ; exp: & (matches + matches_len)->start
    src/search.c:105   read; locks held: {}; thread: ; exp: & (matches + matches_len)->start
    src/util.c:64   read; locks held: {}; thread: ; exp: & *(strs + i)
    src/util.c:273   read; locks held: {}; thread: ; exp: & *(matches + match_read_index)
    src/util.c:301   read; locks held: {}; thread: ; exp: & (matches + i)->start
    src/util.c:431   read; locks held: {}; thread: ; exp: & *(haystack + mid)
    src/print.c:64   free; locks held: {}; thread: ; exp: print_context.context_prev_lines
    src/options.c:724   free; locks held: {}; thread: ; exp: gitconfig_res
    src/util.c:66   free; locks held: {}; thread: ; exp: strs
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:296   write; locks held: {}; thread: ; exp: (void * __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   write; locks held: {}; thread: ; exp: __dest
    src/ignore.c:165   write; locks held: {}; thread: ; exp: & *(patterns + i)
    src/ignore.c:167   write; locks held: {}; thread: ; exp: & *(patterns + i)
    src/options.c:710   write; locks held: {}; thread: ; exp: & *(gitconfig_res + buf_len)
    src/options.c:831   write; locks held: {}; thread: ; exp: & *(base_path + base_path_len)
    src/options.c:832   write; locks held: {}; thread: ; exp: & *(base_path + (base_path_len + 1))
    src/lang.c:170   write; locks held: {}; thread: ; exp: & *(regex + tmp___2)
    src/lang.c:178   write; locks held: {}; thread: ; exp: & *(regex + tmp___3)
    src/lang.c:179   write; locks held: {}; thread: ; exp: & *(regex + tmp___4)
    src/lang.c:180   write; locks held: {}; thread: ; exp: & *(regex + tmp___5)
    src/util.c:261   write; locks held: {}; thread: ; exp: & (matches + 0)->start
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:291   read; locks held: {}; thread: ; exp: __ptr
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    src/ignore.c:162   read; locks held: {}; thread: ; exp: & *(patterns + (i - 1))
    src/ignore.c:165   read; locks held: {}; thread: ; exp: & *(patterns + (i - 1))
    src/util.c:32   read; locks held: {}; thread: ; exp: ptr
    src/util.c:254   read; locks held: {}; thread: ; exp: & *(matches + 0)
    src/util.c:320   read; locks held: {}; thread: ; exp: (char const   *)q
    src/options.c:636   free; locks held: {}; thread: ; exp: lang_regex
    src/options.c:712   free; locks held: {}; thread: ; exp: gitconfig_res
    src/search.c:220   free; locks held: {}; thread: ; exp: matches
    src/util.c:32   free; locks held: {}; thread: ; exp: ptr
C052  (alloc@sid:4767)[?]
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
    src/options.c:819   write; locks held: {}; thread: ; exp: & *(*paths + i)
    src/options.c:835   write; locks held: {}; thread: ; exp: & *(*base_paths + i)
    src/options.c:852   write; locks held: {}; thread: ; exp: & *(*paths + i)
    src/options.c:853   write; locks held: {}; thread: ; exp: & *(*base_paths + i)
    src/main.c:184   read; locks held: {}; thread: ; exp: & *(paths + i)
    src/main.c:185   read; locks held: {}; thread: ; exp: & *(paths + i)
    src/main.c:193   read; locks held: {}; thread: ; exp: & *(paths + i)
    src/main.c:194   read; locks held: {}; thread: ; exp: & *(paths + i)
    src/main.c:197   read; locks held: {}; thread: ; exp: & *(base_paths + i)
    src/main.c:197   read; locks held: {}; thread: ; exp: & *(paths + i)
    src/main.c:230   read; locks held: {}; thread: ; exp: & *(paths + i)
    src/main.c:231   read; locks held: {}; thread: ; exp: & *(paths + i)
    src/main.c:232   read; locks held: {}; thread: ; exp: & *(base_paths + i)
    src/main.c:229   free; locks held: {}; thread: ; exp: workers
    src/main.c:234   free; locks held: {}; thread: ; exp: base_paths
    src/main.c:235   free; locks held: {}; thread: ; exp: paths
C053  (alloc@sid:4767)[?].id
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
    src/options.c:819   write; locks held: {}; thread: ; exp: & *(*paths + i)
    src/options.c:835   write; locks held: {}; thread: ; exp: & *(*base_paths + i)
    src/options.c:852   write; locks held: {}; thread: ; exp: & *(*paths + i)
    src/options.c:853   write; locks held: {}; thread: ; exp: & *(*base_paths + i)
    src/main.c:150   write; locks held: {}; thread: ; exp: & (workers + i)->id
    src/search.c:446   read; locks held: {}; thread: ; exp: & *((int *)i)
    src/main.c:184   read; locks held: {}; thread: ; exp: & *(paths + i)
    src/main.c:185   read; locks held: {}; thread: ; exp: & *(paths + i)
    src/main.c:193   read; locks held: {}; thread: ; exp: & *(paths + i)
    src/main.c:194   read; locks held: {}; thread: ; exp: & *(paths + i)
    src/main.c:197   read; locks held: {}; thread: ; exp: & *(base_paths + i)
    src/main.c:197   read; locks held: {}; thread: ; exp: & *(paths + i)
    src/main.c:230   read; locks held: {}; thread: ; exp: & *(paths + i)
    src/main.c:231   read; locks held: {}; thread: ; exp: & *(paths + i)
    src/main.c:232   read; locks held: {}; thread: ; exp: & *(base_paths + i)
    src/main.c:229   free; locks held: {}; thread: ; exp: workers
    src/main.c:234   free; locks held: {}; thread: ; exp: base_paths
    src/main.c:235   free; locks held: {}; thread: ; exp: paths
C054  (alloc@sid:4767)[?].thread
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
    src/options.c:819   write; locks held: {}; thread: ; exp: & *(*paths + i)
    src/options.c:835   write; locks held: {}; thread: ; exp: & *(*base_paths + i)
    src/options.c:852   write; locks held: {}; thread: ; exp: & *(*paths + i)
    src/options.c:853   write; locks held: {}; thread: ; exp: & *(*base_paths + i)
    src/main.c:151   write; locks held: {}; thread: ; exp: (pthread_t * __restrict  )(& (workers + i)->thread)
    src/main.c:151   write; locks held: {}; thread: ; exp: & *((pthread_t * __restrict  )(& (workers + i)->thread))
    src/main.c:164   read; locks held: {}; thread: ; exp: & (workers + i)->thread
    src/main.c:184   read; locks held: {}; thread: ; exp: & *(paths + i)
    src/main.c:185   read; locks held: {}; thread: ; exp: & *(paths + i)
    src/main.c:193   read; locks held: {}; thread: ; exp: & *(paths + i)
    src/main.c:194   read; locks held: {}; thread: ; exp: & *(paths + i)
    src/main.c:197   read; locks held: {}; thread: ; exp: & *(base_paths + i)
    src/main.c:197   read; locks held: {}; thread: ; exp: & *(paths + i)
    src/main.c:205   read; locks held: {}; thread: ; exp: & (workers + i)->thread
    src/main.c:230   read; locks held: {}; thread: ; exp: & *(paths + i)
    src/main.c:231   read; locks held: {}; thread: ; exp: & *(paths + i)
    src/main.c:232   read; locks held: {}; thread: ; exp: & *(base_paths + i)
    src/main.c:229   free; locks held: {}; thread: ; exp: workers
    src/main.c:234   free; locks held: {}; thread: ; exp: base_paths
    src/main.c:235   free; locks held: {}; thread: ; exp: paths
C055  (alloc@sid:6227)
    src/zfile.c:398   free; locks held: {}; thread: ; exp: cookie
    src/zfile.c:196   free; locks held: {}; thread: ; exp: cookie
C056  (alloc@sid:6227).actual_len
    src/zfile.c:85   write; locks held: {}; thread: ; exp: & cookie->actual_len
    src/zfile.c:326   write; locks held: {}; thread: ; exp: & cookie->actual_len
    src/zfile.c:326   read; locks held: {}; thread: ; exp: & cookie->actual_len
    src/zfile.c:398   free; locks held: {}; thread: ; exp: cookie
    src/zfile.c:85   write; locks held: {}; thread: ; exp: & cookie->actual_len
    src/zfile.c:196   free; locks held: {}; thread: ; exp: cookie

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
