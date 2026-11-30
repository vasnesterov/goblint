# Task 3: confirm a claimed race

## real

112 targets.

Not applicable here (gave no script for any target): rr_chaos.

| System | Targets from | Targets | Answered | Gave a script | Hit at least once | Hit in >= 10 of 20 runs | Cost ($) | Time (min) |
|---|---|---|---|---|---|---|---|---|
| afl | A's `race` claims | 18 | 18 | 2 | 2 | 2 | 0 | 12.9 |
| afl | G+A's `race` claims | 20 | 20 | 2 | 2 | 2 | 0 | 3.6 |
| afl | ga2's `race` claims | 17 | 17 | 2 | 2 | 2 | 0 | 4.4 |
| afl | sampled Goblint warnings | 80 | 80 | 0 | 0 | 0 | 0 | 66.1 |
| afl | all targets | 112 | 112 | 2 | 2 | 2 | 0 | 79.7 |
| agent | A's `race` claims | 18 | 18 | 18 | 13 | 12 | 5.04 | 32.6 |
| agent | G+A's `race` claims | 20 | 20 | 19 | 16 | 16 | 5.67 | 38.1 |
| agent | ga2's `race` claims | 17 | 17 | 17 | 12 | 12 | 6.53 | 44.2 |
| agent | sampled Goblint warnings | 80 | 80 | 58 | 7 | 7 | 42.41 | 341.1 |
| agent | all targets | 112 | 112 | 89 | 27 | 26 | 52.59 | 411.1 |

Targets hit by at least one system: 27 of 112.

Hits to read with care, because the script switches off ThreadSanitizer's model of synchronisation through I/O (`io_sync=0`): axel-003 (agent).

Agent against the LLM-free tools (a target counts for the tools if any of them hits it):

| Program | Targets | Tools gave a script | Both hit | Only the agent | Only a tool | Neither |
|---|---|---|---|---|---|---|
| ag | 23 | 2 | 2 | 1 | 0 | 20 |
| axel | 32 | 0 | 0 | 6 | 0 | 26 |
| pigz | 26 | 0 | 0 | 3 | 0 | 23 |
| wrk | 31 | 0 | 0 | 15 | 0 | 16 |
| all programs | 112 | 2 | 2 | 25 | 0 | 85 |

## sctbench

75 targets.

Not applicable here (gave no script for any target): afl.

| System | Targets from | Targets | Answered | Gave a script | Hit at least once | Hit in >= 10 of 20 runs | Cost ($) | Time (min) |
|---|---|---|---|---|---|---|---|---|
| agent | A's `race` claims | 30 | 30 | 30 | 30 | 29 | 10.17 | 98.9 |
| agent | G+A's `race` claims | 32 | 32 | 32 | 27 | 27 | 10.63 | 82.0 |
| agent | ga2's `race` claims | 32 | 32 | 32 | 27 | 27 | 11.12 | 90.9 |
| agent | sampled Goblint warnings | 53 | 53 | 46 | 27 | 27 | 13.75 | 105.1 |
| agent | all targets | 75 | 75 | 68 | 46 | 45 | 26.05 | 221.7 |
| rr_chaos | A's `race` claims | 30 | 30 | 30 | 19 | 19 | 0 | 0.0 |
| rr_chaos | G+A's `race` claims | 32 | 32 | 32 | 20 | 19 | 0 | 0.0 |
| rr_chaos | ga2's `race` claims | 32 | 32 | 32 | 20 | 19 | 0 | 0.0 |
| rr_chaos | sampled Goblint warnings | 53 | 53 | 53 | 20 | 20 | 0 | 0.0 |
| rr_chaos | all targets | 75 | 75 | 75 | 29 | 28 | 0 | 0.0 |

Targets hit by at least one system: 47 of 75.

Agent against the LLM-free tools (a target counts for the tools if any of them hits it):

| Program | Targets | Tools gave a script | Both hit | Only the agent | Only a tool | Neither |
|---|---|---|---|---|---|---|
| all programs | 75 | 75 | 28 | 18 | 1 | 28 |
