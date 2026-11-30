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
C217  (alloc@sid:9977)
    zopfli/src/zopfli/lz77.c:47   free; locks held: {}; thread: ; exp: store->d_counts
C218  (alloc@sid:9977)[?]
    zopfli/src/zopfli/lz77.c:182   read; locks held: {}; thread: ; exp: & *(lz77->d_counts + (dpos + i))
    zopfli/src/zopfli/lz77.c:90   write; locks held: {}; thread: ; exp: & *(dest->d_counts + i)
    zopfli/src/zopfli/lz77.c:47   free; locks held: {}; thread: ; exp: store->d_counts
C219  (char *)
    pigz.c:4707   write; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4711   write; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4622   read; locks held: {}; thread: ; exp: & *(argv + 0)
    pigz.c:4623   read; locks held: {}; thread: ; exp: & *(argv + 0)
    pigz.c:4705   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4710   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4717   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4722   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4722   read; locks held: {}; thread: ; exp: & *(argv + n)
C220  (struct Node *)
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
C221  (struct Node).count
    zopfli/src/zopfli/katajainen.c:54   write; locks held: {}; thread: ; exp: & node->count
    zopfli/src/zopfli/katajainen.c:114   write; locks held: {}; thread: ; exp: & newchain->count
    zopfli/src/zopfli/katajainen.c:73   read; locks held: {}; thread: ; exp: & ((*(lists + index___0))[1])->count
    zopfli/src/zopfli/katajainen.c:105   read; locks held: {}; thread: ; exp: & ((*(lists + index___0))[1])->count
    zopfli/src/zopfli/katajainen.c:152   read; locks held: {}; thread: ; exp: & node->count
    zopfli/src/zopfli/katajainen.c:185   read; locks held: {}; thread: ; exp: & *leaves
C222  (struct Node).tail
    zopfli/src/zopfli/katajainen.c:55   write; locks held: {}; thread: ; exp: & node->tail
    zopfli/src/zopfli/katajainen.c:82   write; locks held: {}; thread: ; exp: & (*(lists + index___0))[0]
    zopfli/src/zopfli/katajainen.c:83   write; locks held: {}; thread: ; exp: & (*(lists + index___0))[1]
    zopfli/src/zopfli/katajainen.c:113   write; locks held: {}; thread: ; exp: & (*(lists + index___0))[1]
    zopfli/src/zopfli/katajainen.c:115   write; locks held: {}; thread: ; exp: & newchain->tail
    zopfli/src/zopfli/katajainen.c:117   write; locks held: {}; thread: ; exp: & ((*(lists + index___0))[1])->tail
    zopfli/src/zopfli/katajainen.c:133   write; locks held: {}; thread: ; exp: & (*(lists + i))[0]
    zopfli/src/zopfli/katajainen.c:134   write; locks held: {}; thread: ; exp: & (*(lists + i))[1]
    zopfli/src/zopfli/katajainen.c:73   read; locks held: {}; thread: ; exp: & (*(lists + index___0))[1]
    zopfli/src/zopfli/katajainen.c:78   read; locks held: {}; thread: ; exp: & (*(lists + index___0))[1]
    zopfli/src/zopfli/katajainen.c:89   read; locks held: {}; thread: ; exp: & (*(lists + (index___0 - 1)))[0]
    zopfli/src/zopfli/katajainen.c:89   read; locks held: {}; thread: ; exp: & (*(lists + (index___0 - 1)))[1]
    zopfli/src/zopfli/katajainen.c:92   read; locks held: {}; thread: ; exp: & oldchain->tail
    zopfli/src/zopfli/katajainen.c:95   read; locks held: {}; thread: ; exp: & (*(lists + (index___0 - 1)))[1]
    zopfli/src/zopfli/katajainen.c:105   read; locks held: {}; thread: ; exp: & (*(lists + index___0))[1]
    zopfli/src/zopfli/katajainen.c:107   read; locks held: {}; thread: ; exp: & (*(lists + (index___0 - 1)))[0]
    zopfli/src/zopfli/katajainen.c:107   read; locks held: {}; thread: ; exp: & (*(lists + (index___0 - 1)))[1]
    zopfli/src/zopfli/katajainen.c:111   read; locks held: {}; thread: ; exp: & ((*(lists + index___0))[1])->tail
    zopfli/src/zopfli/katajainen.c:111   read; locks held: {}; thread: ; exp: & (*(lists + index___0))[1]
    zopfli/src/zopfli/katajainen.c:117   read; locks held: {}; thread: ; exp: & (*(lists + index___0))[1]
    zopfli/src/zopfli/katajainen.c:117   read; locks held: {}; thread: ; exp: & (*(lists + (index___0 - 1)))[1]
    zopfli/src/zopfli/katajainen.c:151   read; locks held: {}; thread: ; exp: & node->tail
    zopfli/src/zopfli/katajainen.c:185   read; locks held: {}; thread: ; exp: & *leaves
    zopfli/src/zopfli/katajainen.c:256   read; locks held: {}; thread: ; exp: & (*(lists + (maxbits - 1)))[1]
C223  (struct Node).weight
    zopfli/src/zopfli/katajainen.c:53   write; locks held: {}; thread: ; exp: & node->weight
    zopfli/src/zopfli/katajainen.c:89   read; locks held: {}; thread: ; exp: & ((*(lists + (index___0 - 1)))[0])->weight
    zopfli/src/zopfli/katajainen.c:89   read; locks held: {}; thread: ; exp: & ((*(lists + (index___0 - 1)))[1])->weight
    zopfli/src/zopfli/katajainen.c:107   read; locks held: {}; thread: ; exp: & ((*(lists + (index___0 - 1)))[0])->weight
    zopfli/src/zopfli/katajainen.c:107   read; locks held: {}; thread: ; exp: & ((*(lists + (index___0 - 1)))[1])->weight
    zopfli/src/zopfli/katajainen.c:185   read; locks held: {}; thread: ; exp: & *leaves
C224  (struct internal_state)
    pigz.c:3482   write; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3491   write; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3492   write; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3482   read; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3491   read; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3492   read; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3482   call; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3491   call; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3492   call; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3482   spawn; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3491   spawn; locks held: {}; thread: ; exp: & strm___0
    pigz.c:3492   spawn; locks held: {}; thread: ; exp: & strm___0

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
