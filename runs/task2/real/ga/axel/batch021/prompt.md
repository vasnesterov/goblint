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
C161  (alloc@sid:2509@tid:[main])[?].ftp[?].tcp.ai_family
    src/conn.c:254   write; locks held: {}; thread: ; exp: & conn->ftp[0].tcp.ai_family
    src/conn.c:254   write; locks held: {}; thread: ; exp: & conn->ftp[0].tcp.ai_family
    src/conn.c:254   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->ftp[0].tcp.ai_family
    src/conn.c:254   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->ftp[0].tcp.ai_family
    src/tcp.c:94   read; locks held: {}; thread: ; exp: & tcp->ai_family
    src/tcp.c:94   read; locks held: {}; thread: ; exp: & tcp->ai_family
    src/tcp.c:94   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & tcp->ai_family
    src/tcp.c:94   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & tcp->ai_family
    src/tcp.c:106   read; locks held: {}; thread: ; exp: & tcp->ai_family
    src/tcp.c:106   read; locks held: {}; thread: ; exp: & tcp->ai_family
    src/tcp.c:106   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & tcp->ai_family
    src/tcp.c:106   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & tcp->ai_family
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
C162  (alloc@sid:2509@tid:[main])[?].ftp[?].tcp.fd
    src/tcp.c:188   write; locks held: {}; thread: ; exp: & tcp->fd
    src/tcp.c:188   write; locks held: {}; thread: ; exp: & tcp->fd
    src/tcp.c:188   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & tcp->fd
    src/tcp.c:188   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & tcp->fd
    src/tcp.c:231   write; locks held: {}; thread: ; exp: & tcp->fd
    src/tcp.c:231   write; locks held: {}; thread: ; exp: & tcp->fd
    src/tcp.c:231   write; locks held: {}; thread: [main]; exp: & tcp->fd
    src/tcp.c:231   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & tcp->fd
    src/tcp.c:231   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & tcp->fd
    src/conn.c:291   read; locks held: {}; thread: ; exp: & conn->ftp[0].tcp.fd
    src/conn.c:291   read; locks held: {}; thread: ; exp: & conn->ftp[0].tcp.fd
    src/conn.c:291   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->ftp[0].tcp.fd
    src/conn.c:291   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->ftp[0].tcp.fd
    src/tcp.c:206   read; locks held: {}; thread: ; exp: & tcp->fd
    src/tcp.c:206   read; locks held: {}; thread: ; exp: & tcp->fd
    src/tcp.c:206   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & tcp->fd
    src/tcp.c:206   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & tcp->fd
    src/tcp.c:217   read; locks held: {}; thread: ; exp: & tcp->fd
    src/tcp.c:217   read; locks held: {}; thread: ; exp: & tcp->fd
    src/tcp.c:217   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & tcp->fd
    src/tcp.c:217   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & tcp->fd
    src/tcp.c:223   read; locks held: {}; thread: ; exp: & tcp->fd
    src/tcp.c:223   read; locks held: {}; thread: ; exp: & tcp->fd
    src/tcp.c:223   read; locks held: {}; thread: [main]; exp: & tcp->fd
    src/tcp.c:223   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & tcp->fd
    src/tcp.c:223   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & tcp->fd
    src/tcp.c:230   read; locks held: {}; thread: ; exp: & tcp->fd
    src/tcp.c:230   read; locks held: {}; thread: ; exp: & tcp->fd
    src/tcp.c:230   read; locks held: {}; thread: [main]; exp: & tcp->fd
    src/tcp.c:230   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & tcp->fd
    src/tcp.c:230   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & tcp->fd
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
C163  (alloc@sid:2509@tid:[main])[?].ftp[?].tcp.ssl
    src/tcp.c:181   write; locks held: {}; thread: ; exp: & tcp->ssl
    src/tcp.c:181   write; locks held: {}; thread: ; exp: & tcp->ssl
    src/tcp.c:181   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & tcp->ssl
    src/tcp.c:181   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & tcp->ssl
    src/tcp.c:227   write; locks held: {}; thread: ; exp: & tcp->ssl
    src/tcp.c:227   write; locks held: {}; thread: ; exp: & tcp->ssl
    src/tcp.c:227   write; locks held: {}; thread: [main]; exp: & tcp->ssl
    src/tcp.c:227   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & tcp->ssl
    src/tcp.c:227   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & tcp->ssl
    src/tcp.c:182   read; locks held: {}; thread: ; exp: & tcp->ssl
    src/tcp.c:182   read; locks held: {}; thread: ; exp: & tcp->ssl
    src/tcp.c:182   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & tcp->ssl
    src/tcp.c:182   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & tcp->ssl
    src/tcp.c:202   read; locks held: {}; thread: ; exp: & tcp->ssl
    src/tcp.c:202   read; locks held: {}; thread: ; exp: & tcp->ssl
    src/tcp.c:202   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & tcp->ssl
    src/tcp.c:202   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & tcp->ssl
    src/tcp.c:203   read; locks held: {}; thread: ; exp: & tcp->ssl
    src/tcp.c:203   read; locks held: {}; thread: ; exp: & tcp->ssl
    src/tcp.c:203   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & tcp->ssl
    src/tcp.c:203   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & tcp->ssl
    src/tcp.c:213   read; locks held: {}; thread: ; exp: & tcp->ssl
    src/tcp.c:213   read; locks held: {}; thread: ; exp: & tcp->ssl
    src/tcp.c:213   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & tcp->ssl
    src/tcp.c:213   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & tcp->ssl
    src/tcp.c:214   read; locks held: {}; thread: ; exp: & tcp->ssl
    src/tcp.c:214   read; locks held: {}; thread: ; exp: & tcp->ssl
    src/tcp.c:214   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & tcp->ssl
    src/tcp.c:214   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & tcp->ssl
    src/tcp.c:225   read; locks held: {}; thread: ; exp: & tcp->ssl
    src/tcp.c:225   read; locks held: {}; thread: ; exp: & tcp->ssl
    src/tcp.c:225   read; locks held: {}; thread: [main]; exp: & tcp->ssl
    src/tcp.c:225   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & tcp->ssl
    src/tcp.c:225   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & tcp->ssl
    src/tcp.c:226   read; locks held: {}; thread: ; exp: & tcp->ssl
    src/tcp.c:226   read; locks held: {}; thread: ; exp: & tcp->ssl
    src/tcp.c:226   read; locks held: {}; thread: [main]; exp: & tcp->ssl
    src/tcp.c:226   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & tcp->ssl
    src/tcp.c:226   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & tcp->ssl
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
C164  (alloc@sid:2509@tid:[main])[?].host[?]
    src/ssl.c:99   write; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (void *)hostname
    src/conn.c:141   write; locks held: {}; thread: [main]; exp: conn->host
    src/conn.c:148   write; locks held: {}; thread: [main]; exp: conn->host
    src/conn.c:157   write; locks held: {}; thread: [main]; exp: & *i
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: [main]; exp: __src
    src/conn.c:141   read; locks held: {}; thread: [main]; exp: & conn->host
    src/conn.c:142   read; locks held: {}; thread: [main]; exp: (char const   *)(conn->host)
    src/conn.c:148   read; locks held: {}; thread: [main]; exp: & conn->host
    src/conn.c:150   read; locks held: {}; thread: [main]; exp: & *i
    src/conn.c:150   read; locks held: {}; thread: [main]; exp: & *i
    src/conn.c:156   read; locks held: {}; thread: [main]; exp: & *i
    src/conn.c:158   read; locks held: {}; thread: [main]; exp: (char const   *)(i + 1)
    src/conn.c:241   read; locks held: {}; thread: ; exp: (char const   *)(conn->host)
    src/conn.c:241   read; locks held: {}; thread: ; exp: (char const   *)(conn->host)
    src/conn.c:241   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (char const   *)(conn->host)
    src/conn.c:241   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (char const   *)(conn->host)
    src/http.c:115   read; locks held: {}; thread: ; exp: host
    src/http.c:115   read; locks held: {}; thread: ; exp: host
    src/http.c:115   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: host
    src/http.c:115   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: host
    src/netrc.c:224   read; locks held: {}; thread: [main]; exp: host
    src/netrc.c:234   read; locks held: {}; thread: [main]; exp: host
    src/netrc.c:307   read; locks held: {}; thread: [main]; exp: host
    src/netrc.c:336   read; locks held: {}; thread: [main]; exp: (void const   *)host
    src/tcp.c:111   read; locks held: {}; thread: ; exp: (char const   * __restrict  )hostname
    src/tcp.c:111   read; locks held: {}; thread: ; exp: (char const   * __restrict  )hostname
    src/tcp.c:111   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (char const   * __restrict  )hostname
    src/tcp.c:111   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (char const   * __restrict  )hostname
    src/dn-match.c:61   read; locks held: {}; thread: ; exp: hostname
    src/dn-match.c:61   read; locks held: {}; thread: ; exp: hostname
    src/dn-match.c:61   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: hostname
    src/dn-match.c:61   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: hostname
    src/dn-match.c:65   read; locks held: {}; thread: ; exp: hostname
    src/dn-match.c:65   read; locks held: {}; thread: ; exp: hostname
    src/dn-match.c:65   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: hostname
    src/dn-match.c:65   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: hostname
    src/dn-match.c:77   read; locks held: {}; thread: ; exp: hostname
    src/dn-match.c:77   read; locks held: {}; thread: ; exp: hostname
    src/dn-match.c:77   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: hostname
    src/dn-match.c:77   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: hostname
    src/dn-match.c:90   read; locks held: {}; thread: ; exp: hostname
    src/dn-match.c:90   read; locks held: {}; thread: ; exp: hostname
    src/dn-match.c:90   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: hostname
    src/dn-match.c:90   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: hostname
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
C165  (alloc@sid:2509@tid:[main])[?].http[?].auth[?]
    src/http.c:88   write; locks held: {}; thread: ; exp: & *tmp___0
    src/http.c:88   write; locks held: {}; thread: ; exp: & *tmp___0
    src/http.c:88   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *tmp___0
    src/http.c:88   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *tmp___0
    src/http.c:90   write; locks held: {}; thread: ; exp: & *tmp___2
    src/http.c:90   write; locks held: {}; thread: ; exp: & *tmp___2
    src/http.c:90   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *tmp___2
    src/http.c:90   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *tmp___2
    src/http.c:92   write; locks held: {}; thread: ; exp: & *tmp___3
    src/http.c:92   write; locks held: {}; thread: ; exp: & *tmp___3
    src/http.c:92   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *tmp___3
    src/http.c:92   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *tmp___3
    src/http.c:93   write; locks held: {}; thread: ; exp: & *tmp___4
    src/http.c:93   write; locks held: {}; thread: ; exp: & *tmp___4
    src/http.c:93   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *tmp___4
    src/http.c:93   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *tmp___4
    src/http.c:97   write; locks held: {}; thread: ; exp: & *tmp___6
    src/http.c:97   write; locks held: {}; thread: ; exp: & *tmp___6
    src/http.c:97   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *tmp___6
    src/http.c:97   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *tmp___6
    src/http.c:100   write; locks held: {}; thread: ; exp: & *tmp___7
    src/http.c:100   write; locks held: {}; thread: ; exp: & *tmp___7
    src/http.c:100   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *tmp___7
    src/http.c:100   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *tmp___7
    src/http.c:103   write; locks held: {}; thread: ; exp: & *tmp___8
    src/http.c:103   write; locks held: {}; thread: ; exp: & *tmp___8
    src/http.c:103   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *tmp___8
    src/http.c:103   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *tmp___8
    src/http.c:137   write; locks held: {}; thread: ; exp: & conn->auth[0]
    src/http.c:137   write; locks held: {}; thread: ; exp: & conn->auth[0]
    src/http.c:137   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->auth[0]
    src/http.c:137   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->auth[0]
    src/http.c:189   read; locks held: {}; thread: ; exp: & conn->auth[0]
    src/http.c:189   read; locks held: {}; thread: ; exp: & conn->auth[0]
    src/http.c:189   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->auth[0]
    src/http.c:189   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->auth[0]
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
C166  (alloc@sid:2509@tid:[main])[?].http[?].firstbyte
    src/conn.c:313   write; locks held: {}; thread: ; exp: & conn->http[0].firstbyte
    src/conn.c:313   write; locks held: {}; thread: ; exp: & conn->http[0].firstbyte
    src/conn.c:313   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->http[0].firstbyte
    src/conn.c:313   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->http[0].firstbyte
    src/conn.c:313   write; locks held: {}; thread: ; exp: & conn->http[0].firstbyte
    src/conn.c:313   write; locks held: {}; thread: ; exp: & conn->http[0].firstbyte
    src/conn.c:313   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->http[0].firstbyte
    src/conn.c:313   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->http[0].firstbyte
    src/http.c:196   read; locks held: {}; thread: ; exp: & conn->firstbyte
    src/http.c:196   read; locks held: {}; thread: ; exp: & conn->firstbyte
    src/http.c:196   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->firstbyte
    src/http.c:196   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->firstbyte
    src/http.c:197   read; locks held: {}; thread: ; exp: & conn->firstbyte
    src/http.c:197   read; locks held: {}; thread: ; exp: & conn->firstbyte
    src/http.c:197   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->firstbyte
    src/http.c:197   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->firstbyte
    src/http.c:200   read; locks held: {}; thread: ; exp: & conn->firstbyte
    src/http.c:200   read; locks held: {}; thread: ; exp: & conn->firstbyte
    src/http.c:200   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->firstbyte
    src/http.c:200   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->firstbyte
    src/http.c:201   read; locks held: {}; thread: ; exp: & conn->firstbyte
    src/http.c:201   read; locks held: {}; thread: ; exp: & conn->firstbyte
    src/http.c:201   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->firstbyte
    src/http.c:201   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->firstbyte
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
C167  (alloc@sid:2509@tid:[main])[?].http[?].headers[?].len
    src/abuf.c:67   write; locks held: {}; thread: ; exp: & abuf->len
    src/abuf.c:67   write; locks held: {}; thread: ; exp: & abuf->len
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
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
C168  (alloc@sid:2509@tid:[main])[?].http[?].headers[?].p
    src/abuf.c:66   write; locks held: {}; thread: ; exp: & abuf->p
    src/abuf.c:66   write; locks held: {}; thread: ; exp: & abuf->p
    src/abuf.c:66   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & abuf->p
    src/abuf.c:66   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & abuf->p
    src/abuf.c:59   read; locks held: {}; thread: ; exp: & abuf->p
    src/abuf.c:59   read; locks held: {}; thread: ; exp: & abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & abuf->p
    src/abuf.c:63   read; locks held: {}; thread: ; exp: & abuf->p
    src/abuf.c:63   read; locks held: {}; thread: ; exp: & abuf->p
    src/abuf.c:63   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & abuf->p
    src/abuf.c:63   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & abuf->p
    src/conn.c:273   read; locks held: {}; thread: ; exp: & conn->http[0].headers[0].p
    src/conn.c:273   read; locks held: {}; thread: ; exp: & conn->http[0].headers[0].p
    src/conn.c:273   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->http[0].headers[0].p
    src/conn.c:273   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->http[0].headers[0].p
    src/conn.c:277   read; locks held: {}; thread: ; exp: & conn->http[0].headers[0].p
    src/conn.c:277   read; locks held: {}; thread: ; exp: & conn->http[0].headers[0].p
    src/conn.c:277   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->http[0].headers[0].p
    src/conn.c:277   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->http[0].headers[0].p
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
