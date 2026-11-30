# Task: can this C program have a data race?

The program is the file `task.i` in your current directory (7111 lines). It is one self-contained C program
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
Memory locations: 147 safe, 0 vulnerable, 20 unsafe
Memory location (alloc@sid:1610@tid:[main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]).rx_dma_complete.done:
  write task.i:2807  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& x->done)
Memory location (alloc@sid:1610@tid:[main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]).tx_dma_complete.done:
  write task.i:2807  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& x->done)
Memory location (alloc@sid:1610@tid:[main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]).xfer_completion.done:
  write task.i:2807  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& x->done)
Memory location (struct tegra_slink_data).base:
  write task.i:4654  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& tspi->base)
  read  task.i:3347  locks held: {}  thread:   (& tspi->base)
  read  task.i:3347  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41, ldv_interrupt_scenario_2@/in/task.i:5075:3-5076:41]  (& tspi->base)
  read  task.i:3357  locks held: {}  thread:   (& tspi->base)
  read  task.i:3357  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41, ldv_interrupt_scenario_2@/in/task.i:5075:3-5076:41]  (& tspi->base)
  read  task.i:3361  locks held: {}  thread:   (& tspi->base)
  read  task.i:3361  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41, ldv_interrupt_scenario_2@/in/task.i:5075:3-5076:41]  (& tspi->base)
Memory location (struct tegra_slink_data).dma_buf_size:
  write task.i:4708  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& tspi->dma_buf_size)
Memory location (struct tegra_slink_data).is_curr_dma_xfer:
  read  task.i:4497  locks held: {}  thread:   (& tspi->is_curr_dma_xfer)
  read  task.i:4497  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41, ldv_interrupt_scenario_2@/in/task.i:5075:3-5076:41]  (& tspi->is_curr_dma_xfer)
Memory location (struct tegra_slink_data).max_buf_size:
  write task.i:4707  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& tspi->max_buf_size)
  write task.i:4723  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& tspi->max_buf_size)
Memory location (struct tegra_slink_data).rst:
  write task.i:4694  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& tspi->rst)
Memory location (struct tegra_slink_data).rx_dma_buf:
  write task.i:4032  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& tspi->rx_dma_buf)
  write task.i:4060  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& tspi->rx_dma_buf)
  write task.i:4060  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& tspi->rx_dma_buf)
Memory location (struct tegra_slink_data).rx_dma_chan:
  write task.i:4031  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& tspi->rx_dma_chan)
  write task.i:4059  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& tspi->rx_dma_chan)
  write task.i:4059  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& tspi->rx_dma_chan)
  read  task.i:4416  locks held: {}  thread:   (& tspi->rx_dma_chan)
  read  task.i:4416  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41, ldv_interrupt_scenario_2@/in/task.i:5075:3-5076:41]  (& tspi->rx_dma_chan)
  read  task.i:4427  locks held: {}  thread:   (& tspi->rx_dma_chan)
  read  task.i:4427  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41, ldv_interrupt_scenario_2@/in/task.i:5075:3-5076:41]  (& tspi->rx_dma_chan)
Memory location (struct tegra_slink_data).rx_dma_phys:
  write task.i:4033  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& tspi->rx_dma_phys)
Memory location (struct tegra_slink_data).rx_status:
  write task.i:4523  locks held: {}  thread:   (& tspi->rx_status)
  write task.i:4523  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41, ldv_interrupt_scenario_2@/in/task.i:5075:3-5076:41]  (& tspi->rx_status)
  read  task.i:4414  locks held: {}  thread:   (& tspi->rx_status)
  read  task.i:4414  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41, ldv_interrupt_scenario_2@/in/task.i:5075:3-5076:41]  (& tspi->rx_status)
Memory location (struct tegra_slink_data).status_reg:
  write task.i:4516  locks held: {}  thread:   (& tspi->status_reg)
  write task.i:4516  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41, ldv_interrupt_scenario_2@/in/task.i:5075:3-5076:41]  (& tspi->status_reg)
  read  task.i:4519  locks held: {}  thread:   (& tspi->status_reg)
  read  task.i:4519  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41, ldv_interrupt_scenario_2@/in/task.i:5075:3-5076:41]  (& tspi->status_reg)
  read  task.i:4523  locks held: {}  thread:   (& tspi->status_reg)
  read  task.i:4523  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41, ldv_interrupt_scenario_2@/in/task.i:5075:3-5076:41]  (& tspi->status_reg)
Memory location (struct tegra_slink_data).tx_dma_buf:
  write task.i:4036  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& tspi->tx_dma_buf)
  write task.i:4065  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& tspi->tx_dma_buf)
  write task.i:4065  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& tspi->tx_dma_buf)
Memory location (struct tegra_slink_data).tx_dma_chan:
  write task.i:4035  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& tspi->tx_dma_chan)
  write task.i:4066  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& tspi->tx_dma_chan)
  write task.i:4066  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& tspi->tx_dma_chan)
  read  task.i:4393  locks held: {}  thread:   (& tspi->tx_dma_chan)
  read  task.i:4393  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41, ldv_interrupt_scenario_2@/in/task.i:5075:3-5076:41]  (& tspi->tx_dma_chan)
  read  task.i:4404  locks held: {}  thread:   (& tspi->tx_dma_chan)
  read  task.i:4404  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41, ldv_interrupt_scenario_2@/in/task.i:5075:3-5076:41]  (& tspi->tx_dma_chan)
Memory location (struct tegra_slink_data).tx_dma_phys:
  write task.i:4037  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& tspi->tx_dma_phys)
Memory location (struct tegra_slink_data).tx_status:
  write task.i:4519  locks held: {}  thread:   (& tspi->tx_status)
  write task.i:4519  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41, ldv_interrupt_scenario_2@/in/task.i:5075:3-5076:41]  (& tspi->tx_status)
  read  task.i:4391  locks held: {}  thread:   (& tspi->tx_status)
  read  task.i:4391  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41, ldv_interrupt_scenario_2@/in/task.i:5075:3-5076:41]  (& tspi->tx_status)
Memory location (alloc@sid:1624@tid:[main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]).arg2:
  write task.i:5073  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& cf_arg_2->arg2)
  read  task.i:5274  locks held: {}  thread:   (& data->arg2)
  read  task.i:5274  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41, ldv_interrupt_scenario_2@/in/task.i:5075:3-5076:41]  (& data->arg2)
Memory location (alloc@sid:1624@tid:[main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]).arg3:
  write task.i:5074  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& cf_arg_2->arg3)
  read  task.i:5275  locks held: {}  thread:   (& data->arg3)
  read  task.i:5275  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41, ldv_interrupt_scenario_2@/in/task.i:5075:3-5076:41]  (& data->arg3)
Memory location (struct completion).done:
  write task.i:2807  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& x->done)
  write task.i:2807  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& x->done)
  write task.i:2807  locks held: {}  thread: [main, ldv_insmod_5@/in/task.i:5043:3-5044:41, ldv_platform_instance_3@/in/task.i:5119:3-5120:41]  (& x->done)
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


