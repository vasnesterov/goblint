# Task: make a claimed data race happen

A data race has been claimed in the C program `ag`. Your goal is a bash test script, `./test.sh` in your
current directory, that makes ThreadSanitizer (TSan) report this race when the script runs the program.

## The claim
Memory location: `(alloc@sid:4753).hh.hh_prev`
Access lines (file relative to the source root, line):
- /usr/include/x86_64-linux-gnu/bits/stdlib.h:42
- /usr/include/x86_64-linux-gnu/bits/stdlib.h:48
- /usr/include/x86_64-linux-gnu/bits/stdlib.h:42
- /usr/include/x86_64-linux-gnu/bits/stdlib.h:48
- /usr/include/x86_64-linux-gnu/bits/stdlib.h:42
- /usr/include/x86_64-linux-gnu/bits/stdlib.h:48
- /usr/include/x86_64-linux-gnu/bits/stdlib.h:42
- /usr/include/x86_64-linux-gnu/bits/stdlib.h:48
- src/search.c:500
- src/search.c:500
- src/search.c:500
- src/search.c:521
- src/search.c:117
- src/search.c:521
- src/search.c:521
- src/search.c:521
- src/util.c:49
- src/util.c:349
- src/decompress.c:262
- src/decompress.c:270
- src/ignore.c:96
- src/search.c:435
- src/search.c:468
- src/main.c:237
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79
- /usr/include/x86_64-linux-gnu/bits/unistd.h:38
- src/search.c:500
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:59
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79
- /usr/include/x86_64-linux-gnu/bits/stdlib.h:39
- /usr/include/x86_64-linux-gnu/bits/unistd.h:38
- src/options.c:382
- src/search.c:500
- src/search.c:500
- src/util.c:32
- src/util.c:320
- src/util.c:349
- src/ignore.c:96
- src/options.c:632
- src/options.c:634
- src/options.c:636
- src/options.c:638
- src/search.c:220
- src/util.c:32
- src/main.c:234
- src/main.c:235
A run **hits** the target when TSan reports a data race whose two accesses both lie on these lines (the first
frame of each access that is in the program's own source). The two accesses may be on the same line.

## What you have
- The source, read-only: `/repo/third_party/real/ag`. Read it with your file tools.
- `./sbx '<command>'` runs a shell command in the test sandbox (a Linux container: no network but loopback
  works, 2 GB of memory, 300 s limit). Your current directory is mounted at `/work` and is the working
  directory there. `$BIN` is the TSan build of the program and `$PLAIN` is the normal build; the source is at `/src/ag`.
  TSan needs address-space randomisation off: run instrumented binaries as `setarch -R "$BIN" ...`.
  Tools inside: bash, coreutils, grep, sed, gzip, xz, python3, busybox (including `busybox httpd`), gcc, git,
  and `rr`: `rr record --chaos "$BIN" ...` runs the program under randomised thread schedules (set
  `_RR_TRACE_DIR` to a directory you can write, and delete it afterwards). Commands run as root there.
- `./check` runs `./test.sh` 5 times in a fresh sandbox and prints the races TSan saw, marking those on
  the target. The final check is the same with 20 runs.
- You can create and edit files in your current directory.

## Contract for ./test.sh
- Each run starts in an empty writable directory with `$BIN` set, and must create every input it needs (files,
  directories, a local server). No network. 60 s per run. Randomisation is already off inside the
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
