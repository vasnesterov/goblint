# Task: decide which of these possible data races are real

The program is a C program that uses POSIX threads. Its source is in `/repo/data/sctbench/items/s16/src` (read-only); it is one small file.

**Definition.** A data race: two threads access the same memory location, at least one access is a write, and
nothing orders the two accesses (the same mutex held at both, thread creation or join, a condition variable
hand-over, atomic operations, and so on). A race counts if it can happen in some run of the program, with some
inputs, command-line options and thread interleaving. ThreadSanitizer is the reference: a real race is one that
ThreadSanitizer could report on this program.

**Scoring.** For each memory location: a correct `race` or a correct `no race` is a correct answer; a wrong
`race` (a false claim) or a wrong `no race` (a missed race) is a wrong answer and costs far more than `unknown`,
which is neutral. Answer `race` or `no race` only when you are sure; otherwise answer `unknown`.

Give every access as a file path relative to `/repo/data/sctbench/items/s16/src` and the line number of the statement that performs the
access.


**This step.** Below are 7 candidate memory locations of this program, each with the access lines that may
race. For each candidate give a verdict:
- `race`: you are convinced the race is real. Name the two racing accesses (`access_lines`, exactly two) and
  say in one or two sentences how they come to run at the same time.
- `no race`: you are convinced no two of the accesses can race. Say why (for example: the write happens before
  the threads are created; every access holds the same mutex; the data belongs to one thread).
- `unknown`: you cannot decide.

If, while reading, you find a real race on a memory location that is not among the candidates, add it to
`extra_races` (two access lines and a reason). This is optional.

## Candidates
C001  deprog_flag
    prog.c:105
    prog.c:123
    prog.c:120
C002  enprog_flag
    prog.c:124
    prog.c:104
    prog.c:99
C003  prog.amount
    prog.c:56
    prog.c:74
C004  prog.element
    prog.c:55
    prog.c:73
C005  prog.head
    prog.c:80
    prog.c:73
    prog.c:33
C006  prog.tail
    prog.c:63
    prog.c:55
    prog.c:33
C007  stored_elements
    prog.c:103
    prog.c:92
    prog.c:122

**Limits.** You have 9 minutes of wall-clock time; the session is killed at the limit and unanswered
candidates then count as `unknown`, so answer in time. You can only read the source; you cannot compile or run
the program.
