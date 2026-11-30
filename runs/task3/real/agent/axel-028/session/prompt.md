# Task: make a claimed data race happen

A data race has been claimed in the C program `axel`. Your goal is a bash test script, `./test.sh` in your
current directory, that makes ThreadSanitizer (TSan) report this race when the script runs the program.

## The claim
Memory location: `(alloc@sid:3939@tid:[main])[?]`
Access lines (file relative to the source root, line):
- src/tcp.c:203
- src/tcp.c:203
- src/tcp.c:203
- src/tcp.c:203
- src/tcp.c:203
- src/tcp.c:203
- src/tcp.c:203
- src/ssl.c:99
- src/ssl.c:99
- src/ssl.c:99
- src/ssl.c:99
- src/tcp.c:203
- src/tcp.c:203
- src/tcp.c:203
- src/tcp.c:203
- src/tcp.c:203
- src/tcp.c:203
- src/tcp.c:203
- src/ssl.c:99
- src/ssl.c:99
- src/ssl.c:99
- src/ssl.c:99
- src/tcp.c:203
- src/tcp.c:203
- src/tcp.c:203
- src/tcp.c:203
- src/tcp.c:203
- src/tcp.c:203
- src/tcp.c:203
- src/ssl.c:99
- src/ssl.c:99
- src/ssl.c:99
- src/ssl.c:99
- src/tcp.c:203
- src/tcp.c:203
- src/tcp.c:203
- src/tcp.c:203
- src/tcp.c:203
- src/tcp.c:203
- src/tcp.c:203
- src/ssl.c:99
- src/ssl.c:99
- src/ssl.c:99
- src/ssl.c:99
- /usr/include/x86_64-linux-gnu/bits/unistd.h:38
- /usr/include/x86_64-linux-gnu/bits/unistd.h:38
- /usr/include/x86_64-linux-gnu/bits/unistd.h:38
- /usr/include/x86_64-linux-gnu/bits/unistd.h:38
- /usr/include/x86_64-linux-gnu/bits/unistd.h:38
- /usr/include/x86_64-linux-gnu/bits/unistd.h:38
- /usr/include/x86_64-linux-gnu/bits/unistd.h:38
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29
- src/ftp.c:334
- src/ftp.c:334
- src/ftp.c:334
- src/ftp.c:334
- src/ftp.c:334
- src/ftp.c:363
- src/ftp.c:363
- src/ftp.c:363
- src/ftp.c:363
- src/ftp.c:363
- /usr/include/x86_64-linux-gnu/bits/stdio2.h:71
- /usr/include/x86_64-linux-gnu/bits/stdio2.h:71
- /usr/include/x86_64-linux-gnu/bits/stdio2.h:71
- /usr/include/x86_64-linux-gnu/bits/unistd.h:38
- /usr/include/x86_64-linux-gnu/bits/unistd.h:38
- /usr/include/x86_64-linux-gnu/bits/unistd.h:38
- /usr/include/x86_64-linux-gnu/bits/unistd.h:38
- /usr/include/x86_64-linux-gnu/bits/unistd.h:38
- /usr/include/x86_64-linux-gnu/bits/unistd.h:38
- /usr/include/x86_64-linux-gnu/bits/unistd.h:38
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79
- src/abuf.c:59
- src/abuf.c:59
- src/abuf.c:59
- src/abuf.c:59
- src/ftp.c:253
- src/ftp.c:253
- src/ftp.c:253
- src/ftp.c:253
- src/ftp.c:253
- src/ftp.c:254
- src/ftp.c:254
- src/ftp.c:254
- src/ftp.c:254
- src/ftp.c:254
- src/ftp.c:313
- src/ftp.c:313
- src/ftp.c:313
- src/ftp.c:313
- src/ftp.c:327
- src/ftp.c:327
- src/ftp.c:327
- src/ftp.c:327
- src/ftp.c:333
- src/ftp.c:333
- src/ftp.c:333
- src/ftp.c:333
- src/ftp.c:333
- src/ftp.c:335
- src/ftp.c:335
- src/ftp.c:335
- src/ftp.c:335
- src/ftp.c:336
- src/ftp.c:336
- src/ftp.c:336
- src/ftp.c:336
- src/ftp.c:336
- src/ftp.c:341
- src/ftp.c:341
- src/ftp.c:341
- src/ftp.c:341
- src/ftp.c:341
- src/ftp.c:342
- src/ftp.c:342
- src/ftp.c:342
- src/ftp.c:342
- src/ftp.c:342
- src/ftp.c:347
- src/ftp.c:347
- src/ftp.c:347
- src/ftp.c:347
- src/ftp.c:347
- src/ftp.c:349
- src/ftp.c:349
- src/ftp.c:349
- src/ftp.c:349
- src/ftp.c:349
- src/ftp.c:362
- src/ftp.c:362
- src/ftp.c:362
- src/ftp.c:362
- src/ftp.c:364
- src/ftp.c:364
- src/ftp.c:364
- src/ftp.c:364
- src/ftp.c:89
- src/ftp.c:89
- src/ftp.c:89
- src/ftp.c:89
- src/ftp.c:89
- src/ftp.c:313
- src/ftp.c:313
- src/ftp.c:313
- src/ftp.c:313
- src/ftp.c:327
- src/ftp.c:327
- src/ftp.c:327
- src/ftp.c:327
- src/ftp.c:364
- src/ftp.c:364
- src/ftp.c:364
- src/ftp.c:364
A run **hits** the target when TSan reports a data race whose two accesses both lie on these lines (the first
frame of each access that is in the program's own source). The two accesses may be on the same line.

## What you have
- The source, read-only: `/repo/third_party/real/axel`. Read it with your file tools.
- `./sbx '<command>'` runs a shell command in the test sandbox (a Linux container: no network but loopback
  works, 2 GB of memory, 300 s limit). Your current directory is mounted at `/work` and is the working
  directory there. `$BIN` is the TSan build of the program and `$PLAIN` is the normal build; the source is at `/src/axel`.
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
