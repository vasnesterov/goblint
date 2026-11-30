"""Run Goblint (in its Docker image) and read its output."""
from __future__ import annotations

import json
import pathlib
import re
import tempfile

from common import GOBLINT_IMAGE, docker_run

GOBLINT = "/opt/goblint/analyzer/bin/goblint"
CONF = "/opt/goblint/analyzer/share/goblint/conf"
# Goblint's SV-COMP 2027 sequential portfolio: six levels of rising precision, tried in order.
SVCOMP_LEVELS = [f"svcomp27/level{i:02d}.json" for i in range(6)]
SVCOMP_COMMON = "svcomp27/common.json"
RACE_SPEC = "CHECK( init(main()), LTL(G ! data-race) )"
ANSI = re.compile(r"\x1b\[[0-9;]*m")


def run(inputs, *, mounts, confs=(), settings=None, extra=(), timeout=600, memory="4g"):
    """Run Goblint on inputs (paths inside the container). Returns (exit code, log, seconds).

    confs: configuration files shipped with Goblint, relative to its conf directory, merged in order.
    settings: a dict merged after confs, as one more configuration file.
    extra: further command-line arguments, applied last (see parse_tool_args).
    """
    with tempfile.TemporaryDirectory(prefix="gobconf-") as td:
        pathlib.Path(td).chmod(0o755)
        argv = ["env", "OCAMLRUNPARAM=l=128M", GOBLINT]
        for c in confs:
            argv += ["--conf", f"{CONF}/{c}"]
        if settings:
            (pathlib.Path(td) / "settings.json").write_text(json.dumps(settings))
            argv += ["--conf", "/gobconf/settings.json"]
        argv += list(extra) + list(inputs)
        rc, out, secs = docker_run(GOBLINT_IMAGE, argv, mounts=list(mounts) + [(td, "/gobconf", "ro")],
                                   memory=memory, timeout=timeout, workdir="/tmp", big_stack=True)
    return rc, ANSI.sub("", out), secs


def svcomp_result(log: str):
    m = re.search(r"^SV-COMP result: (\w+)", log, re.M)
    return m.group(1) if m else None


def race_summary(log: str):
    m = re.search(r"Memory locations race summary:\s*\n\s*safe:\s*(\d+)\s*\n\s*vulnerable:\s*(\d+)\s*\n"
                  r"\s*unsafe:\s*(\d+)\s*\n\s*total memory locations:\s*(\d+)", log)
    return dict(zip(("safe", "vulnerable", "unsafe", "total"), map(int, m.groups()))) if m else None


_HEAD = re.compile(r"^\[(?P<tag>Warning|Success|Info)\]\[Race\] Memory location (?P<loc>.+?) "
                   r"\((?:race with conf\. \d+|safe)\)")
_STATUS = {"Warning": "unsafe", "Success": "safe", "Info": "vulnerable"}
_ACC = re.compile(r"^\s+(?P<kind>write|read|call|free|spawn)(?: with (?P<attrs>.*?))? \(conf\. \d+\)\s+\(exp: (?P<exp>.*)\)\s+"
                  r"\((?P<file>[^():]+):(?P<line>\d+):(?P<col>\d+)-(?P<end>\d+):\d+\)\s*$")
_LOCKS = re.compile(r"lock:\{([^}]*)\}")
_THREAD = re.compile(r"thread:(\[[^\]]*\])")


def warnings(log: str, strip_prefixes=()):
    """Race warnings: [{location, accesses: [{kind, file, line, end_line, exp, locks, thread}]}].

    One warning is one memory location with all accesses Goblint lists for it.
    strip_prefixes: container path prefixes to remove from file names, giving project-relative paths.
    """
    return [{"location": x["location"], "accesses": x["accesses"]}
            for x in locations(log, strip_prefixes) if x["status"] == "unsafe"]


def locations(log: str, strip_prefixes=()):
    """Every memory location Goblint reports on, with its status: `unsafe` (a warning), `safe` or `vulnerable`.

    Safe locations are printed only when Goblint runs with the option `allglobs`.
    """
    out, cur = [], None
    for line in log.splitlines():
        m = _HEAD.match(line)
        if m:
            cur = {"location": m["loc"], "status": _STATUS[m["tag"]], "accesses": []}
            out.append(cur)
            continue
        if cur is None:
            continue
        a = _ACC.match(line)
        if a:
            f = a["file"]
            for p in strip_prefixes:
                if f.startswith(p):
                    f = f[len(p):]
                    break
            locks = _LOCKS.search(a["attrs"] or "")
            thread = _THREAD.search(a["attrs"] or "")
            cur["accesses"].append({
                "kind": a["kind"], "file": f, "line": int(a["line"]), "end_line": int(a["end"]), "exp": a["exp"],
                "locks": [s.strip() for s in locks.group(1).split(",") if s.strip()] if locks else [],
                "thread": thread.group(1) if thread else ""})
        elif not line.startswith("  "):
            cur = None
    return out


def format_warnings(ws, limit=40) -> str:
    """Warnings as text for a prompt or a tool result."""
    lines = []
    for w in ws[:limit]:
        lines.append(f"Memory location {w['location']}:")
        for a in w["accesses"]:
            locks = "{" + ", ".join(a["locks"]) + "}"
            lines.append(f"  {a['kind']:5s} {a['file']}:{a['line']}  locks held: {locks}  thread: {a['thread']}  ({a['exp']})")
    if len(ws) > limit:
        lines.append(f"... and {len(ws) - limit} more warned memory locations")
    return "\n".join(lines) if lines else "(no race warnings)"


# ---------------------------------------------------------------- settings an agent may change
# Only options that change the precision of the analysis, not its assumptions. Options under sem.*, the choice
# of entry functions, the race definition (ana.race.*) and library models are not accepted.
ALLOWED_PREFIXES = ("ana.activated", "ana.path_sens", "ana.ctx_insens", "ana.ctx_sens", "ana.base.", "ana.int.",
                    "ana.float.", "ana.apron.", "ana.relation.", "ana.context.", "ana.thread.", "ana.malloc.",
                    "ana.var_eq.", "ana.mutex.", "ana.widen.", "ana.autotune.", "ana.opt.", "solvers.")
LIST_KEYS = ("ana.activated", "ana.path_sens", "ana.ctx_insens", "ana.ctx_sens", "ana.autotune.activated")
_KEY = re.compile(r"^[A-Za-z][\w.\-]*$")


def parse_tool_args(args):
    """Turn ["level=5", "ana.int.interval=true", "ana.activated+=apron"] into (params, goblint argv).

    params holds the keys that are not Goblint options (level, timeout). Raises ValueError on a key that is not
    allowed.
    """
    params, argv = {}, []
    for arg in args:
        if "=" not in arg:
            raise ValueError(f"bad argument {arg!r}: expected key=value or key+=value")
        key, value = arg.split("=", 1)
        append = key.endswith("+")
        key = key.rstrip("+")
        if key in ("level", "timeout", "config") and not append:
            params[key] = value
            continue
        if not _KEY.match(key) or not key.startswith(ALLOWED_PREFIXES):
            raise ValueError(f"setting {key!r} is not allowed; allowed keys start with: " + ", ".join(ALLOWED_PREFIXES))
        if key in LIST_KEYS and not append:
            raise ValueError(f"{key} is a list: add to it with {key}+=value")
        argv += ["--set", key + ("[+]" if append else ""), value]
    return params, argv
