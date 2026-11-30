# Task: decide which of these possible data races are real

The program is a C program that uses POSIX threads. Its source is in `/repo/data/sctbench/items/s31/src` (read-only); it is one small file.

**Definition.** A data race: two threads access the same memory location, at least one access is a write, and
nothing orders the two accesses (the same mutex held at both, thread creation or join, a condition variable
hand-over, atomic operations, and so on). A race counts if it can happen in some run of the program, with some
inputs, command-line options and thread interleaving. ThreadSanitizer is the reference: a real race is one that
ThreadSanitizer could report on this program.

**Scoring.** For each memory location: a correct `race` or a correct `no race` is a correct answer; a wrong
`race` (a false claim) or a wrong `no race` (a missed race) is a wrong answer and costs far more than `unknown`,
which is neutral. Answer `race` or `no race` only when you are sure; otherwise answer `unknown`.

Give every access as a file path relative to `/repo/data/sctbench/items/s31/src` and the line number of the statement that performs the
access.


**This step.** Below are 8 candidate memory locations of this program, each with the access lines that may
race. For each candidate give a verdict:
- `race`: you are convinced the race is real. Name the two racing accesses (`access_lines`, exactly two) and
  say in one or two sentences how they come to run at the same time.
- `no race`: you are convinced no two of the accesses can race. Say why (for example: the write happens before
  the threads are created; every access holds the same mutex; the data belongs to one thread).
- `unknown`: you cannot decide.

If, while reading, you find a real race on a memory location that is not among the candidates, add it to
`extra_races` (two access lines and a reason). This is optional.

## Candidates
C001  c.es / c.cmp / c.swaptype (common sort parameters)
    prog.c:265
    prog.c:350
    prog.c:266
    prog.c:351
    prog.c:263
    prog.c:352
C002  c.forkelem
    prog.c:267
    prog.c:433
C003  c.idlethreads
    prog.c:276
    prog.c:323
    prog.c:483
    prog.c:485
    prog.c:268
C004  c.nthreads
    prog.c:268
    prog.c:321
    prog.c:485
    prog.c:487
C005  c.pool / qs->common (pointers set before thread creation)
    prog.c:240
    prog.c:322
    prog.c:488
    prog.c:251
    prog.c:465
C006  qs->a / qs->n (struct qsort work description)
    prog.c:436
    prog.c:353
    prog.c:437
    prog.c:354
    prog.c:273
    prog.c:274
    prog.c:442
    prog.c:443
C007  qs->id (struct qsort.id, written by pthread_create)
    prog.c:252
    prog.c:464
    prog.c:348
    prog.c:292
C008  qs->st (struct qsort.st in c.pool[])
    prog.c:482
    prog.c:473
    prog.c:477
    prog.c:324
    prog.c:322
    prog.c:492
    prog.c:288
    prog.c:275
    prog.c:470
    prog.c:250

**Limits.** You have 4 minutes of wall-clock time; the session is killed at the limit and unanswered
candidates then count as `unknown`, so answer in time. You can only read the source; you cannot compile or run
the program.
