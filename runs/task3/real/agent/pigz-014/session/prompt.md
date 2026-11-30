# Task: make a claimed data race happen

A data race has been claimed in the C program `pigz`. Your goal is a bash test script, `./test.sh` in your
current directory, that makes ThreadSanitizer (TSan) report this race when the script runs the program.

## The claim
Memory location: `(alloc@sid:966).next_out`
Access lines (file relative to the source root, line):
- pigz.c:1309
- pigz.c:1313
- pigz.c:2309
- pigz.c:2323
- pigz.c:2324
- pigz.c:2416
- pigz.c:2422
- pigz.c:2435
- pigz.c:2436
- pigz.c:2438
- pigz.c:2441
- pigz.c:2443
- pigz.c:2445
- pigz.c:2449
- pigz.c:2454
- pigz.c:2457
- pigz.c:1309
- pigz.c:1313
- pigz.c:2309
- pigz.c:2323
- pigz.c:2324
- pigz.c:2416
- pigz.c:2422
- pigz.c:2435
- pigz.c:2436
- pigz.c:2438
- pigz.c:2441
- pigz.c:2443
- pigz.c:2445
- pigz.c:2449
- pigz.c:2454
- pigz.c:2457
- pigz.c:2287
- pigz.c:1309
- pigz.c:1313
- pigz.c:2323
- pigz.c:2324
- pigz.c:2416
- pigz.c:2436
- pigz.c:2441
- pigz.c:2443
- pigz.c:1309
- pigz.c:1313
- pigz.c:2323
- pigz.c:2324
- pigz.c:2416
- pigz.c:2436
- pigz.c:2441
- pigz.c:2443
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36
- /usr/include/x86_64-linux-gnu/bits/unistd.h:38
- pigz.c:2422
- pigz.c:2435
- pigz.c:2438
- pigz.c:2445
- pigz.c:2449
- pigz.c:2454
- pigz.c:2457
- pigz.c:3323
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79
- /usr/include/x86_64-linux-gnu/bits/unistd.h:38
- pigz.c:763
- pigz.c:1024
- pigz.c:1122
- pigz.c:1136
- pigz.c:1177
- pigz.c:1202
- pigz.c:1223
- pigz.c:4115
- pigz.c:763
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79
- pigz.c:1093
- pigz.c:1098
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:29
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:36
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:79
- /usr/include/x86_64-linux-gnu/bits/string_fortified.h:95
- /usr/include/x86_64-linux-gnu/bits/fcntl2.h:57
- /usr/include/x86_64-linux-gnu/bits/fcntl2.h:59
- pigz.c:763
- pigz.c:931
- pigz.c:995
- pigz.c:1024
- pigz.c:3072
- pigz.c:3114
- pigz.c:3174
- pigz.c:3849
- pigz.c:3862
- pigz.c:3866
- pigz.c:3869
- pigz.c:3876
- pigz.c:3888
- pigz.c:3936
- pigz.c:3940
- pigz.c:3948
- pigz.c:3960
- pigz.c:3990
- pigz.c:4190
- pigz.c:4220
- pigz.c:763
- pigz.c:932
- pigz.c:981
- pigz.c:1106
- pigz.c:2288
- pigz.c:2289
- pigz.c:2290
- pigz.c:2291
- pigz.c:2653
- pigz.c:2654
- pigz.c:2824
- pigz.c:2825
- pigz.c:3037
- pigz.c:4013
- pigz.c:4156
- pigz.c:4191
- pigz.c:4226
- pigz.c:4732
A run **hits** the target when TSan reports a data race whose two accesses both lie on these lines (the first
frame of each access that is in the program's own source). The two accesses may be on the same line.

## What you have
- The source, read-only: `/repo/third_party/real/pigz`. Read it with your file tools.
- `./sbx '<command>'` runs a shell command in the test sandbox (a Linux container: no network but loopback
  works, 2 GB of memory, 300 s limit). Your current directory is mounted at `/work` and is the working
  directory there. `$BIN` is the TSan build of the program and `$PLAIN` is the normal build; the source is at `/src/pigz`.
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
