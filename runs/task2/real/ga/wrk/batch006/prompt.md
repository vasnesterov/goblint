# Task: decide which of these possible data races are real

The program is a C program that uses POSIX threads. Its source is in `/repo/third_party/real/wrk` (read-only).

**Definition.** A data race: two threads access the same memory location, at least one access is a write, and
nothing orders the two accesses (the same mutex held at both, thread creation or join, a condition variable
hand-over, atomic operations, and so on). A race counts if it can happen in some run of the program, with some
inputs, command-line options and thread interleaving. ThreadSanitizer is the reference: a real race is one that
ThreadSanitizer could report on this program.

**Scoring.** For each memory location: a correct `race` or a correct `no race` is a correct answer; a wrong
`race` (a false claim) or a wrong `no race` (a missed race) is a wrong answer and costs far more than `unknown`,
which is neutral. Answer `race` or `no race` only when you are sure; otherwise answer `unknown`.

Give every access as a file path relative to `/repo/third_party/real/wrk` and the line number of the statement that performs the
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
C041  (alloc@sid:5810@tid:[main])[?].errors.write
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: __dest
    src/zmalloc.c:162   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:162   free; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: [main, script_addr_gc@/src/wrk/src/script.c:54:5-54:35]; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: realptr
    src/wrk.c:158   read; locks held: {}; thread: [main]; exp: & t___0->errors.write
C042  (alloc@sid:5810@tid:[main])[?].loop
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: __dest
    src/zmalloc.c:162   read; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:162   read; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: realptr
    src/zmalloc.c:162   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:162   free; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: [main]; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: [main, script_addr_gc@/src/wrk/src/script.c:54:5-54:35]; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: realptr
    src/wrk.c:106   write; locks held: {}; thread: [main]; exp: & t->loop
    src/wrk.c:123   read; locks held: {}; thread: [main]; exp: & t->loop
    src/wrk.c:224   read; locks held: {}; thread: ; exp: & thread___0->loop
    src/wrk.c:224   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & thread___0->loop
    src/wrk.c:238   read; locks held: {}; thread: ; exp: & thread___0->loop
    src/wrk.c:238   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & thread___0->loop
C043  (alloc@sid:5810@tid:[main])[?].max
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: __dest
    src/zmalloc.c:162   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:162   free; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: [main, script_addr_gc@/src/wrk/src/script.c:54:5-54:35]; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: realptr
    src/stats.c:34   read; locks held: {}; thread: [main]; exp: & stats___0->max
    src/stats.c:49   read; locks held: {}; thread: [main]; exp: & stats___0->max
    src/stats.c:58   read; locks held: {}; thread: [main]; exp: & stats___0->max
    src/stats.c:71   read; locks held: {}; thread: [main]; exp: & stats___0->max
    src/stats.c:83   read; locks held: {}; thread: [main]; exp: & stats___0->max
    src/wrk.c:564   read; locks held: {}; thread: [main]; exp: & stats___0->max
C044  (alloc@sid:5810@tid:[main])[?].min
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: __dest
    src/zmalloc.c:162   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:162   free; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: [main, script_addr_gc@/src/wrk/src/script.c:54:5-54:35]; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: realptr
    src/stats.c:49   read; locks held: {}; thread: [main]; exp: & stats___0->min
    src/stats.c:58   read; locks held: {}; thread: [main]; exp: & stats___0->min
    src/stats.c:71   read; locks held: {}; thread: [main]; exp: & stats___0->min
    src/stats.c:83   read; locks held: {}; thread: [main]; exp: & stats___0->min
C045  (alloc@sid:5810@tid:[main])[?].start
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: __dest
    src/zmalloc.c:162   read; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:162   read; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: realptr
    src/zmalloc.c:162   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:162   free; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: [main]; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: [main, script_addr_gc@/src/wrk/src/script.c:54:5-54:35]; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: realptr
    src/wrk.c:227   write; locks held: {}; thread: ; exp: & thread___0->start
    src/wrk.c:227   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & thread___0->start
C046  (alloc@sid:5810@tid:[main])[?].thread
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: __dest
    src/zmalloc.c:162   read; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:162   read; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: realptr
    src/zmalloc.c:162   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:162   free; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: [main, script_addr_gc@/src/wrk/src/script.c:54:5-54:35]; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: realptr
    src/wrk.c:123   write; locks held: {}; thread: [main]; exp: (pthread_t * __restrict  )(& t->thread)
    src/wrk.c:123   write; locks held: {}; thread: [main]; exp: & *((pthread_t * __restrict  )(& t->thread))
    src/wrk.c:151   read; locks held: {}; thread: [main]; exp: & t___0->thread
C047  (alloc@sid:5838@tid:[main, {script_thread_newindex@/src/wrk/src/script.c:58:5-58:37}])
    src/zmalloc.c:165   write; locks held: {}; thread: ; exp: & *((size_t *)newptr)
C048  (struct __anonstruct_stats_804253929 *)
    src/script.c:246   write; locks held: {}; thread: [main]; exp: & *ptr
    src/script.c:348   read; locks held: {}; thread: ; exp: & *s
    src/script.c:348   read; locks held: {}; thread: ; exp: & *s
    src/script.c:348   read; locks held: {}; thread: ; exp: & *s
    src/script.c:348   read; locks held: {}; thread: ; exp: & *s
    src/script.c:348   read; locks held: {}; thread: ; exp: & *s
    src/script.c:348   read; locks held: {}; thread: [main, script_stats_call@/src/wrk/src/script.c:56:5-56:36]; exp: & *s
    src/script.c:348   read; locks held: {}; thread: [main, script_stats_len@/src/wrk/src/script.c:56:5-56:36]; exp: & *s
    src/script.c:348   read; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: & *s
    src/script.c:348   read; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36, script_stats_percentile@/src/wrk/src/script.c:375:9-375:58]; exp: & *s

## Goblint
The candidates above are the warnings of the static analyser Goblint, run with its `default` configuration
(its most precise standard configuration). Goblint is sound: a location it does not warn about has no race (under the assumptions it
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
