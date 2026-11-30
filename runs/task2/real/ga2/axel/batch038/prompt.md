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
C297  (struct X509_name_entry_st)
    src/ssl_verify.c:71   write; locks held: {}; thread: ; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   write; locks held: {}; thread: ; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   write; locks held: {}; thread: ; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   write; locks held: {}; thread: ; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   write; locks held: {}; thread: ; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   write; locks held: {}; thread: ; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   write; locks held: {}; thread: [main]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   read; locks held: {}; thread: ; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   read; locks held: {}; thread: ; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   read; locks held: {}; thread: ; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   read; locks held: {}; thread: ; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   read; locks held: {}; thread: ; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   read; locks held: {}; thread: ; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   read; locks held: {}; thread: [main]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   call; locks held: {}; thread: ; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   call; locks held: {}; thread: ; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   call; locks held: {}; thread: ; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   call; locks held: {}; thread: ; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   call; locks held: {}; thread: ; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   call; locks held: {}; thread: ; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   call; locks held: {}; thread: [main]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   call; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   call; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   spawn; locks held: {}; thread: ; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   spawn; locks held: {}; thread: ; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   spawn; locks held: {}; thread: ; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   spawn; locks held: {}; thread: ; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   spawn; locks held: {}; thread: ; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   spawn; locks held: {}; thread: ; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   spawn; locks held: {}; thread: [main]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   spawn; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (X509_NAME_ENTRY const   *)entry
    src/ssl_verify.c:71   spawn; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (X509_NAME_ENTRY const   *)entry
C298  (struct X509_name_st)
    src/ssl_verify.c:61   write; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   write; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   write; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   write; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   write; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   write; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   write; locks held: {}; thread: [main]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:67   write; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   write; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   write; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   write; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   write; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   write; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   write; locks held: {}; thread: [main]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:61   read; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   read; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   read; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   read; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   read; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   read; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   read; locks held: {}; thread: [main]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:67   read; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   read; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   read; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   read; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   read; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   read; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   read; locks held: {}; thread: [main]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:61   call; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   call; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   call; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   call; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   call; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   call; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   call; locks held: {}; thread: [main]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   call; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   call; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:67   call; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   call; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   call; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   call; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   call; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   call; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   call; locks held: {}; thread: [main]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   call; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   call; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   call; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:61   spawn; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   spawn; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   spawn; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   spawn; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   spawn; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   spawn; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   spawn; locks held: {}; thread: [main]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   spawn; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:61   spawn; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (X509_NAME const   *)tmp
    src/ssl_verify.c:67   spawn; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   spawn; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   spawn; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   spawn; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   spawn; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   spawn; locks held: {}; thread: ; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   spawn; locks held: {}; thread: [main]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   spawn; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   spawn; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (X509_NAME const   *)tmp___1
    src/ssl_verify.c:67   spawn; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: (X509_NAME const   *)tmp___1
C299  (struct __anonstruct_abuf_t_653462436).len
    src/abuf.c:67   write; locks held: {}; thread: ; exp: & abuf->len
    src/abuf.c:67   write; locks held: {}; thread: ; exp: & abuf->len
    src/abuf.c:67   write; locks held: {}; thread: [main]; exp: & abuf->len
    src/abuf.c:67   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & abuf->len
    src/abuf.c:67   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & abuf->len
    src/abuf.c:97   read; locks held: {}; thread: ; exp: & abuf->len
    src/abuf.c:97   read; locks held: {}; thread: ; exp: & abuf->len
    src/abuf.c:97   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & abuf->len
    src/abuf.c:97   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & abuf->len
    src/abuf.c:98   read; locks held: {}; thread: ; exp: & abuf->len
    src/abuf.c:98   read; locks held: {}; thread: ; exp: & abuf->len
    src/abuf.c:98   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & abuf->len
    src/abuf.c:98   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & abuf->len
    src/abuf.c:99   read; locks held: {}; thread: ; exp: & abuf->len
    src/abuf.c:99   read; locks held: {}; thread: ; exp: & abuf->len
    src/abuf.c:99   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & abuf->len
    src/abuf.c:99   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & abuf->len
C300  (struct __anonstruct_abuf_t_653462436).p
    src/abuf.c:66   write; locks held: {}; thread: ; exp: & abuf->p
    src/abuf.c:66   write; locks held: {}; thread: ; exp: & abuf->p
    src/abuf.c:66   write; locks held: {}; thread: [main]; exp: & abuf->p
    src/abuf.c:66   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & abuf->p
    src/abuf.c:66   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & abuf->p
    src/abuf.c:59   read; locks held: {}; thread: ; exp: & abuf->p
    src/abuf.c:59   read; locks held: {}; thread: ; exp: & abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & abuf->p
    src/abuf.c:59   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & abuf->p
    src/abuf.c:63   read; locks held: {}; thread: ; exp: & abuf->p
    src/abuf.c:63   read; locks held: {}; thread: ; exp: & abuf->p
    src/abuf.c:63   read; locks held: {}; thread: [main]; exp: & abuf->p
    src/abuf.c:63   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & abuf->p
    src/abuf.c:63   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & abuf->p
    src/abuf.c:97   read; locks held: {}; thread: ; exp: & abuf->p
    src/abuf.c:97   read; locks held: {}; thread: ; exp: & abuf->p
    src/abuf.c:97   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & abuf->p
    src/abuf.c:97   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & abuf->p
    src/abuf.c:103   read; locks held: {}; thread: ; exp: & abuf->p
    src/abuf.c:103   read; locks held: {}; thread: ; exp: & abuf->p
    src/abuf.c:103   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & abuf->p
    src/abuf.c:103   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & abuf->p
C301  (struct __anonstruct_conf_t_310201395).untrusted_host
    src/conn.c:451   write; locks held: {}; thread: ; exp: & (conn->conf)->untrusted_host
    src/conn.c:451   write; locks held: {}; thread: [main]; exp: & (conn->conf)->untrusted_host
    src/conn.c:451   write; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: & (conn->conf)->untrusted_host
    src/conn.c:322   read; locks held: {}; thread: ; exp: & (conn->conf)->untrusted_host
    src/conn.c:322   read; locks held: {}; thread: ; exp: & (conn->conf)->untrusted_host
    src/conn.c:322   read; locks held: {}; thread: ; exp: & (conn->conf)->untrusted_host
    src/conn.c:322   read; locks held: {}; thread: [main]; exp: & (conn->conf)->untrusted_host
    src/conn.c:322   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & (conn->conf)->untrusted_host
    src/conn.c:322   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & (conn->conf)->untrusted_host
    src/conn.c:322   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: & (conn->conf)->untrusted_host
    src/conn.c:443   read; locks held: {}; thread: ; exp: & (conn->conf)->untrusted_host
    src/conn.c:443   read; locks held: {}; thread: [main]; exp: & (conn->conf)->untrusted_host
    src/conn.c:443   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: & (conn->conf)->untrusted_host
    src/conf.c:408   read; locks held: {}; thread: ; exp: & conf___0->untrusted_host
    src/conf.c:408   read; locks held: {}; thread: ; exp: & conf___0->untrusted_host
    src/conf.c:408   read; locks held: {}; thread: [main]; exp: & conf___0->untrusted_host
    src/conf.c:408   read; locks held: {}; thread: [main]; exp: & conf___0->untrusted_host
    src/conf.c:408   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: & conf___0->untrusted_host
    src/conf.c:408   read; locks held: {}; thread: [main, search_speedtest@/src/axel/src/search.c:246:9-248:27]; exp: & conf___0->untrusted_host
C302  (struct __anonstruct_conn_t_973195086).currentbyte
    src/axel.c:348   write; locks held: {}; thread: [main]; exp: & (axel->conn + thread)->currentbyte
    src/axel.c:348   write; locks held: {}; thread: [main]; exp: & (axel->conn + thread)->currentbyte
    src/axel.c:487   write; locks held: {}; thread: [main]; exp: & (axel->conn + i)->currentbyte
    src/conn.c:301   read; locks held: {}; thread: ; exp: & conn->currentbyte
    src/conn.c:301   read; locks held: {}; thread: ; exp: & conn->currentbyte
    src/conn.c:301   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->currentbyte
    src/conn.c:301   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->currentbyte
    src/conn.c:302   read; locks held: {}; thread: ; exp: & conn->currentbyte
    src/conn.c:302   read; locks held: {}; thread: ; exp: & conn->currentbyte
    src/conn.c:302   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->currentbyte
    src/conn.c:302   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->currentbyte
    src/conn.c:313   read; locks held: {}; thread: ; exp: & conn->currentbyte
    src/conn.c:313   read; locks held: {}; thread: ; exp: & conn->currentbyte
    src/conn.c:313   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->currentbyte
    src/conn.c:313   read; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->currentbyte
C303  (struct __anonstruct_conn_t_973195086).enabled
    src/axel.c:776   write; locks held: {}; thread: ; exp: & conn->enabled
    src/axel.c:776   write; locks held: {}; thread: ; exp: & conn->enabled
    src/axel.c:776   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->enabled
    src/axel.c:776   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->enabled
    src/conn.c:227   write; locks held: {}; thread: ; exp: & conn->enabled
    src/conn.c:227   write; locks held: {}; thread: ; exp: & conn->enabled
    src/conn.c:227   write; locks held: {}; thread: [main]; exp: & conn->enabled
    src/conn.c:227   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->enabled
    src/conn.c:227   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->enabled
    src/axel.c:327   read; locks held: {}; thread: [main]; exp: & (axel->conn + thread)->enabled
    src/axel.c:327   read; locks held: {}; thread: [main]; exp: & (axel->conn + thread)->enabled
    src/axel.c:417   read; locks held: {}; thread: [main]; exp: & (axel->conn + i)->enabled
    src/axel.c:525   read; locks held: {}; thread: [main]; exp: & (axel->conn + i)->enabled
    src/axel.c:648   read; locks held: {}; thread: [main]; exp: & (axel->conn + i)->enabled
C304  (struct __anonstruct_conn_t_973195086).ftp[?].ftp_mode
    src/conn.c:253   write; locks held: {}; thread: ; exp: & conn->ftp[0].ftp_mode
    src/conn.c:253   write; locks held: {}; thread: ; exp: & conn->ftp[0].ftp_mode
    src/conn.c:253   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:389:8-391:29]; exp: & conn->ftp[0].ftp_mode
    src/conn.c:253   write; locks held: {}; thread: [main, setup_thread@/src/axel/src/axel.c:543:9-545:44]; exp: & conn->ftp[0].ftp_mode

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
