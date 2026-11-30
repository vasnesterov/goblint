# Task: decide which of these possible data races are real

The program is a C program that uses POSIX threads. Its source is in `/repo/data/sctbench/items/s30/src` (read-only); it is one small file.

**Definition.** A data race: two threads access the same memory location, at least one access is a write, and
nothing orders the two accesses (the same mutex held at both, thread creation or join, a condition variable
hand-over, atomic operations, and so on). A race counts if it can happen in some run of the program, with some
inputs, command-line options and thread interleaving. ThreadSanitizer is the reference: a real race is one that
ThreadSanitizer could report on this program.

**Scoring.** For each memory location: a correct `race` or a correct `no race` is a correct answer; a wrong
`race` (a false claim) or a wrong `no race` (a missed race) is a wrong answer and costs far more than `unknown`,
which is neutral. Answer `race` or `no race` only when you are sure; otherwise answer `unknown`.

Give every access as a file path relative to `/repo/data/sctbench/items/s30/src` and the line number of the statement that performs the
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
C001  _fp / FILE object (fclose in trc_end vs fprintf in trc_trace)
    prog.c:589
    prog.c:588
    prog.c:1176
    prog.c:1231
C002  _hashmutex (destroyed in trc_end while main locks it)
    prog.c:584
    prog.c:1137
    prog.c:1147
    prog.c:1173
    prog.c:1234
C003  _hashsem (destroyed in trc_end while main uses it)
    prog.c:585
    prog.c:1137
    prog.c:1173
    prog.c:716
    prog.c:739
C004  _initialised (global)
    prog.c:591
    prog.c:516
C005  _startclient semaphore (destroyed by both threads)
    prog.c:586
    prog.c:586
C006  _thread[] hash table slots
    prog.c:722
    prog.c:578
    prog.c:624
    prog.c:627
    prog.c:720
    prog.c:729
C007  _trc (global trace enable flag)
    prog.c:569
    prog.c:1368
    prog.c:1369
    prog.c:1376
C008  heap tthread_t objects (main thread's entry: next, id, on, level, name, fmt, wspace, trace), freed in trc_end
    prog.c:580
    prog.c:579
    prog.c:628
    prog.c:1141
    prog.c:1145
    prog.c:1183
    prog.c:1194
    prog.c:1195
    prog.c:1215
    prog.c:1231
    prog.c:723
    prog.c:720
    prog.c:731

**Limits.** You have 9 minutes of wall-clock time; the session is killed at the limit and unanswered
candidates then count as `unknown`, so answer in time. You can only read the source; you cannot compile or run
the program.
