# Task: can this C program have a data race?

The program is the file `task.i` in your current directory (12256 lines). It is one self-contained C program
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
output of level 1, the most precise one that finished:

```
SV-COMP result: unknown
Memory locations: 181 safe, 0 vulnerable, 9 unsafe
Memory location (alloc@sid:2696@tid:[main, ldv_insmod_5@/in/task.i:6008:3-6009:41, ldv_pci_scenario_3@/in/task.i:6057:3-6058:41]).mcam.buffer_mode:
  write task.i:5706  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:6008:3-6009:41, ldv_pci_scenario_3@/in/task.i:6057:3-6058:41]  (& mcam->buffer_mode)
Memory location (alloc@sid:2696@tid:[main, ldv_insmod_5@/in/task.i:6008:3-6009:41, ldv_pci_scenario_3@/in/task.i:6057:3-6058:41]).mcam.frame_state.frames:
  write task.i:9298  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:6008:3-6009:41, ldv_partially_ordered_scenario_4@/in/task.i:5970:3-5971:41]  (& cam->frame_state.frames)
Memory location (alloc@sid:2696@tid:[main, ldv_insmod_5@/in/task.i:6008:3-6009:41, ldv_pci_scenario_3@/in/task.i:6057:3-6058:41]).mcam.nbufs:
  write task.i:7606  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:6008:3-6009:41, ldv_pci_scenario_3@/in/task.i:6057:3-6058:41]  (& cam->nbufs)
Memory location (alloc@sid:2696@tid:[main, ldv_insmod_5@/in/task.i:6008:3-6009:41, ldv_pci_scenario_3@/in/task.i:6057:3-6058:41]).mcam.regs:
  write task.i:5717  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:6008:3-6009:41, ldv_pci_scenario_3@/in/task.i:6057:3-6058:41]  (& mcam->regs)
Memory location (alloc@sid:2696@tid:[main, ldv_insmod_5@/in/task.i:6008:3-6009:41, ldv_pci_scenario_3@/in/task.i:6057:3-6058:41]).mcam.state:
Memory location (alloc@sid:2696@tid:[main, ldv_insmod_5@/in/task.i:6008:3-6009:41, ldv_pci_scenario_3@/in/task.i:6057:3-6058:41]).registered:
Memory location alloc_bufs_at_read:
  write task.i:6160  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:6008:3-6009:41]  (& alloc_bufs_at_read)
Memory location (alloc@sid:473@tid:[main, ldv_insmod_5@/in/task.i:6008:3-6009:41, ldv_pci_scenario_3@/in/task.i:6057:3-6058:41]).arg2:
  write task.i:6038  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:6008:3-6009:41, ldv_pci_scenario_3@/in/task.i:6057:3-6058:41]  (& cf_arg_2->arg2)
  read  task.i:6230  locks held: {}  thread:   (& data->arg2)
  read  task.i:6230  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:6008:3-6009:41, ldv_pci_scenario_3@/in/task.i:6057:3-6058:41, ldv_interrupt_scenario_2@/in/task.i:6040:3-6041:41]  (& data->arg2)
Memory location (alloc@sid:473@tid:[main, ldv_insmod_5@/in/task.i:6008:3-6009:41, ldv_pci_scenario_3@/in/task.i:6057:3-6058:41]).arg3:
  write task.i:6039  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:6008:3-6009:41, ldv_pci_scenario_3@/in/task.i:6057:3-6058:41]  (& cf_arg_2->arg3)
  read  task.i:6231  locks held: {}  thread:   (& data->arg3)
  read  task.i:6231  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:6008:3-6009:41, ldv_pci_scenario_3@/in/task.i:6057:3-6058:41, ldv_interrupt_scenario_2@/in/task.i:6040:3-6041:41]  (& data->arg3)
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


