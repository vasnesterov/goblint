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
C033  4 locations: (alloc@sid:1910@tid:[main])[?].http[?].proxy; (alloc@sid:1764@tid:[main])[?].http[?].proxy; (alloc@sid:2509@tid:[main])[?].http[?].proxy; (struct __anonstruct_http_t_677330235).proxy
    src/http.c:129   write; locks held: {}; thread: ; exp: & conn->proxy
    src/http.c:142   read; locks held: {}; thread: ; exp: & conn->proxy
    src/http.c:169   read; locks held: {}; thread: ; exp: & conn->proxy
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
C034  4 locations: (alloc@sid:1910@tid:[main])[?].last_transfer; (alloc@sid:1764@tid:[main])[?].last_transfer; (struct __anonstruct_conn_t_973195086).last_transfer; (alloc@sid:2509@tid:[main])[?].last_transfer
    src/axel.c:773   write; locks held: {}; thread: ; exp: & conn->last_transfer
    src/axel.c:775   write; locks held: {}; thread: ; exp: & conn->last_transfer
    src/axel.c:421   read; locks held: {}; thread: [main]; exp: & (axel->conn + i)->last_transfer
    src/axel.c:433   write; locks held: {}; thread: [main]; exp: & (axel->conn + i)->last_transfer
    src/axel.c:546   write; locks held: {}; thread: [main]; exp: & (axel->conn + i)->last_transfer
    src/axel.c:553   read; locks held: {}; thread: [main]; exp: & (axel->conn + i)->last_transfer
    src/text.c:723   read; locks held: {}; thread: [main]; exp: & (axel->conn + i)->last_transfer
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
C035  4 locations: (alloc@sid:1910@tid:[main])[?].state; (alloc@sid:1764@tid:[main])[?].state; (struct __anonstruct_conn_t_973195086).state; (alloc@sid:2509@tid:[main])[?].state
    src/axel.c:783   write; locks held: {}; thread: ; exp: & conn->state
    src/axel.c:388   write; locks held: {}; thread: [main]; exp: & (axel->conn + i)->state
    src/axel.c:527   read; locks held: {}; thread: [main]; exp: & (axel->conn + i)->state
    src/axel.c:542   write; locks held: {}; thread: [main]; exp: & (axel->conn + i)->state
    src/axel.c:556   write; locks held: {}; thread: [main]; exp: & (axel->conn + i)->state
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
C036  4 locations: (alloc@sid:3673@tid:[main]).text[?]; (alloc@sid:3509@tid:[main]).text[?]; (alloc@sid:3616@tid:[main]).text[?]; (alloc@sid:3624@tid:[main]).text[?]
    src/tcp.c:94   read; locks held: {}; thread: ; exp: & *local_if
    src/tcp.c:99   read; locks held: {}; thread: ; exp: (char const   *)local_if
    src/conf.c:394   free; locks held: {}; thread: [main]; exp: conf___0->interfaces
C037  5 locations: (alloc@sid:16703@tid:[main])[?].conf; (alloc@sid:16703@tid:[main])[?].size; (alloc@sid:16703@tid:[main])[?].speed; (alloc@sid:16703@tid:[main])[?].speed_start_time; (alloc@sid:16703@tid:[main])[?].url[?]
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:25   write; locks held: {}; thread: [main]; exp: & *a
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:26   write; locks held: {}; thread: [main]; exp: & *b
    src/text.c:361   free; locks held: {}; thread: [main]; exp: search
    src/text.c:376   free; locks held: {}; thread: [main]; exp: search
    src/conn.c:65   read; locks held: {}; thread: ; exp: set_url
    src/conn.c:68   read; locks held: {}; thread: ; exp: set_url
    src/conn.c:71   read; locks held: {}; thread: ; exp: set_url
    src/conn.c:74   read; locks held: {}; thread: ; exp: set_url
    src/conn.c:77   read; locks held: {}; thread: ; exp: set_url
    src/conn.c:80   read; locks held: {}; thread: ; exp: set_url
    src/search.c:264   read; locks held: {}; thread: [main]; exp: & (results + i___0)->speed
    src/search.c:291   read; locks held: {}; thread: ; exp: & results->conf
    src/search.c:292   read; locks held: {}; thread: ; exp: & results->size
    src/search.c:297   read; locks held: {}; thread: ; exp: & results->speed_start_time
    src/search.c:297   write; locks held: {}; thread: ; exp: & results->speed
    src/search.c:299   write; locks held: {}; thread: ; exp: & results->speed
    src/search.c:317   read; locks held: {}; thread: [main]; exp: & ((search_t *)a)->speed
    src/search.c:319   read; locks held: {}; thread: [main]; exp: & ((search_t *)a)->speed
    src/search.c:321   read; locks held: {}; thread: [main]; exp: & ((search_t *)a)->speed
    src/search.c:324   read; locks held: {}; thread: [main]; exp: & ((search_t *)a)->speed
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:24   read; locks held: {}; thread: [main]; exp: & *a
    /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:25   read; locks held: {}; thread: [main]; exp: & *b
    src/search.c:231   read; locks held: {}; thread: [main]; exp: & (results + i___0)->speed
    src/search.c:237   read; locks held: {}; thread: [main]; exp: & (results + i___0)->speed
    src/search.c:239   read; locks held: {}; thread: [main]; exp: & (results + i___0)->speed
    src/search.c:241   read; locks held: {}; thread: [main]; exp: & (results + i___0)->speed
    src/search.c:244   write; locks held: {}; thread: [main]; exp: & (results + i___0)->speed
    src/search.c:245   write; locks held: {}; thread: [main]; exp: & (results + i___0)->speed_start_time
    src/search.c:251   write; locks held: {}; thread: [main]; exp: & (results + i___0)->speed
    src/search.c:265   write; locks held: {}; thread: [main]; exp: & (results + i___0)->speed
    src/search.c:268   write; locks held: {}; thread: [main]; exp: & (results + i___0)->speed_start_time
    src/search.c:269   read; locks held: {}; thread: [main]; exp: & (results + i___0)->speed
    src/text.c:371   read; locks held: {}; thread: [main]; exp: & (search + i)->speed
C038  8 locations: (alloc@sid:1910@tid:[main])[?].http[?].auth[?]; (alloc@sid:1910@tid:[main])[?].http[?].proxy_auth[?]; (alloc@sid:1764@tid:[main])[?].http[?].auth[?]; (alloc@sid:1764@tid:[main])[?].http[?].proxy_auth[?]; (alloc@sid:2509@tid:[main])[?].http[?].auth[?]; (alloc@sid:2509@tid:[main])[?].http[?].proxy_auth[?] ...
    src/http.c:88   write; locks held: {}; thread: ; exp: & *tmp___0
    src/http.c:90   write; locks held: {}; thread: ; exp: & *tmp___2
    src/http.c:92   write; locks held: {}; thread: ; exp: & *tmp___3
    src/http.c:93   write; locks held: {}; thread: ; exp: & *tmp___4
    src/http.c:97   write; locks held: {}; thread: ; exp: & *tmp___6
    src/http.c:100   write; locks held: {}; thread: ; exp: & *tmp___7
    src/http.c:103   write; locks held: {}; thread: ; exp: & *tmp___8
    src/http.c:137   write; locks held: {}; thread: ; exp: & conn->auth[0]
    src/http.c:143   write; locks held: {}; thread: ; exp: & conn->proxy_auth[0]
    src/http.c:189   read; locks held: {}; thread: ; exp: & conn->auth[0]
    src/http.c:191   read; locks held: {}; thread: ; exp: & conn->proxy_auth[0]
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
C039  8 locations: (alloc@sid:1910@tid:[main])[?].http[?].port; (alloc@sid:1910@tid:[main])[?].http[?].proto; (alloc@sid:1764@tid:[main])[?].http[?].port; (alloc@sid:1764@tid:[main])[?].http[?].proto; (alloc@sid:2509@tid:[main])[?].http[?].port; (alloc@sid:2509@tid:[main])[?].http[?].proto ...
    src/http.c:171   read; locks held: {}; thread: ; exp: & conn->port
    src/http.c:181   read; locks held: {}; thread: ; exp: & conn->port
    src/http.c:116   write; locks held: {}; thread: ; exp: & conn->port
    src/http.c:117   write; locks held: {}; thread: ; exp: & conn->proto
    src/http.c:170   read; locks held: {}; thread: ; exp: & conn->proto
    src/http.c:175   read; locks held: {}; thread: ; exp: & conn->port
    src/http.c:185   read; locks held: {}; thread: ; exp: & conn->port
    src/axel.c:744   free; locks held: {}; thread: [main]; exp: axel->conn
C040  run
    src/text.c:601   write; locks held: {}; thread: ; exp: & run
    src/text.c:453   read; locks held: {}; thread: [main]; exp: & run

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
