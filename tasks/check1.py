#!/usr/bin/env python3
"""Checker for Task 1 (judge a program). It sees only answers; it treats every system the same way.

For each system with answers under runs/task1/svcomp/<system>/, compare each answer with the benchmark's
expected verdict and count correct / wrong / unknown, and SV-COMP points:
  +1 correct `race`, +2 correct `no race`, -16 wrong `race` (false claim), -32 wrong `no race` (missed race).
An item without an answer (the system crashed) is counted as `unknown` and listed as missing.
Systems that were run more than once (directories <system>#2, ...) also get a stability table.

Usage: tasks/check1.py [--systems g,a,ga] [--subset unknown-by-g]
Writes results/task1.md and results/task1.json.
"""
import argparse
import collections
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "lib"))
from common import DATA, RUNS, read_json, write_json  # noqa: E402

POINTS = {("race", "race"): 1, ("no race", "no race"): 2, ("no race", "race"): -16, ("race", "no race"): -32}


def score(truth, answer):
    if answer == "unknown":
        return "unknown", 0
    return ("correct" if truth == answer else "wrong"), POINTS[(truth, answer)]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--systems", default=None)
    a = ap.parse_args()
    truth = read_json(DATA / "svcomp/truth.json")
    base = RUNS / "task1/svcomp"
    every = sorted(p.name for p in base.iterdir() if p.is_dir())
    order = {"g": 0, "a": 1, "ga": 2, "gao": 3}
    systems = a.systems.split(",") if a.systems else sorted((s for s in every if "#" not in s),
                                                             key=lambda s: order.get(s, 9))
    repeats = {s: [r for r in every if r.split("#")[0] == s] for s in systems}
    answers = {s: {} for s in systems}
    meta = {s: {} for s in systems}
    for s in systems:
        for item in truth:
            f = base / s / item / "answer.json"
            if f.exists():
                r = read_json(f)
                answers[s][item], meta[s][item] = r["answer"], r.get("meta", {})

    def table(items, title):
        rows = []
        for s in systems:
            c = collections.Counter()
            pts = cost = secs = 0
            for item in items:
                ans = answers[s].get(item)
                c["missing"] += ans is None
                kind, p = score(truth[item]["truth"], ans or "unknown")
                c[kind] += 1
                c[f"{kind}:{ans}"] += 1
                pts += p
                cost += meta[s].get(item, {}).get("cost_usd") or 0
                secs += meta[s].get(item, {}).get("secs") or 0
            rows.append({"system": s, "items": len(items), "correct": c["correct"],
                         "correct_race": c["correct:race"], "correct_no_race": c["correct:no race"],
                         "wrong": c["wrong"], "false_claim": c["wrong:race"], "missed_race": c["wrong:no race"],
                         "unknown": c["unknown"], "missing": c["missing"], "points": pts,
                         "cost_usd": round(cost, 2), "minutes": round(secs / 60, 1)})
        n_race = sum(truth[i]["truth"] == "race" for i in items)
        md = [f"### {title}", "", f"{len(items)} items: {n_race} with a race, {len(items) - n_race} without.", "",
              "| System | Correct | of which `race` | of which `no race` | Wrong | false claim | missed race | Unknown "
              "| Points | Cost ($) | Time (min) |", "|---|---|---|---|---|---|---|---|---|---|---|"]
        for r in rows:
            md.append(f"| {r['system']} | {r['correct']} | {r['correct_race']} | {r['correct_no_race']} | {r['wrong']} "
                      f"| {r['false_claim']} | {r['missed_race']} | {r['unknown']} | {r['points']} | {r['cost_usd']} "
                      f"| {r['minutes']} |")
            if r["missing"]:
                md.append(f"| | *{r['missing']} items have no answer yet and are counted as unknown* | | | | | | | | | |")
        return rows, "\n".join(md) + "\n"

    items = sorted(truth)
    out, parts = {}, ["# Task 1: judge a program (SV-COMP NoDataRace)\n"]
    out["all"], md = table(items, "All items")
    parts.append(md)
    if "g" in systems:
        open_items = [i for i in items if answers["g"].get(i) != "no race"]
        out["left_unknown_by_g"], md = table(open_items, "Items that Goblint leaves unknown")
        parts.append(md)
        proved = [i for i in items if answers["g"].get(i) == "no race"]
        out["proved_by_g"], md = table(proved, "Items that Goblint proves race-free")
        parts.append(md)
        # Reference point: answer `race` for everything Goblint leaves unknown.
        pts = sum(score(truth[i]["truth"], "race")[1] for i in open_items) + \
            sum(score(truth[i]["truth"], "no race")[1] for i in proved)
        parts.append(f"Reference point, \"Goblint, then call every unknown item a race\": {pts} points.\n")
        out["reference_all_unknown_race_points"] = pts
    folders = collections.defaultdict(list)
    for i in items:
        folders[truth[i]["folder"]].append(i)
    md = ["### By benchmark folder", "", "Each cell: correct / wrong / unknown.", "",
          "| Folder | Items | With a race | " + " | ".join(systems) + " |", "|---|---|---|" + "---|" * len(systems)]
    for folder, its in sorted(folders.items(), key=lambda kv: -len(kv[1])):
        cells = []
        for s in systems:
            c = collections.Counter(score(truth[i]["truth"], answers[s].get(i) or "unknown")[0] for i in its)
            cells.append(f"{c['correct']} / {c['wrong']} / {c['unknown']}")
        md.append(f"| {folder} | {len(its)} | {sum(truth[i]['truth'] == 'race' for i in its)} | " + " | ".join(cells) + " |")
    parts.append("\n".join(md) + "\n")
    md = ["### Wrong answers", "", "| System | Item | Folder | Truth | Answer |", "|---|---|---|---|---|"]
    for s in systems:
        for i in items:
            ans = answers[s].get(i)
            if ans and ans != "unknown" and ans != truth[i]["truth"]:
                md.append(f"| {s} | {i} | {truth[i]['folder']} | {truth[i]['truth']} | {ans} |")
    parts.append("\n".join(md) + "\n")
    # Stability: the same system run again (directories named <system>#2, <system>#3, ...).
    md = ["### Stability over repeated runs", "",
          "| System | Runs | Points of each run | Items with the same answer in every run | Items ever wrong |",
          "|---|---|---|---|---|"]
    for s, runs in repeats.items():
        if len(runs) < 2:
            continue
        ans = {r: {i: read_json(base / r / i / "answer.json")["answer"] for i in items
                   if (base / r / i / "answer.json").exists()} for r in runs}
        common = [i for i in items if all(i in ans[r] for r in runs)]
        same = sum(1 for i in common if len({ans[r][i] for r in runs}) == 1)
        wrong = sum(1 for i in common if any(score(truth[i]["truth"], ans[r][i])[0] == "wrong" for r in runs))
        pts = [sum(score(truth[i]["truth"], ans[r][i])[1] for i in common) for r in runs]
        md.append(f"| {s} | {len(runs)} | {', '.join(map(str, pts))} | {same} of {len(common)} | {wrong} |")
        out.setdefault("stability", {})[s] = {"runs": runs, "points": pts, "same": same, "items": len(common),
                                              "ever_wrong": wrong}
    if len(md) > 4:
        parts.append("\n".join(md) + "\n")
    (ROOT / "results").mkdir(exist_ok=True)
    (ROOT / "results/task1.md").write_text("\n".join(parts))
    write_json(ROOT / "results/task1.json", out)
    print("\n".join(parts))


if __name__ == "__main__":
    main()
