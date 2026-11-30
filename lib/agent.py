"""Run one agent session with `claude -p`, isolated from this machine's Claude Code configuration.

The session:
  - uses the subscription token in the file named by $RACE_TOKEN_FILE, or else $CLAUDE_CODE_OAUTH_TOKEN;
  - uses its own empty configuration directory (.claude-run), so no user settings, memory, plugins or MCP servers;
  - runs in restricted mode: file tools are confined to the working directory and --add-dir directories, and
    shell commands are refused unless they match an allowed pattern;
  - must return a JSON answer that fits the given schema;
  - is killed at the time limit and stops at the dollar limit.
Costs are API-equivalent dollars as reported by Claude Code.
"""
from __future__ import annotations

import json
import os
import pathlib
import signal
import subprocess
import time

from common import ROOT

MODEL = os.environ.get("RACE_MODEL", "claude-opus-5-5")
EFFORT = os.environ.get("RACE_EFFORT", "high")
CONFIG_DIR = ROOT / ".claude-run"


def _env():
    env = {k: v for k, v in os.environ.items() if k not in ("ANTHROPIC_API_KEY", "ANTHROPIC_AUTH_TOKEN")}
    if env.get("RACE_TOKEN_FILE"):
        env["CLAUDE_CODE_OAUTH_TOKEN"] = pathlib.Path(env["RACE_TOKEN_FILE"]).expanduser().read_text().strip()
    elif not env.get("CLAUDE_CODE_OAUTH_TOKEN"):
        raise RuntimeError("no token: set RACE_TOKEN_FILE to a file holding a Claude Code subscription token, "
                           "or set CLAUDE_CODE_OAUTH_TOKEN")
    env["CLAUDE_CONFIG_DIR"] = str(CONFIG_DIR)
    return env


def run_agent(prompt: str, workdir, schema: dict, *, minutes: float, max_usd: float, add_dirs=(),
              shell_patterns=(), writable=False, model=None, effort=None, retries=2) -> dict:
    """Run a session. Returns {answer, ended, secs, cost_usd, turns, tool_calls, error}.

    answer is the schema-valid JSON object, or None. ended is one of: finished, time_limit, budget_limit, error.
    shell_patterns: commands the agent may run, e.g. ["./goblint *"]; everything else is refused.
    writable: let the agent create and edit files in workdir (never in add_dirs).
    Files written to workdir: prompt.md, transcript.jsonl.
    """
    workdir = pathlib.Path(workdir)
    workdir.mkdir(parents=True, exist_ok=True)
    (workdir / "prompt.md").write_text(prompt)
    files = ["Read", "Grep", "Glob"] + (["Write", "Edit"] if writable else [])
    tools = files + (["Bash"] if shell_patterns else [])
    cmd = ["claude", "-p", "--model", model or MODEL, "--effort", effort or EFFORT, "--restricted",
           "--tools", ",".join(tools), "--allowedTools", *[f"Bash({p})" for p in shell_patterns], *files,
           "--permission-prompts", "none", "--strict-mcp-config", "--no-session-persistence",
           "--max-budget-usd", str(max_usd), "--json-schema", json.dumps(schema),
           "--output-format", "stream-json", "--verbose"]
    for d in add_dirs:
        cmd += ["--add-dir", str(d)]
    if writable and add_dirs:
        cmd += ["--disallowedTools"] + [f"{tool}(/{pathlib.Path(d).resolve()}/**)" for d in add_dirs
                                        for tool in ("Write", "Edit")]
    rec = None
    for attempt in range(retries + 1):
        rec = _once(cmd, prompt, workdir, minutes)
        if rec["ended"] != "error":
            break
        time.sleep(60 * (attempt + 1))      # rate limit or network trouble: wait and try again
    return rec


def _once(cmd, prompt, workdir, minutes):
    t0 = time.time()
    tpath = workdir / "transcript.jsonl"
    with open(tpath, "w") as log:
        p = subprocess.Popen(cmd, stdin=subprocess.PIPE, stdout=log, stderr=subprocess.STDOUT, cwd=workdir,
                             text=True, start_new_session=True, env=_env())
        p.stdin.write(prompt)
        p.stdin.close()
        try:
            p.wait(timeout=minutes * 60)
            ended = "finished"
        except subprocess.TimeoutExpired:
            os.killpg(p.pid, signal.SIGTERM)
            try:
                p.wait(timeout=15)
            except subprocess.TimeoutExpired:
                os.killpg(p.pid, signal.SIGKILL)
            ended = "time_limit"
    events = []
    for line in tpath.read_text(errors="replace").splitlines():
        try:
            events.append(json.loads(line))
        except json.JSONDecodeError:
            pass
    result = next((e for e in reversed(events) if e.get("type") == "result"), None)
    tool_calls = sum(1 for e in events if e.get("type") == "assistant"
                     for c in e.get("message", {}).get("content", []) if c.get("type") == "tool_use")
    rec = {"answer": None, "ended": ended, "secs": round(time.time() - t0, 1), "cost_usd": None,
           "turns": None, "tool_calls": tool_calls, "error": None}
    if result:
        rec["cost_usd"] = result.get("total_cost_usd")
        rec["turns"] = result.get("num_turns")
        if result.get("structured_output") is not None:
            rec["answer"] = result["structured_output"]
        elif "budget" in str(result.get("subtype", "")):
            rec["ended"] = "budget_limit"
        elif result.get("is_error") or result.get("subtype") != "success":
            rec["ended"], rec["error"] = "error", f"{result.get('subtype')}: {str(result.get('result'))[:300]}"
    elif ended == "finished":
        rec["ended"], rec["error"] = "error", "no result event: " + tpath.read_text(errors="replace")[-300:]
    if rec["cost_usd"] is None:           # killed sessions have no final result: add up the messages seen
        rec["cost_usd"] = _approx_cost(events)
    return rec


# API list prices per million tokens, used only when a session was killed before reporting its cost.
_PRICE = {"in": 5.0, "out": 25.0, "cache_read": 0.5, "cache_write": 10.0}


def _approx_cost(events):
    total, seen = 0.0, set()
    for e in events:
        m = e.get("message", {}) if e.get("type") == "assistant" else {}
        if not m.get("usage") or m.get("id") in seen:
            continue
        seen.add(m.get("id"))
        u = m["usage"]
        total += (u.get("input_tokens", 0) * _PRICE["in"] + u.get("output_tokens", 0) * _PRICE["out"]
                  + u.get("cache_read_input_tokens", 0) * _PRICE["cache_read"]
                  + u.get("cache_creation_input_tokens", 0) * _PRICE["cache_write"]) / 1e6
    return round(total, 4)
