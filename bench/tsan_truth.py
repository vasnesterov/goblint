#!/usr/bin/env python3
"""Collect races that certainly exist, by running each benchmark program under ThreadSanitizer.

  real programs: every script in bench/workloads/<prog>/, RUNS times each
  SCTBench:      the program with the benchmark's own arguments, RUNS times
Result: data/<bench>/truth/<item>.json =
    {"races": {"file:line <-> file:line": {"runs": k, "of": n, "by": [...]}},     each pair of access sites seen
     "locations": {"<memory location>": ["file:line <-> file:line", ...]}}        the same races, by location
These files are read only by the checkers, never by a system.

Usage: bench/tsan_truth.py [real|sctbench] [--runs 20] [--jobs 4] [--only id1,id2] [--reparse]
  --reparse: do not run anything; rebuild the files from the logs of the last runs.
"""
import argparse
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "lib"))
import tsan  # noqa: E402
from common import DATA, pmap, write_json  # noqa: E402


def one(spec):
    bench, item_dir, runs, reparse = spec
    item = tsan.load_item(item_dir)
    if bench == "real":
        scripts = sorted((ROOT / "bench/workloads" / item["id"]).glob("*.sh"))
        tests = [(s.stem, s.read_text()) for s in scripts]
    else:
        tests = [("plain", f'"$BIN" {item["run_args"]}\n')]
    races, locations = {}, {}
    for name, script in tests:
        logs = DATA / bench / "truth-runs" / item["id"] / name
        if not reparse:
            tsan.run_script(item, script, logs, runs=runs, timeout=60 if bench == "real" else 20)
        n = len(list(logs.glob("run*")))
        per_run = [set().union(*tsan.locations_in_run(d, item["mount"]).values()) for d in sorted(logs.glob("run*"))]
        for key in set().union(*per_run) if per_run else ():
            r = races.setdefault(key, {"runs": 0, "of": 0, "by": []})
            r["runs"] += sum(key in s for s in per_run)
            r["by"].append(name)
        for r in races.values():
            r["of"] = r.get("of", 0)
        for loc, keys in tsan.locations_in(logs, item["mount"]).items():
            locations.setdefault(loc, set()).update(keys)
        for r in races.values():
            r["_n"] = r.get("_n", 0) + n
    for r in races.values():
        r["of"] = r.pop("_n")
    write_json(DATA / bench / "truth" / f"{item['id']}.json",
               {"races": races, "locations": {k: sorted(v) for k, v in sorted(locations.items())}})
    print(f"{bench} {item['id']}: {len(races)} distinct races in {len(tests)} tests x {runs} runs", flush=True)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("bench", nargs="*", default=["real", "sctbench"])
    ap.add_argument("--runs", type=int, default=20)
    ap.add_argument("--jobs", type=int, default=4)
    ap.add_argument("--only")
    ap.add_argument("--reparse", action="store_true")
    a = ap.parse_args()
    specs = []
    for bench in a.bench:
        for d in sorted((DATA / bench / "items").iterdir()):
            if not a.only or d.name in a.only.split(","):
                specs.append((bench, d, a.runs, a.reparse))
    pmap(one, specs, a.jobs)


if __name__ == "__main__":
    main()
