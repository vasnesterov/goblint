"""Task 3 mechanics: targets, and the check that decides whether a test script confirms a target.

A *target* is a claimed race:
    {"id": "ag-003", "item": "ag", "bench": "real", "location": "opts.match_found", "source": "ga" | "a" | "g",
     "accesses": [{"file": "src/search.c", "line": 208, "end_line": 208}, ...]}
`accesses` are the access lines of the claim (two or more). Files are relative to the source root.

Test scripts of every system run in the same sandbox: image race-tools, which adds `rr` to the build image,
with access to performance counters so that `rr record --chaos` (randomised thread schedules) works.

A run *hits* the target if ThreadSanitizer reports a race whose two access sites both lie on access lines of the
target (same file, line within line..end_line). The two sites may be the same line.
"""
from __future__ import annotations

import pathlib

import tsan

RUNS = 20


def run_timeout(item: dict) -> int:
    """Seconds allowed for one run of a test script: 60 for the real programs, 15 for the single-file programs
    (several of those deadlock, and every deadlocked run waits out the limit)."""
    return 60 if item["kind"] == "project" else 15


def sandbox_image() -> str:
    """The image Task 3 test scripts run in."""
    return "race-tools"


def site_on_target(site: str, target: dict) -> bool:
    f, ln = site.rsplit(":", 1)
    return any(a["file"] == f and a["line"] <= int(ln) <= a.get("end_line", a["line"]) for a in target["accesses"])


def race_hits_target(race_key: str, target: dict) -> bool:
    return all(site_on_target(s, target) for s in race_key.split(" <-> "))


def check(item: dict, target: dict, script: str, out: pathlib.Path, *, runs=RUNS, image=None) -> dict:
    """Run the script `runs` times. Returns {hits, runs, races: {key: count}, hit_races: [...]}."""
    res = tsan.run_script(item, script, out, runs=runs, timeout=run_timeout(item), image=image or sandbox_image(),
                          perf=True)
    counts = tsan.race_counts(res)
    hit_runs = sum(1 for r in res if any(race_hits_target(k, target) for k in r["races"]))
    return {"hits": hit_runs, "runs": runs, "races": counts,
            "hit_races": sorted(k for k in counts if race_hits_target(k, target)),
            "exit_codes": [r["rc"] for r in res]}
