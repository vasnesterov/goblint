#!/usr/bin/env python3
"""Checker for Task 2 (find the races). It sees only the reports; it treats every system the same way.

Truth, per program:
  - races ThreadSanitizer saw: data/<bench>/truth/<item>.json (plain test runs) and Task 3 hits
    (runs/task3/<bench>/hits/<item>.json). These are certainly real. One true item is one memory location
    (as ThreadSanitizer names it) with all pairs of access sites seen racing on it; a report matches it if it
    covers one of those pairs.
  - hand labels: labels/<bench>/<item>.json = [{"accesses": [two access lines], "label": "race" | "no race"}].
    Items still to label are written to results/task2-to-label.json: every `race` report that TSan has not
    confirmed, plus 25 random other reports per program (single-file programs: all reports).

Score, per system and program. A system's answer on an item is the level of its report that matches the item
(`race` or `unknown`), or `no race` if it has no such report (see lib/reports.py for the matching rule).
  - on each true race:        `race` = correct, `unknown` = unknown, `no race` = wrong (missed race)
  - on each item labelled `no race`: `no race` = correct, `unknown` = unknown, `race` = wrong (false claim)
Also counted: how many reports each system makes at each level; how many of its `race` reports are confirmed,
refuted or still unlabelled; and, among the true races a system missed, how many it reported with only one of
the two access lines right (the matching rule needs both).

Usage: tasks/check2.py [--systems g,a,ga,ga2,ga3,agc]
Writes results/task2.md, results/task2.json and results/task2-to-label.json.
"""
import argparse
import pathlib
import random
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "lib"))
import reports as R  # noqa: E402
from common import DATA, RUNS, read_json, write_json  # noqa: E402

BENCHES = ["real", "sctbench"]


def matches(report, item) -> bool:
    """Does the report match the item? A true race seen by TSan is a memory location with the pairs of access
    sites seen on it (`keys`): the report must cover one of the pairs. A hand-labelled item is a report."""
    if "keys" in item:
        return any(R.covers_race(report, k) for k in item["keys"])
    return R.same_item(report, item)


def answer_on(reps, item) -> str:
    """Level of the system's best report matching the item."""
    levels = {r["level"] for r in reps if matches(r, item)}
    return "race" if "race" in levels else "unknown" if "unknown" in levels else "no race"


def distinct(reps):
    """Drop `race` reports that repeat the access lines of an earlier `race` report (the agent systems judge in
    batches, and several batches may report the same race)."""
    seen, out = set(), []
    for r in reps:
        key = tuple(sorted({(a["file"], a["line"]) for a in r["accesses"]}))
        if r["level"] == "race":
            if key in seen:
                continue
            seen.add(key)
        out.append(r)
    return out


def touches(reps, item) -> bool:
    """Weaker than a match: some report shares at least one access line with the item."""
    return any(R.access_match(a, b) for r in reps for a in r["accesses"] for b in item["accesses"])


def load_truth(bench, item_id):
    """(true items, items labelled `no race`).

    True items: the memory locations on which ThreadSanitizer saw a race, in plain test runs or in Task 3,
    merged as described below. Hand labels add further true items and the `no race` items.
    """
    locs = {}
    for f in (DATA / bench / "truth" / f"{item_id}.json", RUNS / "task3" / bench / "hits" / f"{item_id}.json"):
        if f.exists():
            for loc, keys in read_json(f).get("locations", {}).items():
                locs.setdefault(loc, set()).update(keys)
    # Two pairs of access sites belong to the same item if TSan saw both on one memory location. So array
    # elements and objects of one kind, which race at the same statements, become one item, while fields that
    # race at different statements stay apart.
    parent = {}

    def find(k):
        while parent.setdefault(k, k) != k:
            parent[k] = parent[parent[k]]
            k = parent[k]
        return k
    for keys in locs.values():
        keys = sorted(keys)
        for k in keys[1:]:
            parent[find(k)] = find(keys[0])
    groups = {}
    for loc, keys in sorted(locs.items()):
        g = groups.setdefault(find(sorted(keys)[0]), {"keys": set(), "locations": []})
        g["keys"] |= keys
        g["locations"].append(loc)
    true_items = [{"keys": sorted(g["keys"]), "location": g["locations"][0], "level": "race",
                   "accesses": [R.site(s) for k in sorted(g["keys"]) for s in k.split(" <-> ")]}
                  for _, g in sorted(groups.items())]
    labels = []
    f = ROOT / "labels" / bench / f"{item_id}.json"
    if f.exists():
        labels = [x for x in read_json(f) if x.get("label") in ("race", "no race")]
    true_items += [{"accesses": x["accesses"], "level": "race", "location": x.get("location", "")}
                   for x in labels if x["label"] == "race" and not any(matches(x, t) for t in true_items)]
    false_items = [x for x in labels if x["label"] == "no race"]
    return true_items, false_items


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--systems", default="g,a,ga,ga2,ga3,agc")
    a = ap.parse_args()
    systems = [s for s in a.systems.split(",") if any((RUNS / "task2" / b / s).exists() for b in BENCHES)]
    out, to_label, md = {}, {}, ["# Task 2: find the races\n"]
    for bench in BENCHES:
        rows, totals = [], {s: dict(race=0, race_ok=0, race_bad=0, race_open=0, unknown=0, t_found=0, t_unknown=0,
                                    t_missed=0, t_missed_touch=0, f_correct=0, f_unknown=0, f_wrong=0, cost=0.0, secs=0.0, items=0)
                            for s in systems}
        n_true = n_false = n_items = 0
        for item_dir in sorted((DATA / bench / "items").iterdir()):
            iid = item_dir.name
            answers = {}
            for s in systems:
                f = RUNS / "task2" / bench / s / iid / "answer.json"
                if f.exists():
                    answers[s] = read_json(f)
            if not answers:
                continue
            n_items += 1
            true_items, false_items = load_truth(bench, iid)
            n_true += len(true_items)
            n_false += len(false_items)
            row = {"item": iid, "true_races": len(true_items), "labelled_no_race": len(false_items)}
            pool = []
            for s in systems:
                if s not in answers:
                    continue
                reps = distinct(answers[s]["answer"])
                t = totals[s]
                t["items"] += 1
                t["cost"] += answers[s]["meta"].get("cost_usd") or 0
                t["secs"] += answers[s]["meta"].get("secs") or 0
                c = dict(race=0, race_ok=0, race_bad=0, race_open=0, unknown=0, t_found=0, t_unknown=0, t_missed=0,
                         t_missed_touch=0)
                for r in reps:
                    pool.append(r)
                    if r["level"] == "race":
                        c["race"] += 1
                        if any(matches(r, ti) for ti in true_items):
                            c["race_ok"] += 1
                        elif any(matches(r, fi) for fi in false_items):
                            c["race_bad"] += 1
                        else:
                            c["race_open"] += 1
                    else:
                        c["unknown"] += 1
                for ti in true_items:
                    ans = answer_on(reps, ti)
                    c[{"race": "t_found", "unknown": "t_unknown", "no race": "t_missed"}[ans]] += 1
                    c["t_missed_touch"] += ans == "no race" and touches(reps, ti)
                for fi in false_items:
                    t[{"no race": "f_correct", "unknown": "f_unknown", "race": "f_wrong"}[answer_on(reps, fi)]] += 1
                for k, v in c.items():
                    t[k] += v
                row[s] = c
            rows.append(row)
            # what still needs a hand label
            def key(r):
                return tuple(sorted({(x["file"], x["line"]) for x in r["accesses"]}))

            def entry(r):
                return {"location": r["location"], "accesses": r["accesses"], "claimed_race": r["level"] == "race",
                        "reason": r.get("reason", ""), "label": ""}
            known = true_items + false_items
            claimed = []
            for r in {key(r): r for r in pool if r["level"] == "race"}.values():
                if not any(matches(r, x) for x in known + claimed):
                    claimed.append(r)
            others = sorted({key(r): r for r in pool if r["level"] != "race"}.items())
            if bench == "real":
                others = random.Random(6215).sample(others, min(40, len(others)))
            picked = []
            for _, r in others:
                if len(picked) < 25 or bench != "real":
                    if not any(matches(r, x) for x in known + claimed + picked):
                        picked.append(r)
            if claimed or picked:
                to_label.setdefault(bench, {})[iid] = [entry(r) for r in claimed + picked]
        out[bench] = {"items": rows, "totals": totals}
        md += [f"## {bench}", "", f"{n_items} programs. Known true races: {n_true}. Items labelled `no race`: {n_false}.",
               "", "| System | Reports `race` | confirmed | refuted | not yet labelled | Reports `unknown` | True races: "
               "claimed `race` | left `unknown` | missed | (missed, but one line reported) | No-race items: correct | unknown "
               "| wrong | Cost ($) | Time (min) |", "|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|"]
        for s in systems:
            t = totals[s]
            md.append(f"| {s} | {t['race']} | {t['race_ok']} | {t['race_bad']} | {t['race_open']} | {t['unknown']} "
                      f"| {t['t_found']} | {t['t_unknown']} | {t['t_missed']} | {t['t_missed_touch']} | {t['f_correct']} | {t['f_unknown']} "
                      f"| {t['f_wrong']} | {t['cost']:.2f} | {t['secs'] / 60:.1f} |")
        md.append("")
        if bench == "real":
            md += ["| Program | True races | " + " | ".join(f"{s}: race / unknown reports; true races claimed / unknown / missed"
                                                           for s in systems) + " |", "|---|---|" + "---|" * len(systems)]
            for row in rows:
                cells = []
                for s in systems:
                    c = row.get(s)
                    cells.append(f"{c['race']} / {c['unknown']}; {c['t_found']} / {c['t_unknown']} / {c['t_missed']}"
                                 if c else "-")
                md.append(f"| {row['item']} | {row['true_races']} | " + " | ".join(cells) + " |")
            md.append("")
    n_label = sum(len(v) for b in to_label.values() for v in b.values())
    md.append(f"{n_label} items still need a hand label: see results/task2-to-label.json.\n")
    (ROOT / "results").mkdir(exist_ok=True)
    (ROOT / "results/task2.md").write_text("\n".join(md))
    write_json(ROOT / "results/task2.json", out)
    write_json(ROOT / "results/task2-to-label.json", to_label)
    print("\n".join(md))


if __name__ == "__main__":
    main()
