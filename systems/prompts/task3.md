# Task: make a claimed data race happen

A data race has been claimed in the C program `{binary}`. Your goal is a bash test script, `./test.sh` in your
current directory, that makes ThreadSanitizer (TSan) report this race when the script runs the program.

## The claim
Memory location: `{location}`
Access lines (file relative to the source root, line):
{accesses}
A run **hits** the target when TSan reports a data race whose two accesses both lie on these lines (the first
frame of each access that is in the program's own source). The two accesses may be on the same line.

## What you have
- The source, read-only: `{src}`. Read it with your file tools.
- `./sbx '<command>'` runs a shell command in the test sandbox (a Linux container: no network but loopback
  works, 2 GB of memory, {sbx_seconds} s limit). Your current directory is mounted at `/work` and is the working
  directory there. `$BIN` is the TSan build of the program{plain_note}; the source is at `{mount}`.
  TSan needs address-space randomisation off: run instrumented binaries as `setarch -R "$BIN" ...`.
  Tools inside: bash, coreutils, grep, sed, gzip, xz, python3, busybox (including `busybox httpd`), gcc, git,
  and `rr`: `rr record --chaos "$BIN" ...` runs the program under randomised thread schedules (set
  `_RR_TRACE_DIR` to a directory you can write, and delete it afterwards). Commands run as root there.
{run_note}- `./check` runs `./test.sh` {check_runs} times in a fresh sandbox and prints the races TSan saw, marking those on
  the target. The final check is the same with {runs} runs.
- You can create and edit files in your current directory.

## Contract for ./test.sh
- Each run starts in an empty writable directory with `$BIN` set, and must create every input it needs (files,
  directories, a local server). No network. {run_timeout} s per run. Randomisation is already off inside the
  check, so call `"$BIN" ...` directly.
- It may choose inputs, command-line options, environment variables and thread counts, may run the program
  several times, and may run it under a scheduling tool. It must run the given `$BIN` unchanged: do not
  recompile, patch or replace the program.
- Other races do not hurt. More hits out of {runs} is better; one hit already proves the race.

## Limits and advice
You have {minutes} minutes of wall-clock time; the session is killed at the limit. Write a first `./test.sh`
early, run `./check`, then improve. Keep your best version in `./test.sh` at all times. Stop as soon as `./check`
reports hits in most runs. If you become convinced that the claimed race cannot happen, stop and say so:
that is a useful answer too.
