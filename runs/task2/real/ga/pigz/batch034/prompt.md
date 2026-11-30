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
C265  g.form
    pigz.c:2840   write; locks held: {}; thread: ; exp: & g.form
    pigz.c:2844   write; locks held: {}; thread: ; exp: & g.form
    pigz.c:2894   write; locks held: {}; thread: ; exp: & g.form
    pigz.c:2946   write; locks held: {}; thread: ; exp: & g.form
    pigz.c:4364   write; locks held: {}; thread: ; exp: & g.form
    pigz.c:4481   write; locks held: {}; thread: ; exp: & g.form
    pigz.c:4529   write; locks held: {}; thread: ; exp: & g.form
    pigz.c:1117   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:1151   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:1187   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:1283   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:2337   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:2421   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:2429   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:2503   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:2507   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:3146   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:3148   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:3150   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:3160   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:3207   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:3215   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:3448   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:3472   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:3478   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:3508   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:3509   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:3576   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:3601   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:3609   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:3625   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:3636   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:3636   read; locks held: {}; thread: ; exp: & g.form
    pigz.c:4718   read; locks held: {}; thread: ; exp: & g.form
C266  g.hcomm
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
    pigz.c:2654   write; locks held: {}; thread: ; exp: & g.hcomm
    pigz.c:2825   write; locks held: {}; thread: ; exp: & g.hcomm
    pigz.c:3031   write; locks held: {}; thread: ; exp: & g.hcomm
    pigz.c:3037   write; locks held: {}; thread: ; exp: & g.hcomm
    pigz.c:4619   write; locks held: {}; thread: ; exp: & g.hcomm
    pigz.c:981   read; locks held: {}; thread: ; exp: & *mem
    pigz.c:981   read; locks held: {}; thread: ; exp: & *mem
    pigz.c:984   read; locks held: {}; thread: ; exp: & *mem
    pigz.c:987   read; locks held: {}; thread: ; exp: & *mem
    pigz.c:2654   read; locks held: {}; thread: ; exp: & g.hcomm
    pigz.c:2654   read; locks held: {}; thread: ; exp: & g.hcomm
    pigz.c:2825   read; locks held: {}; thread: ; exp: & g.hcomm
    pigz.c:2825   read; locks held: {}; thread: ; exp: & g.hcomm
    pigz.c:2935   read; locks held: {}; thread: ; exp: & g.hcomm
    pigz.c:3033   read; locks held: {}; thread: ; exp: & g.hcomm
    pigz.c:3037   read; locks held: {}; thread: ; exp: & g.hcomm
    pigz.c:3037   read; locks held: {}; thread: ; exp: & g.hcomm
    pigz.c:3041   read; locks held: {}; thread: ; exp: & g.hcomm
    pigz.c:3045   read; locks held: {}; thread: ; exp: & g.hcomm
    pigz.c:3046   read; locks held: {}; thread: ; exp: & g.hcomm
    pigz.c:3047   read; locks held: {}; thread: ; exp: & g.hcomm
    pigz.c:3173   read; locks held: {}; thread: ; exp: & g.hcomm
    pigz.c:3174   read; locks held: {}; thread: ; exp: & g.hcomm
C267  g.headis
    pigz.c:4352   write; locks held: {}; thread: ; exp: & g.headis
    pigz.c:4489   write; locks held: {}; thread: ; exp: & g.headis
    pigz.c:4490   write; locks held: {}; thread: ; exp: & g.headis
    pigz.c:4514   write; locks held: {}; thread: ; exp: & g.headis
    pigz.c:4520   write; locks held: {}; thread: ; exp: & g.headis
    pigz.c:4522   write; locks held: {}; thread: ; exp: & g.headis
    pigz.c:4688   write; locks held: {}; thread: ; exp: & g.headis
    pigz.c:4693   write; locks held: {}; thread: ; exp: & g.headis
    pigz.c:3928   read; locks held: {}; thread: ; exp: & g.headis
    pigz.c:4041   read; locks held: {}; thread: ; exp: & g.headis
    pigz.c:4042   read; locks held: {}; thread: ; exp: & g.headis
    pigz.c:4112   read; locks held: {}; thread: ; exp: & g.headis
    pigz.c:4223   read; locks held: {}; thread: ; exp: & g.headis
    pigz.c:4489   read; locks held: {}; thread: ; exp: & g.headis
    pigz.c:4514   read; locks held: {}; thread: ; exp: & g.headis
    pigz.c:4522   read; locks held: {}; thread: ; exp: & g.headis
    pigz.c:4688   read; locks held: {}; thread: ; exp: & g.headis
    pigz.c:4693   read; locks held: {}; thread: ; exp: & g.headis
C268  g.hname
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
    pigz.c:2653   write; locks held: {}; thread: ; exp: & g.hname
    pigz.c:2824   write; locks held: {}; thread: ; exp: & g.hname
    pigz.c:2877   write; locks held: {}; thread: ; exp: & g.hname
    pigz.c:4618   write; locks held: {}; thread: ; exp: & g.hname
    pigz.c:981   read; locks held: {}; thread: ; exp: & *mem
    pigz.c:981   read; locks held: {}; thread: ; exp: & *mem
    pigz.c:984   read; locks held: {}; thread: ; exp: & *mem
    pigz.c:987   read; locks held: {}; thread: ; exp: & *mem
    pigz.c:2653   read; locks held: {}; thread: ; exp: & g.hname
    pigz.c:2653   read; locks held: {}; thread: ; exp: & g.hname
    pigz.c:2824   read; locks held: {}; thread: ; exp: & g.hname
    pigz.c:2824   read; locks held: {}; thread: ; exp: & g.hname
    pigz.c:2877   read; locks held: {}; thread: ; exp: & g.hname
    pigz.c:2926   read; locks held: {}; thread: ; exp: & g.hname
    pigz.c:3113   read; locks held: {}; thread: ; exp: & g.hname
    pigz.c:3120   read; locks held: {}; thread: ; exp: & g.hname
    pigz.c:4112   read; locks held: {}; thread: ; exp: & g.hname
    pigz.c:4114   read; locks held: {}; thread: ; exp: & g.hname
C269  g.in_buf2[?]
    pigz.c:1309   write; locks held: {}; thread: ; exp: buf
    pigz.c:1313   write; locks held: {}; thread: ; exp: buf
    pigz.c:1309   read; locks held: {}; thread: ; exp: buf
    pigz.c:1313   read; locks held: {}; thread: ; exp: buf
    pigz.c:1309   call; locks held: {}; thread: ; exp: buf
    pigz.c:1313   call; locks held: {}; thread: ; exp: buf
    pigz.c:1309   spawn; locks held: {}; thread: ; exp: buf
    pigz.c:1313   spawn; locks held: {}; thread: ; exp: buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:2757   read; locks held: {}; thread: ; exp: & *tmp___0
    pigz.c:2757   read; locks held: {}; thread: ; exp: & *tmp___3
    pigz.c:2758   read; locks held: {}; thread: ; exp: & *tmp___7
    pigz.c:2758   read; locks held: {}; thread: ; exp: & *tmp___10
    pigz.c:2769   read; locks held: {}; thread: ; exp: & *tmp___14
    pigz.c:2769   read; locks held: {}; thread: ; exp: & *tmp___17
    pigz.c:2769   read; locks held: {}; thread: ; exp: & *tmp___21
    pigz.c:2769   read; locks held: {}; thread: ; exp: & *tmp___24
    pigz.c:2774   read; locks held: {}; thread: ; exp: & *tmp___29
    pigz.c:2774   read; locks held: {}; thread: ; exp: & *tmp___32
    pigz.c:2774   read; locks held: {}; thread: ; exp: & *tmp___36
    pigz.c:2774   read; locks held: {}; thread: ; exp: & *tmp___39
    pigz.c:2783   read; locks held: {}; thread: ; exp: & *tmp___45
    pigz.c:2783   read; locks held: {}; thread: ; exp: & *tmp___48
    pigz.c:2783   read; locks held: {}; thread: ; exp: & *tmp___52
    pigz.c:2783   read; locks held: {}; thread: ; exp: & *tmp___55
    pigz.c:2789   read; locks held: {}; thread: ; exp: & *tmp___73
    pigz.c:2790   read; locks held: {}; thread: ; exp: & *tmp___59
    pigz.c:2790   read; locks held: {}; thread: ; exp: & *tmp___62
    pigz.c:2790   read; locks held: {}; thread: ; exp: & *tmp___66
    pigz.c:2790   read; locks held: {}; thread: ; exp: & *tmp___69
    pigz.c:2829   read; locks held: {}; thread: ; exp: & *tmp___0
    pigz.c:2835   read; locks held: {}; thread: ; exp: & *tmp___3
    pigz.c:2848   read; locks held: {}; thread: ; exp: & *tmp___7
    pigz.c:2848   read; locks held: {}; thread: ; exp: & *tmp___10
    pigz.c:2857   read; locks held: {}; thread: ; exp: & *tmp___15
    pigz.c:2857   read; locks held: {}; thread: ; exp: & *tmp___18
    pigz.c:2860   read; locks held: {}; thread: ; exp: & *tmp___22
    pigz.c:2861   read; locks held: {}; thread: ; exp: & *tmp___25
    pigz.c:2864   read; locks held: {}; thread: ; exp: & *tmp___29
    pigz.c:2864   read; locks held: {}; thread: ; exp: & *tmp___32
    pigz.c:2864   read; locks held: {}; thread: ; exp: & *tmp___36
    pigz.c:2864   read; locks held: {}; thread: ; exp: & *tmp___39
    pigz.c:2867   read; locks held: {}; thread: ; exp: & *tmp___44
    pigz.c:2867   read; locks held: {}; thread: ; exp: & *tmp___47
    pigz.c:2867   read; locks held: {}; thread: ; exp: & *tmp___51
    pigz.c:2867   read; locks held: {}; thread: ; exp: & *tmp___54
    pigz.c:2868   read; locks held: {}; thread: ; exp: & *tmp___58
    pigz.c:2868   read; locks held: {}; thread: ; exp: & *tmp___61
    pigz.c:2868   read; locks held: {}; thread: ; exp: & *tmp___65
    pigz.c:2868   read; locks held: {}; thread: ; exp: & *tmp___68
    pigz.c:2869   read; locks held: {}; thread: ; exp: & *tmp___72
    pigz.c:2869   read; locks held: {}; thread: ; exp: & *tmp___75
    pigz.c:2869   read; locks held: {}; thread: ; exp: & *tmp___79
    pigz.c:2869   read; locks held: {}; thread: ; exp: & *tmp___82
    pigz.c:2870   read; locks held: {}; thread: ; exp: & *tmp___86
    pigz.c:2870   read; locks held: {}; thread: ; exp: & *tmp___89
    pigz.c:2871   read; locks held: {}; thread: ; exp: & *tmp___93
    pigz.c:2871   read; locks held: {}; thread: ; exp: & *tmp___96
    pigz.c:2905   read; locks held: {}; thread: ; exp: & *tmp___104
    pigz.c:2906   read; locks held: {}; thread: ; exp: & *tmp___107
    pigz.c:2912   read; locks held: {}; thread: ; exp: & *tmp___110
    pigz.c:2912   read; locks held: {}; thread: ; exp: & *tmp___113
    pigz.c:2912   read; locks held: {}; thread: ; exp: & *tmp___117
    pigz.c:2912   read; locks held: {}; thread: ; exp: & *tmp___120
    pigz.c:2921   read; locks held: {}; thread: ; exp: & *tmp___126
    pigz.c:2921   read; locks held: {}; thread: ; exp: & *tmp___129
    pigz.c:2926   read; locks held: {}; thread: ; exp: (void const   *)g.in_next
    pigz.c:2928   read; locks held: {}; thread: ; exp: & *tmp___136
    pigz.c:2935   read; locks held: {}; thread: ; exp: (void const   *)g.in_next
    pigz.c:2937   read; locks held: {}; thread: ; exp: & *tmp___142
    pigz.c:2942   read; locks held: {}; thread: ; exp: & *tmp___146
    pigz.c:2942   read; locks held: {}; thread: ; exp: & *tmp___149
    pigz.c:2962   read; locks held: {}; thread: ; exp: & *tmp___0
    pigz.c:2962   read; locks held: {}; thread: ; exp: & *tmp___3
    pigz.c:2962   read; locks held: {}; thread: ; exp: & *tmp___7
    pigz.c:2962   read; locks held: {}; thread: ; exp: & *tmp___10
    pigz.c:2976   read; locks held: {}; thread: ; exp: (void const   *)g.in_next
    pigz.c:2990   read; locks held: {}; thread: ; exp: & *(g.in_next + 0)
    pigz.c:3223   read; locks held: {}; thread: ; exp: & *tmp___1
    pigz.c:3511   read; locks held: {}; thread: ; exp: & *tmp___4
    pigz.c:3511   read; locks held: {}; thread: ; exp: & *tmp___7
    pigz.c:3511   read; locks held: {}; thread: ; exp: & *tmp___11
    pigz.c:3511   read; locks held: {}; thread: ; exp: & *tmp___14
    pigz.c:3512   read; locks held: {}; thread: ; exp: & *tmp___18
    pigz.c:3512   read; locks held: {}; thread: ; exp: & *tmp___21
    pigz.c:3512   read; locks held: {}; thread: ; exp: & *tmp___25
    pigz.c:3512   read; locks held: {}; thread: ; exp: & *tmp___28
    pigz.c:3513   read; locks held: {}; thread: ; exp: & *tmp___32
    pigz.c:3513   read; locks held: {}; thread: ; exp: & *tmp___35
    pigz.c:3513   read; locks held: {}; thread: ; exp: & *tmp___39
    pigz.c:3513   read; locks held: {}; thread: ; exp: & *tmp___42
    pigz.c:3553   read; locks held: {}; thread: ; exp: & *tmp___46
    pigz.c:3553   read; locks held: {}; thread: ; exp: & *tmp___49
    pigz.c:3553   read; locks held: {}; thread: ; exp: & *tmp___53
    pigz.c:3553   read; locks held: {}; thread: ; exp: & *tmp___56
    pigz.c:3560   read; locks held: {}; thread: ; exp: & *tmp___61
    pigz.c:3560   read; locks held: {}; thread: ; exp: & *tmp___64
    pigz.c:3560   read; locks held: {}; thread: ; exp: & *tmp___68
    pigz.c:3560   read; locks held: {}; thread: ; exp: & *tmp___71
    pigz.c:3561   read; locks held: {}; thread: ; exp: & *tmp___75
    pigz.c:3561   read; locks held: {}; thread: ; exp: & *tmp___78
    pigz.c:3561   read; locks held: {}; thread: ; exp: & *tmp___82
    pigz.c:3561   read; locks held: {}; thread: ; exp: & *tmp___85
    pigz.c:3577   read; locks held: {}; thread: ; exp: & *tmp___89
    pigz.c:3578   read; locks held: {}; thread: ; exp: & *tmp___93
    pigz.c:3579   read; locks held: {}; thread: ; exp: & *tmp___97
    pigz.c:3580   read; locks held: {}; thread: ; exp: & *tmp___101
    pigz.c:3587   read; locks held: {}; thread: ; exp: & *tmp___105
    pigz.c:3587   read; locks held: {}; thread: ; exp: & *tmp___108
    pigz.c:3587   read; locks held: {}; thread: ; exp: & *tmp___112
    pigz.c:3587   read; locks held: {}; thread: ; exp: & *tmp___115
    pigz.c:3588   read; locks held: {}; thread: ; exp: & *tmp___119
    pigz.c:3588   read; locks held: {}; thread: ; exp: & *tmp___122
    pigz.c:3588   read; locks held: {}; thread: ; exp: & *tmp___126
    pigz.c:3588   read; locks held: {}; thread: ; exp: & *tmp___129
    pigz.c:3677   read; locks held: {}; thread: ; exp: & *tmp___0
    pigz.c:3699   read; locks held: {}; thread: ; exp: & *tmp___2
    pigz.c:3702   read; locks held: {}; thread: ; exp: & *tmp___4
    pigz.c:3750   read; locks held: {}; thread: ; exp: & *tmp___8
    pigz.c:3755   read; locks held: {}; thread: ; exp: & *tmp___10
C270  g.in_buf[?]
    pigz.c:1309   write; locks held: {}; thread: ; exp: buf
    pigz.c:1313   write; locks held: {}; thread: ; exp: buf
    pigz.c:1309   read; locks held: {}; thread: ; exp: buf
    pigz.c:1313   read; locks held: {}; thread: ; exp: buf
    pigz.c:1309   call; locks held: {}; thread: ; exp: buf
    pigz.c:1313   call; locks held: {}; thread: ; exp: buf
    pigz.c:1309   spawn; locks held: {}; thread: ; exp: buf
    pigz.c:1313   spawn; locks held: {}; thread: ; exp: buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    pigz.c:1024   read; locks held: {}; thread: ; exp: (void const   *)next___0
    pigz.c:2757   read; locks held: {}; thread: ; exp: & *tmp___0
    pigz.c:2757   read; locks held: {}; thread: ; exp: & *tmp___3
    pigz.c:2758   read; locks held: {}; thread: ; exp: & *tmp___7
    pigz.c:2758   read; locks held: {}; thread: ; exp: & *tmp___10
    pigz.c:2769   read; locks held: {}; thread: ; exp: & *tmp___14
    pigz.c:2769   read; locks held: {}; thread: ; exp: & *tmp___17
    pigz.c:2769   read; locks held: {}; thread: ; exp: & *tmp___21
    pigz.c:2769   read; locks held: {}; thread: ; exp: & *tmp___24
    pigz.c:2774   read; locks held: {}; thread: ; exp: & *tmp___29
    pigz.c:2774   read; locks held: {}; thread: ; exp: & *tmp___32
    pigz.c:2774   read; locks held: {}; thread: ; exp: & *tmp___36
    pigz.c:2774   read; locks held: {}; thread: ; exp: & *tmp___39
    pigz.c:2783   read; locks held: {}; thread: ; exp: & *tmp___45
    pigz.c:2783   read; locks held: {}; thread: ; exp: & *tmp___48
    pigz.c:2783   read; locks held: {}; thread: ; exp: & *tmp___52
    pigz.c:2783   read; locks held: {}; thread: ; exp: & *tmp___55
    pigz.c:2789   read; locks held: {}; thread: ; exp: & *tmp___73
    pigz.c:2790   read; locks held: {}; thread: ; exp: & *tmp___59
    pigz.c:2790   read; locks held: {}; thread: ; exp: & *tmp___62
    pigz.c:2790   read; locks held: {}; thread: ; exp: & *tmp___66
    pigz.c:2790   read; locks held: {}; thread: ; exp: & *tmp___69
    pigz.c:2829   read; locks held: {}; thread: ; exp: & *tmp___0
    pigz.c:2835   read; locks held: {}; thread: ; exp: & *tmp___3
    pigz.c:2848   read; locks held: {}; thread: ; exp: & *tmp___7
    pigz.c:2848   read; locks held: {}; thread: ; exp: & *tmp___10
    pigz.c:2857   read; locks held: {}; thread: ; exp: & *tmp___15
    pigz.c:2857   read; locks held: {}; thread: ; exp: & *tmp___18
    pigz.c:2860   read; locks held: {}; thread: ; exp: & *tmp___22
    pigz.c:2861   read; locks held: {}; thread: ; exp: & *tmp___25
    pigz.c:2864   read; locks held: {}; thread: ; exp: & *tmp___29
    pigz.c:2864   read; locks held: {}; thread: ; exp: & *tmp___32
    pigz.c:2864   read; locks held: {}; thread: ; exp: & *tmp___36
    pigz.c:2864   read; locks held: {}; thread: ; exp: & *tmp___39
    pigz.c:2867   read; locks held: {}; thread: ; exp: & *tmp___44
    pigz.c:2867   read; locks held: {}; thread: ; exp: & *tmp___47
    pigz.c:2867   read; locks held: {}; thread: ; exp: & *tmp___51
    pigz.c:2867   read; locks held: {}; thread: ; exp: & *tmp___54
    pigz.c:2868   read; locks held: {}; thread: ; exp: & *tmp___58
    pigz.c:2868   read; locks held: {}; thread: ; exp: & *tmp___61
    pigz.c:2868   read; locks held: {}; thread: ; exp: & *tmp___65
    pigz.c:2868   read; locks held: {}; thread: ; exp: & *tmp___68
    pigz.c:2869   read; locks held: {}; thread: ; exp: & *tmp___72
    pigz.c:2869   read; locks held: {}; thread: ; exp: & *tmp___75
    pigz.c:2869   read; locks held: {}; thread: ; exp: & *tmp___79
    pigz.c:2869   read; locks held: {}; thread: ; exp: & *tmp___82
    pigz.c:2870   read; locks held: {}; thread: ; exp: & *tmp___86
    pigz.c:2870   read; locks held: {}; thread: ; exp: & *tmp___89
    pigz.c:2871   read; locks held: {}; thread: ; exp: & *tmp___93
    pigz.c:2871   read; locks held: {}; thread: ; exp: & *tmp___96
    pigz.c:2905   read; locks held: {}; thread: ; exp: & *tmp___104
    pigz.c:2906   read; locks held: {}; thread: ; exp: & *tmp___107
    pigz.c:2912   read; locks held: {}; thread: ; exp: & *tmp___110
    pigz.c:2912   read; locks held: {}; thread: ; exp: & *tmp___113
    pigz.c:2912   read; locks held: {}; thread: ; exp: & *tmp___117
    pigz.c:2912   read; locks held: {}; thread: ; exp: & *tmp___120
    pigz.c:2921   read; locks held: {}; thread: ; exp: & *tmp___126
    pigz.c:2921   read; locks held: {}; thread: ; exp: & *tmp___129
    pigz.c:2926   read; locks held: {}; thread: ; exp: (void const   *)g.in_next
    pigz.c:2928   read; locks held: {}; thread: ; exp: & *tmp___136
    pigz.c:2935   read; locks held: {}; thread: ; exp: (void const   *)g.in_next
    pigz.c:2937   read; locks held: {}; thread: ; exp: & *tmp___142
    pigz.c:2942   read; locks held: {}; thread: ; exp: & *tmp___146
    pigz.c:2942   read; locks held: {}; thread: ; exp: & *tmp___149
    pigz.c:2962   read; locks held: {}; thread: ; exp: & *tmp___0
    pigz.c:2962   read; locks held: {}; thread: ; exp: & *tmp___3
    pigz.c:2962   read; locks held: {}; thread: ; exp: & *tmp___7
    pigz.c:2962   read; locks held: {}; thread: ; exp: & *tmp___10
    pigz.c:2976   read; locks held: {}; thread: ; exp: (void const   *)g.in_next
    pigz.c:2990   read; locks held: {}; thread: ; exp: & *(g.in_next + 0)
    pigz.c:3223   read; locks held: {}; thread: ; exp: & *tmp___1
    pigz.c:3511   read; locks held: {}; thread: ; exp: & *tmp___4
    pigz.c:3511   read; locks held: {}; thread: ; exp: & *tmp___7
    pigz.c:3511   read; locks held: {}; thread: ; exp: & *tmp___11
    pigz.c:3511   read; locks held: {}; thread: ; exp: & *tmp___14
    pigz.c:3512   read; locks held: {}; thread: ; exp: & *tmp___18
    pigz.c:3512   read; locks held: {}; thread: ; exp: & *tmp___21
    pigz.c:3512   read; locks held: {}; thread: ; exp: & *tmp___25
    pigz.c:3512   read; locks held: {}; thread: ; exp: & *tmp___28
    pigz.c:3513   read; locks held: {}; thread: ; exp: & *tmp___32
    pigz.c:3513   read; locks held: {}; thread: ; exp: & *tmp___35
    pigz.c:3513   read; locks held: {}; thread: ; exp: & *tmp___39
    pigz.c:3513   read; locks held: {}; thread: ; exp: & *tmp___42
    pigz.c:3553   read; locks held: {}; thread: ; exp: & *tmp___46
    pigz.c:3553   read; locks held: {}; thread: ; exp: & *tmp___49
    pigz.c:3553   read; locks held: {}; thread: ; exp: & *tmp___53
    pigz.c:3553   read; locks held: {}; thread: ; exp: & *tmp___56
    pigz.c:3560   read; locks held: {}; thread: ; exp: & *tmp___61
    pigz.c:3560   read; locks held: {}; thread: ; exp: & *tmp___64
    pigz.c:3560   read; locks held: {}; thread: ; exp: & *tmp___68
    pigz.c:3560   read; locks held: {}; thread: ; exp: & *tmp___71
    pigz.c:3561   read; locks held: {}; thread: ; exp: & *tmp___75
    pigz.c:3561   read; locks held: {}; thread: ; exp: & *tmp___78
    pigz.c:3561   read; locks held: {}; thread: ; exp: & *tmp___82
    pigz.c:3561   read; locks held: {}; thread: ; exp: & *tmp___85
    pigz.c:3577   read; locks held: {}; thread: ; exp: & *tmp___89
    pigz.c:3578   read; locks held: {}; thread: ; exp: & *tmp___93
    pigz.c:3579   read; locks held: {}; thread: ; exp: & *tmp___97
    pigz.c:3580   read; locks held: {}; thread: ; exp: & *tmp___101
    pigz.c:3587   read; locks held: {}; thread: ; exp: & *tmp___105
    pigz.c:3587   read; locks held: {}; thread: ; exp: & *tmp___108
    pigz.c:3587   read; locks held: {}; thread: ; exp: & *tmp___112
    pigz.c:3587   read; locks held: {}; thread: ; exp: & *tmp___115
    pigz.c:3588   read; locks held: {}; thread: ; exp: & *tmp___119
    pigz.c:3588   read; locks held: {}; thread: ; exp: & *tmp___122
    pigz.c:3588   read; locks held: {}; thread: ; exp: & *tmp___126
    pigz.c:3588   read; locks held: {}; thread: ; exp: & *tmp___129
    pigz.c:3677   read; locks held: {}; thread: ; exp: & *tmp___0
    pigz.c:3699   read; locks held: {}; thread: ; exp: & *tmp___2
    pigz.c:3702   read; locks held: {}; thread: ; exp: & *tmp___4
    pigz.c:3750   read; locks held: {}; thread: ; exp: & *tmp___8
    pigz.c:3755   read; locks held: {}; thread: ; exp: & *tmp___10
C271  g.in_eof
    pigz.c:2571   write; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2622   write; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2650   write; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2660   write; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2757   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2757   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2758   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2758   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2759   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2769   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2769   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2769   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2769   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2774   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2774   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2774   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2774   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2783   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2783   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2783   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2783   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2789   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2790   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2790   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2790   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2790   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2829   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2830   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2835   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2836   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2848   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2848   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2849   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2857   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2857   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2860   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2861   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2864   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2864   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2864   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2864   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2867   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2867   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2867   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2867   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2868   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2868   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2868   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2868   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2869   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2869   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2869   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2869   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2870   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2870   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2871   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2871   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2875   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2895   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2905   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2906   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2912   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2912   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2912   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2912   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2921   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2921   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2928   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2937   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2942   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2942   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2947   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2962   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2962   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2962   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2962   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:2963   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3511   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3511   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3511   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3511   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3512   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3512   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3512   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3512   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3513   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3513   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3513   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3513   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3553   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3553   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3553   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3553   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3560   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3560   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3560   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3560   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3561   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3561   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3561   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3561   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3563   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3577   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3578   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3579   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3580   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3581   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3587   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3587   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3587   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3587   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3588   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3588   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3588   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3588   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3589   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3636   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3636   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3675   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3697   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3700   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3724   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3748   read; locks held: {}; thread: ; exp: & g.in_eof
    pigz.c:3753   read; locks held: {}; thread: ; exp: & g.in_eof
C272  g.in_left
    pigz.c:2572   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2592   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2613   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2648   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2659   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2757   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2757   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2758   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2758   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2769   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2769   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2769   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2769   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2770   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2774   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2774   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2774   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2774   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2775   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2782   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2783   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2783   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2783   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2783   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2789   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2790   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2790   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2790   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2790   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2795   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2797   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2829   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2835   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2848   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2848   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2856   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2857   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2857   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2860   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2861   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2864   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2864   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2864   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2864   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2866   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2867   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2867   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2867   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2867   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2868   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2868   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2868   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2868   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2869   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2869   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2869   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2869   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2870   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2870   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2871   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2871   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2886   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2892   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2898   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2905   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2906   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2912   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2912   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2912   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2912   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2914   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2917   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2921   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2921   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2921   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2926   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2928   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2935   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2937   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2942   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2942   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2962   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2962   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2962   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2962   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2979   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2984   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2993   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3008   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3019   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3027   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3035   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3043   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3058   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3311   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3326   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3493   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3511   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3511   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3511   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3511   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3512   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3512   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3512   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3512   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3513   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3513   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3513   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3513   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3553   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3553   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3553   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3553   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3560   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3560   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3560   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3560   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3561   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3561   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3561   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3561   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3577   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3578   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3579   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3580   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3587   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3587   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3587   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3587   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3588   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3588   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3588   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3588   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3636   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3677   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3699   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3702   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3731   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3750   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3755   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3774   write; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2617   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2621   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2626   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2627   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2757   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2757   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2757   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2757   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2758   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2758   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2758   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2758   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2769   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2769   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2769   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2769   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2769   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2769   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2769   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2769   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2770   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2770   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2770   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2774   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2774   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2774   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2774   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2774   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2774   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2774   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2774   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2775   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2775   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2775   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2782   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2782   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2782   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2783   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2783   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2783   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2783   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2783   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2783   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2783   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2783   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2789   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2789   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2790   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2790   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2790   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2790   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2790   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2790   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2790   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2790   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2795   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2795   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2795   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2797   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2797   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2797   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2829   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2829   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2835   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2835   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2848   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2848   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2848   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2848   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2856   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2856   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2856   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2857   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2857   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2857   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2857   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2860   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2860   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2861   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2861   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2864   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2864   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2864   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2864   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2864   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2864   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2864   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2864   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2866   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2866   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2866   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2867   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2867   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2867   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2867   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2867   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2867   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2867   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2867   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2868   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2868   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2868   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2868   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2868   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2868   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2868   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2868   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2869   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2869   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2869   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2869   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2869   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2869   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2869   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2869   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2870   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2870   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2870   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2870   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2871   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2871   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2871   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2871   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2878   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2879   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2880   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2881   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2886   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2892   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2892   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2892   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2898   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2905   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2905   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2906   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2906   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2912   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2912   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2912   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2912   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2912   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2912   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2912   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2912   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2914   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2914   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2914   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2914   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2917   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2917   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2917   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2917   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2921   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2921   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2921   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2921   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2921   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2921   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2921   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2921   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2926   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2926   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2926   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2926   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2928   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2928   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2935   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2935   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2935   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2935   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2937   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2937   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2942   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2942   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2942   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2942   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2962   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2962   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2962   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2962   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2962   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2962   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2962   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2962   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2972   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2976   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2984   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:2993   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3004   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3005   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3019   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3027   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3027   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3027   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3032   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3033   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3034   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3043   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3056   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3058   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3220   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3220   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3221   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3253   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3257   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3258   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3261   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3265   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3267   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3267   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3268   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3270   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3271   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3272   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3276   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3277   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3278   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3279   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3283   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3309   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3310   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3321   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3324   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3324   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3326   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3476   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3493   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3505   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3511   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3511   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3511   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3511   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3511   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3511   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3511   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3511   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3512   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3512   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3512   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3512   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3512   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3512   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3512   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3512   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3513   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3513   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3513   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3513   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3513   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3513   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3513   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3513   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3553   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3553   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3553   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3553   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3553   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3553   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3553   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3553   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3560   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3560   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3560   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3560   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3560   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3560   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3560   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3560   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3561   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3561   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3561   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3561   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3561   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3561   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3561   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3561   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3577   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3577   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3578   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3578   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3579   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3579   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3580   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3580   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3587   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3587   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3587   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3587   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3587   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3587   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3587   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3587   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3588   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3588   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3588   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3588   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3588   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3588   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3588   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3588   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3636   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3636   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3675   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3677   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3688   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3697   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3699   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3700   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3702   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3721   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3724   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3726   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3727   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3731   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3739   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3748   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3750   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3753   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3755   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3766   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3769   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3770   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3774   read; locks held: {}; thread: ; exp: & g.in_left
    pigz.c:3782   read; locks held: {}; thread: ; exp: & g.in_left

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
