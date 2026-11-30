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
C001  (alloc@sid:10313@tid:main).sublen
    pigz.c:3323   write; locks held: {}; thread: ; exp: & *buf
    zopfli/src/zopfli/cache.c:33   write; locks held: {}; thread: ; exp: & lmc->sublen
    zopfli/src/zopfli/cache.c:34   read; locks held: {}; thread: ; exp: & lmc->sublen
    zopfli/src/zopfli/cache.c:45   read; locks held: {}; thread: ; exp: & lmc->sublen
    zopfli/src/zopfli/cache.c:51   read; locks held: {}; thread: ; exp: & lmc->sublen
    zopfli/src/zopfli/cache.c:66   read; locks held: {}; thread: ; exp: & lmc->sublen
    zopfli/src/zopfli/cache.c:98   read; locks held: {}; thread: ; exp: & lmc->sublen
    zopfli/src/zopfli/cache.c:119   read; locks held: {}; thread: ; exp: & lmc->sublen
    zopfli/src/zopfli/lz77.c:239   free; locks held: {}; thread: ; exp: s->lmc
C002  (alloc@sid:10786@tid:main)
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    zopfli/src/zopfli/cache.c:51   free; locks held: {}; thread: ; exp: lmc->sublen
C003  (alloc@sid:10786@tid:main)[?]
    zopfli/src/zopfli/cache.c:101   read; locks held: {}; thread: ; exp: & *(cache + (j * 3UL + 1UL))
    zopfli/src/zopfli/cache.c:121   read; locks held: {}; thread: ; exp: & *(cache + 1)
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    zopfli/src/zopfli/cache.c:45   write; locks held: {}; thread: ; exp: & *(lmc->sublen + i)
    zopfli/src/zopfli/cache.c:70   write; locks held: {}; thread: ; exp: & *(cache + j * 3UL)
    zopfli/src/zopfli/cache.c:71   write; locks held: {}; thread: ; exp: & *(cache + (j * 3UL + 1UL))
    zopfli/src/zopfli/cache.c:72   write; locks held: {}; thread: ; exp: & *(cache + (j * 3UL + 2UL))
    zopfli/src/zopfli/cache.c:80   write; locks held: {}; thread: ; exp: & *(cache + 21)
    zopfli/src/zopfli/cache.c:100   read; locks held: {}; thread: ; exp: & *(cache + j * 3UL)
    zopfli/src/zopfli/cache.c:122   read; locks held: {}; thread: ; exp: & *(cache + 21)
C004  (alloc@sid:9804@tid:main)
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    zopfli/src/zopfli/blocksplitter.c:272   free; locks held: {}; thread: ; exp: done
C005  (alloc@sid:9804@tid:main)[?]
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    zopfli/src/zopfli/blocksplitter.c:205   read; locks held: {}; thread: ; exp: & *(done + start)
    zopfli/src/zopfli/blocksplitter.c:229   write; locks held: {}; thread: ; exp: & *(done + i)
    zopfli/src/zopfli/blocksplitter.c:252   write; locks held: {}; thread: ; exp: & *(done + lstart)
C006  (unsigned char *)
    pigz.c:3323   write; locks held: {}; thread: ; exp: & *buf
C007  33 locations: threads_lock.value; (alloc@sid:7866@tid:inb); (alloc@sid:7866@tid:inb).done; (alloc@sid:7866@tid:inb).file; (alloc@sid:7866@tid:inb).id; (alloc@sid:7866@tid:inb).line ...
    yarn.c:210   free; locks held: {}; thread: ; exp: bolt
    yarn.c:356   free; locks held: {}; thread: ; exp: ally
    yarn.c:268   free; locks held: {}; thread: ; exp: capsule
    yarn.c:343   read; locks held: {threads_lock.mutex}; thread: ; exp: & *prior
    yarn.c:354   write; locks held: {threads_lock.mutex}; thread: ; exp: & *prior
    yarn.c:391   free; locks held: {threads_lock.mutex}; thread: ; exp: match
    yarn.c:168   read; locks held: {}; thread: ; exp: & bolt->value
    yarn.c:151   write; locks held: {}; thread: ; exp: & bolt->value
    yarn.c:247   read; locks held: {threads_lock.mutex}; thread: ; exp: & *prior
    yarn.c:258   write; locks held: {threads_lock.mutex}; thread: ; exp: & *prior
    yarn.c:335   read; locks held: {}; thread: ; exp: & ally->id
    yarn.c:352   read; locks held: {threads_lock.mutex}; thread: ; exp: & match->done
    yarn.c:354   read; locks held: {threads_lock.mutex}; thread: ; exp: & match->next
    yarn.c:244   read; locks held: {}; thread: ; exp: & capsule->file
    yarn.c:264   read; locks held: {threads_lock.mutex}; thread: ; exp: & capsule->file
    yarn.c:318   write; locks held: {threads_lock.mutex}; thread: ; exp: (pthread_t * __restrict  )(& th->id)
    yarn.c:376   read; locks held: {threads_lock.mutex}; thread: ; exp: & *prior
    yarn.c:390   write; locks held: {threads_lock.mutex}; thread: ; exp: & *prior
    yarn.c:153   read; locks held: {}; thread: ; exp: & bolt->value
    yarn.c:153   write; locks held: {}; thread: ; exp: & bolt->value
    yarn.c:175   read; locks held: {}; thread: ; exp: & bolt->value
    yarn.c:132   write; locks held: {}; thread: ; exp: & bolt->value
    yarn.c:198   read; locks held: {}; thread: ; exp: & bolt->value
    yarn.c:248   read; locks held: {threads_lock.mutex}; thread: ; exp: & match->id
    yarn.c:256   write; locks held: {threads_lock.mutex}; thread: ; exp: & match->done
    yarn.c:258   read; locks held: {threads_lock.mutex}; thread: ; exp: & match->next
    yarn.c:259   write; locks held: {threads_lock.mutex}; thread: ; exp: & match->next
    yarn.c:300   write; locks held: {}; thread: ; exp: & capsule->probe
    yarn.c:301   write; locks held: {}; thread: ; exp: & capsule->payload
    yarn.c:302   write; locks held: {}; thread: ; exp: & capsule->file
    yarn.c:303   write; locks held: {}; thread: ; exp: & capsule->line
    yarn.c:326   write; locks held: {threads_lock.mutex}; thread: ; exp: & th->done
    yarn.c:327   write; locks held: {threads_lock.mutex}; thread: ; exp: & th->next
    yarn.c:353   read; locks held: {threads_lock.mutex}; thread: ; exp: & threads_lock.value
    yarn.c:353   write; locks held: {threads_lock.mutex}; thread: ; exp: & threads_lock.value
    yarn.c:377   read; locks held: {threads_lock.mutex}; thread: ; exp: & match->done
    yarn.c:386   read; locks held: {threads_lock.mutex}; thread: ; exp: & match->id
    yarn.c:390   read; locks held: {threads_lock.mutex}; thread: ; exp: & match->next
    pigz.c:2584   write; locks held: {}; thread: ; exp: & g.load_thread
    pigz.c:2604   read; locks held: {}; thread: ; exp: & g.load_thread
    ... and 10 more access lines
C008  81 locations: (alloc@sid:8238@tid:main); (alloc@sid:8238@tid:main)[?]; (alloc@sid:966@tid:main); (alloc@sid:966@tid:main).avail_in; (alloc@sid:966@tid:main).avail_out; (alloc@sid:966@tid:main).buf ...
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    zopfli/src/zopfli/deflate.c:658   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:40   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:51   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:68   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:652   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:653   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:654   read; locks held: {}; thread: ; exp: & *(*out___0)
    zopfli/src/zopfli/deflate.c:655   read; locks held: {}; thread: ; exp: & *(*out___0)
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:2912   read; locks held: {}; thread: ; exp: & *tmp___110
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    pigz.c:931   read; locks held: {}; thread: ; exp: (char const   *)g.outf
    pigz.c:2769   read; locks held: {}; thread: ; exp: & *tmp___14
    pigz.c:2774   read; locks held: {}; thread: ; exp: & *tmp___29
    pigz.c:2783   read; locks held: {}; thread: ; exp: & *tmp___45
    pigz.c:2790   read; locks held: {}; thread: ; exp: & *tmp___59
    pigz.c:2864   read; locks held: {}; thread: ; exp: & *tmp___29
    pigz.c:2867   read; locks held: {}; thread: ; exp: & *tmp___44
    pigz.c:2868   read; locks held: {}; thread: ; exp: & *tmp___58
    pigz.c:2869   read; locks held: {}; thread: ; exp: & *tmp___72
    pigz.c:2962   read; locks held: {}; thread: ; exp: & *tmp___0
    pigz.c:3511   read; locks held: {}; thread: ; exp: & *tmp___4
    pigz.c:3512   read; locks held: {}; thread: ; exp: & *tmp___18
    pigz.c:3513   read; locks held: {}; thread: ; exp: & *tmp___32
    pigz.c:3553   read; locks held: {}; thread: ; exp: & *tmp___46
    pigz.c:3560   read; locks held: {}; thread: ; exp: & *tmp___61
    pigz.c:3561   read; locks held: {}; thread: ; exp: & *tmp___75
    pigz.c:3587   read; locks held: {}; thread: ; exp: & *tmp___105
    pigz.c:3588   read; locks held: {}; thread: ; exp: & *tmp___119
    pigz.c:932   free; locks held: {}; thread: ; exp: g.outf
    pigz.c:2921   read; locks held: {}; thread: ; exp: & *tmp___126
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    pigz.c:2489   read; locks held: {}; thread: ; exp: & *(def + (size - 1UL))
    pigz.c:2489   write; locks held: {}; thread: ; exp: & *(def + (size - 1UL))
    pigz.c:2491   write; locks held: {}; thread: ; exp: & *(def + (size - 1UL))
    pigz.c:2501   free; locks held: {}; thread: ; exp: def
    zopfli/src/zopfli/deflate.c:40   free; locks held: {}; thread: ; exp: *out___0
    zopfli/src/zopfli/deflate.c:40   write; locks held: {}; thread: ; exp: & *(*out___0 + *outsize)
    ... and 637 more access lines

## Goblint
The candidates above are the warnings of the static analyser Goblint, run with its `large-program` configuration
(a coarse configuration; the default one did not finish on this program; these are the warnings left with the more precise settings `config=large-program ana.activated+=threadid ana.activated+=threadflag ana.activated+=threadJoins ana.activated+=mhp ana.activated+=threadreturn`; warnings on the same accesses are shown as one candidate, because Goblint reports one object as several locations). Goblint is sound: a location it does not warn about has no race (under the assumptions it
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
