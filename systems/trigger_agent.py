"""Task 3 system `agent`: the trigger agent.

One session per target. The agent reads the source, experiments in the sandbox, and leaves its best test in
./test.sh. Its own statement about success does not count; the checker runs the script afterwards.
"""
from __future__ import annotations

import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "lib"))
sys.path.insert(0, str(ROOT / "systems/tools"))
import sandbox_tool  # noqa: E402
import trigger  # noqa: E402
import tsan  # noqa: E402
from agent import run_agent  # noqa: E402
from common import remove_tree, write_json  # noqa: E402

MINUTES, USD = 30, 5.0
SCHEMA = {
    "type": "object",
    "properties": {"outcome": {"type": "string", "enum": ["hit", "no hit", "cannot happen"]},
                   "explanation": {"type": "string"}},
    "required": ["outcome", "explanation"],
}


def agent(item_dir: pathlib.Path, target: dict, out: pathlib.Path, minutes: float = MINUTES) -> dict:
    item = tsan.load_item(item_dir)
    session = out / "session"
    if session.exists():
        remove_tree(session)                       # an interrupted run may have left root-owned files
    session.mkdir(parents=True)
    write_json(session / "target.json", target)
    tool = ROOT / "systems/tools/sandbox_tool.py"
    for name in ("sbx", "check"):
        s = session / name
        arg = ' "$1"' if name == "sbx" else ""
        s.write_text(f"#!/bin/sh\nexec python3 {tool} {name} {item_dir} {session}{arg}\n")
        s.chmod(0o755)
    run_note = ""
    if item.get("run_args"):
        run_note = f"- The program is normally run as `\"$BIN\" {item['run_args']}`.\n"
    prompt = (ROOT / "systems/prompts/task3.md").read_text().format(
        binary=item["binary"], location=target["location"] or "(not named)",
        accesses="\n".join(f"- {a['file']}:{a['line']}" for a in target["accesses"]),
        src=item["src"], mount=item["mount"], sbx_seconds=sandbox_tool.SBX_SECONDS,
        plain_note=" and `$PLAIN` is the normal build" if item.get("plain_dir") else "",
        run_note=run_note, check_runs=sandbox_tool.CHECK_RUNS, runs=trigger.RUNS, run_timeout=trigger.run_timeout(item),
        minutes=int(minutes))
    rec = run_agent(prompt, session, SCHEMA, minutes=minutes, max_usd=USD, add_dirs=[item["src"]],
                    shell_patterns=["./sbx *", "./check", "./check *"], writable=True)
    if rec["ended"] == "error":
        raise RuntimeError(f"agent session failed: {rec['error']}")
    script = (session / "test.sh").read_text() if (session / "test.sh").exists() else None
    return {"script": script,
            "meta": {"secs": rec["secs"], "cost_usd": rec["cost_usd"], "ended": rec["ended"],
                     "tool_calls": rec["tool_calls"], "agent_says": rec["answer"]}}
