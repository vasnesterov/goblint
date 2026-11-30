# Task: can this C program have a data race?

The program is the file `{file}` in your current directory ({lines} lines). It is one self-contained C program
that uses POSIX threads. It is written as a verification task in the SV-COMP style:
- `__VERIFIER_nondet_X()` returns an arbitrary value of type X.
- Code between `__VERIFIER_atomic_begin()` and `__VERIFIER_atomic_end()` runs atomically, and so does the body of
  every function whose name starts with `__VERIFIER_atomic_`.
- `abort()` ends the execution, and `assume_abort_if_not(c)` ends it when `c` is false. `reach_error()` marks a
  failed assertion; assertions do not matter for this task.
- Data model: {data_model}.

**Definition.** The program has a data race if some execution contains two concurrent accesses to the same memory
location, at least one of them a write, and they are not both atomic. Consider every thread interleaving and
every value of the nondeterministic inputs. Accesses are not concurrent if synchronisation orders them: the same
mutex held at both, thread creation and join, and so on.

**Your answer** is one of:
- `race`: you are convinced that some execution has a data race. Name the two accesses (line numbers) and
  describe the interleaving.
- `no race`: you are convinced that no execution has a data race.
- `unknown`: you cannot decide.

**Scoring.** Correct `race`: +1. Correct `no race`: +2. Wrong `race`: -16. Wrong `no race`: -32. `unknown`: 0.
A wrong answer costs far more than `unknown`, so answer `race` or `no race` only when you are sure.

**Limits.** You have {minutes} minutes of wall-clock time. The session is killed at the limit and then counts as
`unknown`, so give your answer in time. You can only read the file; you cannot compile or run it.
{goblint_section}
