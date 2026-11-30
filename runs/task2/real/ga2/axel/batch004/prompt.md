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
C025  (alloc@sid:16703@tid:[main])[?].conf
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:25   write; locks held: {}; thread: [main]; exp: & *a
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:26   write; locks held: {}; thread: [main]; exp: & *b
    src/search.c:291   read; locks held: {}; thread: ; exp: & results->conf
    src/search.c:291   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: & results->conf
    src/text.c:361   free; locks held: {}; thread: [main]; exp: search
    src/text.c:376   free; locks held: {}; thread: [main]; exp: search
C026  (alloc@sid:16703@tid:[main])[?].size
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:25   write; locks held: {}; thread: [main]; exp: & *a
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:26   write; locks held: {}; thread: [main]; exp: & *b
    src/search.c:292   read; locks held: {}; thread: ; exp: & results->size
    src/search.c:292   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: & results->size
    src/text.c:361   free; locks held: {}; thread: [main]; exp: search
    src/text.c:376   free; locks held: {}; thread: [main]; exp: search
C027  (alloc@sid:16703@tid:[main])[?].speed
    src/search.c:244   write; locks held: {}; thread: [main]; exp: & (results + i___0)->speed
    src/search.c:251   write; locks held: {}; thread: [main]; exp: & (results + i___0)->speed
    src/search.c:265   write; locks held: {}; thread: [main]; exp: & (results + i___0)->speed
    src/search.c:297   write; locks held: {}; thread: ; exp: & results->speed
    src/search.c:297   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: & results->speed
    src/search.c:299   write; locks held: {}; thread: ; exp: & results->speed
    src/search.c:299   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: & results->speed
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:25   write; locks held: {}; thread: [main]; exp: & *a
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:26   write; locks held: {}; thread: [main]; exp: & *b
    src/search.c:231   read; locks held: {}; thread: [main]; exp: & (results + i___0)->speed
    src/search.c:237   read; locks held: {}; thread: [main]; exp: & (results + i___0)->speed
    src/search.c:239   read; locks held: {}; thread: [main]; exp: & (results + i___0)->speed
    src/search.c:241   read; locks held: {}; thread: [main]; exp: & (results + i___0)->speed
    src/search.c:264   read; locks held: {}; thread: [main]; exp: & (results + i___0)->speed
    src/search.c:264   read; locks held: {}; thread: [main]; exp: & (results + i___0)->speed
    src/search.c:269   read; locks held: {}; thread: [main]; exp: & (results + i___0)->speed
    src/search.c:317   read; locks held: {}; thread: [main]; exp: & ((search_t *)a)->speed
    src/search.c:317   read; locks held: {}; thread: [main]; exp: & ((search_t *)b)->speed
    src/search.c:319   read; locks held: {}; thread: [main]; exp: & ((search_t *)a)->speed
    src/search.c:319   read; locks held: {}; thread: [main]; exp: & ((search_t *)b)->speed
    src/search.c:321   read; locks held: {}; thread: [main]; exp: & ((search_t *)a)->speed
    src/search.c:321   read; locks held: {}; thread: [main]; exp: & ((search_t *)b)->speed
    src/search.c:324   read; locks held: {}; thread: [main]; exp: & ((search_t *)a)->speed
    src/search.c:324   read; locks held: {}; thread: [main]; exp: & ((search_t *)b)->speed
    src/text.c:371   read; locks held: {}; thread: [main]; exp: & (search + i)->speed
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:24   read; locks held: {}; thread: [main]; exp: & *a
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:25   read; locks held: {}; thread: [main]; exp: & *b
    src/text.c:361   free; locks held: {}; thread: [main]; exp: search
    src/text.c:376   free; locks held: {}; thread: [main]; exp: search
C028  (alloc@sid:16703@tid:[main])[?].speed_start_time
    src/search.c:245   write; locks held: {}; thread: [main]; exp: & (results + i___0)->speed_start_time
    src/search.c:268   write; locks held: {}; thread: [main]; exp: & (results + i___0)->speed_start_time
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:25   write; locks held: {}; thread: [main]; exp: & *a
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:26   write; locks held: {}; thread: [main]; exp: & *b
    src/search.c:297   read; locks held: {}; thread: ; exp: & results->speed_start_time
    src/search.c:297   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: & results->speed_start_time
    src/text.c:361   free; locks held: {}; thread: [main]; exp: search
    src/text.c:376   free; locks held: {}; thread: [main]; exp: search
C029  (alloc@sid:16703@tid:[main])[?].url[?]
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:25   write; locks held: {}; thread: [main]; exp: & *a
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:26   write; locks held: {}; thread: [main]; exp: & *b
    src/conn.c:65   read; locks held: {}; thread: ; exp: set_url
    src/conn.c:65   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: set_url
    src/conn.c:68   read; locks held: {}; thread: ; exp: set_url
    src/conn.c:68   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: set_url
    src/conn.c:71   read; locks held: {}; thread: ; exp: set_url
    src/conn.c:71   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: set_url
    src/conn.c:74   read; locks held: {}; thread: ; exp: set_url
    src/conn.c:74   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: set_url
    src/conn.c:77   read; locks held: {}; thread: ; exp: set_url
    src/conn.c:77   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: set_url
    src/conn.c:80   read; locks held: {}; thread: ; exp: set_url
    src/conn.c:80   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: set_url
    src/text.c:361   free; locks held: {}; thread: [main]; exp: search
    src/text.c:376   free; locks held: {}; thread: [main]; exp: search
C030  (alloc@sid:17173@tid:[main])
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/ssl.c:99   write; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    src/tcp.c:203   read; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/ssl.c:99   read; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    src/tcp.c:203   call; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/ssl.c:99   call; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    src/tcp.c:203   spawn; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/ssl.c:99   spawn; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: ; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __dest
    src/abuf.c:59   read; locks held: {}; thread: ; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: ; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)abuf->p
    src/ftp.c:313   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:313   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:313   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)conn->message
    src/ftp.c:313   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)conn->message
    src/ftp.c:327   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:327   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:327   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)conn->message
    src/ftp.c:327   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)conn->message
    src/ftp.c:364   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:364   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:364   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)conn->message
    src/ftp.c:364   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)conn->message
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: [main]; exp: __dest
    src/text.c:794   free; locks held: {}; thread: [main]; exp: progress
C031  (alloc@sid:17173@tid:[main])[?]
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/ssl.c:99   write; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    src/tcp.c:203   read; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/ssl.c:99   read; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    src/tcp.c:203   call; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/ssl.c:99   call; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    src/tcp.c:203   spawn; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/ssl.c:99   spawn; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: ; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __dest
    src/abuf.c:59   read; locks held: {}; thread: ; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: ; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)abuf->p
    src/ftp.c:313   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:313   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:313   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)conn->message
    src/ftp.c:313   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)conn->message
    src/ftp.c:327   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:327   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:327   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)conn->message
    src/ftp.c:327   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)conn->message
    src/ftp.c:364   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:364   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:364   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)conn->message
    src/ftp.c:364   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)conn->message
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: [main]; exp: __dest
    src/text.c:725   write; locks held: {}; thread: [main]; exp: & *(progress + offset)
    src/text.c:727   write; locks held: {}; thread: [main]; exp: & *(progress + offset)
    src/text.c:733   write; locks held: {}; thread: [main]; exp: & *(progress + width)
    src/text.c:765   write; locks held: {}; thread: [main]; exp: & *(progress + width)
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: [main]; exp: __dest
C032  (alloc@sid:1764@tid:[main])[?].conf
    src/conn.c:233   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:233   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:233   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->conf
    src/conn.c:233   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->conf
    src/conn.c:233   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:233   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:233   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->conf
    src/conn.c:233   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->conf
    src/conn.c:236   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:236   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:236   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->conf
    src/conn.c:236   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->conf
    src/conn.c:238   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:238   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:238   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->conf
    src/conn.c:238   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->conf
    src/conn.c:240   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:240   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:240   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->conf
    src/conn.c:240   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->conf
    src/conn.c:243   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:243   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:243   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->conf
    src/conn.c:243   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->conf
    src/conn.c:244   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:244   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:244   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->conf
    src/conn.c:244   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->conf
    src/conn.c:254   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:254   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:254   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->conf
    src/conn.c:254   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->conf
    src/conn.c:255   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:255   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:255   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->conf
    src/conn.c:255   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->conf
    src/conn.c:269   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:269   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:269   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->conf
    src/conn.c:269   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->conf
    src/conn.c:270   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:270   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:270   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->conf
    src/conn.c:270   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->conf
    src/conn.c:297   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:297   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:297   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->conf
    src/conn.c:297   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->conf
    src/conn.c:319   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:319   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:319   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->conf
    src/conn.c:319   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->conf
    src/conn.c:320   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:320   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:320   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->conf
    src/conn.c:320   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->conf
    src/conn.c:322   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:322   read; locks held: {}; thread: ; exp: & conn->conf
    src/conn.c:322   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->conf
    src/conn.c:322   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->conf
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn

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
