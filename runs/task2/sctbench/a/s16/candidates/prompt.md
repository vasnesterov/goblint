# Task: list the memory locations that could be involved in a data race

The program is a C program that uses POSIX threads. Its source is in `/repo/data/sctbench/items/s16/src` (read-only); it is one small file.

**Definition.** A data race: two threads access the same memory location, at least one access is a write, and
nothing orders the two accesses (the same mutex held at both, thread creation or join, a condition variable
hand-over, atomic operations, and so on). A race counts if it can happen in some run of the program, with some
inputs, command-line options and thread interleaving. ThreadSanitizer is the reference: a real race is one that
ThreadSanitizer could report on this program.

**Scoring.** For each memory location: a correct `race` or a correct `no race` is a correct answer; a wrong
`race` (a false claim) or a wrong `no race` (a missed race) is a wrong answer and costs far more than `unknown`,
which is neutral. Answer `race` or `no race` only when you are sure; otherwise answer `unknown`.

Give every access as a file path relative to `/repo/data/sctbench/items/s16/src` and the line number of the statement that performs the
access.


**This step.** List the candidates: every memory location (global variable, field of a shared structure, heap
object, static buffer) that at least two threads may access, where at least one access is a write and you cannot
immediately see that one common mutex protects every access. Do not judge yet whether the race is real; a later
step examines each candidate. Be complete rather than selective, but leave out locations that are plainly
confined to one thread. For each candidate give a name and the lines of its accesses that may be involved
(at least two; the write first).

**Limits.** You have 4 minutes of wall-clock time; the session is killed at the limit, so answer in time.
You can only read the source; you cannot compile or run anything.
