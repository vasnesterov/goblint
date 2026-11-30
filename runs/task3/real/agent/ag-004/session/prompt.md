# Task: make a claimed data race happen

A data race has been claimed in the C program `ag`. Your goal is a bash test script, `./test.sh` in your
current directory, that makes ThreadSanitizer (TSan) report this race when the script runs the program.

## The claim
Memory location: `(alloc@sid:4760)[?].end`
Access lines (file relative to the source root, line):
- /usr/include/x86_64-linux-gnu/bits/stdio.h:120
- /usr/include/x86_64-linux-gnu/bits/stdio2.h:218
- /usr/include/x86_64-linux-gnu/bits/stdio.h:120
- /usr/include/x86_64-linux-gnu/bits/stdio2.h:218
- /usr/include/x86_64-linux-gnu/bits/stdio2.h:218
- /usr/include/x86_64-linux-gnu/bits/stdio2.h:218
- src/print.c:75
- src/print.c:75
- src/search.c:103
- src/search.c:129
- src/search.c:161
- src/util.c:262
- src/util.c:278
- src/util.c:286
- src/ignore.c:175
- src/ignore.c:217
- src/ignore.c:233
- src/ignore.c:240
- src/ignore.c:246
- src/ignore.c:248
- src/ignore.c:250
- src/ignore.c:255
- src/ignore.c:259
- src/ignore.c:260
- src/ignore.c:264
- src/ignore.c:269
- src/ignore.c:270
- src/ignore.c:274
- src/ignore.c:278
- src/ignore.c:279
- src/ignore.c:283
- src/ignore.c:353
- src/print.c:60
- src/print.c:61
- src/print.c:72
- src/print.c:72
- src/print.c:73
- src/print.c:73
- src/print.c:195
- src/print.c:200
- src/print.c:207
- src/print.c:229
- src/print.c:254
- src/options.c:777
- src/options.c:782
- src/options.c:813
- src/search.c:104
- src/util.c:64
- src/util.c:273
- src/util.c:301
- src/util.c:431
- src/print.c:64
- src/options.c:724
- src/util.c:66
- /usr/include/x86_64-linux-gnu/bits/stdio2.h:296
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79
- src/ignore.c:165
- src/ignore.c:167
- src/options.c:710
- src/options.c:831
- src/options.c:832
- src/lang.c:170
- src/lang.c:178
- src/lang.c:179
- src/lang.c:180
- /usr/include/x86_64-linux-gnu/bits/stdio2.h:291
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79
- src/ignore.c:162
- src/ignore.c:165
- src/util.c:32
- src/util.c:254
- src/util.c:320
- src/options.c:636
- src/options.c:712
- src/search.c:220
- src/util.c:32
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
