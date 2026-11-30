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
C033  (alloc@sid:4753).names_len
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    src/ignore.c:154   write; locks held: {}; thread: ; exp: & *patterns_len
    src/ignore.c:43   read; locks held: {}; thread: ; exp: & ig->names_len
    src/ignore.c:88   read; locks held: {}; thread: ; exp: & ig->names_len
    src/ignore.c:154   read; locks held: {}; thread: ; exp: & *patterns_len
    src/ignore.c:159   read; locks held: {}; thread: ; exp: & *patterns_len
    src/ignore.c:161   read; locks held: {}; thread: ; exp: & *patterns_len
    src/ignore.c:215   read; locks held: {}; thread: ; exp: & ig->names_len
    src/ignore.c:231   read; locks held: {}; thread: ; exp: & ig->names_len
    src/ignore.c:245   read; locks held: {}; thread: ; exp: & ig->names_len
    src/search.c:117   read; locks held: {}; thread: ; exp: buf
    src/util.c:49   read; locks held: {}; thread: ; exp: s
    src/util.c:349   read; locks held: {}; thread: ; exp: (char const   *)buf
    src/decompress.c:262   read; locks held: {}; thread: ; exp: (void const   *)buf_c
    src/decompress.c:270   read; locks held: {}; thread: ; exp: (void const   *)buf_c
    src/ignore.c:96   free; locks held: {}; thread: ; exp: ig
    src/search.c:435   free; locks held: {}; thread: ; exp: buf
    src/search.c:468   free; locks held: {}; thread: ; exp: queue_item
    src/main.c:237   free; locks held: {}; thread: ; exp: find_skip_lookup
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   write; locks held: {}; thread: ; exp: __dest
    src/ignore.c:51   write; locks held: {}; thread: ; exp: & ig->names_len
    src/ignore.c:154   write; locks held: {}; thread: ; exp: & *patterns_len
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    src/ignore.c:43   read; locks held: {}; thread: ; exp: & ig->names_len
    src/ignore.c:88   read; locks held: {}; thread: ; exp: & ig->names_len
    src/ignore.c:154   read; locks held: {}; thread: ; exp: & *patterns_len
    src/ignore.c:159   read; locks held: {}; thread: ; exp: & *patterns_len
    src/ignore.c:161   read; locks held: {}; thread: ; exp: & *patterns_len
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:39   read; locks held: {}; thread: ; exp: (void *)__resolved
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    src/options.c:382   read; locks held: {}; thread: ; exp: (struct option  const  *)longopts
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 0)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 0)
    src/util.c:32   read; locks held: {}; thread: ; exp: ptr
    src/util.c:320   read; locks held: {}; thread: ; exp: (char const   *)q
    src/util.c:349   read; locks held: {}; thread: ; exp: (char const   *)buf
    src/ignore.c:96   free; locks held: {}; thread: ; exp: ig
    src/options.c:632   free; locks held: {}; thread: ; exp: extensions
    src/options.c:634   free; locks held: {}; thread: ; exp: ext_index
    src/options.c:636   free; locks held: {}; thread: ; exp: lang_regex
    src/options.c:638   free; locks held: {}; thread: ; exp: longopts
    src/search.c:220   free; locks held: {}; thread: ; exp: matches
    src/util.c:32   free; locks held: {}; thread: ; exp: ptr
    src/main.c:234   free; locks held: {}; thread: ; exp: base_paths
    src/main.c:235   free; locks held: {}; thread: ; exp: paths
C034  (alloc@sid:4753).next
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    src/search.c:651   write; locks held: {work_queue_mtx}; thread: ; exp: & work_queue_tail->next
    src/search.c:117   read; locks held: {}; thread: ; exp: buf
    src/search.c:460   read; locks held: {work_queue_mtx}; thread: ; exp: & work_queue->next
    src/util.c:49   read; locks held: {}; thread: ; exp: s
    src/util.c:349   read; locks held: {}; thread: ; exp: (char const   *)buf
    src/decompress.c:262   read; locks held: {}; thread: ; exp: (void const   *)buf_c
    src/decompress.c:270   read; locks held: {}; thread: ; exp: (void const   *)buf_c
    src/ignore.c:96   free; locks held: {}; thread: ; exp: ig
    src/search.c:435   free; locks held: {}; thread: ; exp: buf
    src/search.c:468   free; locks held: {}; thread: ; exp: queue_item
    src/main.c:237   free; locks held: {}; thread: ; exp: find_skip_lookup
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    src/search.c:646   write; locks held: {}; thread: ; exp: & queue_item->next
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:39   read; locks held: {}; thread: ; exp: (void *)__resolved
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    src/options.c:382   read; locks held: {}; thread: ; exp: (struct option  const  *)longopts
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 0)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 0)
    src/util.c:32   read; locks held: {}; thread: ; exp: ptr
    src/util.c:320   read; locks held: {}; thread: ; exp: (char const   *)q
    src/util.c:349   read; locks held: {}; thread: ; exp: (char const   *)buf
    src/ignore.c:96   free; locks held: {}; thread: ; exp: ig
    src/options.c:632   free; locks held: {}; thread: ; exp: extensions
    src/options.c:634   free; locks held: {}; thread: ; exp: ext_index
    src/options.c:636   free; locks held: {}; thread: ; exp: lang_regex
    src/options.c:638   free; locks held: {}; thread: ; exp: longopts
    src/search.c:220   free; locks held: {}; thread: ; exp: matches
    src/util.c:32   free; locks held: {}; thread: ; exp: ptr
    src/main.c:234   free; locks held: {}; thread: ; exp: base_paths
    src/main.c:235   free; locks held: {}; thread: ; exp: paths
C035  (alloc@sid:4753).parent
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    src/ignore.c:63   read; locks held: {}; thread: ; exp: & parent->parent
    src/ignore.c:64   read; locks held: {}; thread: ; exp: & parent->parent
    src/ignore.c:378   read; locks held: {}; thread: ; exp: & ig->parent
    src/search.c:117   read; locks held: {}; thread: ; exp: buf
    src/util.c:49   read; locks held: {}; thread: ; exp: s
    src/util.c:349   read; locks held: {}; thread: ; exp: (char const   *)buf
    src/decompress.c:262   read; locks held: {}; thread: ; exp: (void const   *)buf_c
    src/decompress.c:270   read; locks held: {}; thread: ; exp: (void const   *)buf_c
    src/ignore.c:96   free; locks held: {}; thread: ; exp: ig
    src/search.c:435   free; locks held: {}; thread: ; exp: buf
    src/search.c:468   free; locks held: {}; thread: ; exp: queue_item
    src/main.c:237   free; locks held: {}; thread: ; exp: find_skip_lookup
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   write; locks held: {}; thread: ; exp: __dest
    src/ignore.c:64   write; locks held: {}; thread: ; exp: & ig->parent
    src/ignore.c:66   write; locks held: {}; thread: ; exp: & ig->parent
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    src/ignore.c:63   read; locks held: {}; thread: ; exp: & parent->parent
    src/ignore.c:64   read; locks held: {}; thread: ; exp: & parent->parent
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:39   read; locks held: {}; thread: ; exp: (void *)__resolved
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    src/options.c:382   read; locks held: {}; thread: ; exp: (struct option  const  *)longopts
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 0)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 0)
    src/util.c:32   read; locks held: {}; thread: ; exp: ptr
    src/util.c:320   read; locks held: {}; thread: ; exp: (char const   *)q
    src/util.c:349   read; locks held: {}; thread: ; exp: (char const   *)buf
    src/ignore.c:96   free; locks held: {}; thread: ; exp: ig
    src/options.c:632   free; locks held: {}; thread: ; exp: extensions
    src/options.c:634   free; locks held: {}; thread: ; exp: ext_index
    src/options.c:636   free; locks held: {}; thread: ; exp: lang_regex
    src/options.c:638   free; locks held: {}; thread: ; exp: longopts
    src/search.c:220   free; locks held: {}; thread: ; exp: matches
    src/util.c:32   free; locks held: {}; thread: ; exp: ptr
    src/main.c:234   free; locks held: {}; thread: ; exp: base_paths
    src/main.c:235   free; locks held: {}; thread: ; exp: paths
C036  (alloc@sid:4753).path
    /usr/include/x86_64-linux-gnu/bits/stdio.h:120   write; locks held: {}; thread: ; exp: (char ** __restrict  )__lineptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   write; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdio.h:120   read; locks held: {}; thread: ; exp: (char ** __restrict  )__lineptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   read; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   call; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:218   spawn; locks held: {}; thread: ; exp: (char ** __restrict  )__ptr
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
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
    src/search.c:117   read; locks held: {}; thread: ; exp: buf
    src/search.c:466   read; locks held: {}; thread: ; exp: & queue_item->path
    src/search.c:467   read; locks held: {}; thread: ; exp: & queue_item->path
    src/util.c:49   read; locks held: {}; thread: ; exp: s
    src/util.c:64   read; locks held: {}; thread: ; exp: & *(strs + i)
    src/util.c:349   read; locks held: {}; thread: ; exp: (char const   *)buf
    src/util.c:431   read; locks held: {}; thread: ; exp: & *(haystack + mid)
    src/decompress.c:262   read; locks held: {}; thread: ; exp: (void const   *)buf_c
    src/decompress.c:270   read; locks held: {}; thread: ; exp: (void const   *)buf_c
    src/ignore.c:96   free; locks held: {}; thread: ; exp: ig
    src/print.c:64   free; locks held: {}; thread: ; exp: print_context.context_prev_lines
    src/search.c:435   free; locks held: {}; thread: ; exp: buf
    src/search.c:468   free; locks held: {}; thread: ; exp: queue_item
    src/util.c:66   free; locks held: {}; thread: ; exp: strs
    src/main.c:237   free; locks held: {}; thread: ; exp: find_skip_lookup
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    src/search.c:645   write; locks held: {}; thread: ; exp: & queue_item->path
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:39   read; locks held: {}; thread: ; exp: (void *)__resolved
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    src/options.c:382   read; locks held: {}; thread: ; exp: (struct option  const  *)longopts
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 0)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 0)
    src/util.c:32   read; locks held: {}; thread: ; exp: ptr
    src/util.c:320   read; locks held: {}; thread: ; exp: (char const   *)q
    src/util.c:349   read; locks held: {}; thread: ; exp: (char const   *)buf
    src/ignore.c:96   free; locks held: {}; thread: ; exp: ig
    src/options.c:632   free; locks held: {}; thread: ; exp: extensions
    src/options.c:634   free; locks held: {}; thread: ; exp: ext_index
    src/options.c:636   free; locks held: {}; thread: ; exp: lang_regex
    src/options.c:638   free; locks held: {}; thread: ; exp: longopts
    src/search.c:220   free; locks held: {}; thread: ; exp: matches
    src/util.c:32   free; locks held: {}; thread: ; exp: ptr
    src/main.c:234   free; locks held: {}; thread: ; exp: base_paths
    src/main.c:235   free; locks held: {}; thread: ; exp: paths
C037  (alloc@sid:4753).regexes
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    src/ignore.c:159   write; locks held: {}; thread: ; exp: & *patterns_p
    src/ignore.c:90   read; locks held: {}; thread: ; exp: & ig->regexes
    src/ignore.c:159   read; locks held: {}; thread: ; exp: & *patterns_p
    src/ignore.c:278   read; locks held: {}; thread: ; exp: & ig->regexes
    src/ignore.c:279   read; locks held: {}; thread: ; exp: & ig->regexes
    src/ignore.c:283   read; locks held: {}; thread: ; exp: & ig->regexes
    src/search.c:117   read; locks held: {}; thread: ; exp: buf
    src/util.c:49   read; locks held: {}; thread: ; exp: s
    src/util.c:349   read; locks held: {}; thread: ; exp: (char const   *)buf
    src/decompress.c:262   read; locks held: {}; thread: ; exp: (void const   *)buf_c
    src/decompress.c:270   read; locks held: {}; thread: ; exp: (void const   *)buf_c
    src/ignore.c:96   free; locks held: {}; thread: ; exp: ig
    src/search.c:435   free; locks held: {}; thread: ; exp: buf
    src/search.c:468   free; locks held: {}; thread: ; exp: queue_item
    src/main.c:237   free; locks held: {}; thread: ; exp: find_skip_lookup
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   write; locks held: {}; thread: ; exp: __dest
    src/ignore.c:54   write; locks held: {}; thread: ; exp: & ig->regexes
    src/ignore.c:159   write; locks held: {}; thread: ; exp: & *patterns_p
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    src/ignore.c:90   read; locks held: {}; thread: ; exp: & ig->regexes
    src/ignore.c:159   read; locks held: {}; thread: ; exp: & *patterns_p
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:39   read; locks held: {}; thread: ; exp: (void *)__resolved
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    src/options.c:382   read; locks held: {}; thread: ; exp: (struct option  const  *)longopts
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 0)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 0)
    src/util.c:32   read; locks held: {}; thread: ; exp: ptr
    src/util.c:320   read; locks held: {}; thread: ; exp: (char const   *)q
    src/util.c:349   read; locks held: {}; thread: ; exp: (char const   *)buf
    src/ignore.c:96   free; locks held: {}; thread: ; exp: ig
    src/options.c:632   free; locks held: {}; thread: ; exp: extensions
    src/options.c:634   free; locks held: {}; thread: ; exp: ext_index
    src/options.c:636   free; locks held: {}; thread: ; exp: lang_regex
    src/options.c:638   free; locks held: {}; thread: ; exp: longopts
    src/search.c:220   free; locks held: {}; thread: ; exp: matches
    src/util.c:32   free; locks held: {}; thread: ; exp: ptr
    src/main.c:234   free; locks held: {}; thread: ; exp: base_paths
    src/main.c:235   free; locks held: {}; thread: ; exp: paths
C038  (alloc@sid:4753).regexes_len
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    src/ignore.c:154   write; locks held: {}; thread: ; exp: & *patterns_len
    src/ignore.c:43   read; locks held: {}; thread: ; exp: & ig->regexes_len
    src/ignore.c:90   read; locks held: {}; thread: ; exp: & ig->regexes_len
    src/ignore.c:154   read; locks held: {}; thread: ; exp: & *patterns_len
    src/ignore.c:159   read; locks held: {}; thread: ; exp: & *patterns_len
    src/ignore.c:161   read; locks held: {}; thread: ; exp: & *patterns_len
    src/ignore.c:277   read; locks held: {}; thread: ; exp: & ig->regexes_len
    src/search.c:117   read; locks held: {}; thread: ; exp: buf
    src/util.c:49   read; locks held: {}; thread: ; exp: s
    src/util.c:349   read; locks held: {}; thread: ; exp: (char const   *)buf
    src/decompress.c:262   read; locks held: {}; thread: ; exp: (void const   *)buf_c
    src/decompress.c:270   read; locks held: {}; thread: ; exp: (void const   *)buf_c
    src/ignore.c:96   free; locks held: {}; thread: ; exp: ig
    src/search.c:435   free; locks held: {}; thread: ; exp: buf
    src/search.c:468   free; locks held: {}; thread: ; exp: queue_item
    src/main.c:237   free; locks held: {}; thread: ; exp: find_skip_lookup
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   write; locks held: {}; thread: ; exp: __dest
    src/ignore.c:55   write; locks held: {}; thread: ; exp: & ig->regexes_len
    src/ignore.c:154   write; locks held: {}; thread: ; exp: & *patterns_len
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    src/ignore.c:43   read; locks held: {}; thread: ; exp: & ig->regexes_len
    src/ignore.c:90   read; locks held: {}; thread: ; exp: & ig->regexes_len
    src/ignore.c:154   read; locks held: {}; thread: ; exp: & *patterns_len
    src/ignore.c:159   read; locks held: {}; thread: ; exp: & *patterns_len
    src/ignore.c:161   read; locks held: {}; thread: ; exp: & *patterns_len
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:39   read; locks held: {}; thread: ; exp: (void *)__resolved
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    src/options.c:382   read; locks held: {}; thread: ; exp: (struct option  const  *)longopts
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 0)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 0)
    src/util.c:32   read; locks held: {}; thread: ; exp: ptr
    src/util.c:320   read; locks held: {}; thread: ; exp: (char const   *)q
    src/util.c:349   read; locks held: {}; thread: ; exp: (char const   *)buf
    src/ignore.c:96   free; locks held: {}; thread: ; exp: ig
    src/options.c:632   free; locks held: {}; thread: ; exp: extensions
    src/options.c:634   free; locks held: {}; thread: ; exp: ext_index
    src/options.c:636   free; locks held: {}; thread: ; exp: lang_regex
    src/options.c:638   free; locks held: {}; thread: ; exp: longopts
    src/search.c:220   free; locks held: {}; thread: ; exp: matches
    src/util.c:32   free; locks held: {}; thread: ; exp: ptr
    src/main.c:234   free; locks held: {}; thread: ; exp: base_paths
    src/main.c:235   free; locks held: {}; thread: ; exp: paths
C039  (alloc@sid:4753).slash_names
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    src/ignore.c:159   write; locks held: {}; thread: ; exp: & *patterns_p
    src/ignore.c:89   read; locks held: {}; thread: ; exp: & ig->slash_names
    src/ignore.c:159   read; locks held: {}; thread: ; exp: & *patterns_p
    src/ignore.c:238   read; locks held: {}; thread: ; exp: & ig->slash_names
    src/ignore.c:240   read; locks held: {}; thread: ; exp: & ig->slash_names
    src/search.c:117   read; locks held: {}; thread: ; exp: buf
    src/util.c:49   read; locks held: {}; thread: ; exp: s
    src/util.c:349   read; locks held: {}; thread: ; exp: (char const   *)buf
    src/decompress.c:262   read; locks held: {}; thread: ; exp: (void const   *)buf_c
    src/decompress.c:270   read; locks held: {}; thread: ; exp: (void const   *)buf_c
    src/ignore.c:96   free; locks held: {}; thread: ; exp: ig
    src/search.c:435   free; locks held: {}; thread: ; exp: buf
    src/search.c:468   free; locks held: {}; thread: ; exp: queue_item
    src/main.c:237   free; locks held: {}; thread: ; exp: find_skip_lookup
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   write; locks held: {}; thread: ; exp: __dest
    src/ignore.c:52   write; locks held: {}; thread: ; exp: & ig->slash_names
    src/ignore.c:159   write; locks held: {}; thread: ; exp: & *patterns_p
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    src/ignore.c:89   read; locks held: {}; thread: ; exp: & ig->slash_names
    src/ignore.c:159   read; locks held: {}; thread: ; exp: & *patterns_p
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:39   read; locks held: {}; thread: ; exp: (void *)__resolved
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    src/options.c:382   read; locks held: {}; thread: ; exp: (struct option  const  *)longopts
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 0)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 0)
    src/util.c:32   read; locks held: {}; thread: ; exp: ptr
    src/util.c:320   read; locks held: {}; thread: ; exp: (char const   *)q
    src/util.c:349   read; locks held: {}; thread: ; exp: (char const   *)buf
    src/ignore.c:96   free; locks held: {}; thread: ; exp: ig
    src/options.c:632   free; locks held: {}; thread: ; exp: extensions
    src/options.c:634   free; locks held: {}; thread: ; exp: ext_index
    src/options.c:636   free; locks held: {}; thread: ; exp: lang_regex
    src/options.c:638   free; locks held: {}; thread: ; exp: longopts
    src/search.c:220   free; locks held: {}; thread: ; exp: matches
    src/util.c:32   free; locks held: {}; thread: ; exp: ptr
    src/main.c:234   free; locks held: {}; thread: ; exp: base_paths
    src/main.c:235   free; locks held: {}; thread: ; exp: paths
C040  (alloc@sid:4753).slash_names_len
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    src/ignore.c:154   write; locks held: {}; thread: ; exp: & *patterns_len
    src/ignore.c:43   read; locks held: {}; thread: ; exp: & ig->slash_names_len
    src/ignore.c:89   read; locks held: {}; thread: ; exp: & ig->slash_names_len
    src/ignore.c:154   read; locks held: {}; thread: ; exp: & *patterns_len
    src/ignore.c:159   read; locks held: {}; thread: ; exp: & *patterns_len
    src/ignore.c:161   read; locks held: {}; thread: ; exp: & *patterns_len
    src/ignore.c:238   read; locks held: {}; thread: ; exp: & ig->slash_names_len
    src/search.c:117   read; locks held: {}; thread: ; exp: buf
    src/util.c:49   read; locks held: {}; thread: ; exp: s
    src/util.c:349   read; locks held: {}; thread: ; exp: (char const   *)buf
    src/decompress.c:262   read; locks held: {}; thread: ; exp: (void const   *)buf_c
    src/decompress.c:270   read; locks held: {}; thread: ; exp: (void const   *)buf_c
    src/ignore.c:96   free; locks held: {}; thread: ; exp: ig
    src/search.c:435   free; locks held: {}; thread: ; exp: buf
    src/search.c:468   free; locks held: {}; thread: ; exp: queue_item
    src/main.c:237   free; locks held: {}; thread: ; exp: find_skip_lookup
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   write; locks held: {}; thread: ; exp: __dest
    src/ignore.c:53   write; locks held: {}; thread: ; exp: & ig->slash_names_len
    src/ignore.c:154   write; locks held: {}; thread: ; exp: & *patterns_len
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    src/ignore.c:43   read; locks held: {}; thread: ; exp: & ig->slash_names_len
    src/ignore.c:89   read; locks held: {}; thread: ; exp: & ig->slash_names_len
    src/ignore.c:154   read; locks held: {}; thread: ; exp: & *patterns_len
    src/ignore.c:159   read; locks held: {}; thread: ; exp: & *patterns_len
    src/ignore.c:161   read; locks held: {}; thread: ; exp: & *patterns_len
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:39   read; locks held: {}; thread: ; exp: (void *)__resolved
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    src/options.c:382   read; locks held: {}; thread: ; exp: (struct option  const  *)longopts
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 0)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 0)
    src/util.c:32   read; locks held: {}; thread: ; exp: ptr
    src/util.c:320   read; locks held: {}; thread: ; exp: (char const   *)q
    src/util.c:349   read; locks held: {}; thread: ; exp: (char const   *)buf
    src/ignore.c:96   free; locks held: {}; thread: ; exp: ig
    src/options.c:632   free; locks held: {}; thread: ; exp: extensions
    src/options.c:634   free; locks held: {}; thread: ; exp: ext_index
    src/options.c:636   free; locks held: {}; thread: ; exp: lang_regex
    src/options.c:638   free; locks held: {}; thread: ; exp: longopts
    src/search.c:220   free; locks held: {}; thread: ; exp: matches
    src/util.c:32   free; locks held: {}; thread: ; exp: ptr
    src/main.c:234   free; locks held: {}; thread: ; exp: base_paths
    src/main.c:235   free; locks held: {}; thread: ; exp: paths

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
