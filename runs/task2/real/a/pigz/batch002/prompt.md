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
  the threads are created; every access holds the same mutex; the data belongs to one thread).
- `unknown`: you cannot decide.

If, while reading, you find a real race on a memory location that is not among the candidates, add it to
`extra_races` (two access lines and a reason). This is optional.

## Candidates
C009  log_head (PIGZ_DEBUG)
    pigz.c:880
    pigz.c:851
    pigz.c:844
    pigz.c:827
C010  log_lock pointer (PIGZ_DEBUG)
    pigz.c:887
    pigz.c:824
    pigz.c:825
    pigz.c:830
C011  log_tail (PIGZ_DEBUG trace log)
    pigz.c:891
    pigz.c:828
    pigz.c:827
    pigz.c:839
    pigz.c:853
    pigz.c:875
    pigz.c:897
C012  mem_track.num / size / max / tot (PIGZ_DEBUG statistics)
    pigz.c:678
    pigz.c:679
    pigz.c:681
    pigz.c:683
    pigz.c:699
    pigz.c:700
    pigz.c:902
    pigz.c:905
C013  my_malloc_f / my_free (yarn allocator hooks reset in log_free)
    yarn.c:103
    yarn.c:104
    yarn.c:111
    yarn.c:210
    yarn.c:268
C014  out_copy (static buffer, decompression output copy)
    pigz.c:3422
    pigz.c:3357
    pigz.c:3381
C015  out_len (static, decompression output length)
    pigz.c:3419
    pigz.c:3355
    pigz.c:3380
C016  struct job .check
    pigz.c:1936
    pigz.c:2011

**Limits.** You have 15 minutes of wall-clock time; the session is killed at the limit and unanswered
candidates then count as `unknown`, so answer in time. You can only read the source; you cannot compile or run
the program.
