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
C201  (alloc@sid:2542@tid:[main, {search_speedtest@/src/axel/src/search.c:246:9-248:27}])
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/ssl.c:99   write; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: [main]; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    src/tcp.c:203   read; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/ssl.c:99   read; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: [main]; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    src/tcp.c:203   call; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/ssl.c:99   call; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: [main]; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    src/tcp.c:203   spawn; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/ssl.c:99   spawn; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: [main]; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: [main]; exp: __dest
    src/http.c:264   write; locks held: {}; thread: ; exp: & *s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: ; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: [main]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: [main]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:85   read; locks held: {}; thread: [main]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: [main]; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: [main]; exp: (void *)__dest
    src/abuf.c:59   read; locks held: {}; thread: ; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: ; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main]; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)abuf->p
    src/ftp.c:313   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:313   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:313   read; locks held: {}; thread: [main]; exp: (void *)conn->message
    src/ftp.c:313   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)conn->message
    src/ftp.c:313   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)conn->message
    src/ftp.c:327   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:327   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:327   read; locks held: {}; thread: [main]; exp: (void *)conn->message
    src/ftp.c:327   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)conn->message
    src/ftp.c:327   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)conn->message
    src/ftp.c:364   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:364   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:364   read; locks held: {}; thread: [main]; exp: (void *)conn->message
    src/ftp.c:364   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)conn->message
    src/ftp.c:364   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)conn->message
    src/http.c:260   read; locks held: {}; thread: ; exp: & *s
    src/http.c:262   read; locks held: {}; thread: ; exp: & *s
    src/http.c:320   read; locks held: {}; thread: ; exp: p
    src/http.c:322   read; locks held: {}; thread: ; exp: & *p
    src/http.c:322   read; locks held: {}; thread: ; exp: & *p
    src/http.c:324   read; locks held: {}; thread: ; exp: & *p
    src/http.c:327   read; locks held: {}; thread: ; exp: & *p
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:85   write; locks held: {}; thread: ; exp: __s
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    src/abuf.c:97   write; locks held: {}; thread: ; exp: abuf->p
    src/conn.c:193   write; locks held: {}; thread: ; exp: dst
    src/conn.c:506   write; locks held: {}; thread: ; exp: conn->http[0].headers[0].p
    src/http.c:168   write; locks held: {}; thread: ; exp: & *(conn->request[0].p)
    src/http.c:232   write; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:250   write; locks held: {}; thread: ; exp: & *(conn->headers[0].p)
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:85   read; locks held: {}; thread: ; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    src/abuf.c:59   read; locks held: {}; thread: ; exp: (void *)abuf->p
    src/abuf.c:97   read; locks held: {}; thread: ; exp: abuf->p
    src/conn.c:501   read; locks held: {}; thread: ; exp: conn->http[0].headers[0].p
    src/conn.c:506   read; locks held: {}; thread: ; exp: conn->http[0].headers[0].p
    src/conn.c:508   read; locks held: {}; thread: ; exp: conn->http[0].headers[0].p
    src/http.c:232   read; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: ; exp: (char const   *)conn->request[0].p
    src/http.c:297   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/abuf.c:59   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: ; exp: abuf->p
C202  (alloc@sid:2542@tid:[main, {search_speedtest@/src/axel/src/search.c:246:9-248:27}])[?]
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/tcp.c:214   write; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/ssl.c:99   write; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: [main]; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    src/tcp.c:203   read; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/tcp.c:214   read; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/ssl.c:99   read; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: [main]; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    src/tcp.c:203   call; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/tcp.c:214   call; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/ssl.c:99   call; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: [main]; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    src/tcp.c:203   spawn; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/tcp.c:214   spawn; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/ssl.c:99   spawn; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: [main]; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   write; locks held: {}; thread: ; exp: __s
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   write; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   write; locks held: {}; thread: [main]; exp: __dest
    src/http.c:264   write; locks held: {}; thread: ; exp: & *s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: ; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: [main]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: [main]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:85   read; locks held: {}; thread: [main]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36   read; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59   read; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: [main]; exp: (void *)__dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: [main]; exp: (void *)__dest
    src/abuf.c:59   read; locks held: {}; thread: ; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: ; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main]; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)abuf->p
    src/conn.c:496   read; locks held: {}; thread: ; exp: t
    src/ftp.c:313   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:313   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:313   read; locks held: {}; thread: [main]; exp: (void *)conn->message
    src/ftp.c:313   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)conn->message
    src/ftp.c:313   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)conn->message
    src/ftp.c:327   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:327   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:327   read; locks held: {}; thread: [main]; exp: (void *)conn->message
    src/ftp.c:327   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)conn->message
    src/ftp.c:327   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)conn->message
    src/ftp.c:364   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:364   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:364   read; locks held: {}; thread: [main]; exp: (void *)conn->message
    src/ftp.c:364   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)conn->message
    src/ftp.c:364   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)conn->message
    src/http.c:260   read; locks held: {}; thread: ; exp: & *s
    src/http.c:262   read; locks held: {}; thread: ; exp: & *s
    src/http.c:263   read; locks held: {}; thread: ; exp: & *(s + -1)
    src/http.c:320   read; locks held: {}; thread: ; exp: p
    src/http.c:322   read; locks held: {}; thread: ; exp: & *p
    src/http.c:322   read; locks held: {}; thread: ; exp: & *p
    src/http.c:324   read; locks held: {}; thread: ; exp: & *p
    src/http.c:327   read; locks held: {}; thread: ; exp: & *p
    src/http.c:341   read; locks held: {}; thread: ; exp: i
    src/http.c:352   read; locks held: {}; thread: ; exp: i
    src/http_params.c:51   read; locks held: {}; thread: ; exp: & *p
    src/http_params.c:51   read; locks held: {}; thread: ; exp: & *p
    src/http_params.c:69   read; locks held: {}; thread: ; exp: header
    src/http_params.c:74   read; locks held: {}; thread: ; exp: & *p
    src/http_params.c:90   read; locks held: {}; thread: ; exp: & *p
    src/http_params.c:90   read; locks held: {}; thread: ; exp: & *p
    src/http_params.c:94   read; locks held: {}; thread: ; exp: & *(name_end + -1)
    src/http_params.c:94   read; locks held: {}; thread: ; exp: & *(name_end + -1)
    src/http_params.c:101   read; locks held: {}; thread: ; exp: & *p
    src/http_params.c:107   read; locks held: {}; thread: ; exp: & *p
    src/http_params.c:112   read; locks held: {}; thread: ; exp: & *p
    src/http_params.c:113   read; locks held: {}; thread: ; exp: & *p
    src/http_params.c:132   read; locks held: {}; thread: ; exp: & *p
    src/http_params.c:134   read; locks held: {}; thread: ; exp: & *p
    src/http_params.c:141   read; locks held: {}; thread: ; exp: & *p
    src/http_params.c:145   read; locks held: {}; thread: ; exp: & *(value_end + -1)
    src/http_params.c:145   read; locks held: {}; thread: ; exp: & *(value_end + -1)
    src/http_params.c:152   read; locks held: {}; thread: ; exp: name_start
    src/http_params.c:176   read; locks held: {}; thread: ; exp: & *(parameter->value + i)
    src/http_params.c:189   read; locks held: {}; thread: ; exp: & *(parameter->value + i)
    src/http_params.c:192   read; locks held: {}; thread: ; exp: & *(parameter->value + i)
    src/http_params.c:381   read; locks held: {}; thread: ; exp: (void const   *)parameter->value
    src/http_params.c:390   read; locks held: {}; thread: ; exp: (char const   *)parameter->value
    src/tcp.c:217   read; locks held: {}; thread: ; exp: (void const   *)buffer___0
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:85   write; locks held: {}; thread: ; exp: __s
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    src/abuf.c:97   write; locks held: {}; thread: ; exp: abuf->p
    src/conn.c:193   write; locks held: {}; thread: ; exp: dst
    src/conn.c:506   write; locks held: {}; thread: ; exp: conn->http[0].headers[0].p
    src/http.c:168   write; locks held: {}; thread: ; exp: & *(conn->request[0].p)
    src/http.c:232   write; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:250   write; locks held: {}; thread: ; exp: & *(conn->headers[0].p)
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:85   read; locks held: {}; thread: ; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    src/abuf.c:59   read; locks held: {}; thread: ; exp: (void *)abuf->p
    src/abuf.c:97   read; locks held: {}; thread: ; exp: abuf->p
    src/conn.c:501   read; locks held: {}; thread: ; exp: conn->http[0].headers[0].p
    src/conn.c:506   read; locks held: {}; thread: ; exp: conn->http[0].headers[0].p
    src/conn.c:508   read; locks held: {}; thread: ; exp: conn->http[0].headers[0].p
    src/http.c:232   read; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: ; exp: (char const   *)conn->request[0].p
    src/http.c:297   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/abuf.c:59   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: ; exp: abuf->p
C203  (alloc@sid:2542@tid:[main, {setup_thread@/src/axel/src/axel.c:389:8-391:29}])
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main]; exp: buffer___0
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
    src/tcp.c:203   read; locks held: {}; thread: [main]; exp: buffer___0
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
    src/tcp.c:203   call; locks held: {}; thread: [main]; exp: buffer___0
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
    src/tcp.c:203   spawn; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/ssl.c:99   spawn; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:85   write; locks held: {}; thread: [main]; exp: __s
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __dest
    src/abuf.c:97   write; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:97   write; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:97   write; locks held: {}; thread: [main]; exp: abuf->p
    src/abuf.c:97   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: abuf->p
    src/abuf.c:97   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: abuf->p
    src/http.c:168   write; locks held: {}; thread: ; exp: & *(conn->request[0].p)
    src/http.c:168   write; locks held: {}; thread: ; exp: & *(conn->request[0].p)
    src/http.c:168   write; locks held: {}; thread: [main]; exp: & *(conn->request[0].p)
    src/http.c:168   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *(conn->request[0].p)
    src/http.c:168   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *(conn->request[0].p)
    src/http.c:232   write; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:232   write; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:232   write; locks held: {}; thread: [main]; exp: conn->request[0].p
    src/http.c:232   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: conn->request[0].p
    src/http.c:232   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: conn->request[0].p
    src/http.c:250   write; locks held: {}; thread: ; exp: & *(conn->headers[0].p)
    src/http.c:250   write; locks held: {}; thread: ; exp: & *(conn->headers[0].p)
    src/http.c:250   write; locks held: {}; thread: [main]; exp: & *(conn->headers[0].p)
    src/http.c:250   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *(conn->headers[0].p)
    src/http.c:250   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *(conn->headers[0].p)
    src/http.c:264   write; locks held: {}; thread: ; exp: & *s
    src/http.c:264   write; locks held: {}; thread: ; exp: & *s
    src/http.c:264   write; locks held: {}; thread: [main]; exp: & *s
    src/http.c:264   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *s
    src/http.c:264   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: ; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: [main]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:85   read; locks held: {}; thread: [main]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main]; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: [main]; exp: (void *)__dest
    src/abuf.c:59   read; locks held: {}; thread: ; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: ; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main]; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)abuf->p
    src/abuf.c:97   read; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:97   read; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:97   read; locks held: {}; thread: [main]; exp: abuf->p
    src/abuf.c:97   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: abuf->p
    src/abuf.c:97   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: abuf->p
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
    src/http.c:232   read; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:232   read; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:232   read; locks held: {}; thread: [main]; exp: conn->request[0].p
    src/http.c:232   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: conn->request[0].p
    src/http.c:232   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: ; exp: (char const   *)conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: ; exp: (char const   *)conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: [main]; exp: (char const   *)conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (char const   *)conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (char const   *)conn->request[0].p
    src/http.c:260   read; locks held: {}; thread: ; exp: & *s
    src/http.c:260   read; locks held: {}; thread: ; exp: & *s
    src/http.c:260   read; locks held: {}; thread: [main]; exp: & *s
    src/http.c:260   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *s
    src/http.c:260   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *s
    src/http.c:262   read; locks held: {}; thread: ; exp: & *s
    src/http.c:262   read; locks held: {}; thread: ; exp: & *s
    src/http.c:262   read; locks held: {}; thread: [main]; exp: & *s
    src/http.c:262   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *s
    src/http.c:262   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *s
    src/http.c:297   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:297   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:297   read; locks held: {}; thread: [main]; exp: (char const   *)conn->headers[0].p
    src/http.c:297   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (char const   *)conn->headers[0].p
    src/http.c:297   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: [main]; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (char const   *)conn->headers[0].p
    src/http.c:320   read; locks held: {}; thread: [main]; exp: p
    src/http.c:322   read; locks held: {}; thread: [main]; exp: & *p
    src/http.c:322   read; locks held: {}; thread: [main]; exp: & *p
    src/http.c:324   read; locks held: {}; thread: [main]; exp: & *p
    src/http.c:327   read; locks held: {}; thread: [main]; exp: & *p
    src/abuf.c:59   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:59   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:59   free; locks held: {}; thread: [main]; exp: abuf->p
    src/abuf.c:59   free; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: abuf->p
    src/abuf.c:59   free; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: [main]; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: [main]; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: abuf->p
    src/conn.c:193   write; locks held: {}; thread: [main]; exp: dst
    src/conn.c:506   write; locks held: {}; thread: [main]; exp: conn->http[0].headers[0].p
    src/conn.c:501   read; locks held: {}; thread: [main]; exp: conn->http[0].headers[0].p
    src/conn.c:506   read; locks held: {}; thread: [main]; exp: conn->http[0].headers[0].p
    src/conn.c:508   read; locks held: {}; thread: [main]; exp: conn->http[0].headers[0].p
    src/conn.c:579   read; locks held: {}; thread: [main]; exp: (char const   *)p
C204  (alloc@sid:2542@tid:[main, {setup_thread@/src/axel/src/axel.c:389:8-391:29}])[?]
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/tcp.c:214   write; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:214   write; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:214   write; locks held: {}; thread: [main]; exp: (void const   *)buffer___0
    src/tcp.c:214   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void const   *)buffer___0
    src/tcp.c:214   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void const   *)buffer___0
    src/ssl.c:99   write; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    src/tcp.c:203   read; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/tcp.c:214   read; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:214   read; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:214   read; locks held: {}; thread: [main]; exp: (void const   *)buffer___0
    src/tcp.c:214   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void const   *)buffer___0
    src/tcp.c:214   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void const   *)buffer___0
    src/ssl.c:99   read; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    src/tcp.c:203   call; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/tcp.c:214   call; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:214   call; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:214   call; locks held: {}; thread: [main]; exp: (void const   *)buffer___0
    src/tcp.c:214   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void const   *)buffer___0
    src/tcp.c:214   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void const   *)buffer___0
    src/ssl.c:99   call; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    src/tcp.c:203   spawn; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/tcp.c:214   spawn; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:214   spawn; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:214   spawn; locks held: {}; thread: [main]; exp: (void const   *)buffer___0
    src/tcp.c:214   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void const   *)buffer___0
    src/tcp.c:214   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void const   *)buffer___0
    src/ssl.c:99   spawn; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   write; locks held: {}; thread: [main]; exp: __s
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __dest
    src/abuf.c:97   write; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:97   write; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:97   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: abuf->p
    src/abuf.c:97   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: abuf->p
    src/http.c:168   write; locks held: {}; thread: ; exp: & *(conn->request[0].p)
    src/http.c:168   write; locks held: {}; thread: ; exp: & *(conn->request[0].p)
    src/http.c:168   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *(conn->request[0].p)
    src/http.c:168   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *(conn->request[0].p)
    src/http.c:232   write; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:232   write; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:232   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: conn->request[0].p
    src/http.c:232   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: conn->request[0].p
    src/http.c:250   write; locks held: {}; thread: ; exp: & *(conn->headers[0].p)
    src/http.c:250   write; locks held: {}; thread: ; exp: & *(conn->headers[0].p)
    src/http.c:250   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *(conn->headers[0].p)
    src/http.c:250   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *(conn->headers[0].p)
    src/http.c:264   write; locks held: {}; thread: ; exp: & *s
    src/http.c:264   write; locks held: {}; thread: ; exp: & *s
    src/http.c:264   write; locks held: {}; thread: [main]; exp: & *s
    src/http.c:264   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *s
    src/http.c:264   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: ; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: [main]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: [main]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: [main]; exp: (void *)__dest
    src/abuf.c:59   read; locks held: {}; thread: ; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: ; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)abuf->p
    src/abuf.c:97   read; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:97   read; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:97   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: abuf->p
    src/abuf.c:97   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: abuf->p
    src/conn.c:496   read; locks held: {}; thread: [main]; exp: t
    src/conn.c:582   read; locks held: {}; thread: [main]; exp: p + 13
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
    src/http.c:232   read; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:232   read; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:232   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: conn->request[0].p
    src/http.c:232   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: ; exp: (char const   *)conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: ; exp: (char const   *)conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (char const   *)conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (char const   *)conn->request[0].p
    src/http.c:260   read; locks held: {}; thread: ; exp: & *s
    src/http.c:260   read; locks held: {}; thread: ; exp: & *s
    src/http.c:260   read; locks held: {}; thread: [main]; exp: & *s
    src/http.c:260   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *s
    src/http.c:260   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *s
    src/http.c:262   read; locks held: {}; thread: ; exp: & *s
    src/http.c:262   read; locks held: {}; thread: ; exp: & *s
    src/http.c:262   read; locks held: {}; thread: [main]; exp: & *s
    src/http.c:262   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *s
    src/http.c:262   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *s
    src/http.c:263   read; locks held: {}; thread: ; exp: & *(s + -1)
    src/http.c:263   read; locks held: {}; thread: ; exp: & *(s + -1)
    src/http.c:263   read; locks held: {}; thread: [main]; exp: & *(s + -1)
    src/http.c:263   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *(s + -1)
    src/http.c:263   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *(s + -1)
    src/http.c:297   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:297   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:297   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (char const   *)conn->headers[0].p
    src/http.c:297   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (char const   *)conn->headers[0].p
    src/http.c:320   read; locks held: {}; thread: [main]; exp: p
    src/http.c:322   read; locks held: {}; thread: [main]; exp: & *p
    src/http.c:322   read; locks held: {}; thread: [main]; exp: & *p
    src/http.c:324   read; locks held: {}; thread: [main]; exp: & *p
    src/http.c:327   read; locks held: {}; thread: [main]; exp: & *p
    src/http.c:341   read; locks held: {}; thread: [main]; exp: i
    src/http.c:352   read; locks held: {}; thread: [main]; exp: i
    src/http_params.c:51   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:51   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:69   read; locks held: {}; thread: [main]; exp: header
    src/http_params.c:74   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:90   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:90   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:94   read; locks held: {}; thread: [main]; exp: & *(name_end + -1)
    src/http_params.c:94   read; locks held: {}; thread: [main]; exp: & *(name_end + -1)
    src/http_params.c:101   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:107   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:112   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:113   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:132   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:134   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:141   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:145   read; locks held: {}; thread: [main]; exp: & *(value_end + -1)
    src/http_params.c:145   read; locks held: {}; thread: [main]; exp: & *(value_end + -1)
    src/http_params.c:152   read; locks held: {}; thread: [main]; exp: name_start
    src/http_params.c:176   read; locks held: {}; thread: [main]; exp: & *(parameter->value + i)
    src/http_params.c:189   read; locks held: {}; thread: [main]; exp: & *(parameter->value + i)
    src/http_params.c:192   read; locks held: {}; thread: [main]; exp: & *(parameter->value + i)
    src/http_params.c:381   read; locks held: {}; thread: [main]; exp: (void const   *)parameter->value
    src/http_params.c:390   read; locks held: {}; thread: [main]; exp: (char const   *)parameter->value
    src/tcp.c:217   read; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:217   read; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:217   read; locks held: {}; thread: [main]; exp: (void const   *)buffer___0
    src/tcp.c:217   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void const   *)buffer___0
    src/tcp.c:217   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void const   *)buffer___0
    src/abuf.c:59   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:59   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:59   free; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: abuf->p
    src/abuf.c:59   free; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: [main]; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: abuf->p
C205  (alloc@sid:2542@tid:[main, {setup_thread@/src/axel/src/axel.c:543:9-545:44}])
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main]; exp: buffer___0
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
    src/tcp.c:203   read; locks held: {}; thread: [main]; exp: buffer___0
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
    src/tcp.c:203   call; locks held: {}; thread: [main]; exp: buffer___0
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
    src/tcp.c:203   spawn; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/ssl.c:99   spawn; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:85   write; locks held: {}; thread: [main]; exp: __s
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __dest
    src/abuf.c:97   write; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:97   write; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:97   write; locks held: {}; thread: [main]; exp: abuf->p
    src/abuf.c:97   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: abuf->p
    src/abuf.c:97   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: abuf->p
    src/http.c:168   write; locks held: {}; thread: ; exp: & *(conn->request[0].p)
    src/http.c:168   write; locks held: {}; thread: ; exp: & *(conn->request[0].p)
    src/http.c:168   write; locks held: {}; thread: [main]; exp: & *(conn->request[0].p)
    src/http.c:168   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *(conn->request[0].p)
    src/http.c:168   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *(conn->request[0].p)
    src/http.c:232   write; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:232   write; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:232   write; locks held: {}; thread: [main]; exp: conn->request[0].p
    src/http.c:232   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: conn->request[0].p
    src/http.c:232   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: conn->request[0].p
    src/http.c:250   write; locks held: {}; thread: ; exp: & *(conn->headers[0].p)
    src/http.c:250   write; locks held: {}; thread: ; exp: & *(conn->headers[0].p)
    src/http.c:250   write; locks held: {}; thread: [main]; exp: & *(conn->headers[0].p)
    src/http.c:250   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *(conn->headers[0].p)
    src/http.c:250   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *(conn->headers[0].p)
    src/http.c:264   write; locks held: {}; thread: ; exp: & *s
    src/http.c:264   write; locks held: {}; thread: ; exp: & *s
    src/http.c:264   write; locks held: {}; thread: [main]; exp: & *s
    src/http.c:264   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *s
    src/http.c:264   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: ; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: [main]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:85   read; locks held: {}; thread: [main]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main]; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: [main]; exp: (void *)__dest
    src/abuf.c:59   read; locks held: {}; thread: ; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: ; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main]; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)abuf->p
    src/abuf.c:97   read; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:97   read; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:97   read; locks held: {}; thread: [main]; exp: abuf->p
    src/abuf.c:97   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: abuf->p
    src/abuf.c:97   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: abuf->p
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
    src/http.c:232   read; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:232   read; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:232   read; locks held: {}; thread: [main]; exp: conn->request[0].p
    src/http.c:232   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: conn->request[0].p
    src/http.c:232   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: ; exp: (char const   *)conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: ; exp: (char const   *)conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: [main]; exp: (char const   *)conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (char const   *)conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (char const   *)conn->request[0].p
    src/http.c:260   read; locks held: {}; thread: ; exp: & *s
    src/http.c:260   read; locks held: {}; thread: ; exp: & *s
    src/http.c:260   read; locks held: {}; thread: [main]; exp: & *s
    src/http.c:260   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *s
    src/http.c:260   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *s
    src/http.c:262   read; locks held: {}; thread: ; exp: & *s
    src/http.c:262   read; locks held: {}; thread: ; exp: & *s
    src/http.c:262   read; locks held: {}; thread: [main]; exp: & *s
    src/http.c:262   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *s
    src/http.c:262   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *s
    src/http.c:297   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:297   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:297   read; locks held: {}; thread: [main]; exp: (char const   *)conn->headers[0].p
    src/http.c:297   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (char const   *)conn->headers[0].p
    src/http.c:297   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: [main]; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (char const   *)conn->headers[0].p
    src/http.c:320   read; locks held: {}; thread: [main]; exp: p
    src/http.c:322   read; locks held: {}; thread: [main]; exp: & *p
    src/http.c:322   read; locks held: {}; thread: [main]; exp: & *p
    src/http.c:324   read; locks held: {}; thread: [main]; exp: & *p
    src/http.c:327   read; locks held: {}; thread: [main]; exp: & *p
    src/abuf.c:59   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:59   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:59   free; locks held: {}; thread: [main]; exp: abuf->p
    src/abuf.c:59   free; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: abuf->p
    src/abuf.c:59   free; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: [main]; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: [main]; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: abuf->p
    src/conn.c:193   write; locks held: {}; thread: [main]; exp: dst
    src/conn.c:506   write; locks held: {}; thread: [main]; exp: conn->http[0].headers[0].p
    src/conn.c:501   read; locks held: {}; thread: [main]; exp: conn->http[0].headers[0].p
    src/conn.c:506   read; locks held: {}; thread: [main]; exp: conn->http[0].headers[0].p
    src/conn.c:508   read; locks held: {}; thread: [main]; exp: conn->http[0].headers[0].p
    src/conn.c:579   read; locks held: {}; thread: [main]; exp: (char const   *)p
C206  (alloc@sid:2542@tid:[main, {setup_thread@/src/axel/src/axel.c:543:9-545:44}])[?]
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/tcp.c:214   write; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:214   write; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:214   write; locks held: {}; thread: [main]; exp: (void const   *)buffer___0
    src/tcp.c:214   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void const   *)buffer___0
    src/tcp.c:214   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void const   *)buffer___0
    src/ssl.c:99   write; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    src/tcp.c:203   read; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/tcp.c:214   read; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:214   read; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:214   read; locks held: {}; thread: [main]; exp: (void const   *)buffer___0
    src/tcp.c:214   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void const   *)buffer___0
    src/tcp.c:214   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void const   *)buffer___0
    src/ssl.c:99   read; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    src/tcp.c:203   call; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/tcp.c:214   call; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:214   call; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:214   call; locks held: {}; thread: [main]; exp: (void const   *)buffer___0
    src/tcp.c:214   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void const   *)buffer___0
    src/tcp.c:214   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void const   *)buffer___0
    src/ssl.c:99   call; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    src/tcp.c:203   spawn; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/tcp.c:214   spawn; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:214   spawn; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:214   spawn; locks held: {}; thread: [main]; exp: (void const   *)buffer___0
    src/tcp.c:214   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void const   *)buffer___0
    src/tcp.c:214   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void const   *)buffer___0
    src/ssl.c:99   spawn; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   write; locks held: {}; thread: [main]; exp: __s
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __dest
    src/abuf.c:97   write; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:97   write; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:97   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: abuf->p
    src/abuf.c:97   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: abuf->p
    src/http.c:168   write; locks held: {}; thread: ; exp: & *(conn->request[0].p)
    src/http.c:168   write; locks held: {}; thread: ; exp: & *(conn->request[0].p)
    src/http.c:168   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *(conn->request[0].p)
    src/http.c:168   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *(conn->request[0].p)
    src/http.c:232   write; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:232   write; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:232   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: conn->request[0].p
    src/http.c:232   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: conn->request[0].p
    src/http.c:250   write; locks held: {}; thread: ; exp: & *(conn->headers[0].p)
    src/http.c:250   write; locks held: {}; thread: ; exp: & *(conn->headers[0].p)
    src/http.c:250   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *(conn->headers[0].p)
    src/http.c:250   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *(conn->headers[0].p)
    src/http.c:264   write; locks held: {}; thread: ; exp: & *s
    src/http.c:264   write; locks held: {}; thread: ; exp: & *s
    src/http.c:264   write; locks held: {}; thread: [main]; exp: & *s
    src/http.c:264   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *s
    src/http.c:264   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: ; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: [main]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: [main]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: [main]; exp: (void *)__dest
    src/abuf.c:59   read; locks held: {}; thread: ; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: ; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)abuf->p
    src/abuf.c:97   read; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:97   read; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:97   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: abuf->p
    src/abuf.c:97   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: abuf->p
    src/conn.c:496   read; locks held: {}; thread: [main]; exp: t
    src/conn.c:582   read; locks held: {}; thread: [main]; exp: p + 13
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
    src/http.c:232   read; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:232   read; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:232   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: conn->request[0].p
    src/http.c:232   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: ; exp: (char const   *)conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: ; exp: (char const   *)conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (char const   *)conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (char const   *)conn->request[0].p
    src/http.c:260   read; locks held: {}; thread: ; exp: & *s
    src/http.c:260   read; locks held: {}; thread: ; exp: & *s
    src/http.c:260   read; locks held: {}; thread: [main]; exp: & *s
    src/http.c:260   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *s
    src/http.c:260   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *s
    src/http.c:262   read; locks held: {}; thread: ; exp: & *s
    src/http.c:262   read; locks held: {}; thread: ; exp: & *s
    src/http.c:262   read; locks held: {}; thread: [main]; exp: & *s
    src/http.c:262   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *s
    src/http.c:262   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *s
    src/http.c:263   read; locks held: {}; thread: ; exp: & *(s + -1)
    src/http.c:263   read; locks held: {}; thread: ; exp: & *(s + -1)
    src/http.c:263   read; locks held: {}; thread: [main]; exp: & *(s + -1)
    src/http.c:263   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *(s + -1)
    src/http.c:263   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *(s + -1)
    src/http.c:297   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:297   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:297   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (char const   *)conn->headers[0].p
    src/http.c:297   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (char const   *)conn->headers[0].p
    src/http.c:320   read; locks held: {}; thread: [main]; exp: p
    src/http.c:322   read; locks held: {}; thread: [main]; exp: & *p
    src/http.c:322   read; locks held: {}; thread: [main]; exp: & *p
    src/http.c:324   read; locks held: {}; thread: [main]; exp: & *p
    src/http.c:327   read; locks held: {}; thread: [main]; exp: & *p
    src/http.c:341   read; locks held: {}; thread: [main]; exp: i
    src/http.c:352   read; locks held: {}; thread: [main]; exp: i
    src/http_params.c:51   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:51   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:69   read; locks held: {}; thread: [main]; exp: header
    src/http_params.c:74   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:90   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:90   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:94   read; locks held: {}; thread: [main]; exp: & *(name_end + -1)
    src/http_params.c:94   read; locks held: {}; thread: [main]; exp: & *(name_end + -1)
    src/http_params.c:101   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:107   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:112   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:113   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:132   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:134   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:141   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:145   read; locks held: {}; thread: [main]; exp: & *(value_end + -1)
    src/http_params.c:145   read; locks held: {}; thread: [main]; exp: & *(value_end + -1)
    src/http_params.c:152   read; locks held: {}; thread: [main]; exp: name_start
    src/http_params.c:176   read; locks held: {}; thread: [main]; exp: & *(parameter->value + i)
    src/http_params.c:189   read; locks held: {}; thread: [main]; exp: & *(parameter->value + i)
    src/http_params.c:192   read; locks held: {}; thread: [main]; exp: & *(parameter->value + i)
    src/http_params.c:381   read; locks held: {}; thread: [main]; exp: (void const   *)parameter->value
    src/http_params.c:390   read; locks held: {}; thread: [main]; exp: (char const   *)parameter->value
    src/tcp.c:217   read; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:217   read; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:217   read; locks held: {}; thread: [main]; exp: (void const   *)buffer___0
    src/tcp.c:217   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void const   *)buffer___0
    src/tcp.c:217   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void const   *)buffer___0
    src/abuf.c:59   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:59   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:59   free; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: abuf->p
    src/abuf.c:59   free; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: [main]; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: abuf->p
C207  (alloc@sid:2542@tid:[main])
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main]; exp: buffer___0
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
    src/tcp.c:203   read; locks held: {}; thread: [main]; exp: buffer___0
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
    src/tcp.c:203   call; locks held: {}; thread: [main]; exp: buffer___0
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
    src/tcp.c:203   spawn; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/ssl.c:99   spawn; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:85   write; locks held: {}; thread: [main]; exp: __s
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __dest
    src/abuf.c:97   write; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:97   write; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:97   write; locks held: {}; thread: [main]; exp: abuf->p
    src/abuf.c:97   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: abuf->p
    src/abuf.c:97   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: abuf->p
    src/http.c:168   write; locks held: {}; thread: ; exp: & *(conn->request[0].p)
    src/http.c:168   write; locks held: {}; thread: ; exp: & *(conn->request[0].p)
    src/http.c:168   write; locks held: {}; thread: [main]; exp: & *(conn->request[0].p)
    src/http.c:168   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *(conn->request[0].p)
    src/http.c:168   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *(conn->request[0].p)
    src/http.c:232   write; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:232   write; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:232   write; locks held: {}; thread: [main]; exp: conn->request[0].p
    src/http.c:232   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: conn->request[0].p
    src/http.c:232   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: conn->request[0].p
    src/http.c:250   write; locks held: {}; thread: ; exp: & *(conn->headers[0].p)
    src/http.c:250   write; locks held: {}; thread: ; exp: & *(conn->headers[0].p)
    src/http.c:250   write; locks held: {}; thread: [main]; exp: & *(conn->headers[0].p)
    src/http.c:250   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *(conn->headers[0].p)
    src/http.c:250   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *(conn->headers[0].p)
    src/http.c:264   write; locks held: {}; thread: ; exp: & *s
    src/http.c:264   write; locks held: {}; thread: ; exp: & *s
    src/http.c:264   write; locks held: {}; thread: [main]; exp: & *s
    src/http.c:264   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *s
    src/http.c:264   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: ; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: [main]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:85   read; locks held: {}; thread: [main]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main]; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: [main]; exp: (void *)__dest
    src/abuf.c:59   read; locks held: {}; thread: ; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: ; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main]; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)abuf->p
    src/abuf.c:97   read; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:97   read; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:97   read; locks held: {}; thread: [main]; exp: abuf->p
    src/abuf.c:97   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: abuf->p
    src/abuf.c:97   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: abuf->p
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
    src/http.c:232   read; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:232   read; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:232   read; locks held: {}; thread: [main]; exp: conn->request[0].p
    src/http.c:232   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: conn->request[0].p
    src/http.c:232   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: ; exp: (char const   *)conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: ; exp: (char const   *)conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: [main]; exp: (char const   *)conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (char const   *)conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (char const   *)conn->request[0].p
    src/http.c:260   read; locks held: {}; thread: ; exp: & *s
    src/http.c:260   read; locks held: {}; thread: ; exp: & *s
    src/http.c:260   read; locks held: {}; thread: [main]; exp: & *s
    src/http.c:260   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *s
    src/http.c:260   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *s
    src/http.c:262   read; locks held: {}; thread: ; exp: & *s
    src/http.c:262   read; locks held: {}; thread: ; exp: & *s
    src/http.c:262   read; locks held: {}; thread: [main]; exp: & *s
    src/http.c:262   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *s
    src/http.c:262   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *s
    src/http.c:297   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:297   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:297   read; locks held: {}; thread: [main]; exp: (char const   *)conn->headers[0].p
    src/http.c:297   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (char const   *)conn->headers[0].p
    src/http.c:297   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: [main]; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (char const   *)conn->headers[0].p
    src/http.c:320   read; locks held: {}; thread: [main]; exp: p
    src/http.c:322   read; locks held: {}; thread: [main]; exp: & *p
    src/http.c:322   read; locks held: {}; thread: [main]; exp: & *p
    src/http.c:324   read; locks held: {}; thread: [main]; exp: & *p
    src/http.c:327   read; locks held: {}; thread: [main]; exp: & *p
    src/abuf.c:59   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:59   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:59   free; locks held: {}; thread: [main]; exp: abuf->p
    src/abuf.c:59   free; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: abuf->p
    src/abuf.c:59   free; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: [main]; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: [main]; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: abuf->p
    src/conn.c:193   write; locks held: {}; thread: [main]; exp: dst
    src/conn.c:506   write; locks held: {}; thread: [main]; exp: conn->http[0].headers[0].p
    src/conn.c:501   read; locks held: {}; thread: [main]; exp: conn->http[0].headers[0].p
    src/conn.c:506   read; locks held: {}; thread: [main]; exp: conn->http[0].headers[0].p
    src/conn.c:508   read; locks held: {}; thread: [main]; exp: conn->http[0].headers[0].p
    src/conn.c:579   read; locks held: {}; thread: [main]; exp: (char const   *)p
C208  (alloc@sid:2542@tid:[main])[?]
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/tcp.c:214   write; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:214   write; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:214   write; locks held: {}; thread: [main]; exp: (void const   *)buffer___0
    src/tcp.c:214   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void const   *)buffer___0
    src/tcp.c:214   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void const   *)buffer___0
    src/ssl.c:99   write; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    src/tcp.c:203   read; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/tcp.c:214   read; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:214   read; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:214   read; locks held: {}; thread: [main]; exp: (void const   *)buffer___0
    src/tcp.c:214   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void const   *)buffer___0
    src/tcp.c:214   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void const   *)buffer___0
    src/ssl.c:99   read; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    src/tcp.c:203   call; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/tcp.c:214   call; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:214   call; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:214   call; locks held: {}; thread: [main]; exp: (void const   *)buffer___0
    src/tcp.c:214   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void const   *)buffer___0
    src/tcp.c:214   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void const   *)buffer___0
    src/ssl.c:99   call; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    src/tcp.c:203   spawn; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: buffer___0
    src/tcp.c:214   spawn; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:214   spawn; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:214   spawn; locks held: {}; thread: [main]; exp: (void const   *)buffer___0
    src/tcp.c:214   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void const   *)buffer___0
    src/tcp.c:214   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void const   *)buffer___0
    src/ssl.c:99   spawn; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   write; locks held: {}; thread: [main]; exp: __s
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __dest
    src/abuf.c:97   write; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:97   write; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:97   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: abuf->p
    src/abuf.c:97   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: abuf->p
    src/http.c:168   write; locks held: {}; thread: ; exp: & *(conn->request[0].p)
    src/http.c:168   write; locks held: {}; thread: ; exp: & *(conn->request[0].p)
    src/http.c:168   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *(conn->request[0].p)
    src/http.c:168   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *(conn->request[0].p)
    src/http.c:232   write; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:232   write; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:232   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: conn->request[0].p
    src/http.c:232   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: conn->request[0].p
    src/http.c:250   write; locks held: {}; thread: ; exp: & *(conn->headers[0].p)
    src/http.c:250   write; locks held: {}; thread: ; exp: & *(conn->headers[0].p)
    src/http.c:250   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *(conn->headers[0].p)
    src/http.c:250   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *(conn->headers[0].p)
    src/http.c:264   write; locks held: {}; thread: ; exp: & *s
    src/http.c:264   write; locks held: {}; thread: ; exp: & *s
    src/http.c:264   write; locks held: {}; thread: [main]; exp: & *s
    src/http.c:264   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *s
    src/http.c:264   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: ; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: [main]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: [main]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (void *)__s
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: __src
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: [main]; exp: (void *)__dest
    src/abuf.c:59   read; locks held: {}; thread: ; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: ; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)abuf->p
    src/abuf.c:97   read; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:97   read; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:97   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: abuf->p
    src/abuf.c:97   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: abuf->p
    src/conn.c:496   read; locks held: {}; thread: [main]; exp: t
    src/conn.c:582   read; locks held: {}; thread: [main]; exp: p + 13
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
    src/http.c:232   read; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:232   read; locks held: {}; thread: ; exp: conn->request[0].p
    src/http.c:232   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: conn->request[0].p
    src/http.c:232   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: ; exp: (char const   *)conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: ; exp: (char const   *)conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (char const   *)conn->request[0].p
    src/http.c:234   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (char const   *)conn->request[0].p
    src/http.c:260   read; locks held: {}; thread: ; exp: & *s
    src/http.c:260   read; locks held: {}; thread: ; exp: & *s
    src/http.c:260   read; locks held: {}; thread: [main]; exp: & *s
    src/http.c:260   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *s
    src/http.c:260   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *s
    src/http.c:262   read; locks held: {}; thread: ; exp: & *s
    src/http.c:262   read; locks held: {}; thread: ; exp: & *s
    src/http.c:262   read; locks held: {}; thread: [main]; exp: & *s
    src/http.c:262   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *s
    src/http.c:262   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *s
    src/http.c:263   read; locks held: {}; thread: ; exp: & *(s + -1)
    src/http.c:263   read; locks held: {}; thread: ; exp: & *(s + -1)
    src/http.c:263   read; locks held: {}; thread: [main]; exp: & *(s + -1)
    src/http.c:263   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *(s + -1)
    src/http.c:263   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *(s + -1)
    src/http.c:297   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:297   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:297   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (char const   *)conn->headers[0].p
    src/http.c:297   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: ; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (char const   *)conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (char const   *)conn->headers[0].p
    src/http.c:320   read; locks held: {}; thread: [main]; exp: p
    src/http.c:322   read; locks held: {}; thread: [main]; exp: & *p
    src/http.c:322   read; locks held: {}; thread: [main]; exp: & *p
    src/http.c:324   read; locks held: {}; thread: [main]; exp: & *p
    src/http.c:327   read; locks held: {}; thread: [main]; exp: & *p
    src/http.c:341   read; locks held: {}; thread: [main]; exp: i
    src/http.c:352   read; locks held: {}; thread: [main]; exp: i
    src/http_params.c:51   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:51   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:69   read; locks held: {}; thread: [main]; exp: header
    src/http_params.c:74   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:90   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:90   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:94   read; locks held: {}; thread: [main]; exp: & *(name_end + -1)
    src/http_params.c:94   read; locks held: {}; thread: [main]; exp: & *(name_end + -1)
    src/http_params.c:101   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:107   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:112   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:113   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:132   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:134   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:141   read; locks held: {}; thread: [main]; exp: & *p
    src/http_params.c:145   read; locks held: {}; thread: [main]; exp: & *(value_end + -1)
    src/http_params.c:145   read; locks held: {}; thread: [main]; exp: & *(value_end + -1)
    src/http_params.c:152   read; locks held: {}; thread: [main]; exp: name_start
    src/http_params.c:176   read; locks held: {}; thread: [main]; exp: & *(parameter->value + i)
    src/http_params.c:189   read; locks held: {}; thread: [main]; exp: & *(parameter->value + i)
    src/http_params.c:192   read; locks held: {}; thread: [main]; exp: & *(parameter->value + i)
    src/http_params.c:381   read; locks held: {}; thread: [main]; exp: (void const   *)parameter->value
    src/http_params.c:390   read; locks held: {}; thread: [main]; exp: (char const   *)parameter->value
    src/tcp.c:217   read; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:217   read; locks held: {}; thread: ; exp: (void const   *)buffer___0
    src/tcp.c:217   read; locks held: {}; thread: [main]; exp: (void const   *)buffer___0
    src/tcp.c:217   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void const   *)buffer___0
    src/tcp.c:217   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void const   *)buffer___0
    src/abuf.c:59   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:59   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:59   free; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: abuf->p
    src/abuf.c:59   free; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: ; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: [main]; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: abuf->p
    src/abuf.c:63   free; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: abuf->p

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
