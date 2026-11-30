# Task: list the memory locations that could be involved in a data race

{common}

**This step.** List the candidates: every memory location (global variable, field of a shared structure, heap
object, static buffer) that at least two threads may access, where at least one access is a write and you cannot
immediately see that one common mutex protects every access. Do not judge yet whether the race is real; a later
step examines each candidate. Be complete rather than selective, but leave out locations that are plainly
confined to one thread. For each candidate give a name and the lines of its accesses that may be involved
(at least two; the write first).

**Limits.** You have {minutes} minutes of wall-clock time; the session is killed at the limit, so answer in time.
You can only read the source; you cannot compile or run anything.
