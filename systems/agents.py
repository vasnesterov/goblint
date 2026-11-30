"""Systems A and G+A.

A (`a`):    the agent alone. It reads the code and answers.
G+A (`ga`): the same agent with Goblint. Goblint runs first; the agent then works from Goblint's output and can
            run Goblint again with other settings. It may answer `no race` only when a Goblint run proves it.
`gao`:      a variant of G+A for Task 1 only ("open"): the same, but the agent may also answer `no race` on its
            own judgement. It separates the effect of Goblint's information from the effect of the proof rule.
`ga2`:      a revision of G+A for Task 2 only: before judging, one session looks for Goblint settings that make
            the whole analysis more precise, and only the warnings that remain are judged. (In `ga` every
            judging session searches for settings on its own and what one finds is not shared.)
`ga3`:      `ga2` plus grouping: Goblint's warnings that share two access lines are judged together as one
            object. Goblint reports one object as many warnings (one per field or per allocation), and judging
            them one by one costs the most and repeats the same claim.
`agc`:      "the agent proposes, Goblint checks" (Task 2 only). The agent works exactly as in A. Goblint, run
            with refined settings, then checks its answer in two ways: a candidate the agent did not call a
            race is dropped only if Goblint calls it safe, and every object Goblint cannot rule out that the
            agent did not claim is reported as `unknown`. No session judges Goblint's warnings.
All use the same model, effort, prompt (apart from the Goblint section) and limits.
"""
from __future__ import annotations

import pathlib
import shutil
import sys
import time

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "lib"))
sys.path.insert(0, str(ROOT / "systems/tools"))
import g as system_g  # noqa: E402
import goblint as gob  # noqa: E402
import goblint_tool  # noqa: E402
from agent import run_agent  # noqa: E402
from common import RUNS, read_json  # noqa: E402

PROMPTS = ROOT / "systems/prompts"
TASK1_MINUTES, TASK1_USD = 10, 5.0
# Inside G+A, Goblint gets at most this many of the 10 minutes; the agent gets the rest. Without the cap Goblint
# can use the whole limit on a file it cannot prove and leave the agent one minute.
TASK1_GOBLINT_MINUTES = 3

SCHEMA1 = {
    "type": "object",
    "properties": {
        "answer": {"type": "string", "enum": ["race", "no race", "unknown"]},
        "accesses": {"type": "array", "description": "for `race`: the two racing accesses",
                     "items": {"type": "object",
                               "properties": {"line": {"type": "integer"}, "what": {"type": "string"}},
                               "required": ["line", "what"]}},
        "explanation": {"type": "string", "description": "a few sentences: the interleaving, or why there is no race"},
        "goblint_args": {"type": "array", "items": {"type": "string"},
                         "description": "for `no race` with Goblint: the arguments of the run that proves it"},
    },
    "required": ["answer", "explanation"],
}


def _tool_script(session: pathlib.Path, task: str, item: pathlib.Path):
    """Put ./goblint into the agent's working directory."""
    s = session / "goblint"
    s.write_text(f"#!/bin/sh\nexec python3 {ROOT / 'systems/tools/goblint_tool.py'} {task} {item} \"$@\"\n")
    s.chmod(0o755)


def _g_result(task: str, item: pathlib.Path, out: pathlib.Path) -> tuple[dict, pathlib.Path]:
    """G's answer for this item: reuse the saved run of system G if there is one (Goblint is deterministic)."""
    saved = RUNS / task / item.parent.parent.name / "g" / item.name
    if (saved / "answer.json").exists():
        return read_json(saved / "answer.json"), saved
    return getattr(system_g, task)(item, out / "g"), out / "g"


def _g_task1_capped(item: pathlib.Path, out: pathlib.Path) -> tuple[dict, dict | None]:
    """Goblint's Task 1 result within TASK1_GOBLINT_MINUTES: (answer, warnings of the last level that finished).

    A saved run of system G is cut at the cap (its levels ran one after another, so the first levels within the
    cap are exactly what a capped run does); otherwise Goblint is run with the cap.
    """
    cap = TASK1_GOBLINT_MINUTES * 60
    saved = RUNS / "task1" / item.parent.parent.name / "g" / item.name
    if not (saved / "answer.json").exists():
        saved = out / "g"
        ans = system_g.task1(item, saved, minutes=TASK1_GOBLINT_MINUTES)
    else:
        ans = read_json(saved / "answer.json")
    used, answer, last = 0.0, "unknown", None
    for lv in ans["detail"]["levels"]:
        if used + lv["secs"] > cap + 5:
            used = cap
            break
        used += lv["secs"]
        if lv["result"] is not None:
            last = lv["level"]
        if lv["result"] == "true":
            answer = "no race"
            break
    warn = None
    if last is not None:
        log = (saved / f"goblint-level{last}.log").read_text()
        warn = {"level": last, "summary": gob.race_summary(log), "warnings": gob.warnings(log, ["/in/"])}
    return {"answer": answer, "secs": round(used, 1), "levels": ans["detail"]["levels"]}, warn


def task1(item: pathlib.Path, out: pathlib.Path, system: str) -> dict:
    meta = read_json(item / "task.json")
    with_goblint = system in ("ga", "gao")
    proof_needed = system == "ga"
    g_secs, section, g_ans = 0.0, "", None
    session = out / "session"
    if session.exists():
        shutil.rmtree(session)
    session.mkdir(parents=True)
    shutil.copy(item / meta["file"], session / meta["file"])

    if with_goblint:
        g_ans, w = _g_task1_capped(item, out)
        g_secs = g_ans["secs"]
        if g_ans["answer"] == "no race":            # Goblint's proof is final; the agent does not run
            return {"answer": "no race", "detail": {"by": "goblint", "levels": g_ans["levels"]},
                    "meta": {"secs": g_secs, "cost_usd": 0.0, "ended": "finished", "goblint_secs": g_secs}}
        if w:
            s = w["summary"] or {}
            output = (f"SV-COMP result: unknown\nMemory locations: {s.get('safe')} safe, {s.get('vulnerable')} "
                      f"vulnerable, {s.get('unsafe')} unsafe\n" + gob.format_warnings(w["warnings"]))
            level = w["level"]
        else:
            output, level = "(no level finished within the time limit)", "-"
        section = (PROMPTS / "task1_goblint.md").read_text().format(
            level=level, goblint_output=output, run_seconds=goblint_tool.RUN_SECONDS,
            goblint_minutes=TASK1_GOBLINT_MINUTES,
            allowed=", ".join(gob.ALLOWED_PREFIXES),
            rule=(PROMPTS / ("task1_goblint_rule.md" if proof_needed else "task1_goblint_norule.md")).read_text())
        _tool_script(session, "task1", item)

    minutes = max(1.0, TASK1_MINUTES - g_secs / 60)
    prompt = (PROMPTS / "task1.md").read_text().format(
        file=meta["file"], lines=(item / meta["file"]).read_text().count("\n"), data_model=meta["data_model"],
        minutes=int(minutes), goblint_section=section)
    rec = run_agent(prompt, session, SCHEMA1, minutes=minutes, max_usd=TASK1_USD,
                    shell_patterns=["./goblint *"] if with_goblint else [])
    if rec["ended"] == "error":
        raise RuntimeError(f"agent session failed: {rec['error']}")
    ans = rec["answer"] or {}
    answer = ans.get("answer", "unknown")
    detail = {"by": "agent", "agent": ans}
    t0 = time.time()
    if proof_needed and answer == "no race":        # the agent's `no race` counts only if Goblint proves it
        proved, text = goblint_tool.run_task1(item, ans.get("goblint_args") or [], timeout=300)
        detail["recheck"] = {"proved": proved, "output": text[:2000]}
        if not proved:
            answer = "unknown"
    return {"answer": answer, "detail": detail,
            "meta": {"secs": round(g_secs + rec["secs"] + time.time() - t0, 1), "cost_usd": rec["cost_usd"],
                     "ended": rec["ended"], "goblint_secs": g_secs, "agent_secs": rec["secs"],
                     "turns": rec["turns"], "tool_calls": rec["tool_calls"]}}


# ---------------------------------------------------------------- Task 2
# Limits per program (kind "project") and per single-file program (kind "file"): minutes, dollars.
TASK2_LIMITS = {"project": (240, 100.0), "file": (10, 5.0)}
BATCH = 8                       # candidates judged in one session
PARALLEL = {"project": 4, "file": 1}

_ACCESS = {"type": "object", "properties": {"file": {"type": "string"}, "line": {"type": "integer"}},
           "required": ["file", "line"]}
SCHEMA_CANDIDATES = {
    "type": "object",
    "properties": {"candidates": {"type": "array", "items": {
        "type": "object",
        "properties": {"location": {"type": "string"}, "accesses": {"type": "array", "items": _ACCESS}},
        "required": ["location", "accesses"]}}},
    "required": ["candidates"],
}
SCHEMA_JUDGE = {
    "type": "object",
    "properties": {
        "verdicts": {"type": "array", "items": {
            "type": "object",
            "properties": {"id": {"type": "string"}, "verdict": {"type": "string", "enum": ["race", "no race", "unknown"]},
                           "access_lines": {"type": "array", "items": _ACCESS},
                           "reason": {"type": "string"},
                           "goblint_args": {"type": "array", "items": {"type": "string"}}},
            "required": ["id", "verdict", "reason"]}},
        "extra_races": {"type": "array", "items": {
            "type": "object",
            "properties": {"location": {"type": "string"}, "access_lines": {"type": "array", "items": _ACCESS},
                           "reason": {"type": "string"}},
            "required": ["location", "access_lines", "reason"]}},
    },
    "required": ["verdicts"],
}
SCHEMA_REFINE = {
    "type": "object",
    "properties": {"goblint_args": {"type": "array", "items": {"type": "string"}},
                   "unsafe": {"type": "integer"}, "note": {"type": "string"}},
    "required": ["goblint_args", "note"],
}
REFINE_LIMITS = {"project": (30, 10.0), "file": (3, 1.0)}        # minutes, dollars
_NO_RACE_RULE = (" You may give this verdict only if a Goblint run no longer warns about the candidate: put the "
                 "exact arguments of that run in `goblint_args`. The run is repeated to check; if Goblint still "
                 "warns, your verdict is recorded as `unknown`.")
_CONFIG_NOTE = {"default": "its most precise standard configuration",
                "large-program": "a coarse configuration; the default one did not finish on this program"}


def _format_candidates(cands, with_goblint: bool) -> str:
    lines = []
    for c in cands:
        lines.append(f"{c['id']}  {c['location']}")
        for a in c["accesses"][:MAX_SHOWN]:
            extra = ""
            if with_goblint and "locks" in a:
                extra = f"   {a['kind']}; locks held: {{{', '.join(a['locks'])}}}; thread: {a['thread']}; exp: {a['exp']}"
            lines.append(f"    {a['file']}:{a['line']}{extra}")
        if len(c["accesses"]) > MAX_SHOWN:
            lines.append(f"    ... and {len(c['accesses']) - MAX_SHOWN} more access lines")
    return "\n".join(lines)


MAX_SHOWN = 40          # access lines of one group shown to the agent


def _group(warnings):
    """Merge warnings that share two access lines (or have the same lines) into one candidate.

    The candidate lists the member locations and the union of their accesses, most-shared lines first.
    """
    keys = [frozenset((a["file"], a["line"]) for a in w["accesses"]) for w in warnings]
    parent = list(range(len(warnings)))

    def find(i):
        while parent[i] != i:
            parent[i] = parent[parent[i]]
            i = parent[i]
        return i
    for i in range(len(warnings)):
        for j in range(i):
            if keys[i] == keys[j] or len(keys[i] & keys[j]) >= 2:
                parent[find(i)] = find(j)
    members = {}
    for i, w in enumerate(warnings):
        members.setdefault(find(i), []).append(w)
    groups = []
    for ws in members.values():
        count, first = {}, {}
        for w in ws:
            for a in w["accesses"]:
                k = (a["file"], a["line"], a["kind"])
                count[k] = count.get(k, 0) + 1
                first.setdefault(k, a)
        accesses = [first[k] for k in sorted(count, key=lambda k: (-count[k], k))]
        names = [w["location"] for w in ws]
        label = names[0] if len(names) == 1 else f"{len(names)} locations: " + "; ".join(names[:6]) + \
            (" ..." if len(names) > 6 else "")
        groups.append({"location": label, "accesses": accesses, "members": names})
    return groups


def _refine(item, item_dir, out, config, summary, warnings):
    """G+A revision: one session looks for more precise Goblint settings for the whole program.

    Returns (the warnings to judge, a record of the step). The agent's settings are used only if the wrapper's
    own run of Goblint with them finishes and leaves fewer warnings; those warnings then replace the original
    ones, and every warning that disappeared has been proved away by Goblint.
    """
    from common import write_json
    minutes, usd = REFINE_LIMITS[item["kind"]]
    session = out / "refine"
    if session.exists():
        shutil.rmtree(session)
    session.mkdir(parents=True)
    write_json(session / "candidates.json", [])
    _tool_script(session, "task2", item_dir)
    prompt = (PROMPTS / "task2_refine.md").read_text().format(
        src=item["src"], config=config, config_note=_CONFIG_NOTE[config],
        summary=f"{summary['safe']} safe, {summary['vulnerable']} vulnerable, {summary['unsafe']} unsafe memory locations",
        run_seconds=system_g.TASK2_ATTEMPT_SECONDS[item["kind"]], allowed=", ".join(gob.ALLOWED_PREFIXES),
        minutes=minutes)
    rec = run_agent(prompt, session, SCHEMA_REFINE, minutes=minutes, max_usd=usd, add_dirs=[item["src"]],
                    shell_patterns=["./goblint *"])
    step = {"step": "refine", **{k: rec[k] for k in ("ended", "secs", "cost_usd", "tool_calls", "error")},
            "args": None, "warnings_before": len(warnings), "warnings_after": len(warnings)}
    args = (rec["answer"] or {}).get("goblint_args")
    if args:
        try:
            meta, log = goblint_tool.cached_task2_run(item_dir, args)
        except ValueError:
            meta = {"finished": False}
        if meta["finished"]:
            refined = gob.warnings(log, [item["mount"].rstrip("/") + "/"])
            if len(refined) < len(warnings):
                step.update(args=args, warnings_after=len(refined), summary=meta["summary"])
                return refined, step
    return warnings, step


def task2(item_dir: pathlib.Path, out: pathlib.Path, system: str) -> dict:
    """Find the races in one program, in two steps.

    Step 1, candidates: for G+A, Goblint's warnings; for A, a session in which the agent lists the candidates.
    Step 2, verdicts: sessions that judge the candidates in batches. The prompt is the same for both systems,
    except that G+A also sees Goblint's facts, can re-run Goblint, and may say `no race` only with a Goblint proof.
    Reports: `race` verdicts and extra races at level `race`; `unknown` (and unanswered) candidates at level
    `unknown`; `no race` candidates are left out.
    """
    import tsan
    from common import pmap
    if system == "agc":
        return task2_agc(item_dir, out)
    item = tsan.load_item(item_dir)
    with_goblint = system in ("ga", "ga2", "ga3")
    minutes, usd = TASK2_LIMITS[item["kind"]]
    t0, cost, sessions = time.time(), 0.0, []
    src_note = "" if item["kind"] == "project" else "; it is one small file"
    common = (PROMPTS / "task2_common.md").read_text().format(src=item["src"], src_note=src_note)
    g_secs, config = 0.0, None

    # ---- step 1: candidates
    if with_goblint:
        g_ans, g_dir = _g_result("task2", item_dir, out)
        g_secs, config = g_ans["meta"]["secs"], g_ans["detail"]["config"]
        cands = read_json(g_dir / "warnings.json")["warnings"] if config else []
        if system in ("ga2", "ga3") and cands:
            cands, refine = _refine(item, item_dir, out, config, read_json(g_dir / "warnings.json")["summary"], cands)
            cost += refine["cost_usd"] or 0
            sessions.append(refine)
        if system == "ga3":
            n_warnings = len(cands)
            cands = _group(cands)
            sessions.append({"step": "group", "ended": "finished", "warnings": n_warnings, "groups": len(cands)})
    else:
        m1 = min(20, minutes * 0.4)
        prompt = (PROMPTS / "task2_candidates.md").read_text().format(common=common, minutes=int(m1))
        rec = run_agent(prompt, out / "candidates", SCHEMA_CANDIDATES, minutes=m1, max_usd=usd * 0.3,
                        add_dirs=[item["src"]])
        if rec["ended"] == "error":
            raise RuntimeError(f"candidate session failed: {rec['error']}")
        cost += rec["cost_usd"] or 0
        sessions.append({"step": "candidates", **{k: rec[k] for k in ("ended", "secs", "cost_usd", "tool_calls")}})
        cands = [c for c in (rec["answer"] or {}).get("candidates", []) if c.get("accesses")]
    cands = sorted(cands, key=lambda c: c["location"])
    for i, c in enumerate(cands):
        c["id"] = f"C{i + 1:03d}"
    from common import write_json
    write_json(out / "candidates.json", cands)

    # ---- step 2: verdicts, in batches
    batches = [cands[i:i + BATCH] for i in range(0, len(cands), BATCH)]
    left_min = minutes - (time.time() - t0 + g_secs) / 60
    waves = max(1, -(-len(batches) // PARALLEL[item["kind"]]))            # batches run PARALLEL at a time
    b_minutes = max(2.0, min(15.0, left_min / waves))
    b_usd = max(0.5, (usd - cost) / max(1, len(batches)))
    section = ""
    if with_goblint and config:
        note = _CONFIG_NOTE[config]
        refined = next((x for x in sessions if x["step"] == "refine" and x["args"]), None)
        if refined:
            note += "; these are the warnings left with the more precise settings `" + " ".join(refined["args"]) + "`"
        if system == "ga3":
            note += ("; warnings on the same accesses are shown as one candidate, because Goblint reports one "
                     "object as several locations")
        section = (PROMPTS / "task2_goblint.md").read_text().format(
            config=config, config_note=note,
            run_seconds=system_g.TASK2_ATTEMPT_SECONDS[item["kind"]], allowed=", ".join(gob.ALLOWED_PREFIXES))

    def judge(k_batch):
        k, batch = k_batch
        session = out / f"batch{k:03d}"
        if session.exists():
            shutil.rmtree(session)
        session.mkdir(parents=True)
        write_json(session / "candidates.json", batch)
        if with_goblint:
            _tool_script(session, "task2", item_dir)
        prompt = (PROMPTS / "task2_judge.md").read_text().format(
            common=common, n=len(batch), candidates=_format_candidates(batch, with_goblint),
            no_race_rule=_NO_RACE_RULE if with_goblint else "", goblint_section=section, minutes=int(b_minutes))
        rec = run_agent(prompt, session, SCHEMA_JUDGE, minutes=b_minutes, max_usd=b_usd, add_dirs=[item["src"]],
                        shell_patterns=["./goblint *"] if with_goblint else [])
        return batch, rec

    results = pmap(judge, list(enumerate(batches, 1)), PARALLEL[item["kind"]])

    # ---- reports
    reports, verdicts = [], []
    for batch, rec in results:
        cost += rec["cost_usd"] or 0
        sessions.append({"step": "judge", **{k: rec[k] for k in ("ended", "secs", "cost_usd", "tool_calls", "error")}})
        ans = rec["answer"] or {}
        by_id = {v["id"]: v for v in ans.get("verdicts", [])}
        for c in batch:
            v = by_id.get(c["id"], {"verdict": "unknown", "reason": "(no verdict given)"})
            verdict = v["verdict"]
            entry = {"id": c["id"], "location": c["location"], "agent_verdict": verdict, "reason": v.get("reason", "")}
            if with_goblint and verdict == "no race":      # counts only if Goblint no longer warns
                gone, text = goblint_tool.run_task2(item_dir, v.get("goblint_args") or [], [c])
                entry["recheck"] = {"args": v.get("goblint_args"), "proved": c["id"] in gone}
                if c["id"] not in gone:
                    verdict = "unknown"
            entry["verdict"] = verdict
            verdicts.append(entry)
            plain = [{k: a[k] for k in ("file", "line", "end_line", "kind") if k in a} for a in c["accesses"]]
            if verdict == "race":
                lines = [a for a in v.get("access_lines", []) if "file" in a and "line" in a][:2]
                reports.append({"location": c["location"], "level": "race", "accesses": lines or plain,
                                "reason": v.get("reason", "")})
            elif verdict == "unknown":
                reports.append({"location": c["location"], "level": "unknown", "accesses": plain})
        for x in ans.get("extra_races", []):
            lines = [a for a in x.get("access_lines", []) if "file" in a and "line" in a][:2]
            if lines:
                reports.append({"location": x["location"], "level": "race", "accesses": lines,
                                "reason": x.get("reason", ""), "extra": True})
    write_json(out / "verdicts.json", verdicts)
    failed = sum(1 for s in sessions if s["ended"] == "error")
    if failed and failed == len([s for s in sessions if s["step"] == "judge"]):
        raise RuntimeError("every judging session failed")
    return {"answer": reports,
            "detail": {"candidates": len(cands), "goblint_config": config, "sessions": sessions,
                       "verdicts": {k: sum(1 for v in verdicts if v["verdict"] == k) for k in ("race", "unknown", "no race")}},
            "meta": {"secs": round(time.time() - t0 + g_secs, 1), "cost_usd": round(cost, 3),
                     "ended": "finished", "goblint_secs": g_secs}}


# ---------------------------------------------------------------- Task 2, variant agc
def _saved(task, item_dir, system):
    d = RUNS / task / item_dir.parent.parent.name / system / item_dir.name
    return d if (d / "answer.json").exists() else None


def task2_agc(item_dir: pathlib.Path, out: pathlib.Path) -> dict:
    """The agent proposes, Goblint checks.

    1. The agent's answer: system A's candidates and verdicts (a saved run of A is reused, so that this variant
       differs from A only by the check; otherwise A is run here).
    2. Goblint with refined settings (the refine step of ga3/ga2; reused if saved) and with `allglobs`, so that
       it also lists the locations it proves safe.
    3. The check, for each candidate of the agent:
         agent says `race`            -> reported as `race`, whatever Goblint says
         otherwise, Goblint: safe     -> dropped: Goblint proves it
         otherwise, Goblint: warned   -> covered by Goblint's report below
         otherwise (Goblint has not seen these accesses) -> reported as `unknown`
       Then every group of Goblint warnings that matches no `race` claim is reported as `unknown`.
    """
    import reports as R
    import tsan
    from common import write_json
    item = tsan.load_item(item_dir)
    out.mkdir(parents=True, exist_ok=True)
    t0 = time.time()
    a_dir = _saved("task2", item_dir, "a")
    if a_dir is None:
        a_dir = out / "a"
        write_json(a_dir / "answer.json", task2(item_dir, a_dir, "a"))
    a_ans = read_json(a_dir / "answer.json")
    cands = {c["id"]: c for c in read_json(a_dir / "candidates.json")}
    verdicts = read_json(a_dir / "verdicts.json")
    cost, secs = a_ans["meta"]["cost_usd"] or 0, a_ans["meta"]["secs"]

    g_ans, g_dir = _g_result("task2", item_dir, out)
    config = g_ans["detail"]["config"]
    secs += g_ans["meta"]["secs"]
    races = [r for r in a_ans["answer"] if r["level"] == "race"]
    detail = {"goblint_config": config, "a_run": str(a_dir.relative_to(ROOT))}
    if not config:                                     # Goblint did not finish at all: nothing to check with
        return {"answer": a_ans["answer"], "detail": detail,
                "meta": {"secs": round(secs, 1), "cost_usd": round(cost, 3), "ended": "finished"}}

    base = read_json(g_dir / "warnings.json")
    refine = None
    for variant in ("ga3", "ga2"):
        d = _saved("task2", item_dir, variant)
        if d:
            refine = next((x for x in read_json(d / "answer.json")["detail"]["sessions"] if x["step"] == "refine"), None)
            break
    if refine is None and base["warnings"]:
        _, refine = _refine(item, item_dir, out, config, base["summary"], base["warnings"])
    args = (refine or {}).get("args") or [f"config={config}"]
    if refine:
        cost += refine.get("cost_usd") or 0
        secs += refine.get("secs") or 0
    meta, log = goblint_tool.cached_task2_run(item_dir, args, also=["--enable", "allglobs"])
    if not meta["finished"]:                           # listing every location was too much: use the base run
        args = [f"config={config}"]
        meta, log = goblint_tool.cached_task2_run(item_dir, args, also=["--enable", "allglobs"])
    secs += meta["secs"]
    locs = gob.locations(log, [item["mount"].rstrip("/") + "/"]) if meta["finished"] else \
        [dict(w, status="unsafe") for w in base["warnings"]]
    unsafe = [x for x in locs if x["status"] == "unsafe"]
    safe = [x for x in locs if x["status"] == "safe"]

    def goblint_says(c):
        if any(R.same_item(w, c) for w in unsafe):
            return "warned"
        return "safe" if any(R.same_item(x, c) for x in safe) else "unseen"

    reports, checked = list(races), []
    for v in verdicts:
        c = cands[v["id"]]
        says = goblint_says(c)
        checked.append({"id": c["id"], "location": c["location"], "agent": v["verdict"], "goblint": says})
        if v["verdict"] != "race" and says == "unseen":
            reports.append({"location": c["location"], "level": "unknown", "accesses": c["accesses"]})
    groups = _group(unsafe)
    for grp in groups:
        if not any(R.same_item(grp, r) for r in races):
            reports.append({"location": grp["location"], "level": "unknown",
                            "accesses": [{k: a[k] for k in ("file", "line", "end_line", "kind")} for a in grp["accesses"]]})
    write_json(out / "checked.json", checked)
    table = {}
    for x in checked:
        key = f"{x['agent']} / {x['goblint']}"
        table[key] = table.get(key, 0) + 1
    detail.update(goblint_args=args, locations={"unsafe": len(unsafe), "safe": len(safe)}, groups=len(groups),
                  agent_vs_goblint=table)
    return {"answer": reports, "detail": detail,
            "meta": {"secs": round(secs + time.time() - t0, 1), "cost_usd": round(cost, 3), "ended": "finished"}}
