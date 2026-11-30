# Task: make a claimed data race happen

A data race has been claimed in the C program `prog`. Your goal is a bash test script, `./test.sh` in your
current directory, that makes ThreadSanitizer (TSan) report this race when the script runs the program.

## The claim
Memory location: `(alloc@sid:811@tid:[main])[?]`
Access lines (file relative to the source root, line):
- prog.c:132
- prog.c:132
- prog.c:132
- prog.c:132
- prog.c:134
- prog.c:134
- prog.c:134
- prog.c:134
- prog.c:370
- prog.c:370
- prog.c:370
- prog.c:370
- prog.c:385
- prog.c:385
- prog.c:385
- prog.c:385
- prog.c:393
- prog.c:393
- prog.c:393
- prog.c:393
- prog.c:401
- prog.c:401
- prog.c:401
- prog.c:401
- prog.c:408
- prog.c:408
- prog.c:408
- prog.c:408
- prog.c:418
- prog.c:418
- prog.c:418
- prog.c:418
- /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:25
- /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:26
- prog.c:132
- prog.c:132
- prog.c:132
- prog.c:132
- prog.c:134
- prog.c:134
- prog.c:134
- prog.c:134
- prog.c:370
- prog.c:370
- prog.c:370
- prog.c:370
- prog.c:385
- prog.c:385
- prog.c:385
- prog.c:385
- prog.c:393
- prog.c:393
- prog.c:393
- prog.c:393
- prog.c:401
- prog.c:401
- prog.c:401
- prog.c:401
- prog.c:408
- prog.c:408
- prog.c:408
- prog.c:408
- prog.c:418
- prog.c:418
- prog.c:418
- prog.c:418
- prog.c:511
- prog.c:511
- prog.c:517
- prog.c:517
- prog.c:646
- prog.c:646
- prog.c:647
- prog.c:647
- /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:24
- /opt/goblint/analyzer/share/goblint/lib/stub/src/stdlib.c:25
A run **hits** the target when TSan reports a data race whose two accesses both lie on these lines (the first
frame of each access that is in the program's own source). The two accesses may be on the same line.

## What you have
- The source, read-only: `/repo/data/sctbench/items/s31/src`. Read it with your file tools.
- `./sbx '<command>'` runs a shell command in the test sandbox (a Linux container: no network but loopback
  works, 2 GB of memory, 300 s limit). Your current directory is mounted at `/work` and is the working
  directory there. `$BIN` is the TSan build of the program and `$PLAIN` is the normal build; the source is at `/src/s31`.
  TSan needs address-space randomisation off: run instrumented binaries as `setarch -R "$BIN" ...`.
  Tools inside: bash, coreutils, grep, sed, gzip, xz, python3, busybox (including `busybox httpd`), gcc, git,
  and `rr`: `rr record --chaos "$BIN" ...` runs the program under randomised thread schedules (set
  `_RR_TRACE_DIR` to a directory you can write, and delete it afterwards). Commands run as root there.
- The program is normally run as `"$BIN" -n 32 -f 4 -h 3 -v`.
- `./check` runs `./test.sh` 5 times in a fresh sandbox and prints the races TSan saw, marking those on
  the target. The final check is the same with 20 runs.
- You can create and edit files in your current directory.

## Contract for ./test.sh
- Each run starts in an empty writable directory with `$BIN` set, and must create every input it needs (files,
  directories, a local server). No network. 15 s per run. Randomisation is already off inside the
  check, so call `"$BIN" ...` directly.
- It may choose inputs, command-line options, environment variables and thread counts, may run the program
  several times, and may run it under a scheduling tool. It must run the given `$BIN` unchanged: do not
  recompile, patch or replace the program.
- Other races do not hurt. More hits out of 20 is better; one hit already proves the race.

## Limits and advice
You have 30 minutes of wall-clock time; the session is killed at the limit. Write a first `./test.sh`
early, run `./check`, then improve. Keep your best version in `./test.sh` at all times. Stop as soon as `./check`
reports hits in most runs. If you become convinced that the claimed race cannot happen, stop and say so:
that is a useful answer too.
