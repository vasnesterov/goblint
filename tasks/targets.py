#!/usr/bin/env python3
"""Fix the targets of Task 3 before any Task 3 system runs.

Targets, per program:
  - every `race` report of system A in Task 2;
  - every `race` report of system G+A in Task 2 (and of its revision `ga2`, if it was run);
  - a random sample of Goblint's warnings (system G's reports), because G never says `race`:
    --g-sample per real program (default 20), all of them for the single-file programs.
Reports with exactly the same access lines become one target that lists all its sources. Reports that only
overlap stay separate targets: a claim is confirmed only by a race on its own lines.

Usage: tasks/targets.py [--g-sample 20] [--seed 6215]
Writes runs/task3/<bench>/targets.json.
"""
import argparse
import pathlib
import random
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "lib"))
from common import DATA, RUNS, read_json, write_json  # noqa: E402


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--g-sample", type=int, default=20)
    ap.add_argument("--seed", type=int, default=6215)
    a = ap.parse_args()
    for bench in ("real", "sctbench"):
        targets = []
        for item_dir in sorted((DATA / bench / "items").iterdir()):
            iid, mine = item_dir.name, []

            def add(rep, source):
                key = sorted({(x["file"], x["line"]) for x in rep["accesses"]})
                for t in mine:
                    if sorted({(x["file"], x["line"]) for x in t["accesses"]}) == key:
                        if source not in t["sources"]:
                            t["sources"].append(source)
                        return
                mine.append({"item": iid, "bench": bench, "location": rep["location"], "sources": [source],
                             "accesses": [{k: x[k] for k in ("file", "line", "end_line") if k in x}
                                          for x in rep["accesses"]]})
            def add_claims(s):
                f = RUNS / "task2" / bench / s / iid / "answer.json"
                if f.exists():
                    for rep in read_json(f)["answer"]:
                        if rep["level"] == "race":
                            add(rep, s)
            add_claims("a")
            add_claims("ga")
            f = RUNS / "task2" / bench / "g" / iid / "answer.json"
            if f.exists():
                reps = read_json(f)["answer"]
                if bench == "real":
                    reps = random.Random(a.seed).sample(reps, min(a.g_sample, len(reps)))
                for rep in reps:
                    add(rep, "g")
            add_claims("ga2")        # last, so that adding this variant does not renumber the other targets
            for n, t in enumerate(mine, 1):
                t["id"] = f"{iid}-{n:03d}"
            targets += mine
        write_json(RUNS / "task3" / bench / "targets.json", targets)
        by = {s: sum(1 for t in targets if s in t["sources"]) for s in ("a", "ga", "ga2", "g")}
        print(f"{bench}: {len(targets)} targets (from A: {by['a']}, from G+A: {by['ga']}, from ga2: {by['ga2']}, "
              f"from G: {by['g']})")


if __name__ == "__main__":
    main()
