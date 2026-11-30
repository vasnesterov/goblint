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
C097  (alloc@sid:8211)
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:763   read; locks held: {}; thread: ; exp: ptr
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:763   free; locks held: {}; thread: ; exp: ptr
    zopfli/src/zopfli/deflate.c:40   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:40   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:40   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:51   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:51   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:51   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:68   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:68   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:68   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:652   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:652   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:652   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:653   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:653   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:653   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:654   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:654   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:654   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:655   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:655   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:655   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: & *(*out___0)
    pigz.c:2501   free; locks held: {}; thread: ; exp: def
    zopfli/src/zopfli/deflate.c:40   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:51   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:68   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:652   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:653   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:654   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:655   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:658   free; locks held: {}; thread: ; exp: *out___0
C098  (alloc@sid:8211)[?]
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    pigz.c:2489   write; locks held: {}; thread: ; exp: & *(def + (size - 1UL))
    pigz.c:2491   write; locks held: {}; thread: ; exp: & *(def + (size - 1UL))
    zopfli/src/zopfli/deflate.c:40   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:41   write; locks held: {}; thread: ; exp: & *(*out___0 + (*outsize - 1UL))
    zopfli/src/zopfli/deflate.c:51   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:52   write; locks held: {}; thread: ; exp: & *(*out___0 + (*outsize - 1UL))
    zopfli/src/zopfli/deflate.c:68   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:69   write; locks held: {}; thread: ; exp: & *(*out___0 + (*outsize - 1UL))
    zopfli/src/zopfli/deflate.c:652   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:653   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:654   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:655   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:658   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:763   read; locks held: {}; thread: ; exp: ptr
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:2489   read; locks held: {}; thread: ; exp: & *(def + (size - 1UL))
    zopfli/src/zopfli/deflate.c:41   read; locks held: {}; thread: ; exp: & *(*out___0 + (*outsize - 1UL))
    zopfli/src/zopfli/deflate.c:52   read; locks held: {}; thread: ; exp: & *(*out___0 + (*outsize - 1UL))
    zopfli/src/zopfli/deflate.c:69   read; locks held: {}; thread: ; exp: & *(*out___0 + (*outsize - 1UL))
    pigz.c:763   free; locks held: {}; thread: ; exp: ptr
    zopfli/src/zopfli/deflate.c:40   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:40   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:40   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:51   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:51   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:51   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:68   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:68   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:68   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:652   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:652   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:652   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:653   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:653   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:653   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:654   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:654   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:654   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:655   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:655   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:655   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: & *(*out___0)
    pigz.c:2501   free; locks held: {}; thread: ; exp: def
    zopfli/src/zopfli/deflate.c:40   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:51   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:68   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:652   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:653   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:654   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:655   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:658   free; locks held: {}; thread: ; exp: *out___0
C099  (alloc@sid:8214)
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:763   read; locks held: {}; thread: ; exp: ptr
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:763   free; locks held: {}; thread: ; exp: ptr
    zopfli/src/zopfli/deflate.c:40   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:40   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:40   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:51   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:51   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:51   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:68   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:68   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:68   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:652   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:652   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:652   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:653   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:653   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:653   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:654   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:654   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:654   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:655   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:655   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:655   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: & *(*out___0)
    pigz.c:2501   free; locks held: {}; thread: ; exp: def
    zopfli/src/zopfli/deflate.c:40   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:51   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:68   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:652   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:653   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:654   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:655   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:658   free; locks held: {}; thread: ; exp: *out___0
C100  (alloc@sid:8214)[?]
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    pigz.c:2489   write; locks held: {}; thread: ; exp: & *(def + (size - 1UL))
    pigz.c:2491   write; locks held: {}; thread: ; exp: & *(def + (size - 1UL))
    zopfli/src/zopfli/deflate.c:40   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:41   write; locks held: {}; thread: ; exp: & *(*out___0 + (*outsize - 1UL))
    zopfli/src/zopfli/deflate.c:51   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:52   write; locks held: {}; thread: ; exp: & *(*out___0 + (*outsize - 1UL))
    zopfli/src/zopfli/deflate.c:68   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:69   write; locks held: {}; thread: ; exp: & *(*out___0 + (*outsize - 1UL))
    zopfli/src/zopfli/deflate.c:652   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:653   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:654   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:655   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:658   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:763   read; locks held: {}; thread: ; exp: ptr
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:2489   read; locks held: {}; thread: ; exp: & *(def + (size - 1UL))
    zopfli/src/zopfli/deflate.c:41   read; locks held: {}; thread: ; exp: & *(*out___0 + (*outsize - 1UL))
    zopfli/src/zopfli/deflate.c:52   read; locks held: {}; thread: ; exp: & *(*out___0 + (*outsize - 1UL))
    zopfli/src/zopfli/deflate.c:69   read; locks held: {}; thread: ; exp: & *(*out___0 + (*outsize - 1UL))
    pigz.c:763   free; locks held: {}; thread: ; exp: ptr
    zopfli/src/zopfli/deflate.c:40   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:40   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:40   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:51   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:51   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:51   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:68   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:68   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:68   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:652   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:652   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:652   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:653   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:653   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:653   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:654   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:654   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:654   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:655   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:655   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:655   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: & *(*out___0)
    pigz.c:2501   free; locks held: {}; thread: ; exp: def
    zopfli/src/zopfli/deflate.c:40   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:51   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:68   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:652   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:653   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:654   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:655   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:658   free; locks held: {}; thread: ; exp: *out___0
C101  (alloc@sid:8238)
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:763   read; locks held: {}; thread: ; exp: ptr
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:763   free; locks held: {}; thread: ; exp: ptr
    zopfli/src/zopfli/deflate.c:40   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:40   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:40   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:51   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:51   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:51   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:68   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:68   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:68   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:652   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:652   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:652   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:653   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:653   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:653   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:654   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:654   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:654   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:655   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:655   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:655   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: & *(*out___0)
    pigz.c:2501   free; locks held: {}; thread: ; exp: def
    zopfli/src/zopfli/deflate.c:40   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:51   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:68   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:652   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:653   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:654   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:655   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:658   free; locks held: {}; thread: ; exp: *out___0
C102  (alloc@sid:8238)[?]
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    pigz.c:2489   write; locks held: {}; thread: ; exp: & *(def + (size - 1UL))
    pigz.c:2491   write; locks held: {}; thread: ; exp: & *(def + (size - 1UL))
    zopfli/src/zopfli/deflate.c:40   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:41   write; locks held: {}; thread: ; exp: & *(*out___0 + (*outsize - 1UL))
    zopfli/src/zopfli/deflate.c:51   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:52   write; locks held: {}; thread: ; exp: & *(*out___0 + (*outsize - 1UL))
    zopfli/src/zopfli/deflate.c:68   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:69   write; locks held: {}; thread: ; exp: & *(*out___0 + (*outsize - 1UL))
    zopfli/src/zopfli/deflate.c:652   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:653   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:654   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:655   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:658   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:763   read; locks held: {}; thread: ; exp: ptr
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:2489   read; locks held: {}; thread: ; exp: & *(def + (size - 1UL))
    zopfli/src/zopfli/deflate.c:41   read; locks held: {}; thread: ; exp: & *(*out___0 + (*outsize - 1UL))
    zopfli/src/zopfli/deflate.c:52   read; locks held: {}; thread: ; exp: & *(*out___0 + (*outsize - 1UL))
    zopfli/src/zopfli/deflate.c:69   read; locks held: {}; thread: ; exp: & *(*out___0 + (*outsize - 1UL))
    pigz.c:763   free; locks held: {}; thread: ; exp: ptr
    zopfli/src/zopfli/deflate.c:40   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:40   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:40   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:51   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:51   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:51   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:68   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:68   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:68   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:652   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:652   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:652   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:653   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:653   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:653   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:654   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:654   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:654   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:655   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:655   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:655   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: & *(*out___0)
    pigz.c:2501   free; locks held: {}; thread: ; exp: def
    zopfli/src/zopfli/deflate.c:40   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:51   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:68   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:652   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:653   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:654   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:655   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:658   free; locks held: {}; thread: ; exp: *out___0
C103  (alloc@sid:8241)
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:763   read; locks held: {}; thread: ; exp: ptr
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:763   free; locks held: {}; thread: ; exp: ptr
    zopfli/src/zopfli/deflate.c:40   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:40   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:40   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:51   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:51   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:51   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:68   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:68   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:68   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:652   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:652   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:652   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:653   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:653   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:653   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:654   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:654   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:654   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:655   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:655   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:655   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: & *(*out___0)
    pigz.c:2501   free; locks held: {}; thread: ; exp: def
    zopfli/src/zopfli/deflate.c:40   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:51   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:68   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:652   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:653   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:654   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:655   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:658   free; locks held: {}; thread: ; exp: *out___0
C104  (alloc@sid:8241)[?]
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    pigz.c:2489   write; locks held: {}; thread: ; exp: & *(def + (size - 1UL))
    pigz.c:2491   write; locks held: {}; thread: ; exp: & *(def + (size - 1UL))
    zopfli/src/zopfli/deflate.c:40   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:41   write; locks held: {}; thread: ; exp: & *(*out___0 + (*outsize - 1UL))
    zopfli/src/zopfli/deflate.c:51   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:52   write; locks held: {}; thread: ; exp: & *(*out___0 + (*outsize - 1UL))
    zopfli/src/zopfli/deflate.c:68   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:69   write; locks held: {}; thread: ; exp: & *(*out___0 + (*outsize - 1UL))
    zopfli/src/zopfli/deflate.c:652   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:653   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:654   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:655   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    zopfli/src/zopfli/deflate.c:658   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:763   read; locks held: {}; thread: ; exp: ptr
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:2489   read; locks held: {}; thread: ; exp: & *(def + (size - 1UL))
    zopfli/src/zopfli/deflate.c:41   read; locks held: {}; thread: ; exp: & *(*out___0 + (*outsize - 1UL))
    zopfli/src/zopfli/deflate.c:52   read; locks held: {}; thread: ; exp: & *(*out___0 + (*outsize - 1UL))
    zopfli/src/zopfli/deflate.c:69   read; locks held: {}; thread: ; exp: & *(*out___0 + (*outsize - 1UL))
    pigz.c:763   free; locks held: {}; thread: ; exp: ptr
    zopfli/src/zopfli/deflate.c:40   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:40   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:40   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:51   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:51   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:51   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:68   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:68   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:68   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:652   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:652   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:652   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:653   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:653   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:653   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:654   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:654   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:654   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:655   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:655   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:655   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: (void *)*out___0
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: & *(*out___0)
    pigz.c:2501   free; locks held: {}; thread: ; exp: def
    zopfli/src/zopfli/deflate.c:40   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:51   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:68   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:652   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:653   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:654   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:655   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:658   free; locks held: {}; thread: ; exp: *out___0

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
