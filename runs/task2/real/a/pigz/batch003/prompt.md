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


**This step.** Below are 5 candidate memory locations of this program, each with the access lines that may
race. For each candidate give a verdict:
- `race`: you are convinced the race is real. Name the two racing accesses (`access_lines`, exactly two) and
  say in one or two sentences how they come to run at the same time.
- `no race`: you are convinced no two of the accesses can race. Say why (for example: the write happens before
  the threads are created; every access holds the same mutex; the data belongs to one thread).
- `unknown`: you cannot decide.

If, while reading, you find a real race on a memory location that is not among the candidates, add it to
`extra_races` (two access lines and a reason). This is optional.

## Candidates
C017  struct job .next
    pigz.c:2235
    pigz.c:1734
    pigz.c:1919
    pigz.c:1990
C018  struct job .out / .lens / .in / .more (job payload passed main -> compress -> write)
    pigz.c:1775
    pigz.c:2206
    pigz.c:1757
    pigz.c:1904
    pigz.c:2044
    pigz.c:1788
    pigz.c:2199
    pigz.c:2203
    pigz.c:1994
    pigz.c:1995
    pigz.c:1998
    pigz.c:2002
C019  struct job .seq
    pigz.c:2222
    pigz.c:1732
    pigz.c:1915
    pigz.c:1921
    pigz.c:1991
C020  struct space .buf / .size (grown by grow_space, buffer contents)
    pigz.c:1511
    pigz.c:1512
    pigz.c:2173
    pigz.c:2216
    pigz.c:1767
    pigz.c:1784
    pigz.c:1871
    pigz.c:2002
    pigz.c:2215
C021  struct space .len (recycled pool buffers)
    pigz.c:1482
    pigz.c:1790
    pigz.c:1679
    pigz.c:2174
    pigz.c:2189
    pigz.c:1758
    pigz.c:1789
    pigz.c:1926
    pigz.c:1995
    pigz.c:1998
    pigz.c:2215

**Limits.** You have 15 minutes of wall-clock time; the session is killed at the limit and unanswered
candidates then count as `unknown`, so answer in time. You can only read the source; you cannot compile or run
the program.
