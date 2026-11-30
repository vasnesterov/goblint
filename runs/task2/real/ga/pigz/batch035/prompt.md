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
C273  g.in_next
    pigz.c:3323   write; locks held: {}; thread: ; exp: & *buf
    pigz.c:2591   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2591   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2613   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2757   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2757   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2758   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2758   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2769   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2769   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2769   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2769   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2770   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2774   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2774   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2774   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2774   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2775   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2782   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2783   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2783   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2783   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2783   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2789   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2790   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2790   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2790   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2790   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2795   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2797   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2829   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2835   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2848   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2848   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2856   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2857   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2857   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2860   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2861   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2864   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2864   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2864   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2864   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2866   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2867   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2867   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2867   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2867   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2868   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2868   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2868   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2868   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2869   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2869   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2869   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2869   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2870   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2870   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2871   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2871   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2887   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2892   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2899   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2905   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2906   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2912   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2912   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2912   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2912   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2914   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2917   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2921   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2921   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2921   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2926   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2928   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2935   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2937   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2942   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2942   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2962   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2962   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2962   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2962   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2985   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2992   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3018   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3027   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3042   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3221   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3223   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3325   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3494   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3511   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3511   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3511   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3511   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3512   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3512   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3512   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3512   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3513   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3513   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3513   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3513   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3553   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3553   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3553   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3553   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3560   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3560   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3560   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3560   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3561   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3561   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3561   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3561   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3577   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3578   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3579   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3580   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3587   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3587   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3587   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3587   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3588   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3588   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3588   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3588   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3636   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3677   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3699   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3702   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3732   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3750   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3755   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3775   write; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2613   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2757   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2757   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2757   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2757   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2758   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2758   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2758   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2758   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2769   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2769   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2769   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2769   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2769   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2769   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2769   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2769   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2770   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2774   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2774   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2774   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2774   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2774   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2774   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2774   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2774   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2775   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2782   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2783   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2783   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2783   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2783   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2783   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2783   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2783   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2783   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2789   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2789   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2790   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2790   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2790   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2790   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2790   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2790   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2790   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2790   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2795   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2797   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2829   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2829   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2835   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2835   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2848   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2848   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2848   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2848   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2856   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2857   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2857   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2857   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2857   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2860   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2860   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2861   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2861   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2864   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2864   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2864   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2864   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2864   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2864   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2864   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2864   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2866   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2867   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2867   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2867   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2867   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2867   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2867   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2867   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2867   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2868   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2868   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2868   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2868   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2868   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2868   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2868   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2868   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2869   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2869   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2869   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2869   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2869   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2869   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2869   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2869   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2870   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2870   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2870   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2870   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2871   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2871   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2871   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2871   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2879   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2885   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2887   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2892   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2899   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2905   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2905   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2905   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2906   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2906   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2906   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2912   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2912   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2912   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2912   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2912   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2912   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2912   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2912   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2912   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2912   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2912   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2912   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2914   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2914   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2914   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2917   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2917   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2917   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2921   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2921   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2921   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2921   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2921   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2921   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2921   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2921   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2921   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2926   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2926   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2926   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2926   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2928   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2928   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2928   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2935   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2935   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2935   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2935   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2937   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2937   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2937   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2942   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2942   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2942   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2942   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2962   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2962   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2962   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2962   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2962   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2962   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2962   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2962   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2976   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2984   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2990   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:2992   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3006   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3012   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3018   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3027   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3033   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3041   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3042   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3056   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3057   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3221   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3223   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3223   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3258   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3268   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3279   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3283   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3310   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3323   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3325   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3511   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3511   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3511   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3511   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3511   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3511   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3511   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3511   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3512   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3512   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3512   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3512   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3512   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3512   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3512   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3512   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3513   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3513   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3513   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3513   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3513   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3513   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3513   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3513   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3553   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3553   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3553   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3553   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3553   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3553   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3553   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3553   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3560   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3560   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3560   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3560   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3560   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3560   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3560   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3560   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3561   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3561   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3561   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3561   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3561   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3561   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3561   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3561   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3577   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3577   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3578   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3578   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3579   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3579   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3580   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3580   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3587   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3587   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3587   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3587   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3587   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3587   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3587   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3587   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3588   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3588   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3588   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3588   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3588   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3588   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3588   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3588   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3636   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3636   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3677   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3677   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3699   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3699   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3702   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3702   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3732   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3750   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3750   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3755   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3755   read; locks held: {}; thread: ; exp: & g.in_next
    pigz.c:3775   read; locks held: {}; thread: ; exp: & g.in_next
C274  g.in_short
    pigz.c:2618   write; locks held: {}; thread: ; exp: & g.in_short
    pigz.c:2649   write; locks held: {}; thread: ; exp: & g.in_short
    pigz.c:2661   write; locks held: {}; thread: ; exp: & g.in_short
    pigz.c:2570   read; locks held: {}; thread: ; exp: & g.in_short
    pigz.c:3252   read; locks held: {}; thread: ; exp: & g.in_short
C275  g.in_tot
    pigz.c:2626   write; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:2662   write; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3209   write; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3228   write; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3233   write; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3245   write; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3246   write; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3257   write; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3261   write; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3284   write; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3476   write; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3602   write; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:4077   write; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:2626   read; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3159   read; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3160   read; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3160   read; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3164   read; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3166   read; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3233   read; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3246   read; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3261   read; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3265   read; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3284   read; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3286   read; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3505   read; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3688   read; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3721   read; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3739   read; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3766   read; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:3782   read; locks held: {}; thread: ; exp: & g.in_tot
    pigz.c:4077   read; locks held: {}; thread: ; exp: & g.in_tot
C276  g.in_which
    pigz.c:2582   write; locks held: {}; thread: ; exp: & g.in_which
    pigz.c:2606   write; locks held: {}; thread: ; exp: & g.in_which
    pigz.c:2645   write; locks held: {}; thread: ; exp: & g.in_which
    pigz.c:2664   write; locks held: {}; thread: ; exp: & g.in_which
    pigz.c:4613   write; locks held: {}; thread: ; exp: & g.in_which
    pigz.c:2555   read; locks held: {}; thread: ; exp: & g.in_which
    pigz.c:2581   read; locks held: {}; thread: ; exp: & g.in_which
    pigz.c:2591   read; locks held: {}; thread: ; exp: & g.in_which
    pigz.c:2635   read; locks held: {}; thread: ; exp: & g.in_which
C277  g.ind
    pigz.c:3926   write; locks held: {}; thread: ; exp: & g.ind
    pigz.c:4036   write; locks held: {}; thread: ; exp: & g.ind
    pigz.c:2099   read; locks held: {}; thread: ; exp: & g.ind
    pigz.c:2118   read; locks held: {}; thread: ; exp: & g.ind
    pigz.c:2331   read; locks held: {}; thread: ; exp: & g.ind
    pigz.c:2355   read; locks held: {}; thread: ; exp: & g.ind
    pigz.c:2390   read; locks held: {}; thread: ; exp: & g.ind
    pigz.c:2613   read; locks held: {}; thread: ; exp: & g.ind
    pigz.c:2651   read; locks held: {}; thread: ; exp: & g.ind
    pigz.c:2652   read; locks held: {}; thread: ; exp: & g.ind
    pigz.c:3216   read; locks held: {}; thread: ; exp: & g.ind
    pigz.c:3229   read; locks held: {}; thread: ; exp: & g.ind
    pigz.c:3230   read; locks held: {}; thread: ; exp: & g.ind
    pigz.c:3240   read; locks held: {}; thread: ; exp: & g.ind
    pigz.c:3260   read; locks held: {}; thread: ; exp: & g.ind
    pigz.c:3262   read; locks held: {}; thread: ; exp: & g.ind
    pigz.c:3928   read; locks held: {}; thread: ; exp: & g.ind
    pigz.c:4037   read; locks held: {}; thread: ; exp: & g.ind
    pigz.c:4214   read; locks held: {}; thread: ; exp: & g.ind
C278  g.inf
    pigz.c:4707   write; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4711   write; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4622   read; locks held: {}; thread: ; exp: & *(argv + 0)
    pigz.c:4623   read; locks held: {}; thread: ; exp: & *(argv + 0)
    pigz.c:4705   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4710   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4717   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4722   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:4722   read; locks held: {}; thread: ; exp: & *(argv + n)
    pigz.c:981   write; locks held: {}; thread: ; exp: & *mem
    pigz.c:984   write; locks held: {}; thread: ; exp: & *mem
    pigz.c:4610   write; locks held: {}; thread: ; exp: & g.inf
    pigz.c:4732   write; locks held: {}; thread: ; exp: & g.inf
    pigz.c:981   read; locks held: {}; thread: ; exp: & *mem
    pigz.c:981   read; locks held: {}; thread: ; exp: & *mem
    pigz.c:984   read; locks held: {}; thread: ; exp: & *mem
    pigz.c:987   read; locks held: {}; thread: ; exp: & *mem
    pigz.c:3114   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:3114   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:3115   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:3116   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:3194   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:3254   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:3273   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:3287   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:3631   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:3638   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:3934   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:3936   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:3940   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:3948   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:3956   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:3957   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:3960   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:3969   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:3973   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:3977   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:3990   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:4004   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:4008   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:4010   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:4018   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:4020   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:4026   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:4028   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:4036   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:4041   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:4062   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:4105   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:4113   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:4113   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:4128   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:4171   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:4215   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:4218   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:4220   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:4732   read; locks held: {}; thread: ; exp: & g.inf
    pigz.c:4732   read; locks held: {}; thread: ; exp: & g.inf
C279  g.inz
    pigz.c:982   write; locks held: {}; thread: ; exp: & *size
    pigz.c:985   write; locks held: {}; thread: ; exp: & *size
    pigz.c:4611   write; locks held: {}; thread: ; exp: & g.inz
    pigz.c:4733   write; locks held: {}; thread: ; exp: & g.inz
    pigz.c:978   read; locks held: {}; thread: ; exp: & *size
C280  g.keep
    pigz.c:3632   write; locks held: {}; thread: ; exp: & g.keep
    pigz.c:4360   write; locks held: {}; thread: ; exp: & g.keep
    pigz.c:4518   write; locks held: {}; thread: ; exp: & g.keep
    pigz.c:4216   read; locks held: {}; thread: ; exp: & g.keep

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
