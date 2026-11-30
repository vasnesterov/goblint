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
C001  g.in_buf / g.in_buf2 contents (double input buffers)
    pigz.c:1005
    pigz.c:2540
    pigz.c:2670
    pigz.c:2713
    pigz.c:3006
    pigz.c:3012
    pigz.c:3056
    pigz.c:3057
    pigz.c:3323
C002  g.in_len (decompression read-ahead length)
    pigz.c:2540
    pigz.c:2592
    pigz.c:2596
C003  g.in_which (which input buffer the read thread fills)
    pigz.c:2597
    pigz.c:2582
    pigz.c:2540
    pigz.c:2606
    pigz.c:2645
C004  g.out_check (check value of output)
    pigz.c:3381
    pigz.c:3478
    pigz.c:3518
    pigz.c:3568
    pigz.c:3583
    pigz.c:3591
    pigz.c:3016
C005  g.outd (output descriptor, written in cut_short from worker thread/signal)
    pigz.c:933
    pigz.c:930
    pigz.c:2002
    pigz.c:3357
    pigz.c:3310
    pigz.c:1122
    pigz.c:1189
    pigz.c:4099
    pigz.c:4131
    pigz.c:4187
    pigz.c:4189
    pigz.c:4208
    pigz.c:4213
C006  g.outf (output file name, freed in cut_short from worker thread)
    pigz.c:932
    pigz.c:931
    pigz.c:1026
    pigz.c:4097
    pigz.c:4127
    pigz.c:4191
    pigz.c:4226
C007  g.ret (return code, written by complain() in any thread)
    pigz.c:606
    pigz.c:4607
    pigz.c:4742
C008  lens space contents (block lengths list written by main, read by compress thread)
    pigz.c:2049
    pigz.c:1793
    pigz.c:1795

**Limits.** You have 15 minutes of wall-clock time; the session is killed at the limit and unanswered
candidates then count as `unknown`, so answer in time. You can only read the source; you cannot compile or run
the program.
