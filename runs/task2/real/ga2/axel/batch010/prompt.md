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
C073  (alloc@sid:1764@tid:[main])[?].port
    src/conn.c:67   write; locks held: {}; thread: [main]; exp: & conn->port
    src/conn.c:73   write; locks held: {}; thread: [main]; exp: & conn->port
    src/conn.c:76   write; locks held: {}; thread: [main]; exp: & conn->port
    src/conn.c:79   write; locks held: {}; thread: [main]; exp: & conn->port
    src/conn.c:82   write; locks held: {}; thread: [main]; exp: & conn->port
    src/conn.c:158   write; locks held: {}; thread: [main]; exp: & conn->port
    src/conn.c:255   read; locks held: {}; thread: ; exp: & conn->port
    src/conn.c:255   read; locks held: {}; thread: ; exp: & conn->port
    src/conn.c:255   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->port
    src/conn.c:255   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->port
    src/conn.c:270   read; locks held: {}; thread: ; exp: & conn->port
    src/conn.c:270   read; locks held: {}; thread: ; exp: & conn->port
    src/conn.c:270   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->port
    src/conn.c:270   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->port
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
C074  (alloc@sid:1764@tid:[main])[?].proto
    src/conn.c:66   write; locks held: {}; thread: [main]; exp: & conn->proto
    src/conn.c:72   write; locks held: {}; thread: [main]; exp: & conn->proto
    src/conn.c:75   write; locks held: {}; thread: [main]; exp: & conn->proto
    src/conn.c:78   write; locks held: {}; thread: [main]; exp: & conn->proto
    src/conn.c:81   write; locks held: {}; thread: [main]; exp: & conn->proto
    src/conn.c:222   read; locks held: {}; thread: ; exp: & conn->proto
    src/conn.c:222   read; locks held: {}; thread: ; exp: & conn->proto
    src/conn.c:222   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->proto
    src/conn.c:222   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->proto
    src/conn.c:251   read; locks held: {}; thread: ; exp: & conn->proto
    src/conn.c:251   read; locks held: {}; thread: ; exp: & conn->proto
    src/conn.c:251   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->proto
    src/conn.c:251   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->proto
    src/conn.c:255   read; locks held: {}; thread: ; exp: & conn->proto
    src/conn.c:255   read; locks held: {}; thread: ; exp: & conn->proto
    src/conn.c:255   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->proto
    src/conn.c:255   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->proto
    src/conn.c:270   read; locks held: {}; thread: ; exp: & conn->proto
    src/conn.c:270   read; locks held: {}; thread: ; exp: & conn->proto
    src/conn.c:270   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->proto
    src/conn.c:270   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->proto
    src/conn.c:295   read; locks held: {}; thread: ; exp: & conn->proto
    src/conn.c:295   read; locks held: {}; thread: ; exp: & conn->proto
    src/conn.c:295   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->proto
    src/conn.c:295   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->proto
    src/conn.c:335   read; locks held: {}; thread: ; exp: & conn->proto
    src/conn.c:335   read; locks held: {}; thread: ; exp: & conn->proto
    src/conn.c:335   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->proto
    src/conn.c:335   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->proto
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
C075  (alloc@sid:1764@tid:[main])[?].proxy
    src/conn.c:249   write; locks held: {}; thread: ; exp: & conn->proxy
    src/conn.c:249   write; locks held: {}; thread: ; exp: & conn->proxy
    src/conn.c:249   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->proxy
    src/conn.c:249   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->proxy
    src/axel.c:740   read; locks held: {}; thread: [main]; exp: & (axel->conn)->proxy
    src/conn.c:222   read; locks held: {}; thread: ; exp: & conn->proxy
    src/conn.c:222   read; locks held: {}; thread: ; exp: & conn->proxy
    src/conn.c:222   read; locks held: {}; thread: [main]; exp: & conn->proxy
    src/conn.c:222   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->proxy
    src/conn.c:222   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->proxy
    src/conn.c:251   read; locks held: {}; thread: ; exp: & conn->proxy
    src/conn.c:251   read; locks held: {}; thread: ; exp: & conn->proxy
    src/conn.c:251   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->proxy
    src/conn.c:251   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->proxy
    src/conn.c:295   read; locks held: {}; thread: ; exp: & conn->proxy
    src/conn.c:295   read; locks held: {}; thread: ; exp: & conn->proxy
    src/conn.c:295   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->proxy
    src/conn.c:295   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->proxy
    src/conn.c:335   read; locks held: {}; thread: ; exp: & conn->proxy
    src/conn.c:335   read; locks held: {}; thread: ; exp: & conn->proxy
    src/conn.c:335   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->proxy
    src/conn.c:335   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->proxy
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
C076  (alloc@sid:1764@tid:[main])[?].state
    src/axel.c:388   write; locks held: {}; thread: [main]; exp: & (axel->conn + i)->state
    src/axel.c:542   write; locks held: {}; thread: [main]; exp: & (axel->conn + i)->state
    src/axel.c:556   write; locks held: {}; thread: [main]; exp: & (axel->conn + i)->state
    src/axel.c:783   write; locks held: {}; thread: ; exp: & conn->state
    src/axel.c:783   write; locks held: {}; thread: ; exp: & conn->state
    src/axel.c:783   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->state
    src/axel.c:783   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->state
    src/axel.c:527   read; locks held: {}; thread: [main]; exp: & (axel->conn + i)->state
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
C077  (alloc@sid:1764@tid:[main])[?].supported
    src/conn.c:313   read; locks held: {}; thread: ; exp: & conn->supported
    src/conn.c:313   read; locks held: {}; thread: ; exp: & conn->supported
    src/conn.c:313   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->supported
    src/conn.c:313   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->supported
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
C078  (alloc@sid:1764@tid:[main])[?].tcp
    src/conn.c:226   write; locks held: {}; thread: ; exp: & conn->tcp
    src/conn.c:226   write; locks held: {}; thread: ; exp: & conn->tcp
    src/conn.c:226   write; locks held: {}; thread: [main]; exp: & conn->tcp
    src/conn.c:226   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->tcp
    src/conn.c:226   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->tcp
    src/conn.c:278   write; locks held: {}; thread: ; exp: & conn->tcp
    src/conn.c:278   write; locks held: {}; thread: ; exp: & conn->tcp
    src/conn.c:278   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->tcp
    src/conn.c:278   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->tcp
    src/conn.c:299   write; locks held: {}; thread: ; exp: & conn->tcp
    src/conn.c:299   write; locks held: {}; thread: ; exp: & conn->tcp
    src/conn.c:299   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->tcp
    src/conn.c:299   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->tcp
    src/axel.c:420   read; locks held: {}; thread: [main]; exp: & (axel->conn + i)->tcp
    src/axel.c:420   read; locks held: {}; thread: [main]; exp: & (axel->conn + i)->tcp
    src/axel.c:434   read; locks held: {}; thread: [main]; exp: & (axel->conn + i)->tcp
    src/axel.c:649   read; locks held: {}; thread: [main]; exp: & (axel->conn + i)->tcp
    src/axel.c:649   read; locks held: {}; thread: [main]; exp: & (axel->conn + i)->tcp
    src/axel.c:650   read; locks held: {}; thread: [main]; exp: & (axel->conn + i)->tcp
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
C079  (alloc@sid:1764@tid:[main])[?].user[?]
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main]; exp: __dest
    src/conn.c:124   write; locks held: {}; thread: [main]; exp: conn->user
    src/conn.c:130   write; locks held: {}; thread: [main]; exp: & conn->user[0]
    src/conf.c:419   write; locks held: {}; thread: [main]; exp: user
    src/netrc.c:363   write; locks held: {}; thread: [main]; exp: & *(p->dst + tok.len)
    src/netrc.c:390   write; locks held: {}; thread: [main]; exp: user
    src/http.c:70   read; locks held: {}; thread: ; exp: & *(*(*p))
    src/http.c:70   read; locks held: {}; thread: ; exp: & *(*(*p))
    src/http.c:70   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *(*(*p))
    src/http.c:70   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *(*(*p))
    src/http.c:72   read; locks held: {}; thread: ; exp: & *tmp
    src/http.c:72   read; locks held: {}; thread: ; exp: & *tmp
    src/http.c:72   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *tmp
    src/http.c:72   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *tmp
    src/http.c:136   read; locks held: {}; thread: ; exp: & *user
    src/http.c:136   read; locks held: {}; thread: ; exp: & *user
    src/http.c:136   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *user
    src/http.c:136   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *user
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
C080  (alloc@sid:1793@tid:[main])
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
    src/tcp.c:203   write; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main]; exp: buffer___0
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
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: [main]; exp: __dest
    src/axel.c:298   read; locks held: {}; thread: [main]; exp: (void const   *)buffer
    src/axel.c:482   read; locks held: {}; thread: [main]; exp: (void const   *)buffer
    src/axel.c:746   free; locks held: {}; thread: [main]; exp: buffer
    src/axel.c:746   free; locks held: {}; thread: [main]; exp: buffer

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
