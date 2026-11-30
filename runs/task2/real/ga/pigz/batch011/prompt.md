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
C081  (alloc@sid:11801)[?]
    zopfli/src/zopfli/katajainen.c:82   write; locks held: {}; thread: ; exp: & (*(lists + index___0))[0]
    zopfli/src/zopfli/katajainen.c:83   write; locks held: {}; thread: ; exp: & (*(lists + index___0))[1]
    zopfli/src/zopfli/katajainen.c:113   write; locks held: {}; thread: ; exp: & (*(lists + index___0))[1]
    zopfli/src/zopfli/katajainen.c:133   write; locks held: {}; thread: ; exp: & (*(lists + i))[0]
    zopfli/src/zopfli/katajainen.c:134   write; locks held: {}; thread: ; exp: & (*(lists + i))[1]
    zopfli/src/zopfli/katajainen.c:73   read; locks held: {}; thread: ; exp: & (*(lists + index___0))[1]
    zopfli/src/zopfli/katajainen.c:78   read; locks held: {}; thread: ; exp: & (*(lists + index___0))[1]
    zopfli/src/zopfli/katajainen.c:89   read; locks held: {}; thread: ; exp: & (*(lists + (index___0 - 1)))[0]
    zopfli/src/zopfli/katajainen.c:89   read; locks held: {}; thread: ; exp: & (*(lists + (index___0 - 1)))[1]
    zopfli/src/zopfli/katajainen.c:95   read; locks held: {}; thread: ; exp: & (*(lists + (index___0 - 1)))[1]
    zopfli/src/zopfli/katajainen.c:105   read; locks held: {}; thread: ; exp: & (*(lists + index___0))[1]
    zopfli/src/zopfli/katajainen.c:107   read; locks held: {}; thread: ; exp: & (*(lists + (index___0 - 1)))[0]
    zopfli/src/zopfli/katajainen.c:107   read; locks held: {}; thread: ; exp: & (*(lists + (index___0 - 1)))[1]
    zopfli/src/zopfli/katajainen.c:111   read; locks held: {}; thread: ; exp: & (*(lists + index___0))[1]
    zopfli/src/zopfli/katajainen.c:117   read; locks held: {}; thread: ; exp: & (*(lists + index___0))[1]
    zopfli/src/zopfli/katajainen.c:117   read; locks held: {}; thread: ; exp: & (*(lists + (index___0 - 1)))[1]
    zopfli/src/zopfli/katajainen.c:256   read; locks held: {}; thread: ; exp: & (*(lists + (maxbits - 1)))[1]
    zopfli/src/zopfli/katajainen.c:258   free; locks held: {}; thread: ; exp: lists
C082  (alloc@sid:11801)[?][?]
    zopfli/src/zopfli/katajainen.c:82   write; locks held: {}; thread: ; exp: & (*(lists + index___0))[0]
    zopfli/src/zopfli/katajainen.c:83   write; locks held: {}; thread: ; exp: & (*(lists + index___0))[1]
    zopfli/src/zopfli/katajainen.c:113   write; locks held: {}; thread: ; exp: & (*(lists + index___0))[1]
    zopfli/src/zopfli/katajainen.c:133   write; locks held: {}; thread: ; exp: & (*(lists + i))[0]
    zopfli/src/zopfli/katajainen.c:134   write; locks held: {}; thread: ; exp: & (*(lists + i))[1]
    zopfli/src/zopfli/katajainen.c:73   read; locks held: {}; thread: ; exp: & (*(lists + index___0))[1]
    zopfli/src/zopfli/katajainen.c:78   read; locks held: {}; thread: ; exp: & (*(lists + index___0))[1]
    zopfli/src/zopfli/katajainen.c:89   read; locks held: {}; thread: ; exp: & (*(lists + (index___0 - 1)))[0]
    zopfli/src/zopfli/katajainen.c:89   read; locks held: {}; thread: ; exp: & (*(lists + (index___0 - 1)))[1]
    zopfli/src/zopfli/katajainen.c:95   read; locks held: {}; thread: ; exp: & (*(lists + (index___0 - 1)))[1]
    zopfli/src/zopfli/katajainen.c:105   read; locks held: {}; thread: ; exp: & (*(lists + index___0))[1]
    zopfli/src/zopfli/katajainen.c:107   read; locks held: {}; thread: ; exp: & (*(lists + (index___0 - 1)))[0]
    zopfli/src/zopfli/katajainen.c:107   read; locks held: {}; thread: ; exp: & (*(lists + (index___0 - 1)))[1]
    zopfli/src/zopfli/katajainen.c:111   read; locks held: {}; thread: ; exp: & (*(lists + index___0))[1]
    zopfli/src/zopfli/katajainen.c:117   read; locks held: {}; thread: ; exp: & (*(lists + index___0))[1]
    zopfli/src/zopfli/katajainen.c:117   read; locks held: {}; thread: ; exp: & (*(lists + (index___0 - 1)))[1]
    zopfli/src/zopfli/katajainen.c:245   read; locks held: {}; thread: ; exp: & *lists
    zopfli/src/zopfli/katajainen.c:256   read; locks held: {}; thread: ; exp: & (*(lists + (maxbits - 1)))[1]
    zopfli/src/zopfli/katajainen.c:258   free; locks held: {}; thread: ; exp: lists
C083  (alloc@sid:499)
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: ; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:763   read; locks held: {}; thread: ; exp: ptr
    pigz.c:763   free; locks held: {}; thread: ; exp: ptr
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:85   write; locks held: {}; thread: ; exp: __s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:85   write; locks held: {threads_lock.mutex}; thread: ; exp: __s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:85   read; locks held: {}; thread: ; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:85   read; locks held: {threads_lock.mutex}; thread: ; exp: (void *)__s
C084  (alloc@sid:7866)
    yarn.c:391   free; locks held: {threads_lock.mutex}; thread: ; exp: match
    yarn.c:210   free; locks held: {}; thread: ; exp: bolt
    yarn.c:268   free; locks held: {}; thread: ; exp: capsule
    yarn.c:356   free; locks held: {}; thread: ; exp: ally
C085  (alloc@sid:7866).done
    yarn.c:256   write; locks held: {threads_lock.mutex}; thread: ; exp: & match->done
    yarn.c:377   read; locks held: {threads_lock.mutex}; thread: ; exp: & match->done
    yarn.c:326   write; locks held: {threads_lock.mutex}; thread: ; exp: & th->done
    yarn.c:352   read; locks held: {threads_lock.mutex}; thread: ; exp: & match->done
    yarn.c:210   free; locks held: {}; thread: ; exp: bolt
    yarn.c:268   free; locks held: {}; thread: ; exp: capsule
    yarn.c:356   free; locks held: {}; thread: ; exp: ally
C086  (alloc@sid:7866).file
    yarn.c:391   free; locks held: {threads_lock.mutex}; thread: ; exp: match
    yarn.c:302   write; locks held: {}; thread: ; exp: & capsule->file
    yarn.c:244   read; locks held: {}; thread: ; exp: & capsule->file
    yarn.c:264   read; locks held: {threads_lock.mutex}; thread: ; exp: & capsule->file
    yarn.c:210   free; locks held: {}; thread: ; exp: bolt
    yarn.c:268   free; locks held: {}; thread: ; exp: capsule
    yarn.c:356   free; locks held: {}; thread: ; exp: ally
C087  (alloc@sid:7866).id
    yarn.c:248   read; locks held: {threads_lock.mutex}; thread: ; exp: & match->id
    yarn.c:386   read; locks held: {threads_lock.mutex}; thread: ; exp: & match->id
    yarn.c:391   free; locks held: {threads_lock.mutex}; thread: ; exp: match
    yarn.c:318   write; locks held: {threads_lock.mutex}; thread: ; exp: (pthread_t * __restrict  )(& th->id)
    yarn.c:318   write; locks held: {threads_lock.mutex}; thread: ; exp: & *((pthread_t * __restrict  )(& th->id))
    yarn.c:335   read; locks held: {}; thread: ; exp: & ally->id
    yarn.c:210   free; locks held: {}; thread: ; exp: bolt
    yarn.c:268   free; locks held: {}; thread: ; exp: capsule
    yarn.c:356   free; locks held: {}; thread: ; exp: ally
C088  (alloc@sid:7866).line
    yarn.c:391   free; locks held: {threads_lock.mutex}; thread: ; exp: match
    yarn.c:303   write; locks held: {}; thread: ; exp: & capsule->line
    yarn.c:244   read; locks held: {}; thread: ; exp: & capsule->line
    yarn.c:264   read; locks held: {threads_lock.mutex}; thread: ; exp: & capsule->line
    yarn.c:210   free; locks held: {}; thread: ; exp: bolt
    yarn.c:268   free; locks held: {}; thread: ; exp: capsule
    yarn.c:356   free; locks held: {}; thread: ; exp: ally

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
