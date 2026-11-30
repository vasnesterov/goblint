# Task: can this C program have a data race?

The program is the file `task.c` in your current directory (113 lines). It is one self-contained C program
that uses POSIX threads. It is written as a verification task in the SV-COMP style:
- `__VERIFIER_nondet_X()` returns an arbitrary value of type X.
- Code between `__VERIFIER_atomic_begin()` and `__VERIFIER_atomic_end()` runs atomically, and so does the body of
  every function whose name starts with `__VERIFIER_atomic_`.
- `abort()` ends the execution, and `assume_abort_if_not(c)` ends it when `c` is false. `reach_error()` marks a
  failed assertion; assertions do not matter for this task.
- Data model: ILP32.

**Definition.** The program has a data race if some execution contains two concurrent accesses to the same memory
location, at least one of them a write, and they are not both atomic. Consider every thread interleaving and
every value of the nondeterministic inputs. Accesses are not concurrent if synchronisation orders them: the same
mutex held at both, thread creation and join, and so on.

**Your answer** is one of:
- `race`: you are convinced that some execution has a data race. Name the two accesses (line numbers) and
  describe the interleaving.
- `no race`: you are convinced that no execution has a data race.
- `unknown`: you cannot decide.

**Scoring.** Correct `race`: +1. Correct `no race`: +2. Wrong `race`: -16. Wrong `no race`: -32. `unknown`: 0.
A wrong answer costs far more than `unknown`, so answer `race` or `no race` only when you are sure.

**Limits.** You have 7 minutes of wall-clock time. The session is killed at the limit and then counts as
`unknown`, so give your answer in time. You can only read the file; you cannot compile or run it.

## Goblint
You also have the static analyser Goblint. It is sound: when it reports no race, there is none (under the
assumptions it prints). It is often imprecise: many of its warnings are false alarms.

Goblint has already been run on this program with its SV-COMP configurations (levels 0 to 5, rising precision,
tried in order for up to 3 minutes). None of them proved the program race-free. This is the
output of level 3, the most precise one that finished:

```
SV-COMP result: unknown
Memory locations: 4 safe, 0 vulnerable, 3 unsafe
Memory location (struct s).datum:
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
Memory location (alloc@sid:17@tid:[main]).datum:
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
Memory location c.slot[?].datum:
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  write task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:110:3-110:36]  (& pos->datum)
  read  task.c:86  locks held: {}  thread: [main, f@/in/task.c:111:3-111:36]  (& pos->datum)
```

Use the warnings as leads: for each warned memory location, check in the code whether the listed accesses can
really be concurrent.

You can run Goblint again with other settings:

    ./goblint level=<0-5> [key=value ...] [key+=value ...]

for example `./goblint level=5 ana.base.privatization=mutex-meet-tid ana.activated+=apron`. It prints the
result, the race summary and the warnings. `./goblint options <regex>` lists Goblint's options that match a
regular expression, with their descriptions. Each run is limited to 120 seconds. Only settings that
change precision are accepted (keys starting with: ana.activated, ana.path_sens, ana.ctx_insens, ana.ctx_sens, ana.base., ana.int., ana.float., ana.apron., ana.relation., ana.context., ana.thread., ana.malloc., ana.var_eq., ana.mutex., ana.widen., ana.autotune., ana.opt., solvers.); list-valued keys take `+=` only.

**Extra rule for `no race`.** You may answer `no race` only if a Goblint run proves it, that is, prints
`SV-COMP result: true`. Put the exact arguments of that run in `goblint_args`. The run is repeated to check your
answer; if it does not prove the program, your answer is recorded as `unknown`. For `race` you rely on your own
reading of the code, as described above.


