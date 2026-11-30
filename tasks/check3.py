#!/usr/bin/env python3
"""Checker for Task 3 (confirm a claimed race): collect the results of the 20-run checks.

For each system: on how many targets its script hit at least once, and in most runs (>= 10 of 20); split by where
the target came from (a `race` claim of A, of G+A, or a sampled Goblint warning). Every race ThreadSanitizer saw
in any check is certainly real; they are written, grouped by memory location, to
runs/task3/<bench>/hits/<item>.json, where the Task 2 checker picks them up as truth. Runs whose script switches off ThreadSanitizer's I/O synchronisation model (`io_sync=0`)
are listed separately and do not add to that truth.

Usage: tasks/check3.py
Writes results/task3.md and results/task3.json.
"""
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "lib"))
import trigger  # noqa: E402
import tsan  # noqa: E402
from common import DATA, RUNS, read_json, write_json  # noqa: E402

SOURCES = [("a", "A's `race` claims"), ("ga", "G+A's `race` claims"), ("ga2", "ga2's `race` claims"),
           ("g", "sampled Goblint warnings")]


def load_races(d, bench, item, mounts):
    """What TSan reported in the 20 checked runs of one answer: {"runs": [race keys of each run], "locations":
    {memory location: race keys}}.

    Read from the raw logs under final/ when they are there, and saved as races.json next to them; the
    repository keeps only races.json, because the raw logs are large.
    """
    if (d / "final").exists():
        mount = mounts.setdefault(item, tsan.load_item(DATA / bench / "items" / item)["mount"])
        runs = sorted((d / "final").glob("run*"), key=lambda x: int(x.name[3:]))
        races = {"runs": [sorted(set().union(*tsan.locations_in_run(x, mount).values())) for x in runs],
                 "locations": {k: sorted(v) for k, v in sorted(tsan.locations_in(d / "final", mount).items())}}
        write_json(d / "races.json", races)
        return races
    return read_json(d / "races.json") if (d / "races.json").exists() else None


def main():
    md, out = ["# Task 3: confirm a claimed race\n"], {}
    for bench in ("real", "sctbench"):
        tf = RUNS / "task3" / bench / "targets.json"
        if not tf.exists():
            continue
        targets = read_json(tf)
        systems = sorted(p.name for p in (RUNS / "task3" / bench).iterdir()
                         if p.is_dir() and p.name != "hits" and any(p.glob("*/result.json")))
        seen, mounts = {}, {}
        res = {s: {} for s in systems}
        for s in systems:
            for t in targets:
                d = RUNS / "task3" / bench / s / t["id"]
                if (d / "result.json").exists():
                    r = read_json(d / "result.json")
                    races = load_races(d, bench, t["item"], mounts)
                    if races:                            # the races TSan reported are the record: count hits from them
                        r["hits"] = sum(any(trigger.race_hits_target(k, t) for k in keys) for keys in races["runs"])
                        r["runs"] = len(races["runs"]) or r["runs"]
                    ans = read_json(d / "answer.json") if (d / "answer.json").exists() else {}
                    meta = ans.get("meta", {})
                    secs = meta.get("secs") or 0
                    if (RUNS / "task3" / bench / s / f"_{t['item']}").exists():     # one pooled run per program:
                        secs /= sum(1 for x in targets if x["item"] == t["item"])   # share its time among targets
                    res[s][t["id"]] = {"hits": r["hits"], "runs": r["runs"], "cost": meta.get("cost_usd") or 0,
                                       "secs": secs, "script": bool(ans.get("script")),
                                       "io_sync_off": "io_sync=0" in (ans.get("script") or "")}
                    if races and not res[s][t["id"]]["io_sync_off"]:                   # only unweakened runs
                        for loc, keys in races["locations"].items():
                            seen.setdefault(t["item"], {}).setdefault(loc, set()).update(keys)
        for item, locs in seen.items():
            write_json(RUNS / "task3" / bench / "hits" / f"{item}.json",
                       {"locations": {k: sorted(v) for k, v in sorted(locs.items())}})
        md += [f"## {bench}", "", f"{len(targets)} targets.", "",
               "| System | Targets from | Targets | Answered | Gave a script | Hit at least once | Hit in >= 10 of 20 runs "
               "| Cost ($) | Time (min) |", "|---|---|---|---|---|---|---|---|---|"]
        rows = []
        idle = [s for s in systems if not any(r["script"] for r in res[s].values())]
        if idle:
            md.insert(len(md) - 2, f"Not applicable here (gave no script for any target): {', '.join(idle)}.\n")
        for s in systems:
            if s in idle:
                continue
            for src, label in SOURCES + [(None, "all targets")]:
                ts = [t for t in targets if src is None or src in t["sources"]]
                done = [res[s][t["id"]] for t in ts if t["id"] in res[s]]
                row = {"system": s, "source": label, "targets": len(ts), "tried": len(done),
                       "scripts": sum(1 for r in done if r["script"]),
                       "hit_once": sum(1 for r in done if r["hits"] >= 1),
                       "hit_most": sum(1 for r in done if r["hits"] * 2 >= r["runs"]),
                       "cost": round(sum(r["cost"] for r in done), 2), "minutes": round(sum(r["secs"] for r in done) / 60, 1)}
                rows.append(row)
                md.append(f"| {s} | {label} | {row['targets']} | {row['tried']} | {row['scripts']} | {row['hit_once']} "
                          f"| {row['hit_most']} "
                          f"| {row['cost']} | {row['minutes']} |")
        md.append("")
        any_hit = {t["id"] for t in targets if any(res[s].get(t["id"], {}).get("hits", 0) >= 1 for s in systems)}
        md.append(f"Targets hit by at least one system: {len(any_hit)} of {len(targets)}.\n")
        weak = sorted(f"{tid} ({s})" for s in systems for tid, r in res[s].items() if r["hits"] and r["io_sync_off"])
        if weak:
            md.append("Hits to read with care, because the script switches off ThreadSanitizer's model of "
                      f"synchronisation through I/O (`io_sync=0`): {', '.join(weak)}.\n")
        # LLM-powered against LLM-free: the agent against the best of the tools, target by target.
        tools = [s for s in systems if s != "agent"]
        if "agent" in systems and tools:
            md += ["Agent against the LLM-free tools (a target counts for the tools if any of them hits it):", "",
                   "| Program | Targets | Tools gave a script | Both hit | Only the agent | Only a tool | Neither |",
                   "|---|---|---|---|---|---|---|"]
            groups = {}
            for t in targets:
                if t["id"] in res["agent"]:
                    groups.setdefault(t["item"] if bench == "real" else "all programs", []).append(t)
            versus = {}
            for name, ts in list(groups.items()) + ([("all programs", [t for g in groups.values() for t in g])]
                                                     if bench == "real" else []):
                c = {"both": 0, "agent": 0, "tool": 0, "neither": 0, "scripts": 0}
                for t in ts:
                    a_hit = res["agent"][t["id"]]["hits"] >= 1
                    t_hit = any(res[s].get(t["id"], {}).get("hits", 0) >= 1 for s in tools)
                    c["scripts"] += any(res[s].get(t["id"], {}).get("script") for s in tools)
                    c["both" if a_hit and t_hit else "agent" if a_hit else "tool" if t_hit else "neither"] += 1
                versus[name] = dict(c, targets=len(ts))
                md.append(f"| {name} | {len(ts)} | {c['scripts']} | {c['both']} | {c['agent']} | {c['tool']} | {c['neither']} |")
            md.append("")
            out.setdefault(bench, {})["agent_vs_tools"] = versus
        out.setdefault(bench, {}).update({"rows": rows, "per_target": res})
    (ROOT / "results").mkdir(exist_ok=True)
    (ROOT / "results/task3.md").write_text("\n".join(md))
    write_json(ROOT / "results/task3.json", out)
    print("\n".join(md))


if __name__ == "__main__":
    main()
