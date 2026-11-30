# Task: decide which of these possible data races are real

The program is a C program that uses POSIX threads. Its source is in `/repo/third_party/real/wrk` (read-only).

**Definition.** A data race: two threads access the same memory location, at least one access is a write, and
nothing orders the two accesses (the same mutex held at both, thread creation or join, a condition variable
hand-over, atomic operations, and so on). A race counts if it can happen in some run of the program, with some
inputs, command-line options and thread interleaving. ThreadSanitizer is the reference: a real race is one that
ThreadSanitizer could report on this program.

**Scoring.** For each memory location: a correct `race` or a correct `no race` is a correct answer; a wrong
`race` (a false claim) or a wrong `no race` (a missed race) is a wrong answer and costs far more than `unknown`,
which is neutral. Answer `race` or `no race` only when you are sure; otherwise answer `unknown`.

Give every access as a file path relative to `/repo/third_party/real/wrk` and the line number of the statement that performs the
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
C081  (struct epoll_event).data.fd
    src/ae_epoll.c:112   write; locks held: {}; thread: ; exp: state->events
    src/ae_epoll.c:112   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: state->events
    src/ae_epoll.c:126   read; locks held: {}; thread: ; exp: & e->data.fd
    src/ae_epoll.c:126   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & e->data.fd
C082  (struct epoll_event).events
    src/ae_epoll.c:112   write; locks held: {}; thread: ; exp: state->events
    src/ae_epoll.c:112   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: state->events
    src/ae_epoll.c:122   read; locks held: {}; thread: ; exp: & e->events
    src/ae_epoll.c:122   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & e->events
    src/ae_epoll.c:123   read; locks held: {}; thread: ; exp: & e->events
    src/ae_epoll.c:123   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & e->events
    src/ae_epoll.c:124   read; locks held: {}; thread: ; exp: & e->events
    src/ae_epoll.c:124   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & e->events
    src/ae_epoll.c:125   read; locks held: {}; thread: ; exp: & e->events
    src/ae_epoll.c:125   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & e->events
C083  (struct lua_State)
    src/script.c:50   write; locks held: {}; thread: [main]; exp: L
    src/script.c:51   write; locks held: {}; thread: [main]; exp: L
    src/script.c:51   write; locks held: {}; thread: [main]; exp: L
    src/script.c:53   write; locks held: {}; thread: [main]; exp: L
    src/script.c:54   write; locks held: {}; thread: [main]; exp: L
    src/script.c:55   write; locks held: {}; thread: [main]; exp: L
    src/script.c:55   write; locks held: {}; thread: [main]; exp: L
    src/script.c:56   write; locks held: {}; thread: [main]; exp: L
    src/script.c:56   write; locks held: {}; thread: [main]; exp: L
    src/script.c:57   write; locks held: {}; thread: [main]; exp: L
    src/script.c:57   write; locks held: {}; thread: [main]; exp: L
    src/script.c:58   write; locks held: {}; thread: [main]; exp: L
    src/script.c:58   write; locks held: {}; thread: [main]; exp: L
    src/script.c:75   write; locks held: {}; thread: [main]; exp: L
    src/script.c:75   write; locks held: {}; thread: [main]; exp: L
    src/script.c:82   write; locks held: {}; thread: [main]; exp: L
    src/script.c:82   write; locks held: {}; thread: [main]; exp: L
    src/script.c:86   write; locks held: {}; thread: [main]; exp: L
    src/script.c:86   write; locks held: {}; thread: [main]; exp: L
    src/script.c:87   write; locks held: {}; thread: [main]; exp: L
    src/script.c:87   write; locks held: {}; thread: [main]; exp: L
    src/script.c:88   write; locks held: {}; thread: [main]; exp: L
    src/script.c:88   write; locks held: {}; thread: [main]; exp: L
    src/script.c:91   write; locks held: {}; thread: [main]; exp: L
    src/script.c:91   write; locks held: {}; thread: [main]; exp: L
    src/script.c:93   write; locks held: {}; thread: [main]; exp: L
    src/script.c:93   write; locks held: {}; thread: [main]; exp: L
    src/script.c:93   write; locks held: {}; thread: [main]; exp: L
    src/script.c:93   write; locks held: {}; thread: [main]; exp: L
    src/script.c:94   write; locks held: {}; thread: [main]; exp: L
    src/script.c:94   write; locks held: {}; thread: [main]; exp: L
    src/script.c:102   write; locks held: {}; thread: [main]; exp: L
    src/script.c:104   write; locks held: {}; thread: [main]; exp: L
    src/script.c:105   write; locks held: {}; thread: [main]; exp: L
    src/script.c:106   write; locks held: {}; thread: [main]; exp: L
    src/script.c:107   write; locks held: {}; thread: [main]; exp: L
    src/script.c:109   write; locks held: {}; thread: [main]; exp: L
    src/script.c:110   write; locks held: {}; thread: [main]; exp: L
    src/script.c:111   write; locks held: {}; thread: [main]; exp: L
    src/script.c:116   write; locks held: {}; thread: [main]; exp: L
    src/script.c:118   write; locks held: {}; thread: [main]; exp: L
    src/script.c:119   write; locks held: {}; thread: [main]; exp: L
    src/script.c:123   write; locks held: {}; thread: [main]; exp: t->L
    src/script.c:126   write; locks held: {}; thread: [main]; exp: t->L
    src/script.c:128   write; locks held: {}; thread: [main]; exp: L
    src/script.c:129   write; locks held: {}; thread: [main]; exp: L
    src/script.c:131   write; locks held: {}; thread: [main]; exp: L
    src/script.c:132   write; locks held: {}; thread: [main]; exp: L
    src/script.c:134   write; locks held: {}; thread: [main]; exp: t->L
    src/script.c:135   write; locks held: {}; thread: [main]; exp: t->L
    src/script.c:137   write; locks held: {}; thread: [main]; exp: t->L
    src/script.c:138   write; locks held: {}; thread: [main]; exp: t->L
    src/script.c:140   write; locks held: {}; thread: [main]; exp: t->L
    src/script.c:141   write; locks held: {}; thread: [main]; exp: t->L
    src/script.c:154   write; locks held: {}; thread: ; exp: L
    src/script.c:154   write; locks held: {}; thread: [main]; exp: L
    src/script.c:154   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:155   write; locks held: {}; thread: ; exp: L
    src/script.c:155   write; locks held: {}; thread: [main]; exp: L
    src/script.c:155   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:156   write; locks held: {}; thread: ; exp: L
    src/script.c:156   write; locks held: {}; thread: [main]; exp: L
    src/script.c:156   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:157   write; locks held: {}; thread: ; exp: L
    src/script.c:157   write; locks held: {}; thread: [main]; exp: L
    src/script.c:157   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:160   write; locks held: {}; thread: ; exp: L
    src/script.c:160   write; locks held: {}; thread: [main]; exp: L
    src/script.c:160   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:161   write; locks held: {}; thread: ; exp: L
    src/script.c:161   write; locks held: {}; thread: [main]; exp: L
    src/script.c:161   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:164   write; locks held: {}; thread: ; exp: L
    src/script.c:164   write; locks held: {}; thread: [main]; exp: L
    src/script.c:164   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:186   write; locks held: {}; thread: [main]; exp: L
    src/script.c:186   write; locks held: {}; thread: [main]; exp: L
    src/script.c:187   write; locks held: {}; thread: [main]; exp: L
    src/script.c:187   write; locks held: {}; thread: [main]; exp: L
    src/script.c:188   write; locks held: {}; thread: [main]; exp: L
    src/script.c:188   write; locks held: {}; thread: [main]; exp: L
    src/script.c:219   write; locks held: {}; thread: [main]; exp: L
    src/script.c:239   write; locks held: {}; thread: [main]; exp: L
    src/script.c:241   write; locks held: {}; thread: [main]; exp: L
    src/script.c:245   write; locks held: {}; thread: [main]; exp: L
    src/script.c:247   write; locks held: {}; thread: [main]; exp: L
    src/script.c:248   write; locks held: {}; thread: [main]; exp: L
    src/script.c:252   write; locks held: {}; thread: [main]; exp: L
    src/script.c:253   write; locks held: {}; thread: [main]; exp: L
    src/script.c:258   write; locks held: {}; thread: [main]; exp: L
    src/script.c:259   write; locks held: {}; thread: [main]; exp: L
    src/script.c:304   write; locks held: {}; thread: ; exp: L
    src/script.c:304   write; locks held: {}; thread: ; exp: L
    src/script.c:304   write; locks held: {}; thread: ; exp: L
    src/script.c:304   write; locks held: {}; thread: ; exp: L
    src/script.c:304   write; locks held: {}; thread: ; exp: L
    src/script.c:304   write; locks held: {}; thread: [main, script_addr_tostring@/src/wrk/src/script.c:54:5-54:35]; exp: L
    src/script.c:304   write; locks held: {}; thread: [main, script_addr_gc@/src/wrk/src/script.c:54:5-54:35]; exp: L
    src/script.c:304   write; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:304   write; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:304   write; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:305   write; locks held: {}; thread: ; exp: L
    src/script.c:305   write; locks held: {}; thread: ; exp: L
    src/script.c:305   write; locks held: {}; thread: ; exp: L
    src/script.c:305   write; locks held: {}; thread: ; exp: L
    src/script.c:305   write; locks held: {}; thread: ; exp: L
    src/script.c:305   write; locks held: {}; thread: [main, script_addr_tostring@/src/wrk/src/script.c:54:5-54:35]; exp: L
    src/script.c:305   write; locks held: {}; thread: [main, script_addr_gc@/src/wrk/src/script.c:54:5-54:35]; exp: L
    src/script.c:305   write; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:305   write; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:305   write; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:316   write; locks held: {}; thread: ; exp: L
    src/script.c:316   write; locks held: {}; thread: ; exp: L
    src/script.c:316   write; locks held: {}; thread: ; exp: L
    src/script.c:316   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:316   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:316   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:317   write; locks held: {}; thread: ; exp: L
    src/script.c:317   write; locks held: {}; thread: ; exp: L
    src/script.c:317   write; locks held: {}; thread: ; exp: L
    src/script.c:317   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:317   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:317   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:318   write; locks held: {}; thread: ; exp: L
    src/script.c:318   write; locks held: {}; thread: ; exp: L
    src/script.c:318   write; locks held: {}; thread: ; exp: L
    src/script.c:318   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:318   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:318   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:332   write; locks held: {}; thread: ; exp: L
    src/script.c:332   write; locks held: {}; thread: [main, script_addr_tostring@/src/wrk/src/script.c:54:5-54:35]; exp: L
    src/script.c:335   write; locks held: {}; thread: ; exp: L
    src/script.c:335   write; locks held: {}; thread: [main, script_addr_tostring@/src/wrk/src/script.c:54:5-54:35]; exp: L
    src/script.c:346   write; locks held: {}; thread: ; exp: L
    src/script.c:346   write; locks held: {}; thread: ; exp: L
    src/script.c:346   write; locks held: {}; thread: ; exp: L
    src/script.c:346   write; locks held: {}; thread: ; exp: L
    src/script.c:346   write; locks held: {}; thread: ; exp: L
    src/script.c:346   write; locks held: {}; thread: [main, script_stats_call@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:346   write; locks held: {}; thread: [main, script_stats_len@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:346   write; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:346   write; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36, script_stats_percentile@/src/wrk/src/script.c:375:9-375:58]; exp: L
    src/script.c:347   write; locks held: {}; thread: ; exp: L
    src/script.c:347   write; locks held: {}; thread: ; exp: L
    src/script.c:347   write; locks held: {}; thread: ; exp: L
    src/script.c:347   write; locks held: {}; thread: ; exp: L
    src/script.c:347   write; locks held: {}; thread: ; exp: L
    src/script.c:347   write; locks held: {}; thread: [main, script_stats_call@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:347   write; locks held: {}; thread: [main, script_stats_len@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:347   write; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:347   write; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36, script_stats_percentile@/src/wrk/src/script.c:375:9-375:58]; exp: L
    src/script.c:353   write; locks held: {}; thread: ; exp: L
    src/script.c:353   write; locks held: {}; thread: ; exp: L
    src/script.c:353   write; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36, script_stats_percentile@/src/wrk/src/script.c:375:9-375:58]; exp: L
    src/script.c:354   write; locks held: {}; thread: ; exp: L
    src/script.c:354   write; locks held: {}; thread: ; exp: L
    src/script.c:354   write; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36, script_stats_percentile@/src/wrk/src/script.c:375:9-375:58]; exp: L
    src/script.c:360   write; locks held: {}; thread: ; exp: L
    src/script.c:360   write; locks held: {}; thread: [main, script_stats_call@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:362   write; locks held: {}; thread: ; exp: L
    src/script.c:362   write; locks held: {}; thread: [main, script_stats_call@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:363   write; locks held: {}; thread: ; exp: L
    src/script.c:363   write; locks held: {}; thread: [main, script_stats_call@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:369   write; locks held: {}; thread: ; exp: L
    src/script.c:369   write; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:370   write; locks held: {}; thread: ; exp: L
    src/script.c:370   write; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:371   write; locks held: {}; thread: ; exp: L
    src/script.c:371   write; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:372   write; locks held: {}; thread: ; exp: L
    src/script.c:372   write; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:373   write; locks held: {}; thread: ; exp: L
    src/script.c:373   write; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:375   write; locks held: {}; thread: ; exp: L
    src/script.c:375   write; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:382   write; locks held: {}; thread: ; exp: L
    src/script.c:382   write; locks held: {}; thread: [main, script_stats_len@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:387   write; locks held: {}; thread: ; exp: L
    src/script.c:387   write; locks held: {}; thread: ; exp: L
    src/script.c:387   write; locks held: {}; thread: ; exp: L
    src/script.c:387   write; locks held: {}; thread: ; exp: L
    src/script.c:387   write; locks held: {}; thread: ; exp: L
    src/script.c:387   write; locks held: {}; thread: ; exp: L
    src/script.c:387   write; locks held: {}; thread: ; exp: L
    src/script.c:387   write; locks held: {}; thread: ; exp: L
    src/script.c:387   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:387   write; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:387   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: L
    src/script.c:387   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: L
    src/script.c:387   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_stop@/src/wrk/src/script.c:420:31-420:75]; exp: L
    src/script.c:388   write; locks held: {}; thread: ; exp: L
    src/script.c:388   write; locks held: {}; thread: ; exp: L
    src/script.c:388   write; locks held: {}; thread: ; exp: L
    src/script.c:388   write; locks held: {}; thread: ; exp: L
    src/script.c:388   write; locks held: {}; thread: ; exp: L
    src/script.c:388   write; locks held: {}; thread: ; exp: L
    src/script.c:388   write; locks held: {}; thread: ; exp: L
    src/script.c:388   write; locks held: {}; thread: ; exp: L
    src/script.c:388   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:388   write; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:388   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: L
    src/script.c:388   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: L
    src/script.c:388   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_stop@/src/wrk/src/script.c:420:31-420:75]; exp: L
    src/script.c:394   write; locks held: {}; thread: ; exp: L
    src/script.c:394   write; locks held: {}; thread: ; exp: L
    src/script.c:394   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: L
    src/script.c:395   write; locks held: {}; thread: ; exp: t->L
    src/script.c:395   write; locks held: {}; thread: ; exp: t->L
    src/script.c:395   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: t->L
    src/script.c:397   write; locks held: {}; thread: ; exp: t->L
    src/script.c:397   write; locks held: {}; thread: ; exp: t->L
    src/script.c:397   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: t->L
    src/script.c:403   write; locks held: {}; thread: ; exp: L
    src/script.c:403   write; locks held: {}; thread: ; exp: L
    src/script.c:403   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: L
    src/script.c:405   write; locks held: {}; thread: ; exp: t->L
    src/script.c:405   write; locks held: {}; thread: ; exp: t->L
    src/script.c:405   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: t->L
    src/script.c:417   write; locks held: {}; thread: ; exp: L
    src/script.c:417   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:418   write; locks held: {}; thread: ; exp: L
    src/script.c:418   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:419   write; locks held: {}; thread: ; exp: L
    src/script.c:419   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:420   write; locks held: {}; thread: ; exp: L
    src/script.c:420   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:427   write; locks held: {}; thread: ; exp: L
    src/script.c:427   write; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:434   write; locks held: {}; thread: ; exp: L
    src/script.c:434   write; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:434   write; locks held: {}; thread: ; exp: L
    src/script.c:434   write; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:434   write; locks held: {}; thread: ; exp: L
    src/script.c:434   write; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:447   write; locks held: {}; thread: ; exp: L
    src/script.c:447   write; locks held: {}; thread: ; exp: L
    src/script.c:447   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:447   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:448   write; locks held: {}; thread: ; exp: L
    src/script.c:448   write; locks held: {}; thread: ; exp: L
    src/script.c:448   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:448   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:456   write; locks held: {}; thread: ; exp: L
    src/script.c:456   write; locks held: {}; thread: ; exp: L
    src/script.c:456   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:456   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:459   write; locks held: {}; thread: ; exp: L
    src/script.c:459   write; locks held: {}; thread: ; exp: L
    src/script.c:459   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:459   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:473   write; locks held: {}; thread: ; exp: L
    src/script.c:473   write; locks held: {}; thread: ; exp: L
    src/script.c:473   write; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:473   write; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:478   write; locks held: {}; thread: ; exp: src
    src/script.c:478   write; locks held: {}; thread: ; exp: src
    src/script.c:478   write; locks held: {}; thread: ; exp: src
    src/script.c:478   write; locks held: {}; thread: ; exp: src
    src/script.c:478   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:478   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:480   write; locks held: {}; thread: ; exp: src
    src/script.c:480   write; locks held: {}; thread: ; exp: src
    src/script.c:480   write; locks held: {}; thread: ; exp: src
    src/script.c:480   write; locks held: {}; thread: ; exp: src
    src/script.c:480   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:480   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:480   write; locks held: {}; thread: ; exp: dst
    src/script.c:480   write; locks held: {}; thread: ; exp: dst
    src/script.c:480   write; locks held: {}; thread: ; exp: dst
    src/script.c:480   write; locks held: {}; thread: ; exp: dst
    src/script.c:480   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: dst
    src/script.c:480   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: dst
    src/script.c:483   write; locks held: {}; thread: ; exp: dst
    src/script.c:483   write; locks held: {}; thread: ; exp: dst
    src/script.c:483   write; locks held: {}; thread: ; exp: dst
    src/script.c:483   write; locks held: {}; thread: ; exp: dst
    src/script.c:483   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: dst
    src/script.c:483   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: dst
    src/script.c:486   write; locks held: {}; thread: ; exp: src
    src/script.c:486   write; locks held: {}; thread: ; exp: src
    src/script.c:486   write; locks held: {}; thread: ; exp: src
    src/script.c:486   write; locks held: {}; thread: ; exp: src
    src/script.c:486   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:486   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:486   write; locks held: {}; thread: ; exp: dst
    src/script.c:486   write; locks held: {}; thread: ; exp: dst
    src/script.c:486   write; locks held: {}; thread: ; exp: dst
    src/script.c:486   write; locks held: {}; thread: ; exp: dst
    src/script.c:486   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: dst
    src/script.c:486   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: dst
    src/script.c:489   write; locks held: {}; thread: ; exp: src
    src/script.c:489   write; locks held: {}; thread: ; exp: src
    src/script.c:489   write; locks held: {}; thread: ; exp: src
    src/script.c:489   write; locks held: {}; thread: ; exp: src
    src/script.c:489   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:489   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:489   write; locks held: {}; thread: ; exp: dst
    src/script.c:489   write; locks held: {}; thread: ; exp: dst
    src/script.c:489   write; locks held: {}; thread: ; exp: dst
    src/script.c:489   write; locks held: {}; thread: ; exp: dst
    src/script.c:489   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: dst
    src/script.c:489   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: dst
    src/script.c:492   write; locks held: {}; thread: ; exp: dst
    src/script.c:492   write; locks held: {}; thread: ; exp: dst
    src/script.c:492   write; locks held: {}; thread: ; exp: dst
    src/script.c:492   write; locks held: {}; thread: ; exp: dst
    src/script.c:492   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: dst
    src/script.c:492   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: dst
    src/script.c:493   write; locks held: {}; thread: ; exp: src
    src/script.c:493   write; locks held: {}; thread: ; exp: src
    src/script.c:493   write; locks held: {}; thread: ; exp: src
    src/script.c:493   write; locks held: {}; thread: ; exp: src
    src/script.c:493   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:493   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:494   write; locks held: {}; thread: ; exp: src
    src/script.c:494   write; locks held: {}; thread: ; exp: src
    src/script.c:494   write; locks held: {}; thread: ; exp: src
    src/script.c:494   write; locks held: {}; thread: ; exp: src
    src/script.c:494   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:494   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:497   write; locks held: {}; thread: ; exp: dst
    src/script.c:497   write; locks held: {}; thread: ; exp: dst
    src/script.c:497   write; locks held: {}; thread: ; exp: dst
    src/script.c:497   write; locks held: {}; thread: ; exp: dst
    src/script.c:497   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: dst
    src/script.c:497   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: dst
    src/script.c:498   write; locks held: {}; thread: ; exp: src
    src/script.c:498   write; locks held: {}; thread: ; exp: src
    src/script.c:498   write; locks held: {}; thread: ; exp: src
    src/script.c:498   write; locks held: {}; thread: ; exp: src
    src/script.c:498   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:498   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:500   write; locks held: {}; thread: ; exp: src
    src/script.c:500   write; locks held: {}; thread: ; exp: src
    src/script.c:500   write; locks held: {}; thread: ; exp: src
    src/script.c:500   write; locks held: {}; thread: ; exp: src
    src/script.c:500   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:500   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:503   write; locks held: {}; thread: ; exp: src
    src/script.c:503   write; locks held: {}; thread: ; exp: src
    src/script.c:503   write; locks held: {}; thread: ; exp: src
    src/script.c:503   write; locks held: {}; thread: ; exp: src
    src/script.c:503   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:503   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:503   write; locks held: {}; thread: ; exp: src
    src/script.c:503   write; locks held: {}; thread: ; exp: src
    src/script.c:503   write; locks held: {}; thread: ; exp: src
    src/script.c:503   write; locks held: {}; thread: ; exp: src
    src/script.c:503   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:503   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:503   write; locks held: {}; thread: ; exp: src
    src/script.c:503   write; locks held: {}; thread: ; exp: src
    src/script.c:503   write; locks held: {}; thread: ; exp: src
    src/script.c:503   write; locks held: {}; thread: ; exp: src
    src/script.c:503   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:503   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:523   write; locks held: {}; thread: [main]; exp: L
    src/script.c:523   write; locks held: {}; thread: [main]; exp: L
    src/script.c:526   write; locks held: {}; thread: [main]; exp: L
    src/script.c:526   write; locks held: {}; thread: [main]; exp: L
    src/script.c:533   write; locks held: {}; thread: [main]; exp: L
    src/script.c:533   write; locks held: {}; thread: [main]; exp: L
    src/script.c:541   write; locks held: {}; thread: [main]; exp: L
    src/script.c:541   write; locks held: {}; thread: [main]; exp: L
    src/script.c:541   write; locks held: {}; thread: [main]; exp: L
    src/script.c:544   write; locks held: {}; thread: [main]; exp: L
    src/script.c:544   write; locks held: {}; thread: [main]; exp: L
    src/script.c:544   write; locks held: {}; thread: [main]; exp: L
    src/script.c:547   write; locks held: {}; thread: [main]; exp: L
    src/script.c:547   write; locks held: {}; thread: [main]; exp: L
    src/script.c:547   write; locks held: {}; thread: [main]; exp: L
    src/script.c:550   write; locks held: {}; thread: [main]; exp: L
    src/script.c:550   write; locks held: {}; thread: [main]; exp: L
    src/script.c:550   write; locks held: {}; thread: [main]; exp: L
    src/script.c:553   write; locks held: {}; thread: [main]; exp: L
    src/script.c:553   write; locks held: {}; thread: [main]; exp: L
    src/script.c:553   write; locks held: {}; thread: [main]; exp: L
    src/script.c:50   read; locks held: {}; thread: [main]; exp: L
    src/script.c:51   read; locks held: {}; thread: [main]; exp: L
    src/script.c:51   read; locks held: {}; thread: [main]; exp: L
    src/script.c:53   read; locks held: {}; thread: [main]; exp: L
    src/script.c:54   read; locks held: {}; thread: [main]; exp: L
    src/script.c:55   read; locks held: {}; thread: [main]; exp: L
    src/script.c:55   read; locks held: {}; thread: [main]; exp: L
    src/script.c:56   read; locks held: {}; thread: [main]; exp: L
    src/script.c:56   read; locks held: {}; thread: [main]; exp: L
    src/script.c:57   read; locks held: {}; thread: [main]; exp: L
    src/script.c:57   read; locks held: {}; thread: [main]; exp: L
    src/script.c:58   read; locks held: {}; thread: [main]; exp: L
    src/script.c:58   read; locks held: {}; thread: [main]; exp: L
    src/script.c:75   read; locks held: {}; thread: [main]; exp: L
    src/script.c:75   read; locks held: {}; thread: [main]; exp: L
    src/script.c:82   read; locks held: {}; thread: [main]; exp: L
    src/script.c:82   read; locks held: {}; thread: [main]; exp: L
    src/script.c:86   read; locks held: {}; thread: [main]; exp: L
    src/script.c:86   read; locks held: {}; thread: [main]; exp: L
    src/script.c:87   read; locks held: {}; thread: [main]; exp: L
    src/script.c:87   read; locks held: {}; thread: [main]; exp: L
    src/script.c:88   read; locks held: {}; thread: [main]; exp: L
    src/script.c:88   read; locks held: {}; thread: [main]; exp: L
    src/script.c:91   read; locks held: {}; thread: [main]; exp: L
    src/script.c:91   read; locks held: {}; thread: [main]; exp: L
    src/script.c:93   read; locks held: {}; thread: [main]; exp: L
    src/script.c:93   read; locks held: {}; thread: [main]; exp: L
    src/script.c:93   read; locks held: {}; thread: [main]; exp: L
    src/script.c:93   read; locks held: {}; thread: [main]; exp: L
    src/script.c:94   read; locks held: {}; thread: [main]; exp: L
    src/script.c:94   read; locks held: {}; thread: [main]; exp: L
    src/script.c:102   read; locks held: {}; thread: [main]; exp: L
    src/script.c:104   read; locks held: {}; thread: [main]; exp: L
    src/script.c:105   read; locks held: {}; thread: [main]; exp: L
    src/script.c:106   read; locks held: {}; thread: [main]; exp: L
    src/script.c:107   read; locks held: {}; thread: [main]; exp: L
    src/script.c:109   read; locks held: {}; thread: [main]; exp: L
    src/script.c:110   read; locks held: {}; thread: [main]; exp: L
    src/script.c:111   read; locks held: {}; thread: [main]; exp: L
    src/script.c:116   read; locks held: {}; thread: [main]; exp: L
    src/script.c:118   read; locks held: {}; thread: [main]; exp: L
    src/script.c:119   read; locks held: {}; thread: [main]; exp: L
    src/script.c:123   read; locks held: {}; thread: [main]; exp: t->L
    src/script.c:126   read; locks held: {}; thread: [main]; exp: t->L
    src/script.c:128   read; locks held: {}; thread: [main]; exp: L
    src/script.c:129   read; locks held: {}; thread: [main]; exp: L
    src/script.c:131   read; locks held: {}; thread: [main]; exp: L
    src/script.c:132   read; locks held: {}; thread: [main]; exp: L
    src/script.c:134   read; locks held: {}; thread: [main]; exp: t->L
    src/script.c:135   read; locks held: {}; thread: [main]; exp: t->L
    src/script.c:137   read; locks held: {}; thread: [main]; exp: t->L
    src/script.c:138   read; locks held: {}; thread: [main]; exp: t->L
    src/script.c:140   read; locks held: {}; thread: [main]; exp: t->L
    src/script.c:141   read; locks held: {}; thread: [main]; exp: t->L
    src/script.c:154   read; locks held: {}; thread: ; exp: L
    src/script.c:154   read; locks held: {}; thread: [main]; exp: L
    src/script.c:154   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:155   read; locks held: {}; thread: ; exp: L
    src/script.c:155   read; locks held: {}; thread: [main]; exp: L
    src/script.c:155   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:156   read; locks held: {}; thread: ; exp: L
    src/script.c:156   read; locks held: {}; thread: [main]; exp: L
    src/script.c:156   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:157   read; locks held: {}; thread: ; exp: L
    src/script.c:157   read; locks held: {}; thread: [main]; exp: L
    src/script.c:157   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:160   read; locks held: {}; thread: ; exp: L
    src/script.c:160   read; locks held: {}; thread: [main]; exp: L
    src/script.c:160   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:161   read; locks held: {}; thread: ; exp: L
    src/script.c:161   read; locks held: {}; thread: [main]; exp: L
    src/script.c:161   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:164   read; locks held: {}; thread: ; exp: L
    src/script.c:164   read; locks held: {}; thread: [main]; exp: L
    src/script.c:164   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:186   read; locks held: {}; thread: [main]; exp: L
    src/script.c:186   read; locks held: {}; thread: [main]; exp: L
    src/script.c:187   read; locks held: {}; thread: [main]; exp: L
    src/script.c:187   read; locks held: {}; thread: [main]; exp: L
    src/script.c:188   read; locks held: {}; thread: [main]; exp: L
    src/script.c:188   read; locks held: {}; thread: [main]; exp: L
    src/script.c:219   read; locks held: {}; thread: [main]; exp: L
    src/script.c:239   read; locks held: {}; thread: [main]; exp: L
    src/script.c:241   read; locks held: {}; thread: [main]; exp: L
    src/script.c:245   read; locks held: {}; thread: [main]; exp: L
    src/script.c:247   read; locks held: {}; thread: [main]; exp: L
    src/script.c:248   read; locks held: {}; thread: [main]; exp: L
    src/script.c:252   read; locks held: {}; thread: [main]; exp: L
    src/script.c:253   read; locks held: {}; thread: [main]; exp: L
    src/script.c:258   read; locks held: {}; thread: [main]; exp: L
    src/script.c:259   read; locks held: {}; thread: [main]; exp: L
    src/script.c:304   read; locks held: {}; thread: ; exp: L
    src/script.c:304   read; locks held: {}; thread: ; exp: L
    src/script.c:304   read; locks held: {}; thread: ; exp: L
    src/script.c:304   read; locks held: {}; thread: ; exp: L
    src/script.c:304   read; locks held: {}; thread: ; exp: L
    src/script.c:304   read; locks held: {}; thread: [main, script_addr_tostring@/src/wrk/src/script.c:54:5-54:35]; exp: L
    src/script.c:304   read; locks held: {}; thread: [main, script_addr_gc@/src/wrk/src/script.c:54:5-54:35]; exp: L
    src/script.c:304   read; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:304   read; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:304   read; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:305   read; locks held: {}; thread: ; exp: L
    src/script.c:305   read; locks held: {}; thread: ; exp: L
    src/script.c:305   read; locks held: {}; thread: ; exp: L
    src/script.c:305   read; locks held: {}; thread: ; exp: L
    src/script.c:305   read; locks held: {}; thread: ; exp: L
    src/script.c:305   read; locks held: {}; thread: [main, script_addr_tostring@/src/wrk/src/script.c:54:5-54:35]; exp: L
    src/script.c:305   read; locks held: {}; thread: [main, script_addr_gc@/src/wrk/src/script.c:54:5-54:35]; exp: L
    src/script.c:305   read; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:305   read; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:305   read; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:316   read; locks held: {}; thread: ; exp: L
    src/script.c:316   read; locks held: {}; thread: ; exp: L
    src/script.c:316   read; locks held: {}; thread: ; exp: L
    src/script.c:316   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:316   read; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:316   read; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:317   read; locks held: {}; thread: ; exp: L
    src/script.c:317   read; locks held: {}; thread: ; exp: L
    src/script.c:317   read; locks held: {}; thread: ; exp: L
    src/script.c:317   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:317   read; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:317   read; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:318   read; locks held: {}; thread: ; exp: L
    src/script.c:318   read; locks held: {}; thread: ; exp: L
    src/script.c:318   read; locks held: {}; thread: ; exp: L
    src/script.c:318   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:318   read; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:318   read; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:332   read; locks held: {}; thread: ; exp: L
    src/script.c:332   read; locks held: {}; thread: [main, script_addr_tostring@/src/wrk/src/script.c:54:5-54:35]; exp: L
    src/script.c:335   read; locks held: {}; thread: ; exp: L
    src/script.c:335   read; locks held: {}; thread: [main, script_addr_tostring@/src/wrk/src/script.c:54:5-54:35]; exp: L
    src/script.c:346   read; locks held: {}; thread: ; exp: L
    src/script.c:346   read; locks held: {}; thread: ; exp: L
    src/script.c:346   read; locks held: {}; thread: ; exp: L
    src/script.c:346   read; locks held: {}; thread: ; exp: L
    src/script.c:346   read; locks held: {}; thread: ; exp: L
    src/script.c:346   read; locks held: {}; thread: [main, script_stats_call@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:346   read; locks held: {}; thread: [main, script_stats_len@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:346   read; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:346   read; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36, script_stats_percentile@/src/wrk/src/script.c:375:9-375:58]; exp: L
    src/script.c:347   read; locks held: {}; thread: ; exp: L
    src/script.c:347   read; locks held: {}; thread: ; exp: L
    src/script.c:347   read; locks held: {}; thread: ; exp: L
    src/script.c:347   read; locks held: {}; thread: ; exp: L
    src/script.c:347   read; locks held: {}; thread: ; exp: L
    src/script.c:347   read; locks held: {}; thread: [main, script_stats_call@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:347   read; locks held: {}; thread: [main, script_stats_len@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:347   read; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:347   read; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36, script_stats_percentile@/src/wrk/src/script.c:375:9-375:58]; exp: L
    src/script.c:353   read; locks held: {}; thread: ; exp: L
    src/script.c:353   read; locks held: {}; thread: ; exp: L
    src/script.c:353   read; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36, script_stats_percentile@/src/wrk/src/script.c:375:9-375:58]; exp: L
    src/script.c:354   read; locks held: {}; thread: ; exp: L
    src/script.c:354   read; locks held: {}; thread: ; exp: L
    src/script.c:354   read; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36, script_stats_percentile@/src/wrk/src/script.c:375:9-375:58]; exp: L
    src/script.c:360   read; locks held: {}; thread: ; exp: L
    src/script.c:360   read; locks held: {}; thread: [main, script_stats_call@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:362   read; locks held: {}; thread: ; exp: L
    src/script.c:362   read; locks held: {}; thread: [main, script_stats_call@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:363   read; locks held: {}; thread: ; exp: L
    src/script.c:363   read; locks held: {}; thread: [main, script_stats_call@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:369   read; locks held: {}; thread: ; exp: L
    src/script.c:369   read; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:370   read; locks held: {}; thread: ; exp: L
    src/script.c:370   read; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:371   read; locks held: {}; thread: ; exp: L
    src/script.c:371   read; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:372   read; locks held: {}; thread: ; exp: L
    src/script.c:372   read; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:373   read; locks held: {}; thread: ; exp: L
    src/script.c:373   read; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:375   read; locks held: {}; thread: ; exp: L
    src/script.c:375   read; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:382   read; locks held: {}; thread: ; exp: L
    src/script.c:382   read; locks held: {}; thread: [main, script_stats_len@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:387   read; locks held: {}; thread: ; exp: L
    src/script.c:387   read; locks held: {}; thread: ; exp: L
    src/script.c:387   read; locks held: {}; thread: ; exp: L
    src/script.c:387   read; locks held: {}; thread: ; exp: L
    src/script.c:387   read; locks held: {}; thread: ; exp: L
    src/script.c:387   read; locks held: {}; thread: ; exp: L
    src/script.c:387   read; locks held: {}; thread: ; exp: L
    src/script.c:387   read; locks held: {}; thread: ; exp: L
    src/script.c:387   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:387   read; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:387   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: L
    src/script.c:387   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: L
    src/script.c:387   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_stop@/src/wrk/src/script.c:420:31-420:75]; exp: L
    src/script.c:388   read; locks held: {}; thread: ; exp: L
    src/script.c:388   read; locks held: {}; thread: ; exp: L
    src/script.c:388   read; locks held: {}; thread: ; exp: L
    src/script.c:388   read; locks held: {}; thread: ; exp: L
    src/script.c:388   read; locks held: {}; thread: ; exp: L
    src/script.c:388   read; locks held: {}; thread: ; exp: L
    src/script.c:388   read; locks held: {}; thread: ; exp: L
    src/script.c:388   read; locks held: {}; thread: ; exp: L
    src/script.c:388   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:388   read; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:388   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: L
    src/script.c:388   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: L
    src/script.c:388   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_stop@/src/wrk/src/script.c:420:31-420:75]; exp: L
    src/script.c:394   read; locks held: {}; thread: ; exp: L
    src/script.c:394   read; locks held: {}; thread: ; exp: L
    src/script.c:394   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: L
    src/script.c:395   read; locks held: {}; thread: ; exp: t->L
    src/script.c:395   read; locks held: {}; thread: ; exp: t->L
    src/script.c:395   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: t->L
    src/script.c:397   read; locks held: {}; thread: ; exp: t->L
    src/script.c:397   read; locks held: {}; thread: ; exp: t->L
    src/script.c:397   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: t->L
    src/script.c:403   read; locks held: {}; thread: ; exp: L
    src/script.c:403   read; locks held: {}; thread: ; exp: L
    src/script.c:403   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: L
    src/script.c:405   read; locks held: {}; thread: ; exp: t->L
    src/script.c:405   read; locks held: {}; thread: ; exp: t->L
    src/script.c:405   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: t->L
    src/script.c:417   read; locks held: {}; thread: ; exp: L
    src/script.c:417   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:418   read; locks held: {}; thread: ; exp: L
    src/script.c:418   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:419   read; locks held: {}; thread: ; exp: L
    src/script.c:419   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:420   read; locks held: {}; thread: ; exp: L
    src/script.c:420   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:427   read; locks held: {}; thread: ; exp: L
    src/script.c:427   read; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:434   read; locks held: {}; thread: ; exp: L
    src/script.c:434   read; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:434   read; locks held: {}; thread: ; exp: L
    src/script.c:434   read; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:434   read; locks held: {}; thread: ; exp: L
    src/script.c:434   read; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:447   read; locks held: {}; thread: ; exp: L
    src/script.c:447   read; locks held: {}; thread: ; exp: L
    src/script.c:447   read; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:447   read; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:448   read; locks held: {}; thread: ; exp: L
    src/script.c:448   read; locks held: {}; thread: ; exp: L
    src/script.c:448   read; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:448   read; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:456   read; locks held: {}; thread: ; exp: L
    src/script.c:456   read; locks held: {}; thread: ; exp: L
    src/script.c:456   read; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:456   read; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:459   read; locks held: {}; thread: ; exp: L
    src/script.c:459   read; locks held: {}; thread: ; exp: L
    src/script.c:459   read; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:459   read; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:473   read; locks held: {}; thread: ; exp: L
    src/script.c:473   read; locks held: {}; thread: ; exp: L
    src/script.c:473   read; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:473   read; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:478   read; locks held: {}; thread: ; exp: src
    src/script.c:478   read; locks held: {}; thread: ; exp: src
    src/script.c:478   read; locks held: {}; thread: ; exp: src
    src/script.c:478   read; locks held: {}; thread: ; exp: src
    src/script.c:478   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:478   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:480   read; locks held: {}; thread: ; exp: src
    src/script.c:480   read; locks held: {}; thread: ; exp: src
    src/script.c:480   read; locks held: {}; thread: ; exp: src
    src/script.c:480   read; locks held: {}; thread: ; exp: src
    src/script.c:480   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:480   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:480   read; locks held: {}; thread: ; exp: dst
    src/script.c:480   read; locks held: {}; thread: ; exp: dst
    src/script.c:480   read; locks held: {}; thread: ; exp: dst
    src/script.c:480   read; locks held: {}; thread: ; exp: dst
    src/script.c:480   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: dst
    src/script.c:480   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: dst
    src/script.c:483   read; locks held: {}; thread: ; exp: dst
    src/script.c:483   read; locks held: {}; thread: ; exp: dst
    src/script.c:483   read; locks held: {}; thread: ; exp: dst
    src/script.c:483   read; locks held: {}; thread: ; exp: dst
    src/script.c:483   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: dst
    src/script.c:483   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: dst
    src/script.c:486   read; locks held: {}; thread: ; exp: src
    src/script.c:486   read; locks held: {}; thread: ; exp: src
    src/script.c:486   read; locks held: {}; thread: ; exp: src
    src/script.c:486   read; locks held: {}; thread: ; exp: src
    src/script.c:486   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:486   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:486   read; locks held: {}; thread: ; exp: dst
    src/script.c:486   read; locks held: {}; thread: ; exp: dst
    src/script.c:486   read; locks held: {}; thread: ; exp: dst
    src/script.c:486   read; locks held: {}; thread: ; exp: dst
    src/script.c:486   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: dst
    src/script.c:486   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: dst
    src/script.c:489   read; locks held: {}; thread: ; exp: src
    src/script.c:489   read; locks held: {}; thread: ; exp: src
    src/script.c:489   read; locks held: {}; thread: ; exp: src
    src/script.c:489   read; locks held: {}; thread: ; exp: src
    src/script.c:489   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:489   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:489   read; locks held: {}; thread: ; exp: dst
    src/script.c:489   read; locks held: {}; thread: ; exp: dst
    src/script.c:489   read; locks held: {}; thread: ; exp: dst
    src/script.c:489   read; locks held: {}; thread: ; exp: dst
    src/script.c:489   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: dst
    src/script.c:489   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: dst
    src/script.c:492   read; locks held: {}; thread: ; exp: dst
    src/script.c:492   read; locks held: {}; thread: ; exp: dst
    src/script.c:492   read; locks held: {}; thread: ; exp: dst
    src/script.c:492   read; locks held: {}; thread: ; exp: dst
    src/script.c:492   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: dst
    src/script.c:492   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: dst
    src/script.c:493   read; locks held: {}; thread: ; exp: src
    src/script.c:493   read; locks held: {}; thread: ; exp: src
    src/script.c:493   read; locks held: {}; thread: ; exp: src
    src/script.c:493   read; locks held: {}; thread: ; exp: src
    src/script.c:493   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:493   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:494   read; locks held: {}; thread: ; exp: src
    src/script.c:494   read; locks held: {}; thread: ; exp: src
    src/script.c:494   read; locks held: {}; thread: ; exp: src
    src/script.c:494   read; locks held: {}; thread: ; exp: src
    src/script.c:494   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:494   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:497   read; locks held: {}; thread: ; exp: dst
    src/script.c:497   read; locks held: {}; thread: ; exp: dst
    src/script.c:497   read; locks held: {}; thread: ; exp: dst
    src/script.c:497   read; locks held: {}; thread: ; exp: dst
    src/script.c:497   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: dst
    src/script.c:497   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: dst
    src/script.c:498   read; locks held: {}; thread: ; exp: src
    src/script.c:498   read; locks held: {}; thread: ; exp: src
    src/script.c:498   read; locks held: {}; thread: ; exp: src
    src/script.c:498   read; locks held: {}; thread: ; exp: src
    src/script.c:498   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:498   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:500   read; locks held: {}; thread: ; exp: src
    src/script.c:500   read; locks held: {}; thread: ; exp: src
    src/script.c:500   read; locks held: {}; thread: ; exp: src
    src/script.c:500   read; locks held: {}; thread: ; exp: src
    src/script.c:500   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:500   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:503   read; locks held: {}; thread: ; exp: src
    src/script.c:503   read; locks held: {}; thread: ; exp: src
    src/script.c:503   read; locks held: {}; thread: ; exp: src
    src/script.c:503   read; locks held: {}; thread: ; exp: src
    src/script.c:503   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:503   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:503   read; locks held: {}; thread: ; exp: src
    src/script.c:503   read; locks held: {}; thread: ; exp: src
    src/script.c:503   read; locks held: {}; thread: ; exp: src
    src/script.c:503   read; locks held: {}; thread: ; exp: src
    src/script.c:503   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:503   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:503   read; locks held: {}; thread: ; exp: src
    src/script.c:503   read; locks held: {}; thread: ; exp: src
    src/script.c:503   read; locks held: {}; thread: ; exp: src
    src/script.c:503   read; locks held: {}; thread: ; exp: src
    src/script.c:503   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:503   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:523   read; locks held: {}; thread: [main]; exp: L
    src/script.c:523   read; locks held: {}; thread: [main]; exp: L
    src/script.c:526   read; locks held: {}; thread: [main]; exp: L
    src/script.c:526   read; locks held: {}; thread: [main]; exp: L
    src/script.c:533   read; locks held: {}; thread: [main]; exp: L
    src/script.c:533   read; locks held: {}; thread: [main]; exp: L
    src/script.c:541   read; locks held: {}; thread: [main]; exp: L
    src/script.c:541   read; locks held: {}; thread: [main]; exp: L
    src/script.c:541   read; locks held: {}; thread: [main]; exp: L
    src/script.c:544   read; locks held: {}; thread: [main]; exp: L
    src/script.c:544   read; locks held: {}; thread: [main]; exp: L
    src/script.c:544   read; locks held: {}; thread: [main]; exp: L
    src/script.c:547   read; locks held: {}; thread: [main]; exp: L
    src/script.c:547   read; locks held: {}; thread: [main]; exp: L
    src/script.c:547   read; locks held: {}; thread: [main]; exp: L
    src/script.c:550   read; locks held: {}; thread: [main]; exp: L
    src/script.c:550   read; locks held: {}; thread: [main]; exp: L
    src/script.c:550   read; locks held: {}; thread: [main]; exp: L
    src/script.c:553   read; locks held: {}; thread: [main]; exp: L
    src/script.c:553   read; locks held: {}; thread: [main]; exp: L
    src/script.c:553   read; locks held: {}; thread: [main]; exp: L
    src/script.c:50   call; locks held: {}; thread: [main]; exp: L
    src/script.c:51   call; locks held: {}; thread: [main]; exp: L
    src/script.c:51   call; locks held: {}; thread: [main]; exp: L
    src/script.c:53   call; locks held: {}; thread: [main]; exp: L
    src/script.c:54   call; locks held: {}; thread: [main]; exp: L
    src/script.c:55   call; locks held: {}; thread: [main]; exp: L
    src/script.c:55   call; locks held: {}; thread: [main]; exp: L
    src/script.c:56   call; locks held: {}; thread: [main]; exp: L
    src/script.c:56   call; locks held: {}; thread: [main]; exp: L
    src/script.c:57   call; locks held: {}; thread: [main]; exp: L
    src/script.c:57   call; locks held: {}; thread: [main]; exp: L
    src/script.c:58   call; locks held: {}; thread: [main]; exp: L
    src/script.c:58   call; locks held: {}; thread: [main]; exp: L
    src/script.c:75   call; locks held: {}; thread: [main]; exp: L
    src/script.c:75   call; locks held: {}; thread: [main]; exp: L
    src/script.c:82   call; locks held: {}; thread: [main]; exp: L
    src/script.c:82   call; locks held: {}; thread: [main]; exp: L
    src/script.c:86   call; locks held: {}; thread: [main]; exp: L
    src/script.c:86   call; locks held: {}; thread: [main]; exp: L
    src/script.c:87   call; locks held: {}; thread: [main]; exp: L
    src/script.c:87   call; locks held: {}; thread: [main]; exp: L
    src/script.c:88   call; locks held: {}; thread: [main]; exp: L
    src/script.c:88   call; locks held: {}; thread: [main]; exp: L
    src/script.c:91   call; locks held: {}; thread: [main]; exp: L
    src/script.c:91   call; locks held: {}; thread: [main]; exp: L
    src/script.c:93   call; locks held: {}; thread: [main]; exp: L
    src/script.c:93   call; locks held: {}; thread: [main]; exp: L
    src/script.c:93   call; locks held: {}; thread: [main]; exp: L
    src/script.c:93   call; locks held: {}; thread: [main]; exp: L
    src/script.c:94   call; locks held: {}; thread: [main]; exp: L
    src/script.c:94   call; locks held: {}; thread: [main]; exp: L
    src/script.c:102   call; locks held: {}; thread: [main]; exp: L
    src/script.c:104   call; locks held: {}; thread: [main]; exp: L
    src/script.c:105   call; locks held: {}; thread: [main]; exp: L
    src/script.c:106   call; locks held: {}; thread: [main]; exp: L
    src/script.c:107   call; locks held: {}; thread: [main]; exp: L
    src/script.c:109   call; locks held: {}; thread: [main]; exp: L
    src/script.c:110   call; locks held: {}; thread: [main]; exp: L
    src/script.c:111   call; locks held: {}; thread: [main]; exp: L
    src/script.c:116   call; locks held: {}; thread: [main]; exp: L
    src/script.c:118   call; locks held: {}; thread: [main]; exp: L
    src/script.c:119   call; locks held: {}; thread: [main]; exp: L
    src/script.c:123   call; locks held: {}; thread: [main]; exp: t->L
    src/script.c:126   call; locks held: {}; thread: [main]; exp: t->L
    src/script.c:128   call; locks held: {}; thread: [main]; exp: L
    src/script.c:129   call; locks held: {}; thread: [main]; exp: L
    src/script.c:131   call; locks held: {}; thread: [main]; exp: L
    src/script.c:132   call; locks held: {}; thread: [main]; exp: L
    src/script.c:134   call; locks held: {}; thread: [main]; exp: t->L
    src/script.c:135   call; locks held: {}; thread: [main]; exp: t->L
    src/script.c:137   call; locks held: {}; thread: [main]; exp: t->L
    src/script.c:138   call; locks held: {}; thread: [main]; exp: t->L
    src/script.c:140   call; locks held: {}; thread: [main]; exp: t->L
    src/script.c:141   call; locks held: {}; thread: [main]; exp: t->L
    src/script.c:154   call; locks held: {}; thread: ; exp: L
    src/script.c:154   call; locks held: {}; thread: [main]; exp: L
    src/script.c:154   call; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:155   call; locks held: {}; thread: ; exp: L
    src/script.c:155   call; locks held: {}; thread: [main]; exp: L
    src/script.c:155   call; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:156   call; locks held: {}; thread: ; exp: L
    src/script.c:156   call; locks held: {}; thread: [main]; exp: L
    src/script.c:156   call; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:157   call; locks held: {}; thread: ; exp: L
    src/script.c:157   call; locks held: {}; thread: [main]; exp: L
    src/script.c:157   call; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:160   call; locks held: {}; thread: ; exp: L
    src/script.c:160   call; locks held: {}; thread: [main]; exp: L
    src/script.c:160   call; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:161   call; locks held: {}; thread: ; exp: L
    src/script.c:161   call; locks held: {}; thread: [main]; exp: L
    src/script.c:161   call; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:164   call; locks held: {}; thread: ; exp: L
    src/script.c:164   call; locks held: {}; thread: [main]; exp: L
    src/script.c:164   call; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:186   call; locks held: {}; thread: [main]; exp: L
    src/script.c:186   call; locks held: {}; thread: [main]; exp: L
    src/script.c:187   call; locks held: {}; thread: [main]; exp: L
    src/script.c:187   call; locks held: {}; thread: [main]; exp: L
    src/script.c:188   call; locks held: {}; thread: [main]; exp: L
    src/script.c:188   call; locks held: {}; thread: [main]; exp: L
    src/script.c:219   call; locks held: {}; thread: [main]; exp: L
    src/script.c:239   call; locks held: {}; thread: [main]; exp: L
    src/script.c:241   call; locks held: {}; thread: [main]; exp: L
    src/script.c:245   call; locks held: {}; thread: [main]; exp: L
    src/script.c:247   call; locks held: {}; thread: [main]; exp: L
    src/script.c:248   call; locks held: {}; thread: [main]; exp: L
    src/script.c:252   call; locks held: {}; thread: [main]; exp: L
    src/script.c:253   call; locks held: {}; thread: [main]; exp: L
    src/script.c:258   call; locks held: {}; thread: [main]; exp: L
    src/script.c:259   call; locks held: {}; thread: [main]; exp: L
    src/script.c:304   call; locks held: {}; thread: ; exp: L
    src/script.c:304   call; locks held: {}; thread: ; exp: L
    src/script.c:304   call; locks held: {}; thread: ; exp: L
    src/script.c:304   call; locks held: {}; thread: ; exp: L
    src/script.c:304   call; locks held: {}; thread: ; exp: L
    src/script.c:304   call; locks held: {}; thread: [main, script_addr_tostring@/src/wrk/src/script.c:54:5-54:35]; exp: L
    src/script.c:304   call; locks held: {}; thread: [main, script_addr_gc@/src/wrk/src/script.c:54:5-54:35]; exp: L
    src/script.c:304   call; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:304   call; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:304   call; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:305   call; locks held: {}; thread: ; exp: L
    src/script.c:305   call; locks held: {}; thread: ; exp: L
    src/script.c:305   call; locks held: {}; thread: ; exp: L
    src/script.c:305   call; locks held: {}; thread: ; exp: L
    src/script.c:305   call; locks held: {}; thread: ; exp: L
    src/script.c:305   call; locks held: {}; thread: [main, script_addr_tostring@/src/wrk/src/script.c:54:5-54:35]; exp: L
    src/script.c:305   call; locks held: {}; thread: [main, script_addr_gc@/src/wrk/src/script.c:54:5-54:35]; exp: L
    src/script.c:305   call; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:305   call; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:305   call; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:316   call; locks held: {}; thread: ; exp: L
    src/script.c:316   call; locks held: {}; thread: ; exp: L
    src/script.c:316   call; locks held: {}; thread: ; exp: L
    src/script.c:316   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:316   call; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:316   call; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:317   call; locks held: {}; thread: ; exp: L
    src/script.c:317   call; locks held: {}; thread: ; exp: L
    src/script.c:317   call; locks held: {}; thread: ; exp: L
    src/script.c:317   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:317   call; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:317   call; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:318   call; locks held: {}; thread: ; exp: L
    src/script.c:318   call; locks held: {}; thread: ; exp: L
    src/script.c:318   call; locks held: {}; thread: ; exp: L
    src/script.c:318   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:318   call; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:318   call; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:332   call; locks held: {}; thread: ; exp: L
    src/script.c:332   call; locks held: {}; thread: [main, script_addr_tostring@/src/wrk/src/script.c:54:5-54:35]; exp: L
    src/script.c:335   call; locks held: {}; thread: ; exp: L
    src/script.c:335   call; locks held: {}; thread: [main, script_addr_tostring@/src/wrk/src/script.c:54:5-54:35]; exp: L
    src/script.c:346   call; locks held: {}; thread: ; exp: L
    src/script.c:346   call; locks held: {}; thread: ; exp: L
    src/script.c:346   call; locks held: {}; thread: ; exp: L
    src/script.c:346   call; locks held: {}; thread: ; exp: L
    src/script.c:346   call; locks held: {}; thread: ; exp: L
    src/script.c:346   call; locks held: {}; thread: [main, script_stats_call@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:346   call; locks held: {}; thread: [main, script_stats_len@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:346   call; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:346   call; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36, script_stats_percentile@/src/wrk/src/script.c:375:9-375:58]; exp: L
    src/script.c:347   call; locks held: {}; thread: ; exp: L
    src/script.c:347   call; locks held: {}; thread: ; exp: L
    src/script.c:347   call; locks held: {}; thread: ; exp: L
    src/script.c:347   call; locks held: {}; thread: ; exp: L
    src/script.c:347   call; locks held: {}; thread: ; exp: L
    src/script.c:347   call; locks held: {}; thread: [main, script_stats_call@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:347   call; locks held: {}; thread: [main, script_stats_len@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:347   call; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:347   call; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36, script_stats_percentile@/src/wrk/src/script.c:375:9-375:58]; exp: L
    src/script.c:353   call; locks held: {}; thread: ; exp: L
    src/script.c:353   call; locks held: {}; thread: ; exp: L
    src/script.c:353   call; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36, script_stats_percentile@/src/wrk/src/script.c:375:9-375:58]; exp: L
    src/script.c:354   call; locks held: {}; thread: ; exp: L
    src/script.c:354   call; locks held: {}; thread: ; exp: L
    src/script.c:354   call; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36, script_stats_percentile@/src/wrk/src/script.c:375:9-375:58]; exp: L
    src/script.c:360   call; locks held: {}; thread: ; exp: L
    src/script.c:360   call; locks held: {}; thread: [main, script_stats_call@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:362   call; locks held: {}; thread: ; exp: L
    src/script.c:362   call; locks held: {}; thread: [main, script_stats_call@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:363   call; locks held: {}; thread: ; exp: L
    src/script.c:363   call; locks held: {}; thread: [main, script_stats_call@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:369   call; locks held: {}; thread: ; exp: L
    src/script.c:369   call; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:370   call; locks held: {}; thread: ; exp: L
    src/script.c:370   call; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:371   call; locks held: {}; thread: ; exp: L
    src/script.c:371   call; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:372   call; locks held: {}; thread: ; exp: L
    src/script.c:372   call; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:373   call; locks held: {}; thread: ; exp: L
    src/script.c:373   call; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:375   call; locks held: {}; thread: ; exp: L
    src/script.c:375   call; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:382   call; locks held: {}; thread: ; exp: L
    src/script.c:382   call; locks held: {}; thread: [main, script_stats_len@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:387   call; locks held: {}; thread: ; exp: L
    src/script.c:387   call; locks held: {}; thread: ; exp: L
    src/script.c:387   call; locks held: {}; thread: ; exp: L
    src/script.c:387   call; locks held: {}; thread: ; exp: L
    src/script.c:387   call; locks held: {}; thread: ; exp: L
    src/script.c:387   call; locks held: {}; thread: ; exp: L
    src/script.c:387   call; locks held: {}; thread: ; exp: L
    src/script.c:387   call; locks held: {}; thread: ; exp: L
    src/script.c:387   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:387   call; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:387   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: L
    src/script.c:387   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: L
    src/script.c:387   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_stop@/src/wrk/src/script.c:420:31-420:75]; exp: L
    src/script.c:388   call; locks held: {}; thread: ; exp: L
    src/script.c:388   call; locks held: {}; thread: ; exp: L
    src/script.c:388   call; locks held: {}; thread: ; exp: L
    src/script.c:388   call; locks held: {}; thread: ; exp: L
    src/script.c:388   call; locks held: {}; thread: ; exp: L
    src/script.c:388   call; locks held: {}; thread: ; exp: L
    src/script.c:388   call; locks held: {}; thread: ; exp: L
    src/script.c:388   call; locks held: {}; thread: ; exp: L
    src/script.c:388   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:388   call; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:388   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: L
    src/script.c:388   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: L
    src/script.c:388   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_stop@/src/wrk/src/script.c:420:31-420:75]; exp: L
    src/script.c:394   call; locks held: {}; thread: ; exp: L
    src/script.c:394   call; locks held: {}; thread: ; exp: L
    src/script.c:394   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: L
    src/script.c:395   call; locks held: {}; thread: ; exp: t->L
    src/script.c:395   call; locks held: {}; thread: ; exp: t->L
    src/script.c:395   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: t->L
    src/script.c:397   call; locks held: {}; thread: ; exp: t->L
    src/script.c:397   call; locks held: {}; thread: ; exp: t->L
    src/script.c:397   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: t->L
    src/script.c:403   call; locks held: {}; thread: ; exp: L
    src/script.c:403   call; locks held: {}; thread: ; exp: L
    src/script.c:403   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: L
    src/script.c:405   call; locks held: {}; thread: ; exp: t->L
    src/script.c:405   call; locks held: {}; thread: ; exp: t->L
    src/script.c:405   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: t->L
    src/script.c:417   call; locks held: {}; thread: ; exp: L
    src/script.c:417   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:418   call; locks held: {}; thread: ; exp: L
    src/script.c:418   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:419   call; locks held: {}; thread: ; exp: L
    src/script.c:419   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:420   call; locks held: {}; thread: ; exp: L
    src/script.c:420   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:427   call; locks held: {}; thread: ; exp: L
    src/script.c:427   call; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:434   call; locks held: {}; thread: ; exp: L
    src/script.c:434   call; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:434   call; locks held: {}; thread: ; exp: L
    src/script.c:434   call; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:434   call; locks held: {}; thread: ; exp: L
    src/script.c:434   call; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:447   call; locks held: {}; thread: ; exp: L
    src/script.c:447   call; locks held: {}; thread: ; exp: L
    src/script.c:447   call; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:447   call; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:448   call; locks held: {}; thread: ; exp: L
    src/script.c:448   call; locks held: {}; thread: ; exp: L
    src/script.c:448   call; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:448   call; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:456   call; locks held: {}; thread: ; exp: L
    src/script.c:456   call; locks held: {}; thread: ; exp: L
    src/script.c:456   call; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:456   call; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:459   call; locks held: {}; thread: ; exp: L
    src/script.c:459   call; locks held: {}; thread: ; exp: L
    src/script.c:459   call; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:459   call; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:473   call; locks held: {}; thread: ; exp: L
    src/script.c:473   call; locks held: {}; thread: ; exp: L
    src/script.c:473   call; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:473   call; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:478   call; locks held: {}; thread: ; exp: src
    src/script.c:478   call; locks held: {}; thread: ; exp: src
    src/script.c:478   call; locks held: {}; thread: ; exp: src
    src/script.c:478   call; locks held: {}; thread: ; exp: src
    src/script.c:478   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:478   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:480   call; locks held: {}; thread: ; exp: src
    src/script.c:480   call; locks held: {}; thread: ; exp: src
    src/script.c:480   call; locks held: {}; thread: ; exp: src
    src/script.c:480   call; locks held: {}; thread: ; exp: src
    src/script.c:480   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:480   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:480   call; locks held: {}; thread: ; exp: dst
    src/script.c:480   call; locks held: {}; thread: ; exp: dst
    src/script.c:480   call; locks held: {}; thread: ; exp: dst
    src/script.c:480   call; locks held: {}; thread: ; exp: dst
    src/script.c:480   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: dst
    src/script.c:480   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: dst
    src/script.c:483   call; locks held: {}; thread: ; exp: dst
    src/script.c:483   call; locks held: {}; thread: ; exp: dst
    src/script.c:483   call; locks held: {}; thread: ; exp: dst
    src/script.c:483   call; locks held: {}; thread: ; exp: dst
    src/script.c:483   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: dst
    src/script.c:483   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: dst
    src/script.c:486   call; locks held: {}; thread: ; exp: src
    src/script.c:486   call; locks held: {}; thread: ; exp: src
    src/script.c:486   call; locks held: {}; thread: ; exp: src
    src/script.c:486   call; locks held: {}; thread: ; exp: src
    src/script.c:486   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:486   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:486   call; locks held: {}; thread: ; exp: dst
    src/script.c:486   call; locks held: {}; thread: ; exp: dst
    src/script.c:486   call; locks held: {}; thread: ; exp: dst
    src/script.c:486   call; locks held: {}; thread: ; exp: dst
    src/script.c:486   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: dst
    src/script.c:486   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: dst
    src/script.c:489   call; locks held: {}; thread: ; exp: src
    src/script.c:489   call; locks held: {}; thread: ; exp: src
    src/script.c:489   call; locks held: {}; thread: ; exp: src
    src/script.c:489   call; locks held: {}; thread: ; exp: src
    src/script.c:489   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:489   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:489   call; locks held: {}; thread: ; exp: dst
    src/script.c:489   call; locks held: {}; thread: ; exp: dst
    src/script.c:489   call; locks held: {}; thread: ; exp: dst
    src/script.c:489   call; locks held: {}; thread: ; exp: dst
    src/script.c:489   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: dst
    src/script.c:489   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: dst
    src/script.c:492   call; locks held: {}; thread: ; exp: dst
    src/script.c:492   call; locks held: {}; thread: ; exp: dst
    src/script.c:492   call; locks held: {}; thread: ; exp: dst
    src/script.c:492   call; locks held: {}; thread: ; exp: dst
    src/script.c:492   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: dst
    src/script.c:492   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: dst
    src/script.c:493   call; locks held: {}; thread: ; exp: src
    src/script.c:493   call; locks held: {}; thread: ; exp: src
    src/script.c:493   call; locks held: {}; thread: ; exp: src
    src/script.c:493   call; locks held: {}; thread: ; exp: src
    src/script.c:493   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:493   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:494   call; locks held: {}; thread: ; exp: src
    src/script.c:494   call; locks held: {}; thread: ; exp: src
    src/script.c:494   call; locks held: {}; thread: ; exp: src
    src/script.c:494   call; locks held: {}; thread: ; exp: src
    src/script.c:494   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:494   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:497   call; locks held: {}; thread: ; exp: dst
    src/script.c:497   call; locks held: {}; thread: ; exp: dst
    src/script.c:497   call; locks held: {}; thread: ; exp: dst
    src/script.c:497   call; locks held: {}; thread: ; exp: dst
    src/script.c:497   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: dst
    src/script.c:497   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: dst
    src/script.c:498   call; locks held: {}; thread: ; exp: src
    src/script.c:498   call; locks held: {}; thread: ; exp: src
    src/script.c:498   call; locks held: {}; thread: ; exp: src
    src/script.c:498   call; locks held: {}; thread: ; exp: src
    src/script.c:498   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:498   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:500   call; locks held: {}; thread: ; exp: src
    src/script.c:500   call; locks held: {}; thread: ; exp: src
    src/script.c:500   call; locks held: {}; thread: ; exp: src
    src/script.c:500   call; locks held: {}; thread: ; exp: src
    src/script.c:500   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:500   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:503   call; locks held: {}; thread: ; exp: src
    src/script.c:503   call; locks held: {}; thread: ; exp: src
    src/script.c:503   call; locks held: {}; thread: ; exp: src
    src/script.c:503   call; locks held: {}; thread: ; exp: src
    src/script.c:503   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:503   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:503   call; locks held: {}; thread: ; exp: src
    src/script.c:503   call; locks held: {}; thread: ; exp: src
    src/script.c:503   call; locks held: {}; thread: ; exp: src
    src/script.c:503   call; locks held: {}; thread: ; exp: src
    src/script.c:503   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:503   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:503   call; locks held: {}; thread: ; exp: src
    src/script.c:503   call; locks held: {}; thread: ; exp: src
    src/script.c:503   call; locks held: {}; thread: ; exp: src
    src/script.c:503   call; locks held: {}; thread: ; exp: src
    src/script.c:503   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:503   call; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:523   call; locks held: {}; thread: [main]; exp: L
    src/script.c:523   call; locks held: {}; thread: [main]; exp: L
    src/script.c:526   call; locks held: {}; thread: [main]; exp: L
    src/script.c:526   call; locks held: {}; thread: [main]; exp: L
    src/script.c:533   call; locks held: {}; thread: [main]; exp: L
    src/script.c:533   call; locks held: {}; thread: [main]; exp: L
    src/script.c:541   call; locks held: {}; thread: [main]; exp: L
    src/script.c:541   call; locks held: {}; thread: [main]; exp: L
    src/script.c:541   call; locks held: {}; thread: [main]; exp: L
    src/script.c:544   call; locks held: {}; thread: [main]; exp: L
    src/script.c:544   call; locks held: {}; thread: [main]; exp: L
    src/script.c:544   call; locks held: {}; thread: [main]; exp: L
    src/script.c:547   call; locks held: {}; thread: [main]; exp: L
    src/script.c:547   call; locks held: {}; thread: [main]; exp: L
    src/script.c:547   call; locks held: {}; thread: [main]; exp: L
    src/script.c:550   call; locks held: {}; thread: [main]; exp: L
    src/script.c:550   call; locks held: {}; thread: [main]; exp: L
    src/script.c:550   call; locks held: {}; thread: [main]; exp: L
    src/script.c:553   call; locks held: {}; thread: [main]; exp: L
    src/script.c:553   call; locks held: {}; thread: [main]; exp: L
    src/script.c:553   call; locks held: {}; thread: [main]; exp: L
    src/script.c:50   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:51   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:51   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:53   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:54   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:55   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:55   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:56   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:56   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:57   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:57   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:58   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:58   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:75   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:75   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:82   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:82   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:86   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:86   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:87   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:87   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:88   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:88   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:91   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:91   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:93   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:93   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:93   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:93   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:94   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:94   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:102   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:104   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:105   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:106   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:107   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:109   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:110   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:111   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:116   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:118   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:119   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:123   spawn; locks held: {}; thread: [main]; exp: t->L
    src/script.c:126   spawn; locks held: {}; thread: [main]; exp: t->L
    src/script.c:128   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:129   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:131   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:132   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:134   spawn; locks held: {}; thread: [main]; exp: t->L
    src/script.c:135   spawn; locks held: {}; thread: [main]; exp: t->L
    src/script.c:137   spawn; locks held: {}; thread: [main]; exp: t->L
    src/script.c:138   spawn; locks held: {}; thread: [main]; exp: t->L
    src/script.c:140   spawn; locks held: {}; thread: [main]; exp: t->L
    src/script.c:141   spawn; locks held: {}; thread: [main]; exp: t->L
    src/script.c:154   spawn; locks held: {}; thread: ; exp: L
    src/script.c:154   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:154   spawn; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:155   spawn; locks held: {}; thread: ; exp: L
    src/script.c:155   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:155   spawn; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:156   spawn; locks held: {}; thread: ; exp: L
    src/script.c:156   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:156   spawn; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:157   spawn; locks held: {}; thread: ; exp: L
    src/script.c:157   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:157   spawn; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:160   spawn; locks held: {}; thread: ; exp: L
    src/script.c:160   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:160   spawn; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:161   spawn; locks held: {}; thread: ; exp: L
    src/script.c:161   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:161   spawn; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:164   spawn; locks held: {}; thread: ; exp: L
    src/script.c:164   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:164   spawn; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: L
    src/script.c:186   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:186   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:187   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:187   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:188   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:188   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:219   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:239   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:241   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:245   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:247   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:248   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:252   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:253   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:258   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:259   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:304   spawn; locks held: {}; thread: ; exp: L
    src/script.c:304   spawn; locks held: {}; thread: ; exp: L
    src/script.c:304   spawn; locks held: {}; thread: ; exp: L
    src/script.c:304   spawn; locks held: {}; thread: ; exp: L
    src/script.c:304   spawn; locks held: {}; thread: ; exp: L
    src/script.c:304   spawn; locks held: {}; thread: [main, script_addr_tostring@/src/wrk/src/script.c:54:5-54:35]; exp: L
    src/script.c:304   spawn; locks held: {}; thread: [main, script_addr_gc@/src/wrk/src/script.c:54:5-54:35]; exp: L
    src/script.c:304   spawn; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:304   spawn; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:304   spawn; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:305   spawn; locks held: {}; thread: ; exp: L
    src/script.c:305   spawn; locks held: {}; thread: ; exp: L
    src/script.c:305   spawn; locks held: {}; thread: ; exp: L
    src/script.c:305   spawn; locks held: {}; thread: ; exp: L
    src/script.c:305   spawn; locks held: {}; thread: ; exp: L
    src/script.c:305   spawn; locks held: {}; thread: [main, script_addr_tostring@/src/wrk/src/script.c:54:5-54:35]; exp: L
    src/script.c:305   spawn; locks held: {}; thread: [main, script_addr_gc@/src/wrk/src/script.c:54:5-54:35]; exp: L
    src/script.c:305   spawn; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:305   spawn; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:305   spawn; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:316   spawn; locks held: {}; thread: ; exp: L
    src/script.c:316   spawn; locks held: {}; thread: ; exp: L
    src/script.c:316   spawn; locks held: {}; thread: ; exp: L
    src/script.c:316   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:316   spawn; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:316   spawn; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:317   spawn; locks held: {}; thread: ; exp: L
    src/script.c:317   spawn; locks held: {}; thread: ; exp: L
    src/script.c:317   spawn; locks held: {}; thread: ; exp: L
    src/script.c:317   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:317   spawn; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:317   spawn; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:318   spawn; locks held: {}; thread: ; exp: L
    src/script.c:318   spawn; locks held: {}; thread: ; exp: L
    src/script.c:318   spawn; locks held: {}; thread: ; exp: L
    src/script.c:318   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:318   spawn; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:318   spawn; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:332   spawn; locks held: {}; thread: ; exp: L
    src/script.c:332   spawn; locks held: {}; thread: [main, script_addr_tostring@/src/wrk/src/script.c:54:5-54:35]; exp: L
    src/script.c:335   spawn; locks held: {}; thread: ; exp: L
    src/script.c:335   spawn; locks held: {}; thread: [main, script_addr_tostring@/src/wrk/src/script.c:54:5-54:35]; exp: L
    src/script.c:346   spawn; locks held: {}; thread: ; exp: L
    src/script.c:346   spawn; locks held: {}; thread: ; exp: L
    src/script.c:346   spawn; locks held: {}; thread: ; exp: L
    src/script.c:346   spawn; locks held: {}; thread: ; exp: L
    src/script.c:346   spawn; locks held: {}; thread: ; exp: L
    src/script.c:346   spawn; locks held: {}; thread: [main, script_stats_call@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:346   spawn; locks held: {}; thread: [main, script_stats_len@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:346   spawn; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:346   spawn; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36, script_stats_percentile@/src/wrk/src/script.c:375:9-375:58]; exp: L
    src/script.c:347   spawn; locks held: {}; thread: ; exp: L
    src/script.c:347   spawn; locks held: {}; thread: ; exp: L
    src/script.c:347   spawn; locks held: {}; thread: ; exp: L
    src/script.c:347   spawn; locks held: {}; thread: ; exp: L
    src/script.c:347   spawn; locks held: {}; thread: ; exp: L
    src/script.c:347   spawn; locks held: {}; thread: [main, script_stats_call@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:347   spawn; locks held: {}; thread: [main, script_stats_len@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:347   spawn; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:347   spawn; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36, script_stats_percentile@/src/wrk/src/script.c:375:9-375:58]; exp: L
    src/script.c:353   spawn; locks held: {}; thread: ; exp: L
    src/script.c:353   spawn; locks held: {}; thread: ; exp: L
    src/script.c:353   spawn; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36, script_stats_percentile@/src/wrk/src/script.c:375:9-375:58]; exp: L
    src/script.c:354   spawn; locks held: {}; thread: ; exp: L
    src/script.c:354   spawn; locks held: {}; thread: ; exp: L
    src/script.c:354   spawn; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36, script_stats_percentile@/src/wrk/src/script.c:375:9-375:58]; exp: L
    src/script.c:360   spawn; locks held: {}; thread: ; exp: L
    src/script.c:360   spawn; locks held: {}; thread: [main, script_stats_call@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:362   spawn; locks held: {}; thread: ; exp: L
    src/script.c:362   spawn; locks held: {}; thread: [main, script_stats_call@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:363   spawn; locks held: {}; thread: ; exp: L
    src/script.c:363   spawn; locks held: {}; thread: [main, script_stats_call@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:369   spawn; locks held: {}; thread: ; exp: L
    src/script.c:369   spawn; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:370   spawn; locks held: {}; thread: ; exp: L
    src/script.c:370   spawn; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:371   spawn; locks held: {}; thread: ; exp: L
    src/script.c:371   spawn; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:372   spawn; locks held: {}; thread: ; exp: L
    src/script.c:372   spawn; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:373   spawn; locks held: {}; thread: ; exp: L
    src/script.c:373   spawn; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:375   spawn; locks held: {}; thread: ; exp: L
    src/script.c:375   spawn; locks held: {}; thread: [main, script_stats_index@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:382   spawn; locks held: {}; thread: ; exp: L
    src/script.c:382   spawn; locks held: {}; thread: [main, script_stats_len@/src/wrk/src/script.c:56:5-56:36]; exp: L
    src/script.c:387   spawn; locks held: {}; thread: ; exp: L
    src/script.c:387   spawn; locks held: {}; thread: ; exp: L
    src/script.c:387   spawn; locks held: {}; thread: ; exp: L
    src/script.c:387   spawn; locks held: {}; thread: ; exp: L
    src/script.c:387   spawn; locks held: {}; thread: ; exp: L
    src/script.c:387   spawn; locks held: {}; thread: ; exp: L
    src/script.c:387   spawn; locks held: {}; thread: ; exp: L
    src/script.c:387   spawn; locks held: {}; thread: ; exp: L
    src/script.c:387   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:387   spawn; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:387   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: L
    src/script.c:387   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: L
    src/script.c:387   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_stop@/src/wrk/src/script.c:420:31-420:75]; exp: L
    src/script.c:388   spawn; locks held: {}; thread: ; exp: L
    src/script.c:388   spawn; locks held: {}; thread: ; exp: L
    src/script.c:388   spawn; locks held: {}; thread: ; exp: L
    src/script.c:388   spawn; locks held: {}; thread: ; exp: L
    src/script.c:388   spawn; locks held: {}; thread: ; exp: L
    src/script.c:388   spawn; locks held: {}; thread: ; exp: L
    src/script.c:388   spawn; locks held: {}; thread: ; exp: L
    src/script.c:388   spawn; locks held: {}; thread: ; exp: L
    src/script.c:388   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:388   spawn; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:388   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: L
    src/script.c:388   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: L
    src/script.c:388   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_stop@/src/wrk/src/script.c:420:31-420:75]; exp: L
    src/script.c:394   spawn; locks held: {}; thread: ; exp: L
    src/script.c:394   spawn; locks held: {}; thread: ; exp: L
    src/script.c:394   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: L
    src/script.c:395   spawn; locks held: {}; thread: ; exp: t->L
    src/script.c:395   spawn; locks held: {}; thread: ; exp: t->L
    src/script.c:395   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: t->L
    src/script.c:397   spawn; locks held: {}; thread: ; exp: t->L
    src/script.c:397   spawn; locks held: {}; thread: ; exp: t->L
    src/script.c:397   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: t->L
    src/script.c:403   spawn; locks held: {}; thread: ; exp: L
    src/script.c:403   spawn; locks held: {}; thread: ; exp: L
    src/script.c:403   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: L
    src/script.c:405   spawn; locks held: {}; thread: ; exp: t->L
    src/script.c:405   spawn; locks held: {}; thread: ; exp: t->L
    src/script.c:405   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: t->L
    src/script.c:417   spawn; locks held: {}; thread: ; exp: L
    src/script.c:417   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:418   spawn; locks held: {}; thread: ; exp: L
    src/script.c:418   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:419   spawn; locks held: {}; thread: ; exp: L
    src/script.c:419   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:420   spawn; locks held: {}; thread: ; exp: L
    src/script.c:420   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:427   spawn; locks held: {}; thread: ; exp: L
    src/script.c:427   spawn; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:434   spawn; locks held: {}; thread: ; exp: L
    src/script.c:434   spawn; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:434   spawn; locks held: {}; thread: ; exp: L
    src/script.c:434   spawn; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:434   spawn; locks held: {}; thread: ; exp: L
    src/script.c:434   spawn; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: L
    src/script.c:447   spawn; locks held: {}; thread: ; exp: L
    src/script.c:447   spawn; locks held: {}; thread: ; exp: L
    src/script.c:447   spawn; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:447   spawn; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:448   spawn; locks held: {}; thread: ; exp: L
    src/script.c:448   spawn; locks held: {}; thread: ; exp: L
    src/script.c:448   spawn; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:448   spawn; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:456   spawn; locks held: {}; thread: ; exp: L
    src/script.c:456   spawn; locks held: {}; thread: ; exp: L
    src/script.c:456   spawn; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:456   spawn; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:459   spawn; locks held: {}; thread: ; exp: L
    src/script.c:459   spawn; locks held: {}; thread: ; exp: L
    src/script.c:459   spawn; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:459   spawn; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:473   spawn; locks held: {}; thread: ; exp: L
    src/script.c:473   spawn; locks held: {}; thread: ; exp: L
    src/script.c:473   spawn; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:541:17-541:66]; exp: L
    src/script.c:473   spawn; locks held: {}; thread: [main, script_wrk_connect@/src/wrk/src/script.c:547:17-547:58]; exp: L
    src/script.c:478   spawn; locks held: {}; thread: ; exp: src
    src/script.c:478   spawn; locks held: {}; thread: ; exp: src
    src/script.c:478   spawn; locks held: {}; thread: ; exp: src
    src/script.c:478   spawn; locks held: {}; thread: ; exp: src
    src/script.c:478   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:478   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:480   spawn; locks held: {}; thread: ; exp: src
    src/script.c:480   spawn; locks held: {}; thread: ; exp: src
    src/script.c:480   spawn; locks held: {}; thread: ; exp: src
    src/script.c:480   spawn; locks held: {}; thread: ; exp: src
    src/script.c:480   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:480   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:480   spawn; locks held: {}; thread: ; exp: dst
    src/script.c:480   spawn; locks held: {}; thread: ; exp: dst
    src/script.c:480   spawn; locks held: {}; thread: ; exp: dst
    src/script.c:480   spawn; locks held: {}; thread: ; exp: dst
    src/script.c:480   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: dst
    src/script.c:480   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: dst
    src/script.c:483   spawn; locks held: {}; thread: ; exp: dst
    src/script.c:483   spawn; locks held: {}; thread: ; exp: dst
    src/script.c:483   spawn; locks held: {}; thread: ; exp: dst
    src/script.c:483   spawn; locks held: {}; thread: ; exp: dst
    src/script.c:483   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: dst
    src/script.c:483   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: dst
    src/script.c:486   spawn; locks held: {}; thread: ; exp: src
    src/script.c:486   spawn; locks held: {}; thread: ; exp: src
    src/script.c:486   spawn; locks held: {}; thread: ; exp: src
    src/script.c:486   spawn; locks held: {}; thread: ; exp: src
    src/script.c:486   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:486   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:486   spawn; locks held: {}; thread: ; exp: dst
    src/script.c:486   spawn; locks held: {}; thread: ; exp: dst
    src/script.c:486   spawn; locks held: {}; thread: ; exp: dst
    src/script.c:486   spawn; locks held: {}; thread: ; exp: dst
    src/script.c:486   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: dst
    src/script.c:486   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: dst
    src/script.c:489   spawn; locks held: {}; thread: ; exp: src
    src/script.c:489   spawn; locks held: {}; thread: ; exp: src
    src/script.c:489   spawn; locks held: {}; thread: ; exp: src
    src/script.c:489   spawn; locks held: {}; thread: ; exp: src
    src/script.c:489   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:489   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:489   spawn; locks held: {}; thread: ; exp: dst
    src/script.c:489   spawn; locks held: {}; thread: ; exp: dst
    src/script.c:489   spawn; locks held: {}; thread: ; exp: dst
    src/script.c:489   spawn; locks held: {}; thread: ; exp: dst
    src/script.c:489   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: dst
    src/script.c:489   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: dst
    src/script.c:492   spawn; locks held: {}; thread: ; exp: dst
    src/script.c:492   spawn; locks held: {}; thread: ; exp: dst
    src/script.c:492   spawn; locks held: {}; thread: ; exp: dst
    src/script.c:492   spawn; locks held: {}; thread: ; exp: dst
    src/script.c:492   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: dst
    src/script.c:492   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: dst
    src/script.c:493   spawn; locks held: {}; thread: ; exp: src
    src/script.c:493   spawn; locks held: {}; thread: ; exp: src
    src/script.c:493   spawn; locks held: {}; thread: ; exp: src
    src/script.c:493   spawn; locks held: {}; thread: ; exp: src
    src/script.c:493   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:493   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:494   spawn; locks held: {}; thread: ; exp: src
    src/script.c:494   spawn; locks held: {}; thread: ; exp: src
    src/script.c:494   spawn; locks held: {}; thread: ; exp: src
    src/script.c:494   spawn; locks held: {}; thread: ; exp: src
    src/script.c:494   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:494   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:497   spawn; locks held: {}; thread: ; exp: dst
    src/script.c:497   spawn; locks held: {}; thread: ; exp: dst
    src/script.c:497   spawn; locks held: {}; thread: ; exp: dst
    src/script.c:497   spawn; locks held: {}; thread: ; exp: dst
    src/script.c:497   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: dst
    src/script.c:497   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: dst
    src/script.c:498   spawn; locks held: {}; thread: ; exp: src
    src/script.c:498   spawn; locks held: {}; thread: ; exp: src
    src/script.c:498   spawn; locks held: {}; thread: ; exp: src
    src/script.c:498   spawn; locks held: {}; thread: ; exp: src
    src/script.c:498   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:498   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:500   spawn; locks held: {}; thread: ; exp: src
    src/script.c:500   spawn; locks held: {}; thread: ; exp: src
    src/script.c:500   spawn; locks held: {}; thread: ; exp: src
    src/script.c:500   spawn; locks held: {}; thread: ; exp: src
    src/script.c:500   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:500   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:503   spawn; locks held: {}; thread: ; exp: src
    src/script.c:503   spawn; locks held: {}; thread: ; exp: src
    src/script.c:503   spawn; locks held: {}; thread: ; exp: src
    src/script.c:503   spawn; locks held: {}; thread: ; exp: src
    src/script.c:503   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:503   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:503   spawn; locks held: {}; thread: ; exp: src
    src/script.c:503   spawn; locks held: {}; thread: ; exp: src
    src/script.c:503   spawn; locks held: {}; thread: ; exp: src
    src/script.c:503   spawn; locks held: {}; thread: ; exp: src
    src/script.c:503   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:503   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:503   spawn; locks held: {}; thread: ; exp: src
    src/script.c:503   spawn; locks held: {}; thread: ; exp: src
    src/script.c:503   spawn; locks held: {}; thread: ; exp: src
    src/script.c:503   spawn; locks held: {}; thread: ; exp: src
    src/script.c:503   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_get@/src/wrk/src/script.c:418:30-418:73]; exp: src
    src/script.c:503   spawn; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37, script_thread_set@/src/wrk/src/script.c:419:30-419:73]; exp: src
    src/script.c:523   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:523   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:526   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:526   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:533   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:533   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:541   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:541   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:541   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:544   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:544   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:544   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:547   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:547   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:547   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:550   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:550   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:550   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:553   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:553   spawn; locks held: {}; thread: [main]; exp: L
    src/script.c:553   spawn; locks held: {}; thread: [main]; exp: L
C084  (struct ssl_ctx_st)
    src/wrk.c:217   write; locks held: {}; thread: ; exp: cfg.ctx
    src/wrk.c:217   write; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: cfg.ctx
    src/wrk.c:217   read; locks held: {}; thread: ; exp: cfg.ctx
    src/wrk.c:217   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: cfg.ctx
    src/wrk.c:217   call; locks held: {}; thread: ; exp: cfg.ctx
    src/wrk.c:217   call; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: cfg.ctx
    src/wrk.c:217   spawn; locks held: {}; thread: ; exp: cfg.ctx
    src/wrk.c:217   spawn; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: cfg.ctx
C085  (void )
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, script_thread_index@/src/wrk/src/script.c:58:5-58:37]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:541:17-541:66]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, script_wrk_lookup@/src/wrk/src/script.c:547:17-547:58]; exp: __dest
    src/zmalloc.c:162   read; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:162   read; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: realptr
    src/zmalloc.c:162   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:162   free; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: ; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: [main]; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: [main, script_addr_gc@/src/wrk/src/script.c:54:5-54:35]; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: [main, script_thread_newindex@/src/wrk/src/script.c:58:5-58:37]; exp: realptr
    src/zmalloc.c:200   free; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: realptr
C086  cfg.delay
    src/wrk.c:115   write; locks held: {}; thread: [main]; exp: & cfg.delay
    src/wrk.c:220   read; locks held: {}; thread: ; exp: & cfg.delay
    src/wrk.c:220   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & cfg.delay
C087  cfg.dynamic
    src/wrk.c:114   write; locks held: {}; thread: [main]; exp: & cfg.dynamic
    src/wrk.c:208   read; locks held: {}; thread: ; exp: & cfg.dynamic
    src/wrk.c:208   read; locks held: {}; thread: [main, thread_main@/src/wrk/src/wrk.c:123:13-123:73]; exp: & cfg.dynamic
C088  stop
    src/wrk.c:41   write; locks held: {}; thread: ; exp: & stop
    src/wrk.c:41   write; locks held: {}; thread: [main, handler@/src/wrk/src/wrk.c:135:5-135:32]; exp: & stop
    src/wrk.c:147   write; locks held: {}; thread: [main]; exp: & stop

## Goblint
The candidates above are the warnings of the static analyser Goblint, run with its `default` configuration
(its most precise standard configuration). Goblint is sound: a location it does not warn about has no race (under the assumptions it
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
