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
C025  (alloc@sid:4753).hh.next
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    src/search.c:500   write; locks held: {}; thread: ; exp: & ((symhash->hh.tbl)->tail)->next
    src/search.c:521   write; locks held: {}; thread: ; exp: & ((UT_hash_handle *)((ptrdiff_t )item_found->hh.prev + (symhash->hh.tbl)->hho))->next
    src/search.c:117   read; locks held: {}; thread: ; exp: buf
    src/search.c:521   read; locks held: {}; thread: ; exp: & _hd_hh_del->next
    src/search.c:521   read; locks held: {}; thread: ; exp: & _hd_hh_del->next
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
    src/search.c:500   write; locks held: {}; thread: ; exp: & new_item->hh.next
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
C026  (alloc@sid:4753).hh.prev
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    src/search.c:500   write; locks held: {}; thread: ; exp: & symhash->hh.prev
    src/search.c:521   write; locks held: {}; thread: ; exp: & ((UT_hash_handle *)((ptrdiff_t )_hd_hh_del->next + (symhash->hh.tbl)->hho))->prev
    src/search.c:117   read; locks held: {}; thread: ; exp: buf
    src/search.c:521   read; locks held: {}; thread: ; exp: & _hd_hh_del->prev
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
    src/search.c:500   write; locks held: {}; thread: ; exp: & new_item->hh.prev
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
C027  (alloc@sid:4753).hh.tbl
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    src/search.c:500   write; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:117   read; locks held: {}; thread: ; exp: buf
    src/search.c:493   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:493   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:493   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:493   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:515   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:515   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:515   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:515   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:521   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:521   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:521   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:521   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:521   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:521   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:521   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:521   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:521   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:521   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
    src/search.c:521   read; locks held: {}; thread: ; exp: & symhash->hh.tbl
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
    src/search.c:500   write; locks held: {}; thread: ; exp: & new_item->hh.tbl
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:39   read; locks held: {}; thread: ; exp: (void *)__resolved
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    src/options.c:382   read; locks held: {}; thread: ; exp: (struct option  const  *)longopts
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 0)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 0)
    src/search.c:500   read; locks held: {}; thread: ; exp: & new_item->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & new_item->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & new_item->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & new_item->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & new_item->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & new_item->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & new_item->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & new_item->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & new_item->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & new_item->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & new_item->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & new_item->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & new_item->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & new_item->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & new_item->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & new_item->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & new_item->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & new_item->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & new_item->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & new_item->hh.tbl
    src/search.c:500   read; locks held: {}; thread: ; exp: & new_item->hh.tbl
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
C028  (alloc@sid:4753).invert_regexes
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    src/ignore.c:159   write; locks held: {}; thread: ; exp: & *patterns_p
    src/ignore.c:91   read; locks held: {}; thread: ; exp: & ig->invert_regexes
    src/ignore.c:159   read; locks held: {}; thread: ; exp: & *patterns_p
    src/ignore.c:269   read; locks held: {}; thread: ; exp: & ig->invert_regexes
    src/ignore.c:270   read; locks held: {}; thread: ; exp: & ig->invert_regexes
    src/ignore.c:274   read; locks held: {}; thread: ; exp: & ig->invert_regexes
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
    src/ignore.c:56   write; locks held: {}; thread: ; exp: & ig->invert_regexes
    src/ignore.c:159   write; locks held: {}; thread: ; exp: & *patterns_p
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    src/ignore.c:91   read; locks held: {}; thread: ; exp: & ig->invert_regexes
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
C029  (alloc@sid:4753).invert_regexes_len
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    src/ignore.c:154   write; locks held: {}; thread: ; exp: & *patterns_len
    src/ignore.c:91   read; locks held: {}; thread: ; exp: & ig->invert_regexes_len
    src/ignore.c:154   read; locks held: {}; thread: ; exp: & *patterns_len
    src/ignore.c:159   read; locks held: {}; thread: ; exp: & *patterns_len
    src/ignore.c:161   read; locks held: {}; thread: ; exp: & *patterns_len
    src/ignore.c:268   read; locks held: {}; thread: ; exp: & ig->invert_regexes_len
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
    src/ignore.c:57   write; locks held: {}; thread: ; exp: & ig->invert_regexes_len
    src/ignore.c:154   write; locks held: {}; thread: ; exp: & *patterns_len
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    src/ignore.c:91   read; locks held: {}; thread: ; exp: & ig->invert_regexes_len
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
C030  (alloc@sid:4753).key
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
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
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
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
C031  (alloc@sid:4753).key[?]
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    src/ignore.c:96   free; locks held: {}; thread: ; exp: ig
    src/search.c:435   free; locks held: {}; thread: ; exp: buf
    src/search.c:468   free; locks held: {}; thread: ; exp: queue_item
    src/main.c:237   free; locks held: {}; thread: ; exp: find_skip_lookup
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 0)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 1)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 2)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 3)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 4)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 5)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 6)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 7)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 8)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 9)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 10)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 11)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 10)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 9)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 8)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 7)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 6)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 5)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 4)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 3)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 2)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 1)
    src/search.c:500   read; locks held: {}; thread: ; exp: & *(_hj_key___0 + 0)
    src/ignore.c:96   free; locks held: {}; thread: ; exp: ig
    src/options.c:632   free; locks held: {}; thread: ; exp: extensions
    src/options.c:634   free; locks held: {}; thread: ; exp: ext_index
    src/options.c:636   free; locks held: {}; thread: ; exp: lang_regex
    src/options.c:638   free; locks held: {}; thread: ; exp: longopts
    src/search.c:220   free; locks held: {}; thread: ; exp: matches
    src/util.c:32   free; locks held: {}; thread: ; exp: ptr
    src/main.c:234   free; locks held: {}; thread: ; exp: base_paths
    src/main.c:235   free; locks held: {}; thread: ; exp: paths
C032  (alloc@sid:4753).names
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   write; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   read; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   call; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:42   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    /usr/include/x86_64-linux-gnu/bits/stdlib.h:48   spawn; locks held: {}; thread: ; exp: (char * __restrict  )__resolved
    src/ignore.c:159   write; locks held: {}; thread: ; exp: & *patterns_p
    src/ignore.c:88   read; locks held: {}; thread: ; exp: & ig->names
    src/ignore.c:159   read; locks held: {}; thread: ; exp: & *patterns_p
    src/ignore.c:215   read; locks held: {}; thread: ; exp: & ig->names
    src/ignore.c:217   read; locks held: {}; thread: ; exp: & ig->names
    src/ignore.c:231   read; locks held: {}; thread: ; exp: & ig->names
    src/ignore.c:233   read; locks held: {}; thread: ; exp: & ig->names
    src/ignore.c:246   read; locks held: {}; thread: ; exp: & ig->names
    src/ignore.c:248   read; locks held: {}; thread: ; exp: & ig->names
    src/ignore.c:250   read; locks held: {}; thread: ; exp: & ig->names
    src/ignore.c:255   read; locks held: {}; thread: ; exp: & ig->names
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
    src/ignore.c:50   write; locks held: {}; thread: ; exp: & ig->names
    src/ignore.c:159   write; locks held: {}; thread: ; exp: & *patterns_p
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    src/ignore.c:88   read; locks held: {}; thread: ; exp: & ig->names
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
