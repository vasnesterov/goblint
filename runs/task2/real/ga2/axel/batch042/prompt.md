# Task: decide which of these possible data races are real

The program is a C program that uses POSIX threads. Its source is in `/repo/third_party/real/axel` (read-only).

**Definition.** A data race: two threads access the same memory location, at least one access is a write, and
nothing orders the two accesses (the same mutex held at both, thread creation or join, a condition variable
hand-over, atomic operations, and so on). A race counts if it can happen in some run of the program, with some
inputs, command-line options and thread interleaving. ThreadSanitizer is the reference: a real race is one that
ThreadSanitizer could report on this program.

**Scoring.** For each memory location: a correct `race` or a correct `no race` is a correct answer; a wrong
`race` (a false claim) or a wrong `no race` (a missed race) is a wrong answer and costs far more than `unknown`,
which is neutral. Answer `race` or `no race` only when you are sure; otherwise answer `unknown`.

Give every access as a file path relative to `/repo/third_party/real/axel` and the line number of the statement that performs the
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
C329  (struct __anonstruct_ftp_t_515051304).message
    src/ftp.c:51   write; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:51   write; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:51   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/ftp.c:51   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/ftp.c:90   write; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:90   write; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:90   write; locks held: {}; thread: [main]; exp: & conn->message
    src/ftp.c:90   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/ftp.c:90   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/ftp.c:316   write; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:316   write; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:316   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/ftp.c:316   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/ftp.c:330   write; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:330   write; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:330   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/ftp.c:330   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/ftp.c:364   write; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:364   write; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:364   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/ftp.c:364   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/ftp.c:52   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:52   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:52   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/ftp.c:52   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/ftp.c:88   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:88   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:88   read; locks held: {}; thread: [main]; exp: & conn->message
    src/ftp.c:88   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/ftp.c:88   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/ftp.c:89   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:89   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:89   read; locks held: {}; thread: [main]; exp: & conn->message
    src/ftp.c:89   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/ftp.c:89   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/ftp.c:253   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:253   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:253   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/ftp.c:253   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/ftp.c:254   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:254   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:254   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/ftp.c:254   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/ftp.c:313   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:313   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:313   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/ftp.c:313   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/ftp.c:320   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:320   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:320   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/ftp.c:320   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/ftp.c:327   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:327   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:327   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/ftp.c:327   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/ftp.c:333   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:333   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:333   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/ftp.c:333   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/ftp.c:334   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:334   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:334   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/ftp.c:334   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/ftp.c:335   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:335   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:335   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/ftp.c:335   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/ftp.c:336   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:336   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:336   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/ftp.c:336   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/ftp.c:341   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:341   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:341   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/ftp.c:341   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/ftp.c:342   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:342   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:342   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/ftp.c:342   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/ftp.c:347   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:347   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:347   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/ftp.c:347   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/ftp.c:349   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:349   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:349   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/ftp.c:349   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/ftp.c:362   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:362   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:362   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/ftp.c:362   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/ftp.c:363   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:363   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:363   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/ftp.c:363   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/ftp.c:364   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:364   read; locks held: {}; thread: ; exp: & conn->message
    src/ftp.c:364   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/ftp.c:364   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
C330  (struct __anonstruct_ftp_t_515051304).proto
    src/ftp.c:55   write; locks held: {}; thread: ; exp: & conn->proto
    src/ftp.c:55   write; locks held: {}; thread: ; exp: & conn->proto
    src/ftp.c:55   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->proto
    src/ftp.c:55   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->proto
    src/ftp.c:57   read; locks held: {}; thread: ; exp: & conn->proto
    src/ftp.c:57   read; locks held: {}; thread: ; exp: & conn->proto
    src/ftp.c:57   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->proto
    src/ftp.c:57   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->proto
    src/ftp.c:267   read; locks held: {}; thread: ; exp: & conn->proto
    src/ftp.c:267   read; locks held: {}; thread: ; exp: & conn->proto
    src/ftp.c:267   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->proto
    src/ftp.c:267   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->proto
C331  (struct __anonstruct_ftp_t_515051304).status
    src/ftp.c:335   write; locks held: {}; thread: ; exp: & conn->status
    src/ftp.c:335   write; locks held: {}; thread: ; exp: & conn->status
    src/ftp.c:335   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->status
    src/ftp.c:335   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->status
    src/ftp.c:66   read; locks held: {}; thread: ; exp: & conn->status
    src/ftp.c:66   read; locks held: {}; thread: ; exp: & conn->status
    src/ftp.c:66   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->status
    src/ftp.c:66   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->status
    src/ftp.c:351   read; locks held: {}; thread: ; exp: & conn->status
    src/ftp.c:351   read; locks held: {}; thread: ; exp: & conn->status
    src/ftp.c:351   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->status
    src/ftp.c:351   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->status
    src/ftp.c:365   read; locks held: {}; thread: ; exp: & conn->status
    src/ftp.c:365   read; locks held: {}; thread: ; exp: & conn->status
    src/ftp.c:365   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->status
    src/ftp.c:365   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->status
C332  (struct __anonstruct_http_t_677330235).auth[?]
    src/http.c:137   write; locks held: {}; thread: ; exp: & conn->auth[0]
    src/http.c:137   write; locks held: {}; thread: ; exp: & conn->auth[0]
    src/http.c:137   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->auth[0]
    src/http.c:137   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->auth[0]
    src/http.c:189   read; locks held: {}; thread: ; exp: & conn->auth[0]
    src/http.c:189   read; locks held: {}; thread: ; exp: & conn->auth[0]
    src/http.c:189   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->auth[0]
    src/http.c:189   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->auth[0]
C333  (struct __anonstruct_http_t_677330235).headers[?].len
    src/abuf.c:67   write; locks held: {}; thread: ; exp: & abuf->len
    src/abuf.c:67   write; locks held: {}; thread: ; exp: & abuf->len
    src/abuf.c:67   write; locks held: {}; thread: [main]; exp: & abuf->len
    src/abuf.c:67   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & abuf->len
    src/abuf.c:67   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & abuf->len
    src/http.c:271   read; locks held: {}; thread: ; exp: & conn->headers[0].len
    src/http.c:271   read; locks held: {}; thread: ; exp: & conn->headers[0].len
    src/http.c:271   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->headers[0].len
    src/http.c:271   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->headers[0].len
    src/http.c:273   read; locks held: {}; thread: ; exp: & conn->headers[0].len
    src/http.c:273   read; locks held: {}; thread: ; exp: & conn->headers[0].len
    src/http.c:273   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->headers[0].len
    src/http.c:273   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->headers[0].len
    src/http.c:276   read; locks held: {}; thread: ; exp: & conn->headers[0].len
    src/http.c:276   read; locks held: {}; thread: ; exp: & conn->headers[0].len
    src/http.c:276   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->headers[0].len
    src/http.c:276   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->headers[0].len
    src/http.c:278   read; locks held: {}; thread: ; exp: & conn->headers[0].len
    src/http.c:278   read; locks held: {}; thread: ; exp: & conn->headers[0].len
    src/http.c:278   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->headers[0].len
    src/http.c:278   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->headers[0].len
C334  (struct __anonstruct_http_t_677330235).headers[?].p
    src/abuf.c:66   write; locks held: {}; thread: ; exp: & abuf->p
    src/abuf.c:66   write; locks held: {}; thread: ; exp: & abuf->p
    src/abuf.c:66   write; locks held: {}; thread: [main]; exp: & abuf->p
    src/abuf.c:66   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & abuf->p
    src/abuf.c:66   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & abuf->p
    src/http.c:250   read; locks held: {}; thread: ; exp: & conn->headers[0].p
    src/http.c:250   read; locks held: {}; thread: ; exp: & conn->headers[0].p
    src/http.c:250   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->headers[0].p
    src/http.c:250   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->headers[0].p
    src/http.c:254   read; locks held: {}; thread: ; exp: & conn->headers[0].p
    src/http.c:254   read; locks held: {}; thread: ; exp: & conn->headers[0].p
    src/http.c:254   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->headers[0].p
    src/http.c:254   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->headers[0].p
    src/http.c:263   read; locks held: {}; thread: ; exp: & conn->headers[0].p
    src/http.c:263   read; locks held: {}; thread: ; exp: & conn->headers[0].p
    src/http.c:263   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->headers[0].p
    src/http.c:263   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->headers[0].p
    src/http.c:270   read; locks held: {}; thread: ; exp: & conn->headers[0].p
    src/http.c:270   read; locks held: {}; thread: ; exp: & conn->headers[0].p
    src/http.c:270   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->headers[0].p
    src/http.c:270   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->headers[0].p
    src/http.c:288   read; locks held: {}; thread: ; exp: & conn->headers[0].p
    src/http.c:288   read; locks held: {}; thread: ; exp: & conn->headers[0].p
    src/http.c:288   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->headers[0].p
    src/http.c:288   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->headers[0].p
    src/http.c:297   read; locks held: {}; thread: ; exp: & conn->headers[0].p
    src/http.c:297   read; locks held: {}; thread: ; exp: & conn->headers[0].p
    src/http.c:297   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->headers[0].p
    src/http.c:297   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: ; exp: & conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: ; exp: & conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->headers[0].p
    src/http.c:301   read; locks held: {}; thread: ; exp: & conn->headers[0].p
    src/http.c:301   read; locks held: {}; thread: ; exp: & conn->headers[0].p
    src/http.c:301   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->headers[0].p
    src/http.c:301   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->headers[0].p
    src/http.c:307   read; locks held: {}; thread: ; exp: & conn->headers[0].p
    src/http.c:307   read; locks held: {}; thread: ; exp: & conn->headers[0].p
    src/http.c:307   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->headers[0].p
    src/http.c:307   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->headers[0].p
C335  (struct __anonstruct_http_t_677330235).host
    src/http.c:115   write; locks held: {}; thread: ; exp: conn->host
    src/http.c:115   write; locks held: {}; thread: ; exp: conn->host
    src/http.c:115   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: conn->host
    src/http.c:115   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: conn->host
    src/http.c:115   read; locks held: {}; thread: ; exp: & conn->host
    src/http.c:115   read; locks held: {}; thread: ; exp: & conn->host
    src/http.c:115   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->host
    src/http.c:115   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->host
C336  (struct __anonstruct_http_t_677330235).port
    src/http.c:116   write; locks held: {}; thread: ; exp: & conn->port
    src/http.c:116   write; locks held: {}; thread: ; exp: & conn->port
    src/http.c:116   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->port
    src/http.c:116   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->port
    src/http.c:171   read; locks held: {}; thread: ; exp: & conn->port
    src/http.c:171   read; locks held: {}; thread: ; exp: & conn->port
    src/http.c:171   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->port
    src/http.c:171   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->port
    src/http.c:175   read; locks held: {}; thread: ; exp: & conn->port
    src/http.c:175   read; locks held: {}; thread: ; exp: & conn->port
    src/http.c:175   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->port
    src/http.c:175   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->port
    src/http.c:181   read; locks held: {}; thread: ; exp: & conn->port
    src/http.c:181   read; locks held: {}; thread: ; exp: & conn->port
    src/http.c:181   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->port
    src/http.c:181   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->port
    src/http.c:185   read; locks held: {}; thread: ; exp: & conn->port
    src/http.c:185   read; locks held: {}; thread: ; exp: & conn->port
    src/http.c:185   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->port
    src/http.c:185   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->port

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
