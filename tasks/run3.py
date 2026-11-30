#!/usr/bin/env python3
"""Run Task 3 systems on the targets, and check each answer.

Usage: tasks/run3.py --systems agent,<llm-free tool>,... [--bench real] [--jobs 6] [--only id1,id2] [--force]

A system gets one program and one target and returns a test script (or nothing). The checker step then runs
the script 20 times under ThreadSanitizer (lib/trigger.py) and counts the runs that hit the target; it is the
same for every system. Jobs of all chosen systems are shuffled together and share one pool of workers.

Systems: `agent` (systems/trigger_agent.py) and the LLM-free tools in systems/llmfree.py (`rr_chaos`, `afl`).
A tool that works per program (it has a `<name>_program` function, like afl) pools the time of its targets into
one run per program: 30 minutes per target, at most $RACE_POOL_MINUTES (default 60) per program.

Output: runs/task3/<bench>/<system>/<target>/answer.json  = {"script": ..., "meta": ...}
        runs/task3/<bench>/<system>/<target>/result.json  = {"hits": k, "runs": 20, "races": {...}, ...}
"""
import argparse
import importlib
import os
import pathlib
import random
import sys
import time
import traceback

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "lib"))
sys.path.insert(0, str(ROOT / "systems"))
import trigger  # noqa: E402
import tsan  # noqa: E402
from common import DATA, RUNS, pmap, read_json, write_json  # noqa: E402

FORCE = False
MINUTES_PER_TARGET = 30
POOL_MINUTES = float(os.environ.get("RACE_POOL_MINUTES", 60))


def system_fn(name):
    if name == "agent":
        return importlib.import_module("trigger_agent").agent
    return getattr(importlib.import_module("llmfree"), name)


def pooled_job(spec):
    """One run of a per-program tool for all targets of one program; then the usual check of each script."""
    system, targets = spec
    bench, item = targets[0]["bench"], targets[0]["item"]
    fn = getattr(importlib.import_module("llmfree"), system + "_program")
    minutes = min(MINUTES_PER_TARGET * len(targets), POOL_MINUTES)
    try:
        answers = fn(DATA / bench / "items" / item, targets, RUNS / "task3" / bench / system / f"_{item}", minutes)
    except Exception:                               # noqa: BLE001
        print(f"{time.strftime('%H:%M:%S')} task3 {bench} {system} {item} ERROR "
              f"{traceback.format_exc().splitlines()[-1][:200]}", flush=True)
        return
    for t in targets:
        job((system, t), given=answers[t["id"]])


def job(spec, given=None):
    system, target = spec
    bench = target["bench"]
    out = RUNS / "task3" / bench / system / target["id"]
    if (out / "result.json").exists() and not FORCE:
        return
    out.mkdir(parents=True, exist_ok=True)
    item_dir = DATA / bench / "items" / target["item"]
    try:
        ans = given or system_fn(system)(item_dir, target, out)
        write_json(out / "answer.json", ans)
        if ans.get("script"):
            res = trigger.check(tsan.load_item(item_dir), target, ans["script"], out / "final")
        else:
            res = {"hits": 0, "runs": trigger.RUNS, "races": {}, "hit_races": [], "exit_codes": []}
        write_json(out / "result.json", res)
        (out / "error.txt").unlink(missing_ok=True)
        m = ans.get("meta", {})
        print(f"{time.strftime('%H:%M:%S')} task3 {bench:8s} {system:8s} {target['id']:10s} hits {res['hits']:2d}/{res['runs']} "
              f"{m.get('secs', 0):6.0f}s ${m.get('cost_usd') or 0:.2f} {m.get('ended', '')} "
              f"[{','.join(target['sources'])}] {target['location'][:40]}", flush=True)
    except Exception:                               # noqa: BLE001 - one failed job must not stop the rest
        (out / "error.txt").write_text(traceback.format_exc())
        print(f"{time.strftime('%H:%M:%S')} task3 {bench} {system} {target['id']} ERROR "
              f"{traceback.format_exc().splitlines()[-1][:200]}", flush=True)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--systems", required=True)
    ap.add_argument("--bench", default=None)
    ap.add_argument("--jobs", type=int, default=6)
    ap.add_argument("--only", default=None)
    ap.add_argument("--force", action="store_true")
    a = ap.parse_args()
    global FORCE
    FORCE = a.force
    jobs, pooled = [], {}
    for bench in ([a.bench] if a.bench else ["real", "sctbench"]):
        for t in read_json(RUNS / "task3" / bench / "targets.json"):
            if a.only and t["id"] not in a.only.split(",") and t["item"] not in a.only.split(","):
                continue
            for s in a.systems.split(","):
                if a.force or not (RUNS / "task3" / bench / s / t["id"] / "result.json").exists():
                    if s != "agent" and hasattr(importlib.import_module("llmfree"), s + "_program"):
                        pooled.setdefault((s, bench, t["item"]), []).append(t)
                    else:
                        jobs.append((s, t))
    jobs = [(job, j) for j in jobs] + [(pooled_job, (key[0], ts)) for key, ts in pooled.items()]
    random.Random(0).shuffle(jobs)
    print(f"{len(jobs)} jobs, {a.jobs} workers", flush=True)
    pmap(lambda fj: fj[0](fj[1]), jobs, a.jobs)


if __name__ == "__main__":
    main()
