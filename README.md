# Goblint versus a Goblint-guided LLM agent for C data races

Artifact of a CS6215 course project (NUS, Fall 2026). It compares three ways of finding data races in C
programs: Goblint alone, an LLM agent alone, and an agent that works together with Goblint. The report is
[report/report.pdf](report/report.pdf).

## Contents

| Path | What it holds |
|---|---|
| `bench/` | fetches and builds the benchmarks; `bench/workloads/` are small test scripts for the real programs |
| `docker/` | Dockerfiles: Goblint v2.9.0 (pinned by digest), the build and test sandbox, the tools sandbox (AFL++, rr) |
| `lib/` | shared code: Docker runs, agent sessions, Goblint driver, ThreadSanitizer runs, report matching |
| `systems/` | the systems under test and their prompts (`systems/prompts/`) |
| `tasks/` | runners and checkers for the three tasks |
| `data/` | the prepared inputs given to every system, and the ground truth the checkers use |
| `runs/` | every answer, prompt and agent transcript of the reported experiments |
| `results/` | the tables the checkers write |
| `report/` | the report source; `report/build.sh` builds the PDF |

System names in the code and in the report:

| Code | Report | |
|---|---|---|
| `g` | G | Goblint alone |
| `a` | A | the agent alone |
| `ga` | G+A | simple design: the agent judges Goblint's warnings |
| `gao` | G+A open | Task 1 only: `no race` allowed without a Goblint proof |
| `ga2` | G+A refine | first refines Goblint's settings |
| `ga3` | G+A group | refines, then judges grouped warnings |
| `agc` | A+G check | the agent answers, Goblint checks |

## Requirements

- Linux, Docker, Python 3.10+, git; about 10 GB of disk.
- Network access to github.com, gitlab.com, ghcr.io and the Ubuntu package archives, for the image builds and
  about 1.4 GB of benchmark downloads.
- For the agent systems: [Claude Code](https://claude.com/claude-code) 2.1 or later, and a subscription token,
  either in `CLAUDE_CODE_OAUTH_TOKEN` or in a file named by `RACE_TOKEN_FILE`. The model is `claude-opus-5-5`
  at effort `high` (`RACE_MODEL`, `RACE_EFFORT`).
- For the report: `latexmk` and TeX Live with the `acmart` class.

## Rebuild the tables from the saved runs

No Docker, Goblint or model is needed:

```bash
tasks/check1.py     # -> results/task1.md
tasks/check3.py     # -> results/task3.md
tasks/check2.py     # -> results/task2.md (uses the races found in Task 3 as ground truth)
```

## Run everything again

Agent runs take hours and cost model usage; Goblint and the test runs need only machine time.

- The runners in `tasks/` skip jobs that already have an answer. To repeat some, pass `--force`, with `--only
  id1,id2` to pick items. To repeat everything, move `runs/` away first; then run the systems in the order below,
  because `ga`, `ga2`, `ga3` and `agc` build on saved runs of `g` and `a`.
- The runners take `--jobs N`. `bench/real.sh` takes `JOBS=N` in the environment instead, and `FORCE=1` to
  rebuild.
- A download that hangs or fails can simply be run again: every `bench/` script continues where it stopped.

```bash
# 1. Images and benchmarks
bench/images.sh                    # Docker images (builds AFL++; about 15 minutes)
bench/svcomp.py --sample 100       # Task 1 inputs: a seeded sample of SV-COMP NoDataRace (--all for all 1,227)
bench/real.sh                      # ag, pigz, axel, wrk at pinned commits: normal and ThreadSanitizer builds
bench/sctbench.py                  # the 31 single-file programs of SCTBench
bench/tsan_truth.py                # races ThreadSanitizer sees in plain test runs

# 2. Task 1: judge a program
tasks/run.py task1 --systems g
tasks/run.py task1 --systems a,ga,gao
tasks/run.py task1 --systems 'a#2,a#3,ga#2,ga#3'    # repeated runs, for the stability table
tasks/check1.py

# 3. Task 2: find the races
tasks/run.py task2 --systems g
tasks/run.py task2 --systems a,ga,ga2,ga3
tasks/run.py task2 --systems agc                    # reuses the saved runs of a and ga3
tasks/check2.py

# 4. Task 3: confirm claimed races with tests
tasks/targets.py                                    # fixes the targets from the Task 2 answers
tasks/run3.py --systems agent,rr_chaos,afl
tasks/check3.py
tasks/check2.py                                     # again, with the races Task 3 confirmed

# 5. Report
report/build.sh
```

## Notes

- **Shared machines.** Jobs wait while free memory is below 5 GB (`RACE_MIN_AVAIL_GB`) or CPU pressure is
  above 35% (`RACE_MAX_PRESSURE`).
- **Sandbox.** ThreadSanitizer needs address-space randomisation off, and `rr` needs performance counters. Test
  scripts therefore run in containers with `seccomp=unconfined`; Task 3 scripts run as root inside their
  container with the capabilities `PERFMON` and `SYS_PTRACE`, without network.
- **Hand labels.** `results/task2-to-label.json` lists the Task 2 items that still need a human label. Put labels
  in `labels/<bench>/<item>.json` as `[{"accesses": [two access lines], "label": "race" | "no race"}]` and run
  `tasks/check2.py` again.
- **What the saved runs leave out.** Raw ThreadSanitizer logs and build products are not in the repository. For
  each checked Task 3 answer, `races.json` records what ThreadSanitizer reported in each run.
  In the saved prompts the absolute path of the project directory is written as `/repo`; the transcripts are
  unchanged.
- **Benchmark material.** `data/` contains processed copies of programs from
  [sv-benchmarks](https://gitlab.com/sosy-lab/benchmarking/sv-benchmarks) and
  [SCTBench](https://github.com/mc-imperial/sctbench); they remain under their original licenses.
- **Ground truth is for checkers only.** Never give a system `data/svcomp/truth.json`, `data/*/truth/`,
  `data/sctbench/names.json` or the original benchmark names.
