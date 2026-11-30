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
C081  (alloc@sid:966@tid:main).out
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:2206   write; locks held: {}; thread: ; exp: & job->out
    pigz.c:931   read; locks held: {}; thread: ; exp: (char const   *)g.outf
    pigz.c:2208   read; locks held: {}; thread: ; exp: & job->out
    pigz.c:2215   read; locks held: {}; thread: ; exp: & job->out
    pigz.c:932   free; locks held: {}; thread: ; exp: g.outf
C082  (alloc@sid:966@tid:main).pool
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:1497   write; locks held: {}; thread: ; exp: & space->pool
    pigz.c:931   read; locks held: {}; thread: ; exp: (char const   *)g.outf
    pigz.c:1538   read; locks held: {}; thread: ; exp: & space->pool
    pigz.c:932   free; locks held: {}; thread: ; exp: g.outf
C083  (alloc@sid:966@tid:main).seq
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:2222   write; locks held: {}; thread: ; exp: & job->seq
    pigz.c:931   read; locks held: {}; thread: ; exp: (char const   *)g.outf
    pigz.c:932   free; locks held: {}; thread: ; exp: g.outf
C084  (alloc@sid:966@tid:main).size
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:1495   write; locks held: {}; thread: ; exp: & space->size
    pigz.c:931   read; locks held: {}; thread: ; exp: (char const   *)g.outf
    pigz.c:2099   read; locks held: {}; thread: ; exp: & next___0->size
    pigz.c:2118   read; locks held: {}; thread: ; exp: & next___0->size
    pigz.c:2153   read; locks held: {}; thread: ; exp: & curr->size
    pigz.c:932   free; locks held: {}; thread: ; exp: g.outf
C085  (alloc@sid:966@tid:main).use
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:1493   write; locks held: {}; thread: ; exp: & space->use
    pigz.c:931   read; locks held: {}; thread: ; exp: (char const   *)g.outf
    pigz.c:1520   read; locks held: {}; thread: ; exp: & space->use
    pigz.c:1521   read; locks held: {}; thread: ; exp: & space->use
    pigz.c:1523   read; locks held: {}; thread: ; exp: & space->use
    pigz.c:1533   read; locks held: {}; thread: ; exp: & space->use
    pigz.c:1534   read; locks held: {}; thread: ; exp: & space->use
    pigz.c:1536   read; locks held: {}; thread: ; exp: & space->use
    pigz.c:932   free; locks held: {}; thread: ; exp: g.outf
C086  (alloc@sid:966@tid:main).zalloc
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    pigz.c:2307   write; locks held: {}; thread: ; exp: & strm->zalloc
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:931   read; locks held: {}; thread: ; exp: (char const   *)g.outf
    pigz.c:932   free; locks held: {}; thread: ; exp: g.outf
C087  (alloc@sid:966@tid:main).zfree
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    pigz.c:2306   write; locks held: {}; thread: ; exp: & strm->zfree
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:931   read; locks held: {}; thread: ; exp: (char const   *)g.outf
    pigz.c:932   free; locks held: {}; thread: ; exp: g.outf
C088  (alloc@sid:966@tid:main)[?]
    pigz.c:1309   write; locks held: {}; thread: ; exp: buf
    pigz.c:1313   write; locks held: {}; thread: ; exp: buf
    pigz.c:1309   read; locks held: {}; thread: ; exp: buf
    pigz.c:1313   read; locks held: {}; thread: ; exp: buf
    pigz.c:1309   call; locks held: {}; thread: ; exp: buf
    pigz.c:1313   call; locks held: {}; thread: ; exp: buf
    pigz.c:1309   spawn; locks held: {}; thread: ; exp: buf
    pigz.c:1313   spawn; locks held: {}; thread: ; exp: buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    pigz.c:2889   write; locks held: {}; thread: ; exp: & *next___0
    pigz.c:3046   write; locks held: {}; thread: ; exp: & *(g.hcomm + i)
    pigz.c:3047   write; locks held: {}; thread: ; exp: & *(g.hcomm + len)
    pigz.c:3956   write; locks held: {}; thread: ; exp: & *(g.inf + len)
    pigz.c:4010   write; locks held: {}; thread: ; exp: & *(g.inf + len)
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:995   read; locks held: {}; thread: ; exp: (char const   *)cpy
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:2396   read; locks held: {}; thread: ; exp: & *tmp___5
    pigz.c:3045   read; locks held: {}; thread: ; exp: & *(g.hcomm + i)
    pigz.c:3076   read; locks held: {}; thread: ; exp: (char const   *)nm
    pigz.c:3076   read; locks held: {}; thread: ; exp: (char const   *)nm
    pigz.c:3076   read; locks held: {}; thread: ; exp: (char const   *)nm
    pigz.c:3083   read; locks held: {}; thread: ; exp: (char const   *)nm
    pigz.c:3083   read; locks held: {}; thread: ; exp: (char const   *)nm
    pigz.c:3083   read; locks held: {}; thread: ; exp: (char const   *)nm
    pigz.c:3083   read; locks held: {}; thread: ; exp: (char const   *)nm
    pigz.c:3089   read; locks held: {}; thread: ; exp: (char const   *)nm
    pigz.c:3089   read; locks held: {}; thread: ; exp: (char const   *)nm
    pigz.c:3089   read; locks held: {}; thread: ; exp: (char const   *)nm
    pigz.c:3089   read; locks held: {}; thread: ; exp: (char const   *)nm
    pigz.c:3116   read; locks held: {}; thread: ; exp: (char const   *)(g.inf + n)
    pigz.c:4004   read; locks held: {}; thread: ; exp: & *(g.inf + (len - 1UL))
    pigz.c:4006   read; locks held: {}; thread: ; exp: & *(roll + off)
    pigz.c:4006   read; locks held: {}; thread: ; exp: (char const   *)(roll + off)
    pigz.c:4018   read; locks held: {}; thread: ; exp: (char const   *)((g.inf + len) - tmp___13)
    pigz.c:4118   read; locks held: {}; thread: ; exp: (char const   *)(to + len)
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: & *(in___0 + (pos + i))
    zopfli/src/zopfli/lz77.c:281   read; locks held: {}; thread: ; exp: & *(data + (pos + i))
    zopfli/src/zopfli/lz77.c:281   read; locks held: {}; thread: ; exp: & *(data + ((pos - (size_t )dist) + i))
    zopfli/src/zopfli/lz77.c:282   read; locks held: {}; thread: ; exp: & *(data + (pos + i))
    zopfli/src/zopfli/lz77.c:282   read; locks held: {}; thread: ; exp: & *(data + ((pos - (size_t )dist) + i))
    zopfli/src/zopfli/lz77.c:304   read; locks held: {}; thread: ; exp: & *((size_t const   *)scan)
    zopfli/src/zopfli/lz77.c:304   read; locks held: {}; thread: ; exp: & *((size_t const   *)match)
    zopfli/src/zopfli/lz77.c:327   read; locks held: {}; thread: ; exp: & *scan
    zopfli/src/zopfli/lz77.c:327   read; locks held: {}; thread: ; exp: & *match
    zopfli/src/zopfli/lz77.c:479   read; locks held: {}; thread: ; exp: & *(scan + (int )bestlength)
    zopfli/src/zopfli/lz77.c:479   read; locks held: {}; thread: ; exp: & *(match + (int )bestlength)
    zopfli/src/zopfli/lz77.c:484   read; locks held: {}; thread: ; exp: & *scan
    zopfli/src/zopfli/lz77.c:484   read; locks held: {}; thread: ; exp: & *match
    zopfli/src/zopfli/lz77.c:585   read; locks held: {}; thread: ; exp: & *(in___0 + (i - 1UL))
    zopfli/src/zopfli/lz77.c:623   read; locks held: {}; thread: ; exp: & *(in___0 + i)
    zopfli/src/zopfli/hash.c:107   read; locks held: {}; thread: ; exp: & *(array + ((pos + 3UL) - 1UL))
    zopfli/src/zopfli/hash.c:121   read; locks held: {}; thread: ; exp: & *(array + pos)
    zopfli/src/zopfli/hash.c:121   read; locks held: {}; thread: ; exp: & *(array + ((pos + amount) + 1UL))
    zopfli/src/zopfli/hash.c:141   read; locks held: {}; thread: ; exp: & *(array + pos)
    zopfli/src/zopfli/hash.c:142   read; locks held: {}; thread: ; exp: & *(array + (pos + 1UL))
    zopfli/src/zopfli/squeeze.c:278   read; locks held: {}; thread: ; exp: & *(in___0 + i)
    zopfli/src/zopfli/squeeze.c:377   read; locks held: {}; thread: ; exp: & *(in___0 + pos)
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    pigz.c:1093   write; locks held: {}; thread: ; exp: & *tmp___6
    pigz.c:1098   write; locks held: {}; thread: ; exp: & *tmp___7
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    pigz.c:931   read; locks held: {}; thread: ; exp: (char const   *)g.outf
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:932   free; locks held: {}; thread: ; exp: g.outf

## Goblint
The candidates above are the warnings of the static analyser Goblint, run with its `large-program` configuration
(a coarse configuration; the default one did not finish on this program; these are the warnings left with the more precise settings `config=large-program ana.activated+=threadflag ana.activated+=threadid ana.activated+=threadJoins ana.activated+=mhp ana.activated+=threadreturn`). Goblint is sound: a location it does not warn about has no race (under the assumptions it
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
