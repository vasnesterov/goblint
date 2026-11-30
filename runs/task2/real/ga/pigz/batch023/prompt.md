# Task: decide which of these possible data races are real

The program is a C program that uses POSIX threads. Its source is in `/repo/third_party/real/pigz` (read-only).

**Definition.** A data race: two threads access the same memory location, at least one access is a write, and
nothing orders the two accesses (the same mutex held at both, thread creation or join, a condition variable
hand-over, atomic operations, and so on). A race counts if it can happen in some run of the program, with some
inputs, command-line options and thread interleaving. ThreadSanitizer is the reference: a real race is one that
ThreadSanitizer could report on this program.

**Scoring.** For each memory location: a correct `race` or a correct `no race` is a correct answer; a wrong
`race` (a false claim) or a wrong `no race` (a missed race) is a wrong answer and costs far more than `unknown`,
which is neutral. Answer `race` or `no race` only when you are sure; otherwise answer `unknown`.

Give every access as a file path relative to `/repo/third_party/real/pigz` and the line number of the statement that performs the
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
C177  (alloc@sid:966).calc
    pigz.c:1309   write; locks held: {}; thread: ; exp: buf
    pigz.c:1313   write; locks held: {}; thread: ; exp: buf
    pigz.c:2309   write; locks held: {}; thread: ; exp: strm
    pigz.c:2323   write; locks held: {}; thread: ; exp: strm
    pigz.c:2324   write; locks held: {}; thread: ; exp: strm
    pigz.c:2416   write; locks held: {}; thread: ; exp: strm
    pigz.c:2422   write; locks held: {}; thread: ; exp: strm
    pigz.c:2435   write; locks held: {}; thread: ; exp: strm
    pigz.c:2436   write; locks held: {}; thread: ; exp: strm
    pigz.c:2438   write; locks held: {}; thread: ; exp: strm
    pigz.c:2441   write; locks held: {}; thread: ; exp: strm
    pigz.c:2443   write; locks held: {}; thread: ; exp: strm
    pigz.c:2445   write; locks held: {}; thread: ; exp: strm
    pigz.c:2449   write; locks held: {}; thread: ; exp: strm
    pigz.c:2454   write; locks held: {}; thread: ; exp: strm
    pigz.c:2457   write; locks held: {}; thread: ; exp: strm
    pigz.c:1309   read; locks held: {}; thread: ; exp: buf
    pigz.c:1313   read; locks held: {}; thread: ; exp: buf
    pigz.c:2309   read; locks held: {}; thread: ; exp: strm
    pigz.c:2323   read; locks held: {}; thread: ; exp: strm
    pigz.c:2324   read; locks held: {}; thread: ; exp: strm
    pigz.c:2416   read; locks held: {}; thread: ; exp: strm
    pigz.c:2422   read; locks held: {}; thread: ; exp: strm
    pigz.c:2435   read; locks held: {}; thread: ; exp: strm
    pigz.c:2436   read; locks held: {}; thread: ; exp: strm
    pigz.c:2438   read; locks held: {}; thread: ; exp: strm
    pigz.c:2441   read; locks held: {}; thread: ; exp: strm
    pigz.c:2443   read; locks held: {}; thread: ; exp: strm
    pigz.c:2445   read; locks held: {}; thread: ; exp: strm
    pigz.c:2449   read; locks held: {}; thread: ; exp: strm
    pigz.c:2454   read; locks held: {}; thread: ; exp: strm
    pigz.c:2457   read; locks held: {}; thread: ; exp: strm
    pigz.c:2287   free; locks held: {}; thread: ; exp: strm
    pigz.c:1309   call; locks held: {}; thread: ; exp: buf
    pigz.c:1313   call; locks held: {}; thread: ; exp: buf
    pigz.c:2323   call; locks held: {}; thread: ; exp: strm
    pigz.c:2324   call; locks held: {}; thread: ; exp: strm
    pigz.c:2416   call; locks held: {}; thread: ; exp: strm
    pigz.c:2436   call; locks held: {}; thread: ; exp: strm
    pigz.c:2441   call; locks held: {}; thread: ; exp: strm
    pigz.c:2443   call; locks held: {}; thread: ; exp: strm
    pigz.c:1309   spawn; locks held: {}; thread: ; exp: buf
    pigz.c:1313   spawn; locks held: {}; thread: ; exp: buf
    pigz.c:2323   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2324   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2416   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2436   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2441   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2443   spawn; locks held: {}; thread: ; exp: strm
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:763   read; locks held: {}; thread: ; exp: ptr
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:1122   read; locks held: {}; thread: ; exp: (char const   *)tmp
    pigz.c:1136   read; locks held: {}; thread: ; exp: (char const   *)tmp___3
    pigz.c:1177   read; locks held: {}; thread: ; exp: (char const   *)g.name
    pigz.c:1202   read; locks held: {}; thread: ; exp: (char const   *)tmp___4
    pigz.c:1223   read; locks held: {}; thread: ; exp: (char const   *)tmp___10
    pigz.c:4115   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:763   free; locks held: {}; thread: ; exp: ptr
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   write; locks held: {}; thread: ; exp: __dest
    pigz.c:1093   write; locks held: {}; thread: ; exp: & *tmp___6
    pigz.c:1098   write; locks held: {}; thread: ; exp: & *tmp___7
    pigz.c:2108   write; locks held: {}; thread: ; exp: & job->calc
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:95   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/fcntl2.h:57   read; locks held: {}; thread: ; exp: __path
    /usr/include/x86_64-linux-gnu/bits/fcntl2.h:59   read; locks held: {}; thread: ; exp: __path
    pigz.c:763   read; locks held: {}; thread: ; exp: ptr
    pigz.c:931   read; locks held: {}; thread: ; exp: (char const   *)g.outf
    pigz.c:995   read; locks held: {}; thread: ; exp: (char const   *)cpy
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:3072   read; locks held: {}; thread: ; exp: (char const   *)nm
    pigz.c:3114   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:3174   read; locks held: {}; thread: ; exp: (char const   *)g.hcomm
    pigz.c:3849   read; locks held: {}; thread: ; exp: (char const   *)path
    pigz.c:3862   read; locks held: {}; thread: ; exp: (char const   * __restrict  )from
    pigz.c:3866   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:3869   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:3876   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:3888   read; locks held: {}; thread: ; exp: (char const   *)path
    pigz.c:3936   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:3940   read; locks held: {}; thread: ; exp: (char const   * __restrict  )g.inf
    pigz.c:3948   read; locks held: {}; thread: ; exp: (char const   * __restrict  )g.inf
    pigz.c:3960   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:3990   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:4190   read; locks held: {}; thread: ; exp: (char const   *)g.outf
    pigz.c:4220   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:763   free; locks held: {}; thread: ; exp: ptr
    pigz.c:932   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:981   free; locks held: {}; thread: ; exp: *mem
    pigz.c:1106   free; locks held: {}; thread: ; exp: wrap
    pigz.c:2288   free; locks held: {}; thread: ; exp: strm
    pigz.c:2289   free; locks held: {}; thread: ; exp: out
    pigz.c:2290   free; locks held: {}; thread: ; exp: next
    pigz.c:2291   free; locks held: {}; thread: ; exp: in
    pigz.c:2653   free; locks held: {}; thread: ; exp: g.hname
    pigz.c:2654   free; locks held: {}; thread: ; exp: g.hcomm
    pigz.c:2824   free; locks held: {}; thread: ; exp: g.hname
    pigz.c:2825   free; locks held: {}; thread: ; exp: g.hcomm
    pigz.c:3037   free; locks held: {}; thread: ; exp: g.hcomm
    pigz.c:4013   free; locks held: {}; thread: ; exp: roll
    pigz.c:4156   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:4191   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:4226   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:4732   free; locks held: {}; thread: ; exp: g.inf
C178  (alloc@sid:966).in
    pigz.c:1309   write; locks held: {}; thread: ; exp: buf
    pigz.c:1313   write; locks held: {}; thread: ; exp: buf
    pigz.c:2309   write; locks held: {}; thread: ; exp: strm
    pigz.c:2323   write; locks held: {}; thread: ; exp: strm
    pigz.c:2324   write; locks held: {}; thread: ; exp: strm
    pigz.c:2416   write; locks held: {}; thread: ; exp: strm
    pigz.c:2422   write; locks held: {}; thread: ; exp: strm
    pigz.c:2435   write; locks held: {}; thread: ; exp: strm
    pigz.c:2436   write; locks held: {}; thread: ; exp: strm
    pigz.c:2438   write; locks held: {}; thread: ; exp: strm
    pigz.c:2441   write; locks held: {}; thread: ; exp: strm
    pigz.c:2443   write; locks held: {}; thread: ; exp: strm
    pigz.c:2445   write; locks held: {}; thread: ; exp: strm
    pigz.c:2449   write; locks held: {}; thread: ; exp: strm
    pigz.c:2454   write; locks held: {}; thread: ; exp: strm
    pigz.c:2457   write; locks held: {}; thread: ; exp: strm
    pigz.c:1309   read; locks held: {}; thread: ; exp: buf
    pigz.c:1313   read; locks held: {}; thread: ; exp: buf
    pigz.c:2309   read; locks held: {}; thread: ; exp: strm
    pigz.c:2323   read; locks held: {}; thread: ; exp: strm
    pigz.c:2324   read; locks held: {}; thread: ; exp: strm
    pigz.c:2416   read; locks held: {}; thread: ; exp: strm
    pigz.c:2422   read; locks held: {}; thread: ; exp: strm
    pigz.c:2435   read; locks held: {}; thread: ; exp: strm
    pigz.c:2436   read; locks held: {}; thread: ; exp: strm
    pigz.c:2438   read; locks held: {}; thread: ; exp: strm
    pigz.c:2441   read; locks held: {}; thread: ; exp: strm
    pigz.c:2443   read; locks held: {}; thread: ; exp: strm
    pigz.c:2445   read; locks held: {}; thread: ; exp: strm
    pigz.c:2449   read; locks held: {}; thread: ; exp: strm
    pigz.c:2454   read; locks held: {}; thread: ; exp: strm
    pigz.c:2457   read; locks held: {}; thread: ; exp: strm
    pigz.c:2287   free; locks held: {}; thread: ; exp: strm
    pigz.c:1309   call; locks held: {}; thread: ; exp: buf
    pigz.c:1313   call; locks held: {}; thread: ; exp: buf
    pigz.c:2323   call; locks held: {}; thread: ; exp: strm
    pigz.c:2324   call; locks held: {}; thread: ; exp: strm
    pigz.c:2416   call; locks held: {}; thread: ; exp: strm
    pigz.c:2436   call; locks held: {}; thread: ; exp: strm
    pigz.c:2441   call; locks held: {}; thread: ; exp: strm
    pigz.c:2443   call; locks held: {}; thread: ; exp: strm
    pigz.c:1309   spawn; locks held: {}; thread: ; exp: buf
    pigz.c:1313   spawn; locks held: {}; thread: ; exp: buf
    pigz.c:2323   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2324   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2416   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2436   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2441   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2443   spawn; locks held: {}; thread: ; exp: strm
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:763   read; locks held: {}; thread: ; exp: ptr
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:1122   read; locks held: {}; thread: ; exp: (char const   *)tmp
    pigz.c:1136   read; locks held: {}; thread: ; exp: (char const   *)tmp___3
    pigz.c:1177   read; locks held: {}; thread: ; exp: (char const   *)g.name
    pigz.c:1202   read; locks held: {}; thread: ; exp: (char const   *)tmp___4
    pigz.c:1223   read; locks held: {}; thread: ; exp: (char const   *)tmp___10
    pigz.c:4115   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:763   free; locks held: {}; thread: ; exp: ptr
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   write; locks held: {}; thread: ; exp: __dest
    pigz.c:1093   write; locks held: {}; thread: ; exp: & *tmp___6
    pigz.c:1098   write; locks held: {}; thread: ; exp: & *tmp___7
    pigz.c:2199   write; locks held: {}; thread: ; exp: & job->in
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:95   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/fcntl2.h:57   read; locks held: {}; thread: ; exp: __path
    /usr/include/x86_64-linux-gnu/bits/fcntl2.h:59   read; locks held: {}; thread: ; exp: __path
    pigz.c:763   read; locks held: {}; thread: ; exp: ptr
    pigz.c:931   read; locks held: {}; thread: ; exp: (char const   *)g.outf
    pigz.c:995   read; locks held: {}; thread: ; exp: (char const   *)cpy
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:3072   read; locks held: {}; thread: ; exp: (char const   *)nm
    pigz.c:3114   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:3174   read; locks held: {}; thread: ; exp: (char const   *)g.hcomm
    pigz.c:3849   read; locks held: {}; thread: ; exp: (char const   *)path
    pigz.c:3862   read; locks held: {}; thread: ; exp: (char const   * __restrict  )from
    pigz.c:3866   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:3869   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:3876   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:3888   read; locks held: {}; thread: ; exp: (char const   *)path
    pigz.c:3936   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:3940   read; locks held: {}; thread: ; exp: (char const   * __restrict  )g.inf
    pigz.c:3948   read; locks held: {}; thread: ; exp: (char const   * __restrict  )g.inf
    pigz.c:3960   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:3990   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:4190   read; locks held: {}; thread: ; exp: (char const   *)g.outf
    pigz.c:4220   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:763   free; locks held: {}; thread: ; exp: ptr
    pigz.c:932   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:981   free; locks held: {}; thread: ; exp: *mem
    pigz.c:1106   free; locks held: {}; thread: ; exp: wrap
    pigz.c:2288   free; locks held: {}; thread: ; exp: strm
    pigz.c:2289   free; locks held: {}; thread: ; exp: out
    pigz.c:2290   free; locks held: {}; thread: ; exp: next
    pigz.c:2291   free; locks held: {}; thread: ; exp: in
    pigz.c:2653   free; locks held: {}; thread: ; exp: g.hname
    pigz.c:2654   free; locks held: {}; thread: ; exp: g.hcomm
    pigz.c:2824   free; locks held: {}; thread: ; exp: g.hname
    pigz.c:2825   free; locks held: {}; thread: ; exp: g.hcomm
    pigz.c:3037   free; locks held: {}; thread: ; exp: g.hcomm
    pigz.c:4013   free; locks held: {}; thread: ; exp: roll
    pigz.c:4156   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:4191   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:4226   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:4732   free; locks held: {}; thread: ; exp: g.inf
C179  (alloc@sid:966).len
    pigz.c:1309   write; locks held: {}; thread: ; exp: buf
    pigz.c:1313   write; locks held: {}; thread: ; exp: buf
    pigz.c:2309   write; locks held: {}; thread: ; exp: strm
    pigz.c:2323   write; locks held: {}; thread: ; exp: strm
    pigz.c:2324   write; locks held: {}; thread: ; exp: strm
    pigz.c:2416   write; locks held: {}; thread: ; exp: strm
    pigz.c:2422   write; locks held: {}; thread: ; exp: strm
    pigz.c:2435   write; locks held: {}; thread: ; exp: strm
    pigz.c:2436   write; locks held: {}; thread: ; exp: strm
    pigz.c:2438   write; locks held: {}; thread: ; exp: strm
    pigz.c:2441   write; locks held: {}; thread: ; exp: strm
    pigz.c:2443   write; locks held: {}; thread: ; exp: strm
    pigz.c:2445   write; locks held: {}; thread: ; exp: strm
    pigz.c:2449   write; locks held: {}; thread: ; exp: strm
    pigz.c:2454   write; locks held: {}; thread: ; exp: strm
    pigz.c:2457   write; locks held: {}; thread: ; exp: strm
    pigz.c:1309   read; locks held: {}; thread: ; exp: buf
    pigz.c:1313   read; locks held: {}; thread: ; exp: buf
    pigz.c:2309   read; locks held: {}; thread: ; exp: strm
    pigz.c:2323   read; locks held: {}; thread: ; exp: strm
    pigz.c:2324   read; locks held: {}; thread: ; exp: strm
    pigz.c:2416   read; locks held: {}; thread: ; exp: strm
    pigz.c:2422   read; locks held: {}; thread: ; exp: strm
    pigz.c:2435   read; locks held: {}; thread: ; exp: strm
    pigz.c:2436   read; locks held: {}; thread: ; exp: strm
    pigz.c:2438   read; locks held: {}; thread: ; exp: strm
    pigz.c:2441   read; locks held: {}; thread: ; exp: strm
    pigz.c:2443   read; locks held: {}; thread: ; exp: strm
    pigz.c:2445   read; locks held: {}; thread: ; exp: strm
    pigz.c:2449   read; locks held: {}; thread: ; exp: strm
    pigz.c:2454   read; locks held: {}; thread: ; exp: strm
    pigz.c:2457   read; locks held: {}; thread: ; exp: strm
    pigz.c:2287   free; locks held: {}; thread: ; exp: strm
    pigz.c:1309   call; locks held: {}; thread: ; exp: buf
    pigz.c:1313   call; locks held: {}; thread: ; exp: buf
    pigz.c:2323   call; locks held: {}; thread: ; exp: strm
    pigz.c:2324   call; locks held: {}; thread: ; exp: strm
    pigz.c:2416   call; locks held: {}; thread: ; exp: strm
    pigz.c:2436   call; locks held: {}; thread: ; exp: strm
    pigz.c:2441   call; locks held: {}; thread: ; exp: strm
    pigz.c:2443   call; locks held: {}; thread: ; exp: strm
    pigz.c:1309   spawn; locks held: {}; thread: ; exp: buf
    pigz.c:1313   spawn; locks held: {}; thread: ; exp: buf
    pigz.c:2323   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2324   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2416   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2436   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2441   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2443   spawn; locks held: {}; thread: ; exp: strm
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:763   read; locks held: {}; thread: ; exp: ptr
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:1122   read; locks held: {}; thread: ; exp: (char const   *)tmp
    pigz.c:1136   read; locks held: {}; thread: ; exp: (char const   *)tmp___3
    pigz.c:1177   read; locks held: {}; thread: ; exp: (char const   *)g.name
    pigz.c:1202   read; locks held: {}; thread: ; exp: (char const   *)tmp___4
    pigz.c:1223   read; locks held: {}; thread: ; exp: (char const   *)tmp___10
    pigz.c:4115   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:763   free; locks held: {}; thread: ; exp: ptr
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   write; locks held: {}; thread: ; exp: __dest
    pigz.c:1093   write; locks held: {}; thread: ; exp: & *tmp___6
    pigz.c:1098   write; locks held: {}; thread: ; exp: & *tmp___7
    pigz.c:1496   write; locks held: {}; thread: ; exp: & space->len
    pigz.c:2099   write; locks held: {}; thread: ; exp: & next___0->len
    pigz.c:2118   write; locks held: {}; thread: ; exp: & next___0->len
    pigz.c:2174   write; locks held: {}; thread: ; exp: & curr->len
    pigz.c:2176   write; locks held: {}; thread: ; exp: & next___0->len
    pigz.c:2188   write; locks held: {}; thread: ; exp: & next___0->len
    pigz.c:2189   write; locks held: {}; thread: ; exp: & curr->len
    pigz.c:2217   write; locks held: {}; thread: ; exp: & dict->len
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:95   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/fcntl2.h:57   read; locks held: {}; thread: ; exp: __path
    /usr/include/x86_64-linux-gnu/bits/fcntl2.h:59   read; locks held: {}; thread: ; exp: __path
    pigz.c:763   read; locks held: {}; thread: ; exp: ptr
    pigz.c:931   read; locks held: {}; thread: ; exp: (char const   *)g.outf
    pigz.c:995   read; locks held: {}; thread: ; exp: (char const   *)cpy
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:2124   read; locks held: {}; thread: ; exp: & curr->len
    pigz.c:2133   read; locks held: {}; thread: ; exp: & curr->len
    pigz.c:2153   read; locks held: {}; thread: ; exp: & curr->len
    pigz.c:2154   read; locks held: {}; thread: ; exp: & next___0->len
    pigz.c:2155   read; locks held: {}; thread: ; exp: & next___0->len
    pigz.c:2173   read; locks held: {}; thread: ; exp: & curr->len
    pigz.c:2174   read; locks held: {}; thread: ; exp: & curr->len
    pigz.c:2175   read; locks held: {}; thread: ; exp: & next___0->len
    pigz.c:2176   read; locks held: {}; thread: ; exp: & next___0->len
    pigz.c:2180   read; locks held: {}; thread: ; exp: & next___0->len
    pigz.c:2187   read; locks held: {}; thread: ; exp: & curr->len
    pigz.c:2189   read; locks held: {}; thread: ; exp: & curr->len
    pigz.c:2202   read; locks held: {}; thread: ; exp: & next___0->len
    pigz.c:2208   read; locks held: {}; thread: ; exp: & curr->len
    pigz.c:2214   read; locks held: {}; thread: ; exp: & curr->len
    pigz.c:2216   read; locks held: {}; thread: ; exp: & curr->len
    pigz.c:3072   read; locks held: {}; thread: ; exp: (char const   *)nm
    pigz.c:3114   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:3174   read; locks held: {}; thread: ; exp: (char const   *)g.hcomm
    pigz.c:3849   read; locks held: {}; thread: ; exp: (char const   *)path
    pigz.c:3862   read; locks held: {}; thread: ; exp: (char const   * __restrict  )from
    pigz.c:3866   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:3869   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:3876   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:3888   read; locks held: {}; thread: ; exp: (char const   *)path
    pigz.c:3936   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:3940   read; locks held: {}; thread: ; exp: (char const   * __restrict  )g.inf
    pigz.c:3948   read; locks held: {}; thread: ; exp: (char const   * __restrict  )g.inf
    pigz.c:3960   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:3990   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:4190   read; locks held: {}; thread: ; exp: (char const   *)g.outf
    pigz.c:4220   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:763   free; locks held: {}; thread: ; exp: ptr
    pigz.c:932   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:981   free; locks held: {}; thread: ; exp: *mem
    pigz.c:1106   free; locks held: {}; thread: ; exp: wrap
    pigz.c:2288   free; locks held: {}; thread: ; exp: strm
    pigz.c:2289   free; locks held: {}; thread: ; exp: out
    pigz.c:2290   free; locks held: {}; thread: ; exp: next
    pigz.c:2291   free; locks held: {}; thread: ; exp: in
    pigz.c:2653   free; locks held: {}; thread: ; exp: g.hname
    pigz.c:2654   free; locks held: {}; thread: ; exp: g.hcomm
    pigz.c:2824   free; locks held: {}; thread: ; exp: g.hname
    pigz.c:2825   free; locks held: {}; thread: ; exp: g.hcomm
    pigz.c:3037   free; locks held: {}; thread: ; exp: g.hcomm
    pigz.c:4013   free; locks held: {}; thread: ; exp: roll
    pigz.c:4156   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:4191   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:4226   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:4732   free; locks held: {}; thread: ; exp: g.inf
C180  (alloc@sid:966).lens
    pigz.c:1309   write; locks held: {}; thread: ; exp: buf
    pigz.c:1313   write; locks held: {}; thread: ; exp: buf
    pigz.c:2309   write; locks held: {}; thread: ; exp: strm
    pigz.c:2323   write; locks held: {}; thread: ; exp: strm
    pigz.c:2324   write; locks held: {}; thread: ; exp: strm
    pigz.c:2416   write; locks held: {}; thread: ; exp: strm
    pigz.c:2422   write; locks held: {}; thread: ; exp: strm
    pigz.c:2435   write; locks held: {}; thread: ; exp: strm
    pigz.c:2436   write; locks held: {}; thread: ; exp: strm
    pigz.c:2438   write; locks held: {}; thread: ; exp: strm
    pigz.c:2441   write; locks held: {}; thread: ; exp: strm
    pigz.c:2443   write; locks held: {}; thread: ; exp: strm
    pigz.c:2445   write; locks held: {}; thread: ; exp: strm
    pigz.c:2449   write; locks held: {}; thread: ; exp: strm
    pigz.c:2454   write; locks held: {}; thread: ; exp: strm
    pigz.c:2457   write; locks held: {}; thread: ; exp: strm
    pigz.c:1309   read; locks held: {}; thread: ; exp: buf
    pigz.c:1313   read; locks held: {}; thread: ; exp: buf
    pigz.c:2309   read; locks held: {}; thread: ; exp: strm
    pigz.c:2323   read; locks held: {}; thread: ; exp: strm
    pigz.c:2324   read; locks held: {}; thread: ; exp: strm
    pigz.c:2416   read; locks held: {}; thread: ; exp: strm
    pigz.c:2422   read; locks held: {}; thread: ; exp: strm
    pigz.c:2435   read; locks held: {}; thread: ; exp: strm
    pigz.c:2436   read; locks held: {}; thread: ; exp: strm
    pigz.c:2438   read; locks held: {}; thread: ; exp: strm
    pigz.c:2441   read; locks held: {}; thread: ; exp: strm
    pigz.c:2443   read; locks held: {}; thread: ; exp: strm
    pigz.c:2445   read; locks held: {}; thread: ; exp: strm
    pigz.c:2449   read; locks held: {}; thread: ; exp: strm
    pigz.c:2454   read; locks held: {}; thread: ; exp: strm
    pigz.c:2457   read; locks held: {}; thread: ; exp: strm
    pigz.c:2287   free; locks held: {}; thread: ; exp: strm
    pigz.c:1309   call; locks held: {}; thread: ; exp: buf
    pigz.c:1313   call; locks held: {}; thread: ; exp: buf
    pigz.c:2323   call; locks held: {}; thread: ; exp: strm
    pigz.c:2324   call; locks held: {}; thread: ; exp: strm
    pigz.c:2416   call; locks held: {}; thread: ; exp: strm
    pigz.c:2436   call; locks held: {}; thread: ; exp: strm
    pigz.c:2441   call; locks held: {}; thread: ; exp: strm
    pigz.c:2443   call; locks held: {}; thread: ; exp: strm
    pigz.c:1309   spawn; locks held: {}; thread: ; exp: buf
    pigz.c:1313   spawn; locks held: {}; thread: ; exp: buf
    pigz.c:2323   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2324   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2416   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2436   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2441   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2443   spawn; locks held: {}; thread: ; exp: strm
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:763   read; locks held: {}; thread: ; exp: ptr
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:1122   read; locks held: {}; thread: ; exp: (char const   *)tmp
    pigz.c:1136   read; locks held: {}; thread: ; exp: (char const   *)tmp___3
    pigz.c:1177   read; locks held: {}; thread: ; exp: (char const   *)g.name
    pigz.c:1202   read; locks held: {}; thread: ; exp: (char const   *)tmp___4
    pigz.c:1223   read; locks held: {}; thread: ; exp: (char const   *)tmp___10
    pigz.c:4115   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:763   free; locks held: {}; thread: ; exp: ptr
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   write; locks held: {}; thread: ; exp: __dest
    pigz.c:1093   write; locks held: {}; thread: ; exp: & *tmp___6
    pigz.c:1098   write; locks held: {}; thread: ; exp: & *tmp___7
    pigz.c:2044   write; locks held: {}; thread: ; exp: & job->lens
    pigz.c:2123   write; locks held: {}; thread: ; exp: & job->lens
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:95   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/fcntl2.h:57   read; locks held: {}; thread: ; exp: __path
    /usr/include/x86_64-linux-gnu/bits/fcntl2.h:59   read; locks held: {}; thread: ; exp: __path
    pigz.c:763   read; locks held: {}; thread: ; exp: ptr
    pigz.c:931   read; locks held: {}; thread: ; exp: (char const   *)g.outf
    pigz.c:995   read; locks held: {}; thread: ; exp: (char const   *)cpy
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:2043   read; locks held: {}; thread: ; exp: & job->lens
    pigz.c:2045   read; locks held: {}; thread: ; exp: & job->lens
    pigz.c:2170   read; locks held: {}; thread: ; exp: & job->lens
    pigz.c:2180   read; locks held: {}; thread: ; exp: & job->lens
    pigz.c:3072   read; locks held: {}; thread: ; exp: (char const   *)nm
    pigz.c:3114   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:3174   read; locks held: {}; thread: ; exp: (char const   *)g.hcomm
    pigz.c:3849   read; locks held: {}; thread: ; exp: (char const   *)path
    pigz.c:3862   read; locks held: {}; thread: ; exp: (char const   * __restrict  )from
    pigz.c:3866   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:3869   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:3876   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:3888   read; locks held: {}; thread: ; exp: (char const   *)path
    pigz.c:3936   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:3940   read; locks held: {}; thread: ; exp: (char const   * __restrict  )g.inf
    pigz.c:3948   read; locks held: {}; thread: ; exp: (char const   * __restrict  )g.inf
    pigz.c:3960   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:3990   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:4190   read; locks held: {}; thread: ; exp: (char const   *)g.outf
    pigz.c:4220   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:763   free; locks held: {}; thread: ; exp: ptr
    pigz.c:932   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:981   free; locks held: {}; thread: ; exp: *mem
    pigz.c:1106   free; locks held: {}; thread: ; exp: wrap
    pigz.c:2288   free; locks held: {}; thread: ; exp: strm
    pigz.c:2289   free; locks held: {}; thread: ; exp: out
    pigz.c:2290   free; locks held: {}; thread: ; exp: next
    pigz.c:2291   free; locks held: {}; thread: ; exp: in
    pigz.c:2653   free; locks held: {}; thread: ; exp: g.hname
    pigz.c:2654   free; locks held: {}; thread: ; exp: g.hcomm
    pigz.c:2824   free; locks held: {}; thread: ; exp: g.hname
    pigz.c:2825   free; locks held: {}; thread: ; exp: g.hcomm
    pigz.c:3037   free; locks held: {}; thread: ; exp: g.hcomm
    pigz.c:4013   free; locks held: {}; thread: ; exp: roll
    pigz.c:4156   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:4191   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:4226   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:4732   free; locks held: {}; thread: ; exp: g.inf
C181  (alloc@sid:966).more
    pigz.c:1309   write; locks held: {}; thread: ; exp: buf
    pigz.c:1313   write; locks held: {}; thread: ; exp: buf
    pigz.c:2309   write; locks held: {}; thread: ; exp: strm
    pigz.c:2323   write; locks held: {}; thread: ; exp: strm
    pigz.c:2324   write; locks held: {}; thread: ; exp: strm
    pigz.c:2416   write; locks held: {}; thread: ; exp: strm
    pigz.c:2422   write; locks held: {}; thread: ; exp: strm
    pigz.c:2435   write; locks held: {}; thread: ; exp: strm
    pigz.c:2436   write; locks held: {}; thread: ; exp: strm
    pigz.c:2438   write; locks held: {}; thread: ; exp: strm
    pigz.c:2441   write; locks held: {}; thread: ; exp: strm
    pigz.c:2443   write; locks held: {}; thread: ; exp: strm
    pigz.c:2445   write; locks held: {}; thread: ; exp: strm
    pigz.c:2449   write; locks held: {}; thread: ; exp: strm
    pigz.c:2454   write; locks held: {}; thread: ; exp: strm
    pigz.c:2457   write; locks held: {}; thread: ; exp: strm
    pigz.c:1309   read; locks held: {}; thread: ; exp: buf
    pigz.c:1313   read; locks held: {}; thread: ; exp: buf
    pigz.c:2309   read; locks held: {}; thread: ; exp: strm
    pigz.c:2323   read; locks held: {}; thread: ; exp: strm
    pigz.c:2324   read; locks held: {}; thread: ; exp: strm
    pigz.c:2416   read; locks held: {}; thread: ; exp: strm
    pigz.c:2422   read; locks held: {}; thread: ; exp: strm
    pigz.c:2435   read; locks held: {}; thread: ; exp: strm
    pigz.c:2436   read; locks held: {}; thread: ; exp: strm
    pigz.c:2438   read; locks held: {}; thread: ; exp: strm
    pigz.c:2441   read; locks held: {}; thread: ; exp: strm
    pigz.c:2443   read; locks held: {}; thread: ; exp: strm
    pigz.c:2445   read; locks held: {}; thread: ; exp: strm
    pigz.c:2449   read; locks held: {}; thread: ; exp: strm
    pigz.c:2454   read; locks held: {}; thread: ; exp: strm
    pigz.c:2457   read; locks held: {}; thread: ; exp: strm
    pigz.c:2287   free; locks held: {}; thread: ; exp: strm
    pigz.c:1309   call; locks held: {}; thread: ; exp: buf
    pigz.c:1313   call; locks held: {}; thread: ; exp: buf
    pigz.c:2323   call; locks held: {}; thread: ; exp: strm
    pigz.c:2324   call; locks held: {}; thread: ; exp: strm
    pigz.c:2416   call; locks held: {}; thread: ; exp: strm
    pigz.c:2436   call; locks held: {}; thread: ; exp: strm
    pigz.c:2441   call; locks held: {}; thread: ; exp: strm
    pigz.c:2443   call; locks held: {}; thread: ; exp: strm
    pigz.c:1309   spawn; locks held: {}; thread: ; exp: buf
    pigz.c:1313   spawn; locks held: {}; thread: ; exp: buf
    pigz.c:2323   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2324   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2416   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2436   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2441   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2443   spawn; locks held: {}; thread: ; exp: strm
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:763   read; locks held: {}; thread: ; exp: ptr
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:1122   read; locks held: {}; thread: ; exp: (char const   *)tmp
    pigz.c:1136   read; locks held: {}; thread: ; exp: (char const   *)tmp___3
    pigz.c:1177   read; locks held: {}; thread: ; exp: (char const   *)g.name
    pigz.c:1202   read; locks held: {}; thread: ; exp: (char const   *)tmp___4
    pigz.c:1223   read; locks held: {}; thread: ; exp: (char const   *)tmp___10
    pigz.c:4115   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:763   free; locks held: {}; thread: ; exp: ptr
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   write; locks held: {}; thread: ; exp: __dest
    pigz.c:1093   write; locks held: {}; thread: ; exp: & *tmp___6
    pigz.c:1098   write; locks held: {}; thread: ; exp: & *tmp___7
    pigz.c:2203   write; locks held: {}; thread: ; exp: & job->more
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:95   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/fcntl2.h:57   read; locks held: {}; thread: ; exp: __path
    /usr/include/x86_64-linux-gnu/bits/fcntl2.h:59   read; locks held: {}; thread: ; exp: __path
    pigz.c:763   read; locks held: {}; thread: ; exp: ptr
    pigz.c:931   read; locks held: {}; thread: ; exp: (char const   *)g.outf
    pigz.c:995   read; locks held: {}; thread: ; exp: (char const   *)cpy
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:3072   read; locks held: {}; thread: ; exp: (char const   *)nm
    pigz.c:3114   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:3174   read; locks held: {}; thread: ; exp: (char const   *)g.hcomm
    pigz.c:3849   read; locks held: {}; thread: ; exp: (char const   *)path
    pigz.c:3862   read; locks held: {}; thread: ; exp: (char const   * __restrict  )from
    pigz.c:3866   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:3869   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:3876   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:3888   read; locks held: {}; thread: ; exp: (char const   *)path
    pigz.c:3936   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:3940   read; locks held: {}; thread: ; exp: (char const   * __restrict  )g.inf
    pigz.c:3948   read; locks held: {}; thread: ; exp: (char const   * __restrict  )g.inf
    pigz.c:3960   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:3990   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:4190   read; locks held: {}; thread: ; exp: (char const   *)g.outf
    pigz.c:4220   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:763   free; locks held: {}; thread: ; exp: ptr
    pigz.c:932   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:981   free; locks held: {}; thread: ; exp: *mem
    pigz.c:1106   free; locks held: {}; thread: ; exp: wrap
    pigz.c:2288   free; locks held: {}; thread: ; exp: strm
    pigz.c:2289   free; locks held: {}; thread: ; exp: out
    pigz.c:2290   free; locks held: {}; thread: ; exp: next
    pigz.c:2291   free; locks held: {}; thread: ; exp: in
    pigz.c:2653   free; locks held: {}; thread: ; exp: g.hname
    pigz.c:2654   free; locks held: {}; thread: ; exp: g.hcomm
    pigz.c:2824   free; locks held: {}; thread: ; exp: g.hname
    pigz.c:2825   free; locks held: {}; thread: ; exp: g.hcomm
    pigz.c:3037   free; locks held: {}; thread: ; exp: g.hcomm
    pigz.c:4013   free; locks held: {}; thread: ; exp: roll
    pigz.c:4156   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:4191   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:4226   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:4732   free; locks held: {}; thread: ; exp: g.inf
C182  (alloc@sid:966).next
    pigz.c:1309   write; locks held: {}; thread: ; exp: buf
    pigz.c:1313   write; locks held: {}; thread: ; exp: buf
    pigz.c:2309   write; locks held: {}; thread: ; exp: strm
    pigz.c:2323   write; locks held: {}; thread: ; exp: strm
    pigz.c:2324   write; locks held: {}; thread: ; exp: strm
    pigz.c:2416   write; locks held: {}; thread: ; exp: strm
    pigz.c:2422   write; locks held: {}; thread: ; exp: strm
    pigz.c:2435   write; locks held: {}; thread: ; exp: strm
    pigz.c:2436   write; locks held: {}; thread: ; exp: strm
    pigz.c:2438   write; locks held: {}; thread: ; exp: strm
    pigz.c:2441   write; locks held: {}; thread: ; exp: strm
    pigz.c:2443   write; locks held: {}; thread: ; exp: strm
    pigz.c:2445   write; locks held: {}; thread: ; exp: strm
    pigz.c:2449   write; locks held: {}; thread: ; exp: strm
    pigz.c:2454   write; locks held: {}; thread: ; exp: strm
    pigz.c:2457   write; locks held: {}; thread: ; exp: strm
    pigz.c:1309   read; locks held: {}; thread: ; exp: buf
    pigz.c:1313   read; locks held: {}; thread: ; exp: buf
    pigz.c:2309   read; locks held: {}; thread: ; exp: strm
    pigz.c:2323   read; locks held: {}; thread: ; exp: strm
    pigz.c:2324   read; locks held: {}; thread: ; exp: strm
    pigz.c:2416   read; locks held: {}; thread: ; exp: strm
    pigz.c:2422   read; locks held: {}; thread: ; exp: strm
    pigz.c:2435   read; locks held: {}; thread: ; exp: strm
    pigz.c:2436   read; locks held: {}; thread: ; exp: strm
    pigz.c:2438   read; locks held: {}; thread: ; exp: strm
    pigz.c:2441   read; locks held: {}; thread: ; exp: strm
    pigz.c:2443   read; locks held: {}; thread: ; exp: strm
    pigz.c:2445   read; locks held: {}; thread: ; exp: strm
    pigz.c:2449   read; locks held: {}; thread: ; exp: strm
    pigz.c:2454   read; locks held: {}; thread: ; exp: strm
    pigz.c:2457   read; locks held: {}; thread: ; exp: strm
    pigz.c:2287   free; locks held: {}; thread: ; exp: strm
    pigz.c:1309   call; locks held: {}; thread: ; exp: buf
    pigz.c:1313   call; locks held: {}; thread: ; exp: buf
    pigz.c:2323   call; locks held: {}; thread: ; exp: strm
    pigz.c:2324   call; locks held: {}; thread: ; exp: strm
    pigz.c:2416   call; locks held: {}; thread: ; exp: strm
    pigz.c:2436   call; locks held: {}; thread: ; exp: strm
    pigz.c:2441   call; locks held: {}; thread: ; exp: strm
    pigz.c:2443   call; locks held: {}; thread: ; exp: strm
    pigz.c:1309   spawn; locks held: {}; thread: ; exp: buf
    pigz.c:1313   spawn; locks held: {}; thread: ; exp: buf
    pigz.c:2323   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2324   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2416   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2436   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2441   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2443   spawn; locks held: {}; thread: ; exp: strm
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:763   read; locks held: {}; thread: ; exp: ptr
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:1122   read; locks held: {}; thread: ; exp: (char const   *)tmp
    pigz.c:1136   read; locks held: {}; thread: ; exp: (char const   *)tmp___3
    pigz.c:1177   read; locks held: {}; thread: ; exp: (char const   *)g.name
    pigz.c:1202   read; locks held: {}; thread: ; exp: (char const   *)tmp___4
    pigz.c:1223   read; locks held: {}; thread: ; exp: (char const   *)tmp___10
    pigz.c:4115   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:763   free; locks held: {}; thread: ; exp: ptr
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   write; locks held: {}; thread: ; exp: __dest
    pigz.c:1093   write; locks held: {}; thread: ; exp: & *tmp___6
    pigz.c:1098   write; locks held: {}; thread: ; exp: & *tmp___7
    pigz.c:1540   write; locks held: {}; thread: ; exp: & space->next
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:95   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/fcntl2.h:57   read; locks held: {}; thread: ; exp: __path
    /usr/include/x86_64-linux-gnu/bits/fcntl2.h:59   read; locks held: {}; thread: ; exp: __path
    pigz.c:763   read; locks held: {}; thread: ; exp: ptr
    pigz.c:931   read; locks held: {}; thread: ; exp: (char const   *)g.outf
    pigz.c:995   read; locks held: {}; thread: ; exp: (char const   *)cpy
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:3072   read; locks held: {}; thread: ; exp: (char const   *)nm
    pigz.c:3114   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:3174   read; locks held: {}; thread: ; exp: (char const   *)g.hcomm
    pigz.c:3849   read; locks held: {}; thread: ; exp: (char const   *)path
    pigz.c:3862   read; locks held: {}; thread: ; exp: (char const   * __restrict  )from
    pigz.c:3866   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:3869   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:3876   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:3888   read; locks held: {}; thread: ; exp: (char const   *)path
    pigz.c:3936   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:3940   read; locks held: {}; thread: ; exp: (char const   * __restrict  )g.inf
    pigz.c:3948   read; locks held: {}; thread: ; exp: (char const   * __restrict  )g.inf
    pigz.c:3960   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:3990   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:4190   read; locks held: {}; thread: ; exp: (char const   *)g.outf
    pigz.c:4220   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:763   free; locks held: {}; thread: ; exp: ptr
    pigz.c:932   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:981   free; locks held: {}; thread: ; exp: *mem
    pigz.c:1106   free; locks held: {}; thread: ; exp: wrap
    pigz.c:2288   free; locks held: {}; thread: ; exp: strm
    pigz.c:2289   free; locks held: {}; thread: ; exp: out
    pigz.c:2290   free; locks held: {}; thread: ; exp: next
    pigz.c:2291   free; locks held: {}; thread: ; exp: in
    pigz.c:2653   free; locks held: {}; thread: ; exp: g.hname
    pigz.c:2654   free; locks held: {}; thread: ; exp: g.hcomm
    pigz.c:2824   free; locks held: {}; thread: ; exp: g.hname
    pigz.c:2825   free; locks held: {}; thread: ; exp: g.hcomm
    pigz.c:3037   free; locks held: {}; thread: ; exp: g.hcomm
    pigz.c:4013   free; locks held: {}; thread: ; exp: roll
    pigz.c:4156   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:4191   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:4226   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:4732   free; locks held: {}; thread: ; exp: g.inf
C183  (alloc@sid:966).next
    pigz.c:1309   write; locks held: {}; thread: ; exp: buf
    pigz.c:1313   write; locks held: {}; thread: ; exp: buf
    pigz.c:2309   write; locks held: {}; thread: ; exp: strm
    pigz.c:2323   write; locks held: {}; thread: ; exp: strm
    pigz.c:2324   write; locks held: {}; thread: ; exp: strm
    pigz.c:2416   write; locks held: {}; thread: ; exp: strm
    pigz.c:2422   write; locks held: {}; thread: ; exp: strm
    pigz.c:2435   write; locks held: {}; thread: ; exp: strm
    pigz.c:2436   write; locks held: {}; thread: ; exp: strm
    pigz.c:2438   write; locks held: {}; thread: ; exp: strm
    pigz.c:2441   write; locks held: {}; thread: ; exp: strm
    pigz.c:2443   write; locks held: {}; thread: ; exp: strm
    pigz.c:2445   write; locks held: {}; thread: ; exp: strm
    pigz.c:2449   write; locks held: {}; thread: ; exp: strm
    pigz.c:2454   write; locks held: {}; thread: ; exp: strm
    pigz.c:2457   write; locks held: {}; thread: ; exp: strm
    pigz.c:1309   read; locks held: {}; thread: ; exp: buf
    pigz.c:1313   read; locks held: {}; thread: ; exp: buf
    pigz.c:2309   read; locks held: {}; thread: ; exp: strm
    pigz.c:2323   read; locks held: {}; thread: ; exp: strm
    pigz.c:2324   read; locks held: {}; thread: ; exp: strm
    pigz.c:2416   read; locks held: {}; thread: ; exp: strm
    pigz.c:2422   read; locks held: {}; thread: ; exp: strm
    pigz.c:2435   read; locks held: {}; thread: ; exp: strm
    pigz.c:2436   read; locks held: {}; thread: ; exp: strm
    pigz.c:2438   read; locks held: {}; thread: ; exp: strm
    pigz.c:2441   read; locks held: {}; thread: ; exp: strm
    pigz.c:2443   read; locks held: {}; thread: ; exp: strm
    pigz.c:2445   read; locks held: {}; thread: ; exp: strm
    pigz.c:2449   read; locks held: {}; thread: ; exp: strm
    pigz.c:2454   read; locks held: {}; thread: ; exp: strm
    pigz.c:2457   read; locks held: {}; thread: ; exp: strm
    pigz.c:2287   free; locks held: {}; thread: ; exp: strm
    pigz.c:1309   call; locks held: {}; thread: ; exp: buf
    pigz.c:1313   call; locks held: {}; thread: ; exp: buf
    pigz.c:2323   call; locks held: {}; thread: ; exp: strm
    pigz.c:2324   call; locks held: {}; thread: ; exp: strm
    pigz.c:2416   call; locks held: {}; thread: ; exp: strm
    pigz.c:2436   call; locks held: {}; thread: ; exp: strm
    pigz.c:2441   call; locks held: {}; thread: ; exp: strm
    pigz.c:2443   call; locks held: {}; thread: ; exp: strm
    pigz.c:1309   spawn; locks held: {}; thread: ; exp: buf
    pigz.c:1313   spawn; locks held: {}; thread: ; exp: buf
    pigz.c:2323   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2324   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2416   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2436   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2441   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2443   spawn; locks held: {}; thread: ; exp: strm
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:763   read; locks held: {}; thread: ; exp: ptr
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:1122   read; locks held: {}; thread: ; exp: (char const   *)tmp
    pigz.c:1136   read; locks held: {}; thread: ; exp: (char const   *)tmp___3
    pigz.c:1177   read; locks held: {}; thread: ; exp: (char const   *)g.name
    pigz.c:1202   read; locks held: {}; thread: ; exp: (char const   *)tmp___4
    pigz.c:1223   read; locks held: {}; thread: ; exp: (char const   *)tmp___10
    pigz.c:4115   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:763   free; locks held: {}; thread: ; exp: ptr
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   write; locks held: {}; thread: ; exp: __dest
    pigz.c:1093   write; locks held: {}; thread: ; exp: & *tmp___6
    pigz.c:1098   write; locks held: {}; thread: ; exp: & *tmp___7
    pigz.c:2235   write; locks held: {}; thread: ; exp: & job->next
    pigz.c:2236   write; locks held: {}; thread: ; exp: & *compress_tail
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:95   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/fcntl2.h:57   read; locks held: {}; thread: ; exp: __path
    /usr/include/x86_64-linux-gnu/bits/fcntl2.h:59   read; locks held: {}; thread: ; exp: __path
    pigz.c:763   read; locks held: {}; thread: ; exp: ptr
    pigz.c:931   read; locks held: {}; thread: ; exp: (char const   *)g.outf
    pigz.c:995   read; locks held: {}; thread: ; exp: (char const   *)cpy
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:3072   read; locks held: {}; thread: ; exp: (char const   *)nm
    pigz.c:3114   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:3174   read; locks held: {}; thread: ; exp: (char const   *)g.hcomm
    pigz.c:3849   read; locks held: {}; thread: ; exp: (char const   *)path
    pigz.c:3862   read; locks held: {}; thread: ; exp: (char const   * __restrict  )from
    pigz.c:3866   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:3869   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:3876   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:3888   read; locks held: {}; thread: ; exp: (char const   *)path
    pigz.c:3936   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:3940   read; locks held: {}; thread: ; exp: (char const   * __restrict  )g.inf
    pigz.c:3948   read; locks held: {}; thread: ; exp: (char const   * __restrict  )g.inf
    pigz.c:3960   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:3990   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:4190   read; locks held: {}; thread: ; exp: (char const   *)g.outf
    pigz.c:4220   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:763   free; locks held: {}; thread: ; exp: ptr
    pigz.c:932   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:981   free; locks held: {}; thread: ; exp: *mem
    pigz.c:1106   free; locks held: {}; thread: ; exp: wrap
    pigz.c:2288   free; locks held: {}; thread: ; exp: strm
    pigz.c:2289   free; locks held: {}; thread: ; exp: out
    pigz.c:2290   free; locks held: {}; thread: ; exp: next
    pigz.c:2291   free; locks held: {}; thread: ; exp: in
    pigz.c:2653   free; locks held: {}; thread: ; exp: g.hname
    pigz.c:2654   free; locks held: {}; thread: ; exp: g.hcomm
    pigz.c:2824   free; locks held: {}; thread: ; exp: g.hname
    pigz.c:2825   free; locks held: {}; thread: ; exp: g.hcomm
    pigz.c:3037   free; locks held: {}; thread: ; exp: g.hcomm
    pigz.c:4013   free; locks held: {}; thread: ; exp: roll
    pigz.c:4156   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:4191   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:4226   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:4732   free; locks held: {}; thread: ; exp: g.inf
C184  (alloc@sid:966).next_in
    pigz.c:1309   write; locks held: {}; thread: ; exp: buf
    pigz.c:1313   write; locks held: {}; thread: ; exp: buf
    pigz.c:2309   write; locks held: {}; thread: ; exp: strm
    pigz.c:2323   write; locks held: {}; thread: ; exp: strm
    pigz.c:2324   write; locks held: {}; thread: ; exp: strm
    pigz.c:2416   write; locks held: {}; thread: ; exp: strm
    pigz.c:2422   write; locks held: {}; thread: ; exp: strm
    pigz.c:2435   write; locks held: {}; thread: ; exp: strm
    pigz.c:2436   write; locks held: {}; thread: ; exp: strm
    pigz.c:2438   write; locks held: {}; thread: ; exp: strm
    pigz.c:2441   write; locks held: {}; thread: ; exp: strm
    pigz.c:2443   write; locks held: {}; thread: ; exp: strm
    pigz.c:2445   write; locks held: {}; thread: ; exp: strm
    pigz.c:2449   write; locks held: {}; thread: ; exp: strm
    pigz.c:2454   write; locks held: {}; thread: ; exp: strm
    pigz.c:2457   write; locks held: {}; thread: ; exp: strm
    pigz.c:1309   read; locks held: {}; thread: ; exp: buf
    pigz.c:1313   read; locks held: {}; thread: ; exp: buf
    pigz.c:2309   read; locks held: {}; thread: ; exp: strm
    pigz.c:2323   read; locks held: {}; thread: ; exp: strm
    pigz.c:2324   read; locks held: {}; thread: ; exp: strm
    pigz.c:2416   read; locks held: {}; thread: ; exp: strm
    pigz.c:2422   read; locks held: {}; thread: ; exp: strm
    pigz.c:2435   read; locks held: {}; thread: ; exp: strm
    pigz.c:2436   read; locks held: {}; thread: ; exp: strm
    pigz.c:2438   read; locks held: {}; thread: ; exp: strm
    pigz.c:2441   read; locks held: {}; thread: ; exp: strm
    pigz.c:2443   read; locks held: {}; thread: ; exp: strm
    pigz.c:2445   read; locks held: {}; thread: ; exp: strm
    pigz.c:2449   read; locks held: {}; thread: ; exp: strm
    pigz.c:2454   read; locks held: {}; thread: ; exp: strm
    pigz.c:2457   read; locks held: {}; thread: ; exp: strm
    pigz.c:2287   free; locks held: {}; thread: ; exp: strm
    pigz.c:1309   call; locks held: {}; thread: ; exp: buf
    pigz.c:1313   call; locks held: {}; thread: ; exp: buf
    pigz.c:2323   call; locks held: {}; thread: ; exp: strm
    pigz.c:2324   call; locks held: {}; thread: ; exp: strm
    pigz.c:2416   call; locks held: {}; thread: ; exp: strm
    pigz.c:2436   call; locks held: {}; thread: ; exp: strm
    pigz.c:2441   call; locks held: {}; thread: ; exp: strm
    pigz.c:2443   call; locks held: {}; thread: ; exp: strm
    pigz.c:1309   spawn; locks held: {}; thread: ; exp: buf
    pigz.c:1313   spawn; locks held: {}; thread: ; exp: buf
    pigz.c:2323   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2324   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2416   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2436   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2441   spawn; locks held: {}; thread: ; exp: strm
    pigz.c:2443   spawn; locks held: {}; thread: ; exp: strm
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    pigz.c:3323   write; locks held: {}; thread: ; exp: & *buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:763   read; locks held: {}; thread: ; exp: ptr
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:1122   read; locks held: {}; thread: ; exp: (char const   *)tmp
    pigz.c:1136   read; locks held: {}; thread: ; exp: (char const   *)tmp___3
    pigz.c:1177   read; locks held: {}; thread: ; exp: (char const   *)g.name
    pigz.c:1202   read; locks held: {}; thread: ; exp: (char const   *)tmp___4
    pigz.c:1223   read; locks held: {}; thread: ; exp: (char const   *)tmp___10
    pigz.c:4115   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:763   free; locks held: {}; thread: ; exp: ptr
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   write; locks held: {}; thread: ; exp: __dest
    pigz.c:1093   write; locks held: {}; thread: ; exp: & *tmp___6
    pigz.c:1098   write; locks held: {}; thread: ; exp: & *tmp___7
    pigz.c:2343   write; locks held: {}; thread: ; exp: & strm->next_in
    pigz.c:2380   write; locks held: {}; thread: ; exp: & strm->next_in
    pigz.c:2504   write; locks held: {}; thread: ; exp: & strm->next_in
    pigz.c:2508   write; locks held: {}; thread: ; exp: & strm->next_in
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:95   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/fcntl2.h:57   read; locks held: {}; thread: ; exp: __path
    /usr/include/x86_64-linux-gnu/bits/fcntl2.h:59   read; locks held: {}; thread: ; exp: __path
    pigz.c:763   read; locks held: {}; thread: ; exp: ptr
    pigz.c:931   read; locks held: {}; thread: ; exp: (char const   *)g.outf
    pigz.c:995   read; locks held: {}; thread: ; exp: (char const   *)cpy
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:2362   read; locks held: {}; thread: ; exp: & strm->next_in
    pigz.c:2374   read; locks held: {}; thread: ; exp: & strm->next_in
    pigz.c:2378   read; locks held: {}; thread: ; exp: & strm->next_in
    pigz.c:2421   read; locks held: {}; thread: ; exp: & strm->next_in
    pigz.c:2421   read; locks held: {}; thread: ; exp: & strm->next_in
    pigz.c:2429   read; locks held: {}; thread: ; exp: & strm->next_in
    pigz.c:2429   read; locks held: {}; thread: ; exp: & strm->next_in
    pigz.c:2466   read; locks held: {}; thread: ; exp: & strm->next_in
    pigz.c:2503   read; locks held: {}; thread: ; exp: & strm->next_in
    pigz.c:2503   read; locks held: {}; thread: ; exp: & strm->next_in
    pigz.c:2504   read; locks held: {}; thread: ; exp: & strm->next_in
    pigz.c:2507   read; locks held: {}; thread: ; exp: & strm->next_in
    pigz.c:2507   read; locks held: {}; thread: ; exp: & strm->next_in
    pigz.c:2508   read; locks held: {}; thread: ; exp: & strm->next_in
    pigz.c:3072   read; locks held: {}; thread: ; exp: (char const   *)nm
    pigz.c:3114   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:3174   read; locks held: {}; thread: ; exp: (char const   *)g.hcomm
    pigz.c:3849   read; locks held: {}; thread: ; exp: (char const   *)path
    pigz.c:3862   read; locks held: {}; thread: ; exp: (char const   * __restrict  )from
    pigz.c:3866   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:3869   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:3876   read; locks held: {}; thread: ; exp: (char const   *)to
    pigz.c:3888   read; locks held: {}; thread: ; exp: (char const   *)path
    pigz.c:3936   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:3940   read; locks held: {}; thread: ; exp: (char const   * __restrict  )g.inf
    pigz.c:3948   read; locks held: {}; thread: ; exp: (char const   * __restrict  )g.inf
    pigz.c:3960   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:3990   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:4190   read; locks held: {}; thread: ; exp: (char const   *)g.outf
    pigz.c:4220   read; locks held: {}; thread: ; exp: (char const   *)g.inf
    pigz.c:763   free; locks held: {}; thread: ; exp: ptr
    pigz.c:932   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:981   free; locks held: {}; thread: ; exp: *mem
    pigz.c:1106   free; locks held: {}; thread: ; exp: wrap
    pigz.c:2288   free; locks held: {}; thread: ; exp: strm
    pigz.c:2289   free; locks held: {}; thread: ; exp: out
    pigz.c:2290   free; locks held: {}; thread: ; exp: next
    pigz.c:2291   free; locks held: {}; thread: ; exp: in
    pigz.c:2653   free; locks held: {}; thread: ; exp: g.hname
    pigz.c:2654   free; locks held: {}; thread: ; exp: g.hcomm
    pigz.c:2824   free; locks held: {}; thread: ; exp: g.hname
    pigz.c:2825   free; locks held: {}; thread: ; exp: g.hcomm
    pigz.c:3037   free; locks held: {}; thread: ; exp: g.hcomm
    pigz.c:4013   free; locks held: {}; thread: ; exp: roll
    pigz.c:4156   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:4191   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:4226   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:4732   free; locks held: {}; thread: ; exp: g.inf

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
