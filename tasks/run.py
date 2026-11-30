#!/usr/bin/env python3
"""Run systems on a task's items.

Usage: tasks/run.py <task> --systems g,a,ga [--bench svcomp] [--jobs 6] [--only id1,id2] [--force]

  task: task1 | task2
  systems: g, a, ga (and the variants gao for task1; ga2, ga3 and agc for task2). A name with a suffix, such as a#2, is a repeated run of that system,
  kept in its own directory; it is used to measure how stable the answers are.
Each (system, item) pair is one job. Jobs of all chosen systems are shuffled together with a fixed seed and run by
one pool of workers, so the systems meet the same machine load. A job that already has an answer is skipped unless
--force is given.

Output: runs/<task>/<bench>/<system>/<item>/answer.json  = {"answer": ..., "detail": ..., "meta": {secs, cost_usd, ended}}
A job whose system crashed leaves error.txt and no answer; run again to retry it.
"""
import argparse
import importlib
import pathlib
import random
import sys
import time
import traceback

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "lib"))
sys.path.insert(0, str(ROOT / "systems"))
from common import DATA, RUNS, pmap, write_json  # noqa: E402

BENCHES = {"task1": ["svcomp"], "task2": ["real", "sctbench"]}
MODULE = {"g": "g", "a": "agents", "ga": "agents", "gao": "agents", "ga2": "agents", "ga3": "agents", "agc": "agents"}
FORCE = False


def job(spec):
    task, bench, system, item = spec
    out = RUNS / task / bench / system / item.name
    out.mkdir(parents=True, exist_ok=True)
    if (out / "answer.json").exists() and not FORCE:      # done meanwhile by another runner
        return
    try:
        base = system.split("#")[0]                 # "a#2" is a repeated run of system "a"
        mod = importlib.import_module(MODULE.get(base, base))
        fn = getattr(mod, task)
        ans = fn(item, out, base) if MODULE.get(base) == "agents" else fn(item, out)
        write_json(out / "answer.json", ans)
        (out / "error.txt").unlink(missing_ok=True)
        m = ans.get("meta", {})
        short = ans["answer"] if isinstance(ans["answer"], str) else f"{len(ans['answer'])} reports"
        print(f"{time.strftime('%H:%M:%S')} {task} {bench:8s} {system:3s} {item.name:10s} {short:12s} "
              f"{m.get('secs', 0):7.0f}s ${m.get('cost_usd') or 0:.2f} {m.get('ended', '')}", flush=True)
    except Exception:                               # noqa: BLE001 - one failed job must not stop the rest
        (out / "error.txt").write_text(traceback.format_exc())
        print(f"{time.strftime('%H:%M:%S')} {task} {bench} {system} {item.name} ERROR "
              f"{traceback.format_exc().splitlines()[-1][:200]}", flush=True)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("task", choices=list(BENCHES))
    ap.add_argument("--systems", required=True)
    ap.add_argument("--bench", default=None)
    ap.add_argument("--jobs", type=int, default=6)
    ap.add_argument("--only", default=None)
    ap.add_argument("--force", action="store_true")
    a = ap.parse_args()
    global FORCE
    FORCE = a.force
    jobs = []
    for bench in ([a.bench] if a.bench else BENCHES[a.task]):
        items = sorted(p for p in (DATA / bench / "items").iterdir() if p.is_dir())
        if a.only:
            items = [p for p in items if p.name in a.only.split(",")]
        for system in a.systems.split(","):
            for item in items:
                if a.force or not (RUNS / a.task / bench / system / item.name / "answer.json").exists():
                    jobs.append((a.task, bench, system, item))
    random.Random(0).shuffle(jobs)
    print(f"{len(jobs)} jobs, {a.jobs} workers", flush=True)
    pmap(job, jobs, a.jobs)


if __name__ == "__main__":
    main()
