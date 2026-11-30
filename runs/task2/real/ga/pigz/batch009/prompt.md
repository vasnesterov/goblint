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
C065  (alloc@sid:11500)
    zopfli/src/zopfli/squeeze.c:521   free; locks held: {}; thread: ; exp: length_array
C066  (alloc@sid:11500)[?]
    zopfli/src/zopfli/squeeze.c:245   write; locks held: {}; thread: ; exp: & *(length_array + 0)
    zopfli/src/zopfli/squeeze.c:265   write; locks held: {}; thread: ; exp: & *(length_array + (j + 258UL))
    zopfli/src/zopfli/squeeze.c:282   write; locks held: {}; thread: ; exp: & *(length_array + (j + 1UL))
    zopfli/src/zopfli/squeeze.c:300   write; locks held: {}; thread: ; exp: & *(length_array + (j + k))
    zopfli/src/zopfli/squeeze.c:322   read; locks held: {}; thread: ; exp: & *(length_array + index___0)
    zopfli/src/zopfli/squeeze.c:323   read; locks held: {}; thread: ; exp: & *(length_array + index___0)
    zopfli/src/zopfli/squeeze.c:324   read; locks held: {}; thread: ; exp: & *(length_array + index___0)
    zopfli/src/zopfli/squeeze.c:325   read; locks held: {}; thread: ; exp: & *(length_array + index___0)
    zopfli/src/zopfli/squeeze.c:326   read; locks held: {}; thread: ; exp: & *(length_array + index___0)
    zopfli/src/zopfli/squeeze.c:521   free; locks held: {}; thread: ; exp: length_array
C067  (alloc@sid:11577)
    zopfli/src/zopfli/squeeze.c:556   free; locks held: {}; thread: ; exp: length_array
C068  (alloc@sid:11577)[?]
    zopfli/src/zopfli/squeeze.c:245   write; locks held: {}; thread: ; exp: & *(length_array + 0)
    zopfli/src/zopfli/squeeze.c:265   write; locks held: {}; thread: ; exp: & *(length_array + (j + 258UL))
    zopfli/src/zopfli/squeeze.c:282   write; locks held: {}; thread: ; exp: & *(length_array + (j + 1UL))
    zopfli/src/zopfli/squeeze.c:300   write; locks held: {}; thread: ; exp: & *(length_array + (j + k))
    zopfli/src/zopfli/squeeze.c:322   read; locks held: {}; thread: ; exp: & *(length_array + index___0)
    zopfli/src/zopfli/squeeze.c:323   read; locks held: {}; thread: ; exp: & *(length_array + index___0)
    zopfli/src/zopfli/squeeze.c:324   read; locks held: {}; thread: ; exp: & *(length_array + index___0)
    zopfli/src/zopfli/squeeze.c:325   read; locks held: {}; thread: ; exp: & *(length_array + index___0)
    zopfli/src/zopfli/squeeze.c:326   read; locks held: {}; thread: ; exp: & *(length_array + index___0)
    zopfli/src/zopfli/squeeze.c:556   free; locks held: {}; thread: ; exp: length_array
C069  (alloc@sid:11721)
    zopfli/src/zopfli/katajainen.c:185   read; locks held: {}; thread: ; exp: & *leaves
    zopfli/src/zopfli/katajainen.c:203   free; locks held: {}; thread: ; exp: leaves
    zopfli/src/zopfli/katajainen.c:207   free; locks held: {}; thread: ; exp: leaves
    zopfli/src/zopfli/katajainen.c:212   free; locks held: {}; thread: ; exp: leaves
    zopfli/src/zopfli/katajainen.c:218   free; locks held: {}; thread: ; exp: leaves
    zopfli/src/zopfli/katajainen.c:227   free; locks held: {}; thread: ; exp: leaves
    zopfli/src/zopfli/katajainen.c:259   free; locks held: {}; thread: ; exp: leaves
C070  (alloc@sid:11721)[?]
    zopfli/src/zopfli/katajainen.c:185   read; locks held: {}; thread: ; exp: & *leaves
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:25   write; locks held: {}; thread: ; exp: & *a
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:26   write; locks held: {}; thread: ; exp: & *b
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:24   read; locks held: {}; thread: ; exp: & *a
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:25   read; locks held: {}; thread: ; exp: & *b
    zopfli/src/zopfli/katajainen.c:203   free; locks held: {}; thread: ; exp: leaves
    zopfli/src/zopfli/katajainen.c:207   free; locks held: {}; thread: ; exp: leaves
    zopfli/src/zopfli/katajainen.c:212   free; locks held: {}; thread: ; exp: leaves
    zopfli/src/zopfli/katajainen.c:218   free; locks held: {}; thread: ; exp: leaves
    zopfli/src/zopfli/katajainen.c:227   free; locks held: {}; thread: ; exp: leaves
    zopfli/src/zopfli/katajainen.c:259   free; locks held: {}; thread: ; exp: leaves
C071  (alloc@sid:11721)[?].count
    zopfli/src/zopfli/katajainen.c:185   read; locks held: {}; thread: ; exp: & *leaves
    zopfli/src/zopfli/katajainen.c:196   write; locks held: {}; thread: ; exp: & (leaves + numsymbols)->count
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:25   write; locks held: {}; thread: ; exp: & *a
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:26   write; locks held: {}; thread: ; exp: & *b
    zopfli/src/zopfli/katajainen.c:158   read; locks held: {}; thread: ; exp: & (leaves + (val - 1))->count
    zopfli/src/zopfli/katajainen.c:211   read; locks held: {}; thread: ; exp: & (leaves + 0)->count
    zopfli/src/zopfli/katajainen.c:216   read; locks held: {}; thread: ; exp: & (leaves + 0)->count
    zopfli/src/zopfli/katajainen.c:217   read; locks held: {}; thread: ; exp: & (leaves + 1)->count
    zopfli/src/zopfli/katajainen.c:230   read; locks held: {}; thread: ; exp: & (leaves + i)->count
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:24   read; locks held: {}; thread: ; exp: & *a
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:25   read; locks held: {}; thread: ; exp: & *b
    zopfli/src/zopfli/katajainen.c:203   free; locks held: {}; thread: ; exp: leaves
    zopfli/src/zopfli/katajainen.c:207   free; locks held: {}; thread: ; exp: leaves
    zopfli/src/zopfli/katajainen.c:212   free; locks held: {}; thread: ; exp: leaves
    zopfli/src/zopfli/katajainen.c:218   free; locks held: {}; thread: ; exp: leaves
    zopfli/src/zopfli/katajainen.c:227   free; locks held: {}; thread: ; exp: leaves
    zopfli/src/zopfli/katajainen.c:259   free; locks held: {}; thread: ; exp: leaves
C072  (alloc@sid:11721)[?].weight
    zopfli/src/zopfli/katajainen.c:185   read; locks held: {}; thread: ; exp: & *leaves
    zopfli/src/zopfli/katajainen.c:195   write; locks held: {}; thread: ; exp: & (leaves + numsymbols)->weight
    zopfli/src/zopfli/katajainen.c:230   write; locks held: {}; thread: ; exp: & (leaves + i)->weight
    zopfli/src/zopfli/katajainen.c:234   write; locks held: {}; thread: ; exp: & (leaves + i)->weight
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:25   write; locks held: {}; thread: ; exp: & *a
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:26   write; locks held: {}; thread: ; exp: & *b
    zopfli/src/zopfli/katajainen.c:87   read; locks held: {}; thread: ; exp: & (leaves + lastcount)->weight
    zopfli/src/zopfli/katajainen.c:90   read; locks held: {}; thread: ; exp: & (leaves + lastcount)->weight
    zopfli/src/zopfli/katajainen.c:92   read; locks held: {}; thread: ; exp: & (leaves + lastcount)->weight
    zopfli/src/zopfli/katajainen.c:109   read; locks held: {}; thread: ; exp: & (leaves + lastcount)->weight
    zopfli/src/zopfli/katajainen.c:130   read; locks held: {}; thread: ; exp: & (leaves + 0)->weight
    zopfli/src/zopfli/katajainen.c:131   read; locks held: {}; thread: ; exp: & (leaves + 1)->weight
    zopfli/src/zopfli/katajainen.c:169   read; locks held: {}; thread: ; exp: & ((Node const   *)a)->weight
    zopfli/src/zopfli/katajainen.c:169   read; locks held: {}; thread: ; exp: & ((Node const   *)b)->weight
    zopfli/src/zopfli/katajainen.c:225   read; locks held: {}; thread: ; exp: & (leaves + 0)->weight
    zopfli/src/zopfli/katajainen.c:225   read; locks held: {}; thread: ; exp: & (leaves + i)->weight
    zopfli/src/zopfli/katajainen.c:230   read; locks held: {}; thread: ; exp: & (leaves + i)->weight
    zopfli/src/zopfli/katajainen.c:234   read; locks held: {}; thread: ; exp: & (leaves + i)->weight
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:24   read; locks held: {}; thread: ; exp: & *a
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:25   read; locks held: {}; thread: ; exp: & *b
    zopfli/src/zopfli/katajainen.c:203   free; locks held: {}; thread: ; exp: leaves
    zopfli/src/zopfli/katajainen.c:207   free; locks held: {}; thread: ; exp: leaves
    zopfli/src/zopfli/katajainen.c:212   free; locks held: {}; thread: ; exp: leaves
    zopfli/src/zopfli/katajainen.c:218   free; locks held: {}; thread: ; exp: leaves
    zopfli/src/zopfli/katajainen.c:227   free; locks held: {}; thread: ; exp: leaves
    zopfli/src/zopfli/katajainen.c:259   free; locks held: {}; thread: ; exp: leaves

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
