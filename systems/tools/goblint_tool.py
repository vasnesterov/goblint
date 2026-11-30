#!/usr/bin/env python3
"""The Goblint command given to the G+A agent (as ./goblint in its working directory).

  goblint_tool.py task1 <item dir> level=<0-5> [key=value ...] [key+=value ...]
  goblint_tool.py task1 <item dir> options <regex>
  goblint_tool.py task2 <item dir> config=<default|large-program> [key=value ...] [key+=value ...]

task1: runs Goblint on the item with the chosen SV-COMP level plus the given settings and prints the result, the
race summary and the warnings.
task2: runs Goblint on the whole program and prints, for each candidate in ./candidates.json, whether Goblint
still warns about it. Runs are cached per program and settings.
Only precision settings are accepted (see lib/goblint.py).
"""
import fcntl
import hashlib
import json
import time
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent.parent
sys.path.insert(0, str(ROOT / "lib"))
import goblint as gob  # noqa: E402
from common import DATA, GOBLINT_IMAGE, docker_run, read_json  # noqa: E402

RUN_SECONDS = 120


def options(regex):
    cache = DATA / "goblint-options.txt"
    if not cache.exists():
        _, out, _ = docker_run(GOBLINT_IMAGE, [gob.GOBLINT, "--print_all_options"], timeout=60)
        cache.parent.mkdir(parents=True, exist_ok=True)
        cache.write_text(gob.ANSI.sub("", out))
    hits = [l for l in cache.read_text().splitlines() if re.search(regex, l, re.I)]
    return "\n".join(hits[:60]) + (f"\n... {len(hits) - 60} more" if len(hits) > 60 else "") or "(no option matches)"


def run_task1(item: pathlib.Path, args, timeout=RUN_SECONDS):
    """Returns (proved: bool, text for the agent)."""
    try:
        params, extra = gob.parse_tool_args(args)
        level = int(params.get("level", 5))
        if not 0 <= level <= 5:
            raise ValueError("level must be 0..5")
    except ValueError as e:
        return False, f"ERROR: {e}"
    meta = read_json(item / "task.json")
    settings = {"ana": {"specification": gob.RACE_SPEC},
                "exp": {"architecture": "32bit" if meta["data_model"] == "ILP32" else "64bit"}}
    rc, log, secs = gob.run([f"/in/{meta['file']}"], mounts=[(item, "/in", "ro")],
                            confs=[gob.SVCOMP_COMMON, gob.SVCOMP_LEVELS[level]], settings=settings, extra=extra,
                            timeout=timeout, memory="4g")
    res = gob.svcomp_result(log)
    if res is None:
        why = "time limit reached" if rc == 124 else f"Goblint failed (exit code {rc})"
        tail = "\n".join(l for l in log.splitlines() if not l.startswith("[Info]"))[-1500:]
        return False, f"NO RESULT: {why} after {secs:.0f} s\n{tail}"
    s = gob.race_summary(log) or {}
    text = (f"SV-COMP result: {res}   ({secs:.0f} s)\n"
            f"Memory locations: {s.get('safe')} safe, {s.get('vulnerable')} vulnerable, {s.get('unsafe')} unsafe\n"
            + gob.format_warnings(gob.warnings(log, ["/in/"])))
    return res == "true", text


# ---------------------------------------------------------------- Task 2
CACHE = DATA / "cache/goblint"
SLOTS = 3                      # at most this many Goblint runs on the real programs at once (each may use 6 GB)


def cached_task2_run(item_dir: pathlib.Path, args, timeout=None, also=()):
    """Run Goblint on a Task 2 item, or return the cached result. Returns (meta, log) or raises ValueError.

    args: settings as an agent writes them (checked against the allowed list).
    also: further Goblint arguments set by a wrapper, not by an agent (for example to list safe locations).
    """
    import g as system_g
    import tsan
    params, extra = gob.parse_tool_args(args)
    extra = extra + list(also)
    config = params.get("config", "default")
    if config not in dict(system_g.TASK2_CONFIGS):
        raise ValueError("config must be default or large-program")
    item = tsan.load_item(item_dir)
    key = hashlib.sha1(json.dumps([item["id"], config, extra]).encode()).hexdigest()[:16]
    d = CACHE / item["id"] / key
    d.mkdir(parents=True, exist_ok=True)
    with open(d / "lock", "w") as lock:
        fcntl.flock(lock, fcntl.LOCK_EX)                 # an identical run in progress: wait for it
        if not (d / "meta.json").exists():
            slot = _take_slot() if item["kind"] == "project" else None      # small files need no queue
            try:
                ok, log, secs, rc = system_g.run_task2_goblint(item, config, extra, timeout)
            finally:
                if slot:
                    slot.close()
            (d / "goblint.log").write_text(log)
            (d / "meta.json").write_text(json.dumps({"config": config, "extra": extra, "finished": ok, "rc": rc,
                                                     "secs": secs, "summary": gob.race_summary(log)}))
    return json.loads((d / "meta.json").read_text()), (d / "goblint.log").read_text()


def _take_slot():
    CACHE.mkdir(parents=True, exist_ok=True)
    while True:
        for i in range(SLOTS):
            f = open(CACHE / f"slot{i}.lock", "w")
            try:
                fcntl.flock(f, fcntl.LOCK_EX | fcntl.LOCK_NB)
                return f
            except OSError:
                f.close()
        time.sleep(2)


def still_warned(candidate: dict, warnings: list) -> bool:
    """Does Goblint still warn about this candidate? Same location name, or two access lines in common."""
    import reports
    return any(w["location"] == candidate["location"] or reports.same_item(w, candidate) for w in warnings)


def run_task2(item_dir: pathlib.Path, args, candidates):
    """Returns (ids of candidates no longer warned, text for the agent)."""
    import tsan
    try:
        meta, log = cached_task2_run(item_dir, args)
    except ValueError as e:
        return set(), f"ERROR: {e}"
    if not meta["finished"]:
        why = "time limit reached" if meta["rc"] == 124 else ("out of memory" if meta["rc"] == 137 else f"exit code {meta['rc']}")
        tail = "\n".join(l for l in log.splitlines() if l.startswith(("Fatal", "[Error]")))[-800:]
        return set(), f"NO RESULT: Goblint did not finish ({why}, {meta['secs']:.0f} s). {tail}"
    item = tsan.load_item(item_dir)
    ws = gob.warnings(log, [item["mount"].rstrip("/") + "/"])
    s = meta["summary"]
    gone = {c["id"] for c in candidates if not still_warned(c, ws)}
    lines = [f"Goblint finished in {meta['secs']:.0f} s: {s['safe']} safe, {s['vulnerable']} vulnerable, "
             f"{s['unsafe']} unsafe memory locations."]
    for c in candidates:
        lines.append(f"  {c['id']} {c['location']}: " + ("NO LONGER WARNED" if c["id"] in gone else "still warned"))
    return gone, "\n".join(lines)


if __name__ == "__main__":
    task, item, rest = sys.argv[1], pathlib.Path(sys.argv[2]), sys.argv[3:]
    if rest[:1] == ["options"]:
        print(options(rest[1] if len(rest) > 1 else "."))
    elif task == "task1":
        print(run_task1(item, rest)[1])
    elif task == "task2":
        sys.path.insert(0, str(ROOT / "systems"))
        print(run_task2(item, rest, json.loads(pathlib.Path("candidates.json").read_text()))[1])
