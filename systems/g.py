"""System G: Goblint alone, plus a wrapper that turns its output into each task's answer format."""
from __future__ import annotations

import pathlib
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent / "lib"))
import goblint as gob  # noqa: E402
from common import read_json, write_json  # noqa: E402

TASK1_MINUTES = 10
TASK1_MEMORY = "4g"


def task1(item: pathlib.Path, out: pathlib.Path, minutes: float = TASK1_MINUTES) -> dict:
    """Judge one C file. Runs Goblint's SV-COMP portfolio (levels 0-5) and stops at the first proof.

    Answer: `no race` if a level proves the program race-free, otherwise `unknown`. Goblint never says `race`.
    Also saves each level's log, and the warnings of the most precise level that finished (used by G+A).
    """
    meta = read_json(item / "task.json")
    arch = "32bit" if meta["data_model"] == "ILP32" else "64bit"
    settings = {"ana": {"specification": gob.RACE_SPEC}, "exp": {"architecture": arch}}
    out.mkdir(parents=True, exist_ok=True)
    t0, levels, answer, last = time.time(), [], "unknown", None
    for i, level in enumerate(gob.SVCOMP_LEVELS):
        left = minutes * 60 - (time.time() - t0)
        if left < 5:
            break
        rc, log, secs = gob.run([f"/in/{meta['file']}"], mounts=[(item, "/in", "ro")],
                                confs=[gob.SVCOMP_COMMON, level], settings=settings, timeout=left,
                                memory=TASK1_MEMORY)
        (out / f"goblint-level{i}.log").write_text(log)
        res = gob.svcomp_result(log)
        levels.append({"level": i, "rc": rc, "secs": secs, "result": res, "summary": gob.race_summary(log)})
        if res is not None:
            last = (i, log)
        if res == "true":
            answer = "no race"
            break
    if last:
        write_json(out / "warnings.json", {"level": last[0], "summary": gob.race_summary(last[1]),
                                           "warnings": gob.warnings(last[1], ["/in/"])})
    return {"answer": answer, "detail": {"levels": levels},
            "meta": {"secs": round(time.time() - t0, 1), "cost_usd": 0.0, "ended": "finished"}}


# ---------------------------------------------------------------- Task 2
TASK2_ATTEMPT_SECONDS = {"project": 600, "file": 120}     # per Goblint configuration
TASK2_MEMORY = "6g"
TASK2_CONFIGS = [("default", []), ("large-program", ["examples/large-program.json"])]


def run_task2_goblint(item: dict, config: str, extra=(), timeout=None):
    """Run Goblint on a Task 2 item with a named configuration. Returns (finished, log, seconds, exit code)."""
    confs = dict(TASK2_CONFIGS)[config]
    argv = [x for lib in item.get("goblint_libs", []) for x in ("--set", "lib.activated[+]", lib)] + list(extra)
    rc, log, secs = gob.run([f"{item['mount']}/{item['goblint_input']}"], mounts=[(item["src"], item["mount"], "ro")],
                            confs=confs, extra=argv, timeout=timeout or TASK2_ATTEMPT_SECONDS[item["kind"]],
                            memory=TASK2_MEMORY)
    return rc == 0 and gob.race_summary(log) is not None, log, secs, rc


def reports_from_log(log: str, item: dict) -> list[dict]:
    """Each Goblint warning becomes one report at level `unknown`."""
    reps = []
    for w in gob.warnings(log, [item["mount"].rstrip("/") + "/"]):
        reps.append({"location": w["location"], "level": "unknown",
                     "accesses": [{"file": a["file"], "line": a["line"], "end_line": a["end_line"], "kind": a["kind"]}
                                  for a in w["accesses"]]})
    return reps


def task2(item_dir: pathlib.Path, out: pathlib.Path) -> dict:
    """Find the races in one program.

    Runs Goblint with its default configuration; if that does not finish within the limits, with the coarse
    `large-program` configuration. Every warning becomes a report at level `unknown`: Goblint never claims `race`.
    Also saves the log and the full warnings (with locks and threads), which G+A uses.
    """
    import tsan
    item = tsan.load_item(item_dir)
    out.mkdir(parents=True, exist_ok=True)
    t0, attempts, reports, used = time.time(), [], [], None
    for config, _ in TASK2_CONFIGS:
        ok, log, secs, rc = run_task2_goblint(item, config)
        (out / f"goblint-{config}.log").write_text(log)
        attempts.append({"config": config, "finished": ok, "rc": rc, "secs": secs, "summary": gob.race_summary(log)})
        if ok:
            used, reports = config, reports_from_log(log, item)
            write_json(out / "warnings.json", {"config": config, "summary": gob.race_summary(log),
                                               "warnings": gob.warnings(log, [item["mount"].rstrip("/") + "/"])})
            break
    return {"answer": reports, "detail": {"config": used, "attempts": attempts},
            "meta": {"secs": round(time.time() - t0, 1), "cost_usd": 0.0, "ended": "finished" if used else "failed"}}
