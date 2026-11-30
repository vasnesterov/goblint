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
C065  (alloc@sid:1764@tid:[main])[?].http[?].tcp.ai_family
    src/conn.c:269   write; locks held: {}; thread: ; exp: & conn->http[0].tcp.ai_family
    src/conn.c:269   write; locks held: {}; thread: ; exp: & conn->http[0].tcp.ai_family
    src/conn.c:269   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->http[0].tcp.ai_family
    src/conn.c:269   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->http[0].tcp.ai_family
    src/tcp.c:94   read; locks held: {}; thread: ; exp: & tcp->ai_family
    src/tcp.c:94   read; locks held: {}; thread: ; exp: & tcp->ai_family
    src/tcp.c:94   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & tcp->ai_family
    src/tcp.c:94   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & tcp->ai_family
    src/tcp.c:106   read; locks held: {}; thread: ; exp: & tcp->ai_family
    src/tcp.c:106   read; locks held: {}; thread: ; exp: & tcp->ai_family
    src/tcp.c:106   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & tcp->ai_family
    src/tcp.c:106   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & tcp->ai_family
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
C066  (alloc@sid:1764@tid:[main])[?].http[?].tcp.fd
    src/tcp.c:188   write; locks held: {}; thread: ; exp: & tcp->fd
    src/tcp.c:188   write; locks held: {}; thread: ; exp: & tcp->fd
    src/tcp.c:188   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & tcp->fd
    src/tcp.c:188   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & tcp->fd
    src/tcp.c:231   write; locks held: {}; thread: ; exp: & tcp->fd
    src/tcp.c:231   write; locks held: {}; thread: ; exp: & tcp->fd
    src/tcp.c:231   write; locks held: {}; thread: [main]; exp: & tcp->fd
    src/tcp.c:231   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & tcp->fd
    src/tcp.c:231   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & tcp->fd
    src/axel.c:420   read; locks held: {}; thread: [main]; exp: & ((axel->conn + i)->tcp)->fd
    src/axel.c:420   read; locks held: {}; thread: [main]; exp: & ((axel->conn + i)->tcp)->fd
    src/axel.c:649   read; locks held: {}; thread: [main]; exp: & ((axel->conn + i)->tcp)->fd
    src/axel.c:649   read; locks held: {}; thread: [main]; exp: & ((axel->conn + i)->tcp)->fd
    src/axel.c:650   read; locks held: {}; thread: [main]; exp: & ((axel->conn + i)->tcp)->fd
    src/conn.c:291   read; locks held: {}; thread: ; exp: & conn->http[0].tcp.fd
    src/conn.c:291   read; locks held: {}; thread: ; exp: & conn->http[0].tcp.fd
    src/conn.c:291   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->http[0].tcp.fd
    src/conn.c:291   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->http[0].tcp.fd
    src/tcp.c:206   read; locks held: {}; thread: ; exp: & tcp->fd
    src/tcp.c:206   read; locks held: {}; thread: ; exp: & tcp->fd
    src/tcp.c:206   read; locks held: {}; thread: [main]; exp: & tcp->fd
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
C067  (alloc@sid:1764@tid:[main])[?].http[?].tcp.ssl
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
    src/tcp.c:202   read; locks held: {}; thread: [main]; exp: & tcp->ssl
    src/tcp.c:202   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & tcp->ssl
    src/tcp.c:202   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & tcp->ssl
    src/tcp.c:203   read; locks held: {}; thread: ; exp: & tcp->ssl
    src/tcp.c:203   read; locks held: {}; thread: ; exp: & tcp->ssl
    src/tcp.c:203   read; locks held: {}; thread: [main]; exp: & tcp->ssl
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
C068  (alloc@sid:1764@tid:[main])[?].last_transfer
    src/axel.c:433   write; locks held: {}; thread: [main]; exp: & (axel->conn + i)->last_transfer
    src/axel.c:546   write; locks held: {}; thread: [main]; exp: & (axel->conn + i)->last_transfer
    src/axel.c:773   write; locks held: {}; thread: ; exp: & conn->last_transfer
    src/axel.c:773   write; locks held: {}; thread: ; exp: & conn->last_transfer
    src/axel.c:773   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->last_transfer
    src/axel.c:773   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->last_transfer
    src/axel.c:775   write; locks held: {}; thread: ; exp: & conn->last_transfer
    src/axel.c:775   write; locks held: {}; thread: ; exp: & conn->last_transfer
    src/axel.c:775   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->last_transfer
    src/axel.c:775   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->last_transfer
    src/axel.c:421   read; locks held: {}; thread: [main]; exp: & (axel->conn + i)->last_transfer
    src/axel.c:553   read; locks held: {}; thread: [main]; exp: & (axel->conn + i)->last_transfer
    src/text.c:723   read; locks held: {}; thread: [main]; exp: & (axel->conn + i)->last_transfer
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
C069  (alloc@sid:1764@tid:[main])[?].lastbyte
    src/axel.c:345   write; locks held: {}; thread: [main]; exp: & (axel->conn + thread)->lastbyte
    src/axel.c:345   write; locks held: {}; thread: [main]; exp: & (axel->conn + thread)->lastbyte
    src/axel.c:346   write; locks held: {}; thread: [main]; exp: & (axel->conn + idx)->lastbyte
    src/axel.c:346   write; locks held: {}; thread: [main]; exp: & (axel->conn + idx)->lastbyte
    src/conn.c:315   read; locks held: {}; thread: ; exp: & conn->lastbyte
    src/conn.c:315   read; locks held: {}; thread: ; exp: & conn->lastbyte
    src/conn.c:315   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->lastbyte
    src/conn.c:315   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->lastbyte
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
C070  (alloc@sid:1764@tid:[main])[?].local_if
    src/conn.c:252   read; locks held: {}; thread: ; exp: & conn->local_if
    src/conn.c:252   read; locks held: {}; thread: ; exp: & conn->local_if
    src/conn.c:252   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->local_if
    src/conn.c:252   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->local_if
    src/conn.c:268   read; locks held: {}; thread: ; exp: & conn->local_if
    src/conn.c:268   read; locks held: {}; thread: ; exp: & conn->local_if
    src/conn.c:268   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->local_if
    src/conn.c:268   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->local_if
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
C071  (alloc@sid:1764@tid:[main])[?].message
    src/conn.c:258   write; locks held: {}; thread: ; exp: & conn->message
    src/conn.c:258   write; locks held: {}; thread: ; exp: & conn->message
    src/conn.c:258   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/conn.c:258   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/conn.c:262   write; locks held: {}; thread: ; exp: & conn->message
    src/conn.c:262   write; locks held: {}; thread: ; exp: & conn->message
    src/conn.c:262   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/conn.c:262   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/conn.c:273   write; locks held: {}; thread: ; exp: & conn->message
    src/conn.c:273   write; locks held: {}; thread: ; exp: & conn->message
    src/conn.c:273   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/conn.c:273   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/conn.c:277   write; locks held: {}; thread: ; exp: & conn->message
    src/conn.c:277   write; locks held: {}; thread: ; exp: & conn->message
    src/conn.c:277   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->message
    src/conn.c:277   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->message
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
C072  (alloc@sid:1764@tid:[main])[?].pass[?]
    /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29   write; locks held: {}; thread: [main]; exp: __dest
    src/conn.c:128   write; locks held: {}; thread: [main]; exp: & conn->pass[0]
    src/conn.c:130   write; locks held: {}; thread: [main]; exp: & conn->pass[0]
    src/conn.c:136   write; locks held: {}; thread: [main]; exp: conn->pass
    src/conf.c:420   write; locks held: {}; thread: [main]; exp: pass
    src/netrc.c:363   write; locks held: {}; thread: [main]; exp: & *(p->dst + tok.len)
    src/netrc.c:391   write; locks held: {}; thread: [main]; exp: pass
    src/http.c:70   read; locks held: {}; thread: ; exp: & *(*(*p))
    src/http.c:70   read; locks held: {}; thread: ; exp: & *(*(*p))
    src/http.c:70   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *(*(*p))
    src/http.c:70   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *(*(*p))
    src/http.c:72   read; locks held: {}; thread: ; exp: & *tmp
    src/http.c:72   read; locks held: {}; thread: ; exp: & *tmp
    src/http.c:72   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & *tmp
    src/http.c:72   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & *tmp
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
