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
C017  15 locations: (alloc@sid:1910@tid:[main])[?].ftp[?].local_if; (alloc@sid:1910@tid:[main])[?].ftp[?].proto; (alloc@sid:1910@tid:[main])[?].http[?].local_if; (alloc@sid:1910@tid:[main])[?].local_if; (alloc@sid:1764@tid:[main])[?].ftp[?].local_if; (alloc@sid:1764@tid:[main])[?].ftp[?].proto ...
    src/ftp.c:57   read; locks held: {}; thread: ; exp: & conn->local_if
    src/ftp.c:267   read; locks held: {}; thread: ; exp: & conn->local_if
    src/conn.c:252   write; locks held: {}; thread: ; exp: & conn->ftp[0].local_if
    src/conn.c:268   write; locks held: {}; thread: ; exp: & conn->http[0].local_if
    src/ftp.c:55   write; locks held: {}; thread: ; exp: & conn->proto
    src/http.c:132   read; locks held: {}; thread: ; exp: & conn->local_if
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
    src/conn.c:252   read; locks held: {}; thread: ; exp: & conn->local_if
    src/conn.c:268   read; locks held: {}; thread: ; exp: & conn->local_if
C018  17 locations: (alloc@sid:1910@tid:[main])[?].ftp[?].data_tcp.fd; (alloc@sid:1910@tid:[main])[?].ftp[?].tcp.fd; (alloc@sid:1910@tid:[main])[?].http[?].tcp.fd; (alloc@sid:1910@tid:[main])[?].tcp; (struct __anonstruct_tcp_t_1028082686).fd; (alloc@sid:1764@tid:[main])[?].ftp[?].data_tcp.fd ...
    src/tcp.c:231   write; locks held: {}; thread: ; exp: & tcp->fd
    src/tcp.c:223   read; locks held: {}; thread: ; exp: & tcp->fd
    src/tcp.c:230   read; locks held: {}; thread: ; exp: & tcp->fd
    src/tcp.c:188   write; locks held: {}; thread: ; exp: & tcp->fd
    src/tcp.c:206   read; locks held: {}; thread: [main]; exp: & tcp->fd
    src/conn.c:291   read; locks held: {}; thread: ; exp: & conn->ftp[0].tcp.fd
    src/tcp.c:217   read; locks held: {}; thread: ; exp: & tcp->fd
    src/axel.c:420   read; locks held: {}; thread: [main]; exp: & ((axel->conn + i)->tcp)->fd
    src/axel.c:649   read; locks held: {}; thread: [main]; exp: & ((axel->conn + i)->tcp)->fd
    src/conn.c:226   write; locks held: {}; thread: ; exp: & conn->tcp
    src/conn.c:278   write; locks held: {}; thread: ; exp: & conn->tcp
    src/conn.c:299   write; locks held: {}; thread: ; exp: & conn->tcp
    src/ftp.c:50   write; locks held: {}; thread: ; exp: & conn->data_tcp.fd
    src/ftp.c:243   read; locks held: {}; thread: ; exp: & conn->data_tcp.fd
    src/axel.c:650   read; locks held: {}; thread: [main]; exp: & ((axel->conn + i)->tcp)->fd
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
    src/axel.c:434   read; locks held: {}; thread: [main]; exp: & (axel->conn + i)->tcp
C019  19 locations: (alloc@sid:1910@tid:[main])[?].currentbyte; (alloc@sid:1910@tid:[main])[?].http[?].firstbyte; (alloc@sid:1910@tid:[main])[?].http[?].lastbyte; (alloc@sid:1910@tid:[main])[?].lastbyte; (alloc@sid:1910@tid:[main])[?].supported; (alloc@sid:1764@tid:[main])[?].currentbyte ...
    src/conn.c:313   write; locks held: {}; thread: ; exp: & conn->http[0].firstbyte
    src/http.c:196   read; locks held: {}; thread: ; exp: & conn->firstbyte
    src/http.c:197   read; locks held: {}; thread: ; exp: & conn->firstbyte
    src/conn.c:313   read; locks held: {}; thread: ; exp: & conn->currentbyte
    src/conn.c:301   read; locks held: {}; thread: ; exp: & conn->currentbyte
    src/conn.c:302   read; locks held: {}; thread: ; exp: & conn->currentbyte
    src/conn.c:315   read; locks held: {}; thread: ; exp: & conn->lastbyte
    src/conn.c:315   write; locks held: {}; thread: ; exp: & conn->http[0].lastbyte
    src/http.c:200   read; locks held: {}; thread: ; exp: & conn->firstbyte
    src/http.c:201   read; locks held: {}; thread: ; exp: & conn->firstbyte
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
    src/axel.c:345   write; locks held: {}; thread: [main]; exp: & (axel->conn + thread)->lastbyte
    src/axel.c:346   write; locks held: {}; thread: [main]; exp: & (axel->conn + idx)->lastbyte
    src/axel.c:348   write; locks held: {}; thread: [main]; exp: & (axel->conn + thread)->currentbyte
    src/axel.c:487   write; locks held: {}; thread: [main]; exp: & (axel->conn + i)->currentbyte
C020  2 locations: (alloc@sid:15811@tid:[main]).cache; (struct netrc).cache
    src/netrc.c:223   read; locks held: {}; thread: ; exp: & netrc->cache
    src/netrc.c:247   read; locks held: {}; thread: ; exp: & netrc->cache
    src/netrc.c:248   write; locks held: {}; thread: ; exp: & netrc->cache
    src/netrc.c:206   read; locks held: {}; thread: [main]; exp: & netrc->cache
    src/netrc.c:215   free; locks held: {}; thread: [main]; exp: netrc
C021  2 locations: (alloc@sid:15811@tid:[main]).s_addr; (alloc@sid:15811@tid:[main]).sz
    src/netrc.c:309   read; locks held: {}; thread: ; exp: & netrc->s_addr
    src/netrc.c:215   free; locks held: {}; thread: [main]; exp: netrc
C022  2 locations: (struct X509_name_st); (struct x509_st)
    src/ssl_verify.c:61   call; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   read; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   spawn; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   write; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:67   call; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   read; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   spawn; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   write; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:90   call; locks held: {}; thread: ; exp: cert
    src/ssl_verify.c:90   read; locks held: {}; thread: ; exp: cert
    src/ssl_verify.c:90   spawn; locks held: {}; thread: ; exp: cert
    src/ssl_verify.c:90   write; locks held: {}; thread: ; exp: cert
C023  2 locations: (struct addrinfo).ai_addr; (struct addrinfo).ai_addrlen
    src/tcp.c:145   read; locks held: {}; thread: ; exp: & gai_result->ai_addr
    src/tcp.c:170   free; locks held: {}; thread: ; exp: gai_results
C024  218 locations: (alloc@sid:3963@tid:[main, search_speedtest@/src/axel/src/search.c:246:9-248:27]); (alloc@sid:3963@tid:[main, search_speedtest@/src/axel/src/search.c:246:9-248:27])[?]; (alloc@sid:1910@tid:[main]).host; (alloc@sid:1910@tid:[main]).http[?].headers[?].len; (alloc@sid:1910@tid:[main]).http[?].headers[?].p; (alloc@sid:1910@tid:[main]).http[?].request[?].len ...
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   read; locks held: {}; thread: ; exp: __dest
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: ; exp: __dest
    src/tcp.c:203   read; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   call; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   spawn; locks held: {}; thread: ; exp: buffer___0
    src/tcp.c:203   write; locks held: {}; thread: ; exp: buffer___0
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   read; locks held: {}; thread: ; exp: __buf
    /usr/include/x86_64-linux-gnu/bits/unistd.h:38   write; locks held: {}; thread: ; exp: __buf
    src/abuf.c:59   read; locks held: {}; thread: ; exp: (void *)abuf->p
    src/ftp.c:313   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:327   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ftp.c:364   read; locks held: {}; thread: ; exp: (void *)conn->message
    src/ssl.c:99   call; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   read; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   spawn; locks held: {}; thread: ; exp: (void *)hostname
    src/ssl.c:99   write; locks held: {}; thread: ; exp: (void *)hostname
    /usr/include/x86_64-linux-gnu/bits/stdio2.h:71   read; locks held: {}; thread: ; exp: (void *)__s
    src/ftp.c:89   free; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: conn->message
    src/ftp.c:335   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (char const   *)conn->message
    src/ftp.c:362   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (char const   *)conn->message
    src/ftp.c:313   free; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: conn->message
    src/ftp.c:327   free; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: conn->message
    src/ftp.c:364   free; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: conn->message
    src/ftp.c:253   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: & *(conn->message + i)
    src/ftp.c:254   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (char const   *)(conn->message + i)
    src/ftp.c:333   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: & *(conn->message + (r - 1))
    src/ftp.c:336   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: & *(conn->message + 3)
    src/ftp.c:341   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: & *(conn->message + i)
    src/ftp.c:342   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: & *(conn->message + i)
    src/ftp.c:347   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: & *(conn->message + (i + 4))
    src/ftp.c:349   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (char const   *)(conn->message + (i + 1))
    src/abuf.c:97   read; locks held: {}; thread: ; exp: & abuf->len
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79   read; locks held: {}; thread: [main]; exp: (void *)__dest
    src/ftp.c:334   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: & *(conn->message + r)
    src/ftp.c:363   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: & *(conn->message + k)
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
    src/http.c:232   read; locks held: {}; thread: ; exp: & conn->request[0].len
    src/http.c:297   read; locks held: {}; thread: ; exp: & conn->headers[0].p
    src/http.c:298   read; locks held: {}; thread: ; exp: & conn->headers[0].p
    src/http.c:234   read; locks held: {}; thread: ; exp: & conn->request[0].p
    ... and 232 more access lines

## Goblint
The candidates above are the warnings of the static analyser Goblint, run with its `default` configuration
(its most precise standard configuration; these are the warnings left with the more precise settings `config=default ana.activated+=mallocFresh`; warnings on the same accesses are shown as one candidate, because Goblint reports one object as several locations). Goblint is sound: a location it does not warn about has no race (under the assumptions it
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
